// SPDX-License-Identifier: Apache-2.0

//! Variables and parameters: `set_var`, `get_var`, `map_var`, `set_actuals`,
//! `new_scalar`, `new_global`, `handle_global`, `bad_ref` and `handle_arg`.
//!
//! The variable table itself is the parser's (`src/parse/vars.zig`): one
//! binding list per worker, keyed by `hash2`, and the evaluator reads and
//! retypes the same records the parser created. This module is the evaluator's
//! half of that contract:
//!
//! * `set_var` coerces a binding's type when the new value disagrees, warns
//!   about it under `-v -v`, and reports a type error it cannot store;
//! * `get_var` resolves the four left-hand shapes the grammar can produce
//!   (a plain name, a core-qualified name, an array element, or a token field
//!   whose base is a name) and, for an array element, hands back a *static*
//!   stand-in binding whose `pm` points at the element's token — the C used
//!   two function statics for this and their identity is observable only as
//!   "some non-null binding", but their storage is shared between all workers,
//!   which is why they are module-level here rather than locals;
//! * `map_var` binds one formal parameter to the value of one actual argument
//!   and reports a name that clashes with a global.
//!
//! `set_actuals` walks both parameter lists down their left spine; the C did
//! that with recursion, and the walk here is a loop because the recursion was
//! a pure tail descent.

const std = @import("std");
const assert = std.debug.assert;
const context = @import("zibra_parse").context;
const parse_vars = @import("zibra_parse").vars;
const externs = @import("externs.zig");
const state = @import("state.zig");
const guard = @import("guard.zig");
const value = @import("value.zig");
const program = @import("program.zig");

const Rtype = context.Rtype;
const Lextok = context.Lexptr;

const Prim = context.Prim;
const Var_nm = context.Var_nm;

/// `get_var`'s stand-in binding for an array element (`static Var_nm vtmp`).
var element_binding: Var_nm = std.mem.zeroes(Var_nm);
/// The token an unset array element stands in for (`static Prim notoken`).
var no_token: Prim = std.mem.zeroes(Prim);

/// C `set_var`: store `rv` into the binding for the name `q`.
pub export fn set_var(q: Lextok, rv: [*c]Rtype, ix: c_int) void {
    assert(q != null);
    assert(rv != null);
    assert(ix >= 0 and ix < externs.Ncore);
    if (!guard.check(q.*.typ == context.NAME, "set_var", "q->typ == NAME", q, rv, ix)) return;
    const n = parse_vars.mk_var(q.*.s, @bitCast(rv.*.rtyp), ix);
    if (rv.*.rtyp == context.UNDEF) rv.*.rtyp = n.*.rtyp;
    if (n.*.rtyp != rv.*.rtyp) {
        if (guard.verbose_level(ix) > 1) {
            guard.warn("\nline %d: warning: type coercion '%s'", .{ q.*.lnr, q.*.s });
            _ = externs.fprintf(externs.stderr(), " from ");
            value.what_type(externs.stderr(), n.*.rtyp);
            _ = externs.fprintf(externs.stderr(), " to ");
            value.what_type(externs.stderr(), rv.*.rtyp);
            _ = externs.fprintf(externs.stderr(), "\n");
        }
        n.*.rtyp = rv.*.rtyp;
    }
    if (rv.*.rtyp == n.*.rtyp) {
        switch (n.*.rtyp) {
            context.STR => n.*.s = rv.*.s,
            context.VAL => n.*.v = rv.*.val,
            context.PTR => {
                if (rv.*.ptr != null) {
                    n.*.pm = rv.*.ptr;
                } else {
                    n.*.pm = &context.none;
                    n.*.pm.*.seq = 0;
                }
            },
            else => {},
        }
        return;
    }
    _ = externs.fprintf(externs.stderr(), "line %d: error: variable '%s' has type '", q.*.lnr,
        q.*.s);
    value.what_type(externs.stderr(), n.*.rtyp);
    _ = externs.fprintf(externs.stderr(), "' not '");
    value.what_type(externs.stderr(), rv.*.rtyp);
    _ = externs.fprintf(externs.stderr(), "'\n");
    guard.stop(ix);
    rv.*.rtyp = context.STP;
}

