// SPDX-License-Identifier: Apache-2.0

//! The token-list actions of `eval_prog`: `top`, `bot`, `obtain_el`,
//! `release_el`, `pop_top`, `pop_bot`, `add_top`, `add_bot`, `unlist` and
//! `llength`. They forward to `cobra_list.c`, which is hand-written.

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

/// The token-list actions: `top`, `bot`, `obtain`, `release`, `pop`,
/// `unlist` and `llength`.
pub fn lists(d: *program.Driver) bool {
    assert(d.q != null);
    const q = d.q;
    switch (q.*.typ) {
        context.TOP => set_list_head(d, true),
        context.BOT => set_list_head(d, false),
        context.OBTAIN_EL => {
            d.rv.*.rtyp = context.PTR;
            d.rv.*.ptr = externs.obtain_el(d.ix);
        },
        context.RELEASE_EL => {
            program.eval_prog(d.ref_p, q.*.lft, d.rv, d.ix);
            externs.release_el(d.rv.*.ptr, d.ix);
            d.rv.*.rtyp = context.VAL;
            d.rv.*.val = 0;
        },
        context.POP_TOP => {
            externs.pop_top(q.*.lft.*.s, d.ix);
            d.rv.*.rtyp = context.VAL;
            d.rv.*.val = 0;
        },
        context.POP_BOT => {
            externs.pop_bot(q.*.lft.*.s, d.ix);
            d.rv.*.rtyp = context.VAL;
            d.rv.*.val = 0;
        },
        context.UNLIST => {
            externs.unlist(q.*.lft.*.s, d.ix);
            d.rv.*.rtyp = context.VAL;
            d.rv.*.val = 0;
        },
        context.LLENGTH => {
            d.rv.*.rtyp = context.VAL;
            d.rv.*.val = @floatFromInt(externs.llength(q.*.lft.*.s, d.ix));
        },
        context.ADD_TOP, context.ADD_BOT => {
            program.eval_prog(d.ref_p, q.*.rgt, d.rv, d.ix);
            if (q.*.typ == context.ADD_TOP) {
                externs.add_top(q.*.lft.*.s, d.rv.*.ptr, d.ix);
            } else {
                externs.add_bot(q.*.lft.*.s, d.rv.*.ptr, d.ix);
            }
            d.rv.*.rtyp = context.VAL;
            d.rv.*.val = 0;
        },
        else => return false,
    }
    return true;
}
/// `top name` / `bot name`.
fn set_list_head(d: *program.Driver, head: bool) void {
    assert(d.q != null);
    d.rv.*.rtyp = context.PTR;
    d.rv.*.ptr = if (head) externs.top(d.q.*.lft.*.s, d.ix) else externs.bot(d.q.*.lft.*.s, d.ix);
}
