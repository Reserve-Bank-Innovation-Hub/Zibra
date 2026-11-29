// SPDX-License-Identifier: Apache-2.0

//! `=` (and the `++`/`--` store half): `do_assignment`, `get_field`, `do_dot`
//! and `dot_chain`.
//!
//! The left side of an assignment is one of four shapes and each stores the
//! same value differently:
//!
//! * `name[index] = v` goes to the array unit (`set_aname`), keyed by the
//!   string `derive_string` builds;
//! * `name = v` goes through `set_var`, which creates or retypes the binding;
//! * `.mark = v`, `q.mark = v`, `.txt = v` … write one field of a token, the
//!   current token when there is no base;
//! * `q.a.b.mark = v` and `. = v` (move the cursor) walk a chain of token
//!   references.
//!
//! The C expressed the chain walk with `goto more` and a shared `bad:` label.
//! Here the walk is a loop in `assign_chain` that answers `fall_through` when
//! the token after a `.` is not itself a chain, which is exactly where the C
//! fell out of the loop into the plain-field code. Every diagnostic keeps its
//! C wording and line number, and every failure leaves `rv` typed `STP`.
//!
//! Field stores convert the `float` value to the field's integer width by
//! truncation, as the translator's own code does; a store the C left
//! undefined is not "fixed" into a different result.

const std = @import("std");
const assert = std.debug.assert;
const context = @import("zibra_parse").context;
const externs = @import("externs.zig");
const state = @import("state.zig");
const guard = @import("guard.zig");
const value = @import("value.zig");
const derive = @import("derive.zig");
const vars = @import("vars.zig");
const calls = @import("calls.zig");
const program = @import("program.zig");
const debug = @import("debug.zig");

const Rtype = context.Rtype;
const Lextok = context.Lexptr;
const Prim = context.Prim;
const Var_nm = context.Var_nm;

/// C `get_field`: read one field of token `p` named by the node `q`.
pub export fn get_field(p: [*c]Prim, q: Lextok, rv: [*c]Rtype) void {
    guard.c_assert(q != null, "q != NULL", 3658, "get_field");
    assert(rv != null);
    var node = q;
    if (node.*.typ == '.' and node.*.lft == null and node.*.rgt != null) node = node.*.rgt;
    switch (node.*.typ) {
        context.FNM => set_string(rv, if (p != null) p.*.fnm else @constCast("")),
        context.TYP => set_string(rv, if (p != null) p.*.typ else @constCast("")),
        context.TXT => set_string(rv, if (p != null) p.*.txt else @constCast("")),
        context.LNR => set_value(rv, if (p != null) p.*.lnr else 0),
        context.SEQ => set_value(rv, if (p != null) p.*.seq else 0),
        context.MARK => set_value(rv, if (p != null) p.*.mark else 0),
        context.CURLY => set_value(rv, if (p != null) p.*.curly else 0),
        context.ROUND => set_value(rv, if (p != null) p.*.round else 0),
        context.BRACKET => set_value(rv, if (p != null) p.*.bracket else 0),
        context.LEN => set_value(rv, if (p != null) p.*.len else 0),
        context.FCT => set_string(rv, externs.fct_which(p)),
        context.JMP => set_ptr(rv, if (p != null) p.*.jmp else p),
        context.BOUND => set_ptr(rv, if (p != null) p.*.bound else p),
        context.MBND_D => set_ptr(rv, if (p != null) p.*.mbnd[0] else p),
        context.MBND_R => set_ptr(rv, if (p != null) p.*.mbnd[1] else p),
        context.NXT => set_ptr(rv, if (p != null) p.*.nxt else p),
        context.PRV => set_ptr(rv, if (p != null) p.*.prv else p),
        else => {
            rv.*.rtyp = context.STP;
            _ = externs.fprintf(
                externs.stderr(),
                "error: bad dot chain, saw type %d (%p)\n",
                node.*.typ,
                @as(?*anyopaque, @ptrCast(node.*.lft)),
            );
            externs.show_error(externs.stderr(), node.*.lnr);
        },
    }
    assert(rv.*.rtyp <= context.PRCD);
}

fn set_string(rv: [*c]Rtype, s: [*c]u8) void {
    assert(rv != null);
    rv.*.rtyp = context.STR;
    rv.*.s = s;
}

