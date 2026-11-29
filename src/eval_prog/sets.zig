// SPDX-License-Identifier: Apache-2.0

//! The pattern-set, hash, `assert` and `src_ln` nodes of `eval_prog`.
//!
//! The messages these print (`<n>: bad arg for sum`, `assertion violated at:`,
//! `pset arg is not a name`) are part of stderr and are reproduced verbatim.

const std = @import("std");
const assert = std.debug.assert;
const context = @import("zibra_parse").context;
const externs = @import("externs.zig");
const state = @import("state.zig");
const guard = @import("guard.zig");
const value = @import("value.zig");
const arith = @import("arith.zig");
const calls = @import("calls.zig");
const derive = @import("derive.zig");
const strings = @import("strings.zig");
const vars = @import("vars.zig");
const print = @import("print.zig");
const program = @import("program.zig");
const statements = @import("statements.zig");
const debug = @import("debug.zig");
const Rtype = context.Rtype;
const Lextok = context.Lexptr;
const Prim = context.Prim;

/// `add_pattern`, `del_pattern`, `pset`, `hasharray`, `hash`, `is_pattern`,
/// `assert`, `src_ln` and `src_nm`.
pub fn sets(d: *program.Driver) bool {
    assert(d.q != null);
    const q = d.q;
    switch (q.*.typ) {
        context.ADD_PATTERN, context.DEL_PATTERN => pattern_op(d),
        context.CP_PSET => arith.name_to_set(d.ref_p, q, d.rv, d.ix),
        context.HASHARRAY => hash_array(d),
        context.HASH => hash(d),
        context.IS_PATTERN => is_pattern(d),
        context.ASSERT => assertion(d),
        context.SRC_NM, context.SRC_LN => src_line(d),
        else => return false,
    }
    return true;
}
/// `add_pattern name from upto` / `del_pattern name from upto`.
fn pattern_op(d: *program.Driver) void {
    assert(d.q != null);
    const q = d.q;
    const ix = d.ix;
    if (q.*.lft == null or q.*.rgt == null or q.*.rgt.*.lft == null or q.*.rgt.*.rgt == null) {
        statements.fail(d);
        return;
    }
    const from = vars.handle_arg(d.ref_p, q.*.rgt.*.lft, d.rv, ix);
    const upto = vars.handle_arg(d.ref_p, q.*.rgt.*.rgt, d.rv, ix);
    if (from == null or upto == null) {
        statements.fail(d);
        return;
    }
    var name: [*c]u8 = @constCast("unknown");
    if (q.*.lft.*.typ == context.STRING) {
        name = q.*.lft.*.s;
    } else if (q.*.lft.*.typ == context.NAME) {
        name = q.*.lft.*.s;
        if (externs.is_pset(q.*.lft.*.s) == 0) {
            const n = vars.get_var(d.ref_p, q.*.lft, d.rv, ix);
            if (d.rv.*.rtyp == context.STR) name = n.*.s;
        }
    } else {
        statements.fail(d);
        return;
    }
    if (externs.verbose != 0) {
        _ = externs.printf(
            "%s_pattern to set '%s' from %s:%d upto %s:%d\n",
            if (q.*.typ == context.ADD_PATTERN) "add" else "del",
            name,
            from.*.fnm,
            from.*.lnr,
            upto.*.fnm,
            upto.*.lnr,
        );
    }
    if (q.*.typ == context.ADD_PATTERN) {
        externs.add_pattern(name, null, from, upto, ix);
    } else {
        externs.del_pattern(name, from, upto, ix);
    }
}
/// `hasharray name`: the cumulative hash over an array of strings.
fn hash_array(d: *program.Driver) void {
    assert(d.q != null);
    const q = d.q;
    const named = q.*.lft.*.typ == context.NAME;
    if (named and arith.get_cumulative(d.ref_p, q, d.rv, 1, d.ix) == 0) return;
    _ = externs.fprintf(
        externs.stderr(),
        "error: hash arg %s is not an array of strings\n",
        q.*.lft.*.s,
    );
    statements.fail(d);
}
/// `hash x`: the hash of a string, or the cumulative hash of an array.
fn hash(d: *program.Driver) void {
    assert(d.q != null);
    const q = d.q;
    program.eval_prog(d.ref_p, q.*.lft, d.rv, d.ix);
    if (d.rv.*.rtyp == context.STR) {
        const h1 = arith.hash3(d.rv.*.s);
        d.rv.*.val = @floatFromInt(h1);
        d.rv.*.rtyp = context.VAL;
        return;
    }
    if (q.*.lft.*.typ == context.NAME) {
        const n = vars.get_var(d.ref_p, q.*.lft, d.rv, d.ix);
        if (d.rv.*.rtyp == context.STR) {
            const h1 = arith.hash3(n.*.s);
            d.rv.*.val = @floatFromInt(h1);
            d.rv.*.rtyp = context.VAL;
            return;
        }
        if (arith.get_cumulative(d.ref_p, q, d.rv, 0, d.ix) == 0) return;
    }
    _ = externs.fprintf(
        externs.stderr(),
        "error: hash arg %s does not evaluate to a string'\n",
        q.*.lft.*.s,
    );
    statements.fail(d);
}
/// `is_pattern name` — whether a token set of that name exists.
fn is_pattern(d: *program.Driver) void {
    assert(d.q != null);
    const q = d.q;
    d.rv.*.rtyp = context.VAL;
    d.rv.*.val = 0;
    if (q.*.lft.*.typ == context.STRING) {
        d.rv.*.val = @floatFromInt(externs.setexists(q.*.lft.*.s));
    } else if (q.*.lft.*.typ == context.NAME) {
        d.rv.*.val = @floatFromInt(externs.setexists(q.*.lft.*.s));
        if (d.rv.*.val == 0) { // check if it is a variable
            const n = vars.get_var(d.ref_p, q.*.lft, d.rv, d.ix);
            if (d.rv.*.rtyp == context.STR) {
                d.rv.*.val = @floatFromInt(externs.setexists(n.*.s));
            } else {
                d.rv.*.val = 0;
            }
            d.rv.*.rtyp = context.VAL; // restore
        }
    } else {
        _ = externs.fprintf(externs.stderr(), "error: arg is not a var, name, or string'\n");
        statements.fail(d);
    }
}
/// `assert expr` — report the source text of the line when it is zero.
fn assertion(d: *program.Driver) void {
    assert(d.q != null);
    const q = d.q;
    program.eval_prog(d.ref_p, q.*.lft, d.rv, d.ix);
    if (!guard.check(
        d.rv.*.rtyp == context.VAL,
        "assert",
        "rv->rtyp == VAL",
        q.*.lft,
        d.rv,
        d.ix,
    )) return;
    if (d.rv.*.val != 0) return;
    _ = externs.fprintf(externs.stderr(), "%s:%d: assertion violated at: ", d.p.*.fnm, d.p.*.lnr);
    var z: [*c]Prim = d.p;
    while (z.*.prv) |previous| {
        if (z.*.lnr != previous.lnr) break;
        z = previous;
    }
    while (z != null) {
        _ = externs.fprintf(externs.stderr(), "%s", z.*.txt);
        z = z.*.nxt;
        if (z == null or z.*.lnr != d.p.*.lnr) break;
    }
    _ = externs.fprintf(externs.stderr(), "\n");
    statements.fail(d);
}
/// `src_ln` / `src_nm`: print the numbered source lines of a range.
fn src_line(d: *program.Driver) void {
    assert(d.q != null);
    const q = d.q;
    if (!guard.check(
        q.*.lft != null and q.*.lft.*.lft != null and q.*.lft.*.rgt != null and q.*.rgt != null,
        "src_ln0",
        "q->lft && q->lft->lft && q->lft->rgt && q->rgt",
        q,
        d.rv,
        d.ix,
    )) return;
    program.eval_prog(d.ref_p, q.*.rgt, d.rv, d.ix); // upto
    if (!guard.check(
        d.rv.*.rtyp == context.VAL,
        "src_ln3",
        "rv->rtyp == VAL",
        q.*.rgt,
        d.rv,
        d.ix,
    )) return;
    const upto_nr = guard.to_int(d.rv.*.val);
    program.eval_prog(d.ref_p, q.*.lft.*.rgt, d.rv, d.ix); // from
    if (!guard.check(
        d.rv.*.rtyp == context.VAL,
        "src_ln2",
        "rv->rtyp == VAL",
        q.*.lft.*.rgt,
        d.rv,
        d.ix,
    )) return;
    const from_nr = guard.to_int(d.rv.*.val);
    if (!guard.check(
        from_nr <= upto_nr,
        "src_ln2",
        "from_nr <= upto_nr",
        q.*.lft.*.rgt,
        d.rv,
        d.ix,
    )) return;
    program.eval_prog(d.ref_p, q.*.lft.*.lft, d.rv, d.ix); // fnm
    if (!guard.check(
        d.rv.*.rtyp == context.STR,
        "src_ln1",
        "rv->rtyp == STR",
        q.*.lft.*.lft,
        d.rv,
        d.ix,
    )) return;
    const from_fnm = d.rv.*.s;
    if (q.*.typ == context.SRC_NM) { // numbered
        externs.show_line(externs.stdout(), from_fnm, -1, from_nr, upto_nr, 0);
    } else {
        externs.unnumbered += 1; // could already be 1
        externs.show_line(externs.stdout(), from_fnm, -1, from_nr, upto_nr, 0);
        externs.unnumbered -= 1;
    }
}