/// C `get_var`: resolve `q` to a binding, or null when it has no name.
pub export fn get_var(ref_p: [*c][*c]Prim, q_in: Lextok, rv: [*c]Rtype, ix: c_int) [*c]Var_nm {
    assert(rv != null);
    assert(ix >= 0 and ix < externs.Ncore);
    var n: [*c]Var_nm = null;
    var q = q_in;
    // The only repetition in the C is the token-field case forwarding to its
    // base name once, so the loop cannot turn more than twice.
    var rounds: usize = 0;
    while (q != null) {
        rounds += 1;
        if (rounds > 2) @panic("eval: get_var forwarded more than twice");
        if (q.*.typ == context.NAME) {
            if (q.*.core != null) {
                var tmp: Rtype = std.mem.zeroes(Rtype);
                program.eval_prog(ref_p, q.*.core, &tmp, ix);
                guard.c_assert(tmp.rtyp == context.VAL, "tmp.rtyp == VAL", 2046, "get_var");
                n = parse_vars.check_var(q.*.s, guard.to_int(tmp.val));
            } else if (q.*.s != null) {
                n = parse_vars.mk_var(q.*.s, 0, ix);
            } else {
                return null;
            }
            rv.*.rtyp = n.*.rtyp;
            return n;
        }
        if (q.*.typ == '[' and q.*.lft != null and q.*.lft.*.typ == context.NAME) {
            program.eval_prog(ref_p, q, rv, ix);
            if (rv.*.rtyp == context.PTR) {
                element_binding = std.mem.zeroes(Var_nm);
                element_binding.rtyp = context.PTR;
                element_binding.pm = rv.*.ptr;
                element_binding.nm = @constCast("noname");
                return &element_binding;
            }
            no_token = std.mem.zeroes(Prim);
            element_binding.rtyp = context.PTR;
            element_binding.pm = &no_token;
            element_binding.nm = @constCast("nothing");
            return &element_binding;
        }
        if (q.*.lft != null and q.*.lft.*.typ == context.NAME and q.*.rgt != null and
            (q.*.rgt.*.typ == context.JMP or q.*.rgt.*.typ == context.BOUND))
        {
            q = q.*.lft;
            continue;
        }
        if (externs.Ncore > 1) _ = externs.fprintf(externs.stderr(), "(%d) ", ix);
        guard.warn("line %d: unexpected variable type %d, in ", .{ q.*.lnr, q.*.typ });
        @import("debug.zig").tok2txt(q, externs.stderr());
        externs.show_error(externs.stderr(), q.*.lnr);
        rv.*.rtyp = context.STP;
        guard.stop(ix);
        return n;
    }
    return n;
}

/// C `map_var`: create the binding for one formal parameter from one actual.
pub fn map_var(ref_p: [*c][*c]Prim, name: Lextok, expr: Lextok, ix: c_int) void {
    assert(name != null);
    assert(expr != null);
    guard.c_assert(name.*.typ == context.NAME, "name->typ == NAME", 1584, "map_var");
    var tmp: Rtype = std.mem.zeroes(Rtype);
    assert(ix >= 0 and ix < externs.Ncore);
    context.Cdepth[@intCast(ix)] -= 1; // evaluate the parameter in the caller's context
    program.eval_prog(ref_p, expr, &tmp, ix);
    context.Cdepth[@intCast(ix)] += 1;
    if (expr.*.typ == context.NAME and externs.is_aname(expr.*.s, ix) != 0) {
        _ = externs.fprintf(
            externs.stderr(),
            "error: the basename of an associative array (%s) cannot be passed as a parameter\n",
            expr.*.s,
        );
        externs.show_error(externs.stderr(), expr.*.lnr);
    }
    const n = parse_vars.mk_var(name.*.s, @bitCast(tmp.rtyp), ix);
    if (n.*.cdepth == 0) {
        _ = externs.fprintf(
            externs.stderr(),
            "error: parameter name '%s' clashes with a global variable named '%s'\n",
            n.*.nm,
            n.*.nm,
        );
    }
    if (guard.verbose_level(ix) > 1) {
        _ = externs.printf(
            "level %d, created parameter %s of type: ",
            context.Cdepth[@intCast(ix)],
            name.*.s,
        );
        value.what_type(externs.stdout(), tmp.rtyp);
        _ = externs.printf(": ");
    }
    switch (tmp.rtyp) {
        context.VAL => {
            n.*.v = tmp.val;
            if (guard.verbose_level(ix) > 1) _ = externs.printf("%f\n", @as(f64, tmp.val));
        },
        context.STR => {
            n.*.s = tmp.s;
            if (guard.verbose_level(ix) > 1) _ = externs.printf("%s\n", tmp.s);
        },
        context.PTR => {
            if (tmp.ptr != null) {
                n.*.pm = tmp.ptr;
            } else {
                n.*.pm = &context.none;
                n.*.pm.*.seq = 0;
            }
            if (guard.verbose_level(ix) > 1 and n.*.pm.*.fnm != null) {
                _ = externs.printf("%s:%d\n", n.*.pm.*.fnm, n.*.pm.*.lnr);
            }
        },
        else => guard.warn("line %d: error: unknown type for %s\n", .{ name.*.lnr, name.*.s }),
    }
}

/// C `set_actuals`: bind every formal parameter to its actual argument.
pub export fn set_actuals(
    ref_p: [*c][*c]Prim,
    fnm: [*c]const u8,
    formal_in: Lextok,
    actual_in: Lextok,
    ix: c_int,
) void {
    assert(fnm != null);
    assert(ix >= 0);
    const formal = formal_in;
    const actual = actual_in;
    if (formal == null or actual == null) {
        if (formal != null) {
            _ = externs.fprintf(externs.stderr(), "error: %s(): missing parameter(s)\n", fnm);
        } else if (actual != null) {
            _ = externs.fprintf(externs.stderr(), "error: %s(): too many parameters\n", fnm);
        }
        return;
    }
    // The C descended both lists to their leaves and then bound one parameter
    // per level on the way back up. That order is reproduced without storage:
    // the depth is counted once, then the spine is walked again for each level.
    var depth: usize = 0;
    var f = formal;
    var a = actual;
    while (f.*.lft != null and a.*.lft != null) : (depth += 1) {
        f = f.*.lft;
        a = a.*.lft;
    }
    set_actual_tail(ref_p, fnm, f, a, ix);
    var level = depth;
    while (level > 0) : (level -= 1) {
        f = formal;
        a = actual;
        var step: usize = 1;
        while (step < level) : (step += 1) {
            f = f.*.lft;
            a = a.*.lft;
        }
        set_actual_tail(ref_p, fnm, f, a, ix);
    }
}