fn set_value(rv: [*c]Rtype, v: anytype) void {
    assert(rv != null);
    rv.*.rtyp = context.VAL;
    rv.*.val = @floatFromInt(v);
}

fn set_ptr(rv: [*c]Rtype, p: [*c]Prim) void {
    assert(rv != null);
    rv.*.rtyp = context.PTR;
    rv.*.ptr = p;
}

/// C `dot_chain`: a chain of token fields on the current token `p`.
pub export fn dot_chain(p_in: [*c]Prim, q_in: Lextok, rv: [*c]Rtype, ix: c_int) void {
    assert(q_in != null);
    guard.c_assert(
        q_in.*.typ == '.' and q_in.*.rgt != null,
        "q->typ == '.' && q->rgt",
        4633,
        "dot_chain",
    );
    var p = p_in;
    var q = q_in;
    while (true) {
        if (q.*.lft != null) {
            const pp: [*c]Prim = switch (q.*.lft.*.typ) {
                context.JMP => if (p != null) p.*.jmp else p,
                context.BOUND => if (p != null) p.*.bound else p,
                context.NXT => if (p != null) p.*.nxt else p,
                context.PRV => if (p != null) p.*.prv else p,
                else => {
                    _ = externs.fprintf(externs.stderr(), "error: bad dot chain\n");
                    externs.show_error(externs.stderr(), q.*.lnr);
                    calls.unwind_stack(ix);
                    guard.stop(ix);
                    rv.*.rtyp = context.STP;
                    return;
                },
            };
            p = pp;
            if (p != null and q.*.rgt.*.typ == '.') {
                q = q.*.rgt;
                continue;
            }
        }
        get_field(p, q.*.rgt, rv);
        return;
    }
}

/// C `do_dot`: read a dotted field of the current token or of a variable.
pub export fn do_dot(
    ref_p: [*c][*c]Prim,
    q: Lextok,
    rv: [*c]Rtype,
    ix: c_int,
    p: [*c]Prim,
) void {
    assert(q != null);
    assert(rv != null);
    if (q.*.lft == null and q.*.rgt == null) {
        set_ptr(rv, p);
        return;
    }
    if (q.*.lft == null) {
        program.eval_prog(ref_p, q.*.rgt, rv, ix);
        return;
    }
    if (q.*.rgt.*.typ == '.') {
        do_dot_chain(ref_p, q, rv, ix);
        return;
    }
    var dummy: Var_nm = std.mem.zeroes(Var_nm);
    var n: [*c]Var_nm = null;
    switch (q.*.lft.*.typ) {
        context.END, context.BEGIN, context.FIRST_T, context.LAST_T => {
            program.eval_prog(ref_p, q.*.lft, rv, ix);
            if (!guard.check(
                rv.*.rtyp == context.PTR,
                "dodot",
                "rv->rtyp == PTR",
                q.*.lft,
                rv,
                ix,
            )) return;
            n = &dummy;
            n.*.pm = rv.*.ptr;
        },
        '.' => {
            program.eval_prog(ref_p, q.*.lft, rv, ix);
            if (rv.*.rtyp == context.PTR) {
                n = &dummy;
                n.*.pm = rv.*.ptr;
            }
        },
        else => n = vars.get_var(ref_p, q.*.lft, rv, ix),
    }
    if (n == null) return;
    switch (rv.*.rtyp) {
        context.VAL => rv.*.val = n.*.v,
        context.STR => rv.*.s = n.*.s,
        context.PTR => {
            rv.*.ptr = n.*.pm;
            if (rv.*.ptr != null) {
                var z: [*c]Prim = n.*.pm;
                program.eval_prog(&z, q.*.rgt, rv, ix);
                return;
            }
            rv.*.val = 0;
            rv.*.rtyp = context.VAL;
        },
        else => {},
    }
}

