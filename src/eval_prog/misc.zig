// SPDX-License-Identifier: Apache-2.0

//! The remaining `eval_prog` nodes: `fcts`, `reset`, `save`, `restore`,
//! `match`, `toStr`, `atoi`, `[`, the separators, `a_unify`, `newtok`,
//! `disambiguate` and `global`.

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
const debug = @import("debug.zig");
const Rtype = context.Rtype;
const Lextok = context.Lexptr;
const Prim = context.Prim;

/// `a_unify`, `newtok`, `disambiguate`, the `fcts`/`reset`/`save`/`restore`
/// actions, `match`, `toStr`, `atoi`, `[` and the separators.
pub fn misc(d: *program.Driver) bool {
    assert(d.q != null);
    const q = d.q;
    switch (q.*.typ) {
        context.FCTS => {
            calls.fcts_int(d.ix);
            d.rv.*.rtyp = context.VAL;
            d.rv.*.val = 0;
        },
        context.RESET => {
            value.reset_int(d.ix);
            d.rv.*.rtyp = context.VAL;
            d.rv.*.val = 0;
        },
        context.SAVE, context.RESTORE => save_or_restore(d),
        context.RE_MATCH => {
            d.rv.*.rtyp = context.VAL;
            d.rv.*.val = @floatFromInt(strings.re_matches(d.ref_p, q, d.ix));
        },
        context.ITOSTR => derive.convert2string(d.ref_p, q.*.lft, d.rv, d.ix),
        context.ATOI => {
            program.eval_prog(d.ref_p, q.*.lft, d.rv, d.ix);
            if (d.rv.*.rtyp != context.VAL) {
                if (!guard.check(
                    d.rv.*.rtyp == context.STR,
                    "atoi",
                    "rv->rtyp == STR",
                    q.*.lft,
                    d.rv,
                    d.ix,
                )) return true;
                d.rv.*.rtyp = context.VAL;
                d.rv.*.val = @floatCast(externs.atof(d.rv.*.s));
            }
        },
        '[' => index(d),
        context.NEXT_T,
        context.STOP,
        context.WHILE,
        context.FUNCTION,
        context.A_UNIFY,
        context.NEWTOK,
        context.DISAMBIGUATE,
        context.GLOBAL,
        => token_actions(d),
        else => return false,
    }
    return true;
}
/// The separator, call-frame and token actions of `misc`.
fn token_actions(d: *program.Driver) void {
    assert(d.q != null);
    const q = d.q;
    switch (q.*.typ) {
        context.NEXT_T => {
            calls.unwind_stack(d.ix);
            guard.stop(d.ix);
            d.rv.*.rtyp = context.PRCD;
        },
        context.STOP => {
            calls.unwind_stack(d.ix);
            guard.stop(d.ix);
            d.rv.*.rtyp = context.STP;
        },
        context.WHILE => assert(false), // replaced by IF2 during preparation
        context.FUNCTION => {},
        context.A_UNIFY => a_unify(d),
        context.NEWTOK => {
            const fresh = state.new_prim(d.ix, 141); // newtok
            fresh.*.seq = 0;
            fresh.*.txt = @constCast("");
            fresh.*.typ = fresh.*.txt;
            fresh.*.fnm = fresh.*.txt;
            fresh.*.len = 0;
            d.rv.*.ptr = fresh;
            d.rv.*.rtyp = context.PTR;
        },
        context.DISAMBIGUATE => {
            const n = vars.get_var(d.ref_p, q.*.rgt, d.rv, d.ix);
            if (!guard.check(
                d.rv.*.rtyp == context.STR,
                "disambiguate",
                "rv->rtyp == STR",
                q.*.rgt,
                d.rv,
                d.ix,
            )) return;
            d.rv.*.s = strings.disambiguate(n.*.s, d.ix);
        },
        context.GLOBAL => {},
        else => assert(false),
    }
}
/// `save(n, "mode")` and `restore(n, "mode")`.
fn save_or_restore(d: *program.Driver) void {
    assert(d.q != null);
    const q = d.q;
    var tv: c_int = 0;
    program.eval_prog(d.ref_p, q.*.lft, d.rv, d.ix);
    if (!guard.check(
        d.rv.*.rtyp == context.VAL,
        "save",
        "rv->rtyp == VAL",
        q.*.lft,
        d.rv,
        d.ix,
    )) return;
    tv = guard.to_int(d.rv.*.val);
    program.eval_prog(d.ref_p, q.*.rgt, d.rv, d.ix);
    if (!guard.check(
        d.rv.*.rtyp == context.STR,
        "save",
        "rv->rtyp == STR",
        q.*.rgt,
        d.rv,
        d.ix,
    )) return;
    d.rv.*.rtyp = context.VAL;
    d.rv.*.val = @floatFromInt(if (q.*.typ == context.SAVE)
        calls.save_int(tv, d.rv.*.s, d.rv, d.ix)
    else
        calls.restore_int(tv, d.rv.*.s, d.rv, d.ix));
}
/// `name[index]`: the element's string.
fn index(d: *program.Driver) void {
    assert(d.q != null);
    const q = d.q;
    if (q.*.rgt != null and q.*.rgt.*.typ == ',') {
        d.rv.*.rtyp = context.STR;
        d.rv.*.s = derive.derive_string(d.ref_p, q.*.rgt, d.ix, null); // '['
    } else {
        if (!guard.check(
            q.*.lft != null and q.*.lft.*.typ == context.NAME,
            "q->lft?q->lft->s:\"?\"",
            "q->lft && (q->lft->typ == NAME)",
            q.*.lft,
            d.rv,
            d.ix,
        )) return;
        if (!guard.check(q.*.rgt != null, "[", "q->rgt", q, d.rv, d.ix)) return;
        derive.convert2string(d.ref_p, q.*.rgt, d.rv, d.ix); // index
    }
    externs.eval_aname(d.ref_p, q, d.rv, d.ix); // '[' array name, index value
}
/// `a_unify expr, name`: unify a value with an array element.
fn a_unify(d: *program.Driver) void {
    assert(d.q != null);
    const q = d.q;
    var zz: context.Lextok = std.mem.zeroes(context.Lextok);
    var yy: context.Lextok = std.mem.zeroes(context.Lextok);
    if (q.*.lft != null) {
        program.eval_prog(d.ref_p, q.*.lft, d.rv, d.ix);
        if (!guard.check(
            d.rv.*.rtyp == context.VAL,
            "a_unify",
            "rv->rtyp == VAL",
            q.*.lft,
            d.rv,
            d.ix,
        )) return;
    } else {
        d.rv.*.rtyp = context.VAL;
        d.rv.*.val = 0;
    }
    zz.lft = &yy;
    zz.rgt = q.*.rgt;
    yy.val = guard.to_int(d.rv.*.val);
    yy.typ = context.NR;
    externs.array_unify(@ptrCast(&zz), d.ix);
}