/// One level of `set_actuals`: the tail action after its left child.
fn set_actual_tail(
    ref_p: [*c][*c]Prim,
    fnm: [*c]const u8,
    formal: Lextok,
    actual: Lextok,
    ix: c_int,
) void {
    assert(formal != null);
    assert(actual != null);
    if (formal.*.rgt != null) {
        if (actual.*.rgt != null) {
            map_var(ref_p, formal.*.rgt, actual.*.rgt, ix);
        } else {
            _ = externs.fprintf(externs.stderr(), "error: actual parameter for %s() missing\n",
                fnm);
            externs.show_error(externs.stderr(), formal.*.rgt.*.lnr);
            guard.stop(ix);
        }
    } else {
        map_var(ref_p, formal, actual, ix);
    }
}

/// C `new_scalar`: declare a global scalar for one worker.
pub export fn new_scalar(s: [*c]u8, ix: c_int) void {
    assert(s != null);
    assert(ix >= 0);
    const g = parse_vars.mk_var(s, 0, ix);
    if (g != null) {
        if (externs.verbose != 0) _ = externs.printf("global scalar %s\n", s);
        g.*.cdepth = 0;
    } else {
        _ = externs.fprintf(externs.stderr(), "error: global decl of %s failed, cpu %d\n",
            s, ix);
    }
}

/// C `new_global`: declare the name, or its array, for every worker.
pub export fn new_global(q: Lextok) void {
    assert(q != null);
    assert(externs.Ncore >= 0);
    if (q.*.typ != context.NAME) {
        _ = externs.printf("new_global: unexpected type %d\n", q.*.typ);
        return;
    }
    var i: c_int = 0;
    while (i < externs.Ncore) : (i += 1) {
        if (q.*.rgt != null and q.*.rgt.*.typ == '[') {
            externs.new_array(q.*.s, i);
        } else {
            new_scalar(q.*.s, i);
        }
    }
}

/// C `handle_global`: `GLOBAL a, b;` — the list is left-nested.
pub export fn handle_global(t_in: Lextok) void {
    const t = t_in;
    // The C declared the leftmost name first, then each list tail on the way
    // back up. The spine is walked once per level instead of being saved,
    // because a `GLOBAL` list is a handful of names and no storage can be
    // reserved for it after start-up.
    var depth: usize = 0;
    var node = t;
    while (node != null) : (depth += 1) node = node.*.lft;
    var level = depth;
    while (level > 0) : (level -= 1) {
        node = t;
        var step: usize = 1;
        while (step < level) : (step += 1) node = node.*.lft;
        declare_global(node);
    }
}

/// One level of `handle_global`: the list node's tail, or a single name.
fn declare_global(node: Lextok) void {
    assert(node != null);
    if (node.*.typ == ',') {
        new_global(node.*.rgt);
    } else if (node.*.typ == context.NAME) {
        new_global(node);
    }
}

/// C `bad_ref`: the two "this is not a token reference" diagnostics.
pub export fn bad_ref(
    n: [*c]const Var_nm,
    rv: [*c]const Rtype,
    from: [*c]const context.Lextok,
) void {
    assert(rv != null);
    assert(from != null);
    if (n == null) {
        _ = externs.fprintf(externs.stderr(), "error: '%s' not found\n", from.*.s);
    } else if (rv.*.rtyp != context.PTR) {
        guard.warn("error: '%s' bad token ref, type %d\n", .{ from.*.s, rv.*.rtyp });
    }
}

/// C `handle_arg`: the token a `add_pattern`/`del_pattern` argument names.
pub export fn handle_arg(ref_p: [*c][*c]Prim, from: Lextok, rv: [*c]Rtype, ix: c_int) [*c]Prim {
    assert(rv != null);
    assert(ix >= 0);
    if (from == null) {
        _ = externs.fprintf(externs.stderr(), "error: add/del_pattern (internal error)\n");
        return null;
    }
    if (from.*.typ != context.NAME) {
        program.eval_prog(ref_p, from, rv, ix);
        if (rv.*.rtyp == context.PTR) return rv.*.ptr;
        _ = externs.fprintf(externs.stderr(), "error: bad add/del_pattern call\n");
        return null;
    }
    const n = get_var(ref_p, from, rv, ix);
    if (n == null or rv.*.rtyp != context.PTR or n.*.pm == null) {
        bad_ref(n, rv, from);
        return null;
    }
    return n.*.pm;
}