/// The `q.a.b` arm of `do_dot`: walk references, reading one field per link.
fn do_dot_chain(ref_p: [*c][*c]Prim, q_in: Lextok, rv: [*c]Rtype, ix: c_int) void {
    assert(q_in != null);
    assert(q_in.*.rgt.*.typ == '.');
    if (q_in.*.lft.*.typ != context.NAME) {
        guard.warn("error: bad dot-chain, saw type %d\n", .{q_in.*.lft.*.typ});
        rv.*.rtyp = context.STP;
        return;
    }
    const n = vars.get_var(ref_p, q_in.*.lft, rv, ix);
    if (n.*.rtyp != context.PTR) {
        rv.*.rtyp = context.VAL;
        rv.*.val = 0;
        return;
    }
    var p: [*c]Prim = n.*.pm;
    var q = q_in.*.rgt;
    if (q.*.rgt == null) {
        _ = externs.fprintf(externs.stderr(), "error: cannot happen: no field spec\n");
        rv.*.rtyp = context.STP;
        return;
    }
    while (true) {
        if (q.*.typ != '.') {
            get_field(p, q, rv);
            return;
        }
        if (q.*.lft == null) {
            get_field(p, q.*.rgt, rv);
            return;
        }
        get_field(p, q.*.lft, rv);
        if (rv.*.rtyp != context.PTR) {
            rv.*.rtyp = context.VAL;
            rv.*.val = 0;
            return;
        }
        p = rv.*.ptr;
        q = q.*.rgt;
        if (q.*.typ != '.') {
            get_field(p, q, rv);
            return;
        }
    }
}

/// The outcome of the chain arm: it either finished the assignment or the
/// token it reached is not a chain, which is where the C left the loop.
const ChainOutcome = enum { handled, fall_through };

/// C `do_assignment`: `q->lft` is the store target, `q->rgt` the value.
pub export fn do_assignment(
    ref_p: [*c][*c]Prim,
    q: Lextok,
    rv: [*c]Rtype,
    ix: c_int,
    p: [*c]Prim,
) void {
    assert(q != null);
    assert(rv != null);
    assert(ix >= 0 and ix < externs.Ncore);
    const lhs = q.*.lft;
    const rhs = q.*.rgt;
    if (rhs == null) {
        _ = externs.fprintf(externs.stderr(), "line %d: error: missing rhs in assignment\n",
            q.*.lnr);
        rv.*.rtyp = context.STP;
        return;
    }
    if (lhs == null) {
        _ = externs.fprintf(externs.stderr(), "line %d: error: missing lhs in assignment", q.*.lnr);
        rv.*.rtyp = context.STP;
        return;
    }
    if (lhs.*.typ == '[') {
        assign_array(ref_p, q, rv, ix);
        return;
    }
    if (lhs.*.typ == context.NAME) {
        program.eval_prog(ref_p, rhs, rv, ix);
        vars.set_var(lhs, rv, ix);
        return;
    }
    if (lhs.*.typ != '.' or (lhs.*.lft != null and lhs.*.rgt == null)) {
        _ = externs.printf("%d: bad lhs in assignment, expecting [name].[mark], saw: ", q.*.lnr);
        debug.tok2txt(lhs, externs.stdout());
        rv.*.rtyp = context.STP;
        return;
    }
    if (lhs.*.rgt != null) {
        assign_field(ref_p, q, rv, ix, p);
        return;
    }
    assign_cursor(ref_p, q, rv, ix, p);
}

/// `name[index] = value`: the array unit stores it under the derived key.
fn assign_array(ref_p: [*c][*c]Prim, q: Lextok, rv: [*c]Rtype, ix: c_int) void {
    assert(q.*.lft != null);
    const lhs = q.*.lft;
    if (!guard.check(
        lhs.*.lft != null and lhs.*.lft.*.typ == context.NAME,
        "set",
        "LHS->lft && (LHS->lft->typ == NAME)",
        lhs.*.lft,
        rv,
        ix,
    )) return;
    program.eval_prog(ref_p, q.*.rgt, rv, ix);
    var tmp: Rtype = std.mem.zeroes(Rtype);
    tmp.s = derive.derive_string(ref_p, lhs.*.rgt, ix, null);
    tmp.rtyp = context.STR;
    if (lhs.*.core != null) {
        _ = externs.fprintf(
            externs.stderr(),
            "error: invalid assignment to %s[%s] ^ expr\n",
            lhs.*.lft.*.s,
            tmp.s,
        );
        rv.*.rtyp = context.STP;
        externs.show_error(externs.stderr(), q.*.lnr);
        return;
    }
    if (guard.verbose_level(ix) > 2) {
        _ = externs.fprintf(
            externs.stderr(),
            "type %d val %f %s[%s]\n",
            rv.*.rtyp,
            @as(f64, rv.*.val),
            lhs.*.lft.*.s,
            tmp.s,
        );
    }
    externs.set_aname(lhs.*.lft, &tmp, rv, ix);
    assert(tmp.rtyp == context.STR);
}

/// `lhs->rgt` set: one field store, string, reference, chain or plain field.
fn assign_field(
    ref_p: [*c][*c]Prim,
    q: Lextok,
    rv: [*c]Rtype,
    ix: c_int,
    p: [*c]Prim,
) void {
    assert(q.*.lft != null);
    const lhs = q.*.lft;
    const field = lhs.*.rgt;
    assert(field != null);
    switch (field.*.typ) {
        context.TXT, context.TYP, context.FNM => {
            assign_string_field(ref_p, q, rv, ix, p);
            return;
        },
        context.BOUND, context.PRV, context.NXT, context.JMP => {
            assign_ref_field(ref_p, q, rv, ix, p);
            return;
        },
        else => {},
    }
    var pp = p;
    if (lhs.*.lft != null and lhs.*.lft.*.typ == context.NAME) {
        const vn = vars.get_var(ref_p, lhs.*.lft, rv, ix);
        if (vn == null) {
            _ = externs.fprintf(externs.stderr(), "error: no such variable\n");
            fail_bad(lhs.*.rgt, rv);
            return;
        }
        if (vn.*.rtyp != context.PTR) {
            _ = externs.fprintf(
                externs.stderr(),
                "error: wrong variable type of %s (saw %d, expecting token ref %d)\n",
                vn.*.nm,
                vn.*.rtyp,
                context.PTR,
            );
            fail_bad(lhs.*.rgt, rv);
            return;
        }
        pp = vn.*.pm;
    }
    if (assign_chain(ref_p, q, rv, ix, pp) == .handled) return;
    assign_scalar_field(ref_p, q, rv, ix, p);
}

/// The C's shared `bad:` label: report on the node it reached and stop.
fn fail_bad(qq: Lextok, rv: [*c]Rtype) void {
    assert(qq != null);
    _ = externs.fprintf(externs.stderr(), "error: bad dot chain on lhs of asgn\n");
    externs.show_error(externs.stderr(), qq.*.lnr);
    rv.*.rtyp = context.STP;
}

/// The `more:` loop of `do_assignment`: store into a chain of token links.
fn assign_chain(
    ref_p: [*c][*c]Prim,
    q: Lextok,
    rv: [*c]Rtype,
    ix: c_int,
    p_start: [*c]Prim,
) ChainOutcome {
    assert(q.*.lft != null);
    var pp = p_start;
    var qq = q.*.lft.*.rgt;
    assert(qq != null);
    while (true) {
        if (qq.*.typ != '.' or pp == null) return .fall_through;
        if (qq.*.lft == null) return .fall_through;
        pp = switch (qq.*.lft.*.typ) {
            context.JMP => pp.*.jmp,
            context.BOUND => pp.*.bound,
            context.NXT => pp.*.nxt,
            context.PRV => pp.*.prv,
            else => {
                fail_bad(qq, rv);
                return .handled;
            },
        };
        if (pp == null) {
            _ = externs.fprintf(externs.stderr(), "error: pp\n");
            fail_bad(qq, rv);
            return .handled;
        }
        if (qq.*.rgt.*.typ == '.') {
            qq = qq.*.rgt;
            continue;
        }
        program.eval_prog(ref_p, q.*.rgt, rv, ix);
        if (!chain_type_ok(qq.*.rgt.*.typ, rv)) {
            fail_bad(qq, rv);
            return .handled;
        }
        chain_store(pp, qq.*.rgt.*.typ, rv) orelse {
            fail_bad(qq, rv);
            return .handled;
        };
        return .handled;
    }
}

/// The C's rhs type check for a chain store, with its own message.
fn chain_type_ok(field: c_int, rv: [*c]Rtype) bool {
    assert(rv != null);
    assert(field > 0);
    switch (field) {
        context.FNM, context.TYP, context.TXT => if (rv.*.rtyp != context.STR) {
            _ = externs.fprintf(externs.stderr(), "error: type of rhs should be string\n");
            return false;
        },
        context.LNR,
        context.SEQ,
        context.MARK,
        context.LEN,
        context.CURLY,
        context.ROUND,
        context.BRACKET,
        => if (rv.*.rtyp != context.VAL) {
            _ = externs.fprintf(externs.stderr(), "error: type of rhs should be integer\n");
            return false;
        },
        context.JMP, context.BOUND, context.NXT, context.PRV => if (rv.*.rtyp != context.PTR) {
            _ = externs.fprintf(externs.stderr(), "error: type of rhs should be token ref\n");
            return false;
        },
        else => {},
    }
    return true;
}

/// Stores into one field of `pp`; null when the field is not storable.
fn chain_store(pp: [*c]Prim, field: c_int, rv: [*c]Rtype) ?void {
    assert(pp != null);
    assert(rv.*.rtyp <= context.PRCD);
    switch (field) {
        context.FNM => pp.*.fnm = rv.*.s,
        context.TYP => pp.*.typ = rv.*.s,
        context.TXT => pp.*.txt = rv.*.s,
        context.LNR => pp.*.lnr = guard.to_int(rv.*.val),
        context.SEQ => pp.*.seq = guard.to_int(rv.*.val),
        context.MARK => pp.*.mark = guard.to_int(rv.*.val),
        context.CURLY => pp.*.curly = narrow(rv.*.val),
        context.ROUND => pp.*.round = narrow(rv.*.val),
        context.BRACKET => pp.*.bracket = narrow(rv.*.val),
        context.LEN => pp.*.len = narrow(rv.*.val),
        context.JMP => pp.*.jmp = rv.*.ptr,
        context.BOUND => pp.*.bound = rv.*.ptr,
        context.NXT => pp.*.nxt = rv.*.ptr,
        context.PRV => pp.*.prv = rv.*.ptr,
        else => {
            _ = externs.fprintf(externs.stderr(), "error: unexpected type %d\n", field);
            return null;
        },
    }
    return {};
}

/// A field narrower than `c_int`: the C converts the `float` straight to the
/// field width, which truncates; the translated unit truncates too.
fn narrow(v: f32) c_short {
    const bits: u32 = @bitCast(guard.to_int(v));
    return @bitCast(@as(u16, @truncate(bits)));
}

/// `.txt = s`, `.typ = s`, `.fnm = s`: a string field of a token.
fn assign_string_field(
    ref_p: [*c][*c]Prim,
    q: Lextok,
    rv: [*c]Rtype,
    ix: c_int,
    p: [*c]Prim,
) void {
    assert(q.*.rgt != null);
    const lhs = q.*.lft;
    program.eval_prog(ref_p, q.*.rgt, rv, ix);
    if (!guard.check(
        rv.*.rtyp == context.STR,
        "rhs = (a)",
        "rv->rtyp == STR",
        q.*.rgt,
        rv,
        ix,
    )) return;
    var dummy: Var_nm = std.mem.zeroes(Var_nm);
    if (lhs.*.lft != null) {
        var n: [*c]Var_nm = null;
        switch (lhs.*.lft.*.typ) {
            context.END, context.BEGIN, context.FIRST_T, context.LAST_T => {
                program.eval_prog(ref_p, lhs.*.lft, rv, ix);
                if (!guard.check(
                    rv.*.rtyp == context.PTR,
                    "special",
                    "rv->rtyp == PTR",
                    lhs.*.lft,
                    rv,
                    ix,
                )) return;
                n = &dummy;
                n.*.pm = rv.*.ptr;
            },
            else => n = vars.get_var(ref_p, lhs.*.lft, rv, ix),
        }
        if (rv.*.rtyp == context.UNDEF) rv.*.rtyp = context.PTR;
        if (rv.*.rtyp == context.PTR) {
            store_string(n.*.pm, lhs.*.rgt.*.typ, rv.*.s);
            return;
        }
        _ = externs.fprintf(externs.stderr(), "line %d: error: unexpected type '", lhs.*.lnr);
        value.what_type(externs.stderr(), rv.*.rtyp);
        _ = externs.fprintf(
            externs.stderr(),
            "' (%d) in assignment to '%s.%s'\n",
            rv.*.rtyp,
            lhs.*.lft.*.s,
            lhs.*.rgt.*.s,
        );
        externs.show_error(externs.stderr(), lhs.*.lnr);
    } else if (p != null) {
        store_string(p, lhs.*.rgt.*.typ, rv.*.s);
    }
}

/// Stores a string into the field `field` of token `target`.
fn store_string(target: [*c]Prim, field: c_int, text: [*c]u8) void {
    assert(target != null);
    assert(text != null);
    switch (field) {
        context.TXT => {
            target.*.txt = text;
            target.*.len = narrow(@floatFromInt(externs.strlen(text)));
        },
        context.TYP => target.*.typ = text,
        context.FNM => target.*.fnm = text,
        else => assert(false),
    }
}

/// `.bound = t`, `.prv = t`, `.nxt = t`, `.jmp = t`.
fn assign_ref_field(
    ref_p: [*c][*c]Prim,
    q: Lextok,
    rv: [*c]Rtype,
    ix: c_int,
    p: [*c]Prim,
) void {
    assert(q.*.rgt != null);
    const lhs = q.*.lft;
    const rhs = q.*.rgt;
    var dummy: Var_nm = std.mem.zeroes(Var_nm);
    var target: [*c]Prim = null;
    program.eval_prog(ref_p, rhs, rv, ix);
    if (rv.*.rtyp != context.PTR) {
        _ = externs.fprintf(
            externs.stderr(),
            "line %d: bad rhs in asgn (type %d), saw ",
            rhs.*.lnr,
            rv.*.rtyp,
        );
        debug.tok2txt(rhs, externs.stderr());
        rv.*.rtyp = context.STP;
        externs.show_error(externs.stderr(), rhs.*.lnr);
        return;
    }
    if (lhs.*.lft == null) {
        dummy.pm = p;
        target = dummy.pm;
    } else {
        var tmp: Rtype = std.mem.zeroes(Rtype);
        const n = vars.get_var(ref_p, lhs.*.lft, &tmp, ix);
        if (n.*.rtyp == context.UNDEF) n.*.rtyp = context.PTR;
        if (n.*.rtyp != context.PTR or n.*.pm == null) {
            _ = externs.fprintf(
                externs.stderr(),
                "line %d: error: type error in assignment to %s '",
                lhs.*.lnr,
                n.*.nm,
            );
            value.what_type(externs.stderr(), n.*.rtyp);
            _ = externs.fprintf(externs.stderr(), "' in '%s.%s'\n", lhs.*.lft.*.s, lhs.*.rgt.*.s);
            rv.*.rtyp = context.STP;
            return;
        }
        target = n.*.pm;
    }
    switch (lhs.*.rgt.*.typ) {
        context.BOUND => target.*.bound = rv.*.ptr,
        context.PRV => target.*.prv = rv.*.ptr,
        context.NXT => target.*.nxt = rv.*.ptr,
        context.JMP => target.*.jmp = rv.*.ptr,
        else => assert(false),
    }
}

/// The plain `q.mark = v` / `.mark = v` store after the chain walk declined.
fn assign_scalar_field(
    ref_p: [*c][*c]Prim,
    q: Lextok,
    rv: [*c]Rtype,
    ix: c_int,
    p: [*c]Prim,
) void {
    assert(q.*.lft != null);
    const lhs = q.*.lft;
    if (!is_scalar_field(lhs.*.rgt.*.typ)) {
        _ = externs.fprintf(externs.stderr(), "line %d: error: bad lhs in asgn, saw: .", lhs.*.lnr);
        debug.tok2txt(lhs.*.rgt, externs.stderr());
        externs.show_error(externs.stderr(), lhs.*.lnr);
        rv.*.rtyp = context.STP;
        return;
    }
    program.eval_prog(ref_p, q.*.rgt, rv, ix);
    if (rv.*.rtyp == context.STR and externs.isdigit(rv.*.s[0]) != 0) {
        rv.*.rtyp = context.VAL;
        rv.*.val = @floatCast(externs.atof(rv.*.s));
    } else if (rv.*.rtyp != context.VAL) {
        _ = externs.printf("token: '%s'\n", rv.*.s);
    }
    if (!guard.check(
        rv.*.rtyp == context.VAL,
        "rhs = (2)",
        "rv->rtyp == VAL",
        q.*.rgt,
        rv,
        ix,
    )) return;
    if (lhs.*.lft != null) {
        var tmp: Rtype = std.mem.zeroes(Rtype);
        const n = vars.get_var(ref_p, lhs.*.lft, &tmp, ix);
        if (n == null) {
            rv.*.rtyp = context.STP;
            return;
        }
        if (n.*.rtyp == context.UNDEF) n.*.rtyp = context.PTR;
        if (n.*.pm == null) {
            const fresh = state.new_prim(ix, 135); // do_assignment
            fresh.*.fnm = @constCast("");
            fresh.*.txt = @constCast("");
            fresh.*.typ = @constCast("");
            fresh.*.len = 0;
            fresh.*.seq = -1;
            n.*.pm = fresh;
        }
        if (n.*.rtyp == context.PTR) {
            store_scalar(n.*.pm, lhs.*.rgt.*.typ, rv.*.val);
            return;
        }
        store_variable(n, lhs, rv, tmp);
    } else if (p != null) {
        store_scalar(p, lhs.*.rgt.*.typ, rv.*.val);
    }
}

/// The scalar fields a plain store accepts.
fn is_scalar_field(field: c_int) bool {
    return switch (field) {
        context.MARK,
        context.LEN,
        context.ROUND,
        context.CURLY,
        context.BRACKET,
        context.LNR,
        context.SEQ,
        => true,
        else => false,
    };
}

/// Stores one scalar field of `target`.
fn store_scalar(target: [*c]Prim, field: c_int, v: f32) void {
    assert(target != null);
    assert(field > 0);
    switch (field) {
        context.MARK => target.*.mark = guard.to_int(v),
        context.SEQ => target.*.seq = guard.to_int(v),
        context.LEN => target.*.len = narrow(v),
        context.ROUND => target.*.round = narrow(v),
        context.CURLY => target.*.curly = narrow(v),
        context.BRACKET => target.*.bracket = narrow(v),
        context.LNR => target.*.lnr = guard.to_int(v),
        else => _ = externs.printf("cannot happen -- unknown typ in assign\n"),
    }
}

/// The `n->rtyp != PTR` arm: a plain variable may only hold a value here.
fn store_variable(n: [*c]Var_nm, lhs: Lextok, rv: [*c]Rtype, tmp: Rtype) void {
    assert(n != null);
    assert(lhs.*.rgt != null);
    if (n.*.rtyp != context.VAL) {
        _ = externs.fprintf(
            externs.stderr(),
            "line %d: error: type error in assignment to %s '",
            lhs.*.lnr,
            n.*.nm,
        );
        value.what_type(externs.stderr(), tmp.rtyp);
        _ = externs.fprintf(externs.stderr(), "' in '%s.%s'\n", lhs.*.lft.*.s, lhs.*.rgt.*.s);
        rv.*.rtyp = context.STP;
        return;
    }
    switch (n.*.rtyp) {
        context.VAL => n.*.v = rv.*.val,
        context.STP, context.PRCD => {},
        else => {
            _ = externs.fprintf(externs.stderr(), "cannot happen, unknown type in assignment\n");
            rv.*.rtyp = context.STP;
        },
    }
}

/// The last case: `. = expr` moves the cursor `ref_p` points at.
fn assign_cursor(
    ref_p: [*c][*c]Prim,
    q: Lextok,
    rv: [*c]Rtype,
    ix: c_int,
    p: [*c]Prim,
) void {
    assert(q.*.rgt != null);
    assert(ix >= 0 and ix < externs.Ncore);
    const rhs = q.*.rgt;
    program.eval_prog(ref_p, rhs, rv, ix);
    if (!guard.check(rv.*.rtyp == context.PTR, "rhs = (3)", "rv->rtyp == PTR", rhs, rv, ix)) return;
    if (ref_p.* == null or rv.*.ptr == null) {
        // Staying on the last or first token is not an error.
        const last = p == externs.tokrange[@intCast(ix)].upto;
        if (last and rhs.*.typ == '.' and rhs.*.rgt.*.typ == context.NXT) return;
        const first = p == externs.tokrange[@intCast(ix)].from;
        if (first and rhs.*.typ == '.' and rhs.*.rgt.*.typ == context.PRV) return;
        guard.stop(ix);
        rv.*.rtyp = context.STP;
    } else {
        ref_p.* = rv.*.ptr;
    }
}
