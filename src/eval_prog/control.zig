// SPDX-License-Identifier: Apache-2.0

//! `if`/`if2`, function calls and `return`: the control nodes of
//! `eval_prog`.
//!
//! A taken branch re-enters the machine at the branch body (`restart`), a call
//! pushes a frame and continues at the callee body, and `return` pops the frame
//! and continues at the caller's continuation, which `mk_fsm` stored in `q->a`.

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

/// `if`, function `call`, `return`, `break` and the statement separators.
pub fn control(d: *program.Driver) bool {
    assert(d.q != null);
    const q = d.q;
    switch (q.*.typ) {
        context.IF, context.IF2 => do_if(d),
        context.BREAK => {
            // A `break` that the linker gave a successor falls through; one
            // without is the "up" that ends the loop body.
            if (q.*.a == null) {
                d.rv.*.rtyp = context.PRCD;
                if (context.sep[@intCast(d.ix)].P_debug == 2) {
                    value.doindent();
                    _ = externs.printf("Up (break/return)\n");
                }
            }
        },
        ';', context.CONTINUE, context.ELSE, context.SKIP, context.GOTO => {},
        context.CALL => do_call(d),
        context.RETURN => {
            if (q.*.lft != null) {
                program.eval_prog(d.ref_p, q.*.lft, d.rv, d.ix);
            } else {
                d.rv.*.rtyp = context.VAL;
                d.rv.*.val = 0;
            }
            // q->a was set by mk_fsm to the caller's continuation.
            q.*.a = calls.cpop(null, d.ix);
        },
        context.UNSET => externs.rm_aname_el(d.ref_p, q, d.ix),
        context.LOCK => externs.do_lock(d.ix, 6),
        context.UNLOCK => externs.do_unlock(d.ix, 6),
        else => return false,
    }
    return true;
}
/// `if`/`if2`: evaluate the condition and continue at the taken branch.
fn do_if(d: *program.Driver) void {
    assert(d.q != null);
    const q = d.q;
    const ix = d.ix;
    program.eval_prog(d.ref_p, q.*.lft, d.rv, ix);
    if (d.rv.*.rtyp == context.STP) return;
    if (!guard.check(
        d.rv.*.rtyp == context.VAL,
        "if",
        "rv->rtyp == VAL",
        q.*.lft,
        d.rv,
        ix,
    )) return;
    if (d.rv.*.val != 0) { // then part
        if (context.sep[@intCast(ix)].P_debug == 2) {
            value.doindent();
            _ = externs.printf("Then\n");
        }
        if (q.*.rgt != null and q.*.rgt.*.typ == context.GOTO and q.*.a != null and
            q.*.a.*.typ == context.NAME)
        {
            q.*.a = @import("zibra_parse").tree.find_label(q.*.a.*.s);
        }
        d.q = q.*.a;
        d.restart = true;
    } else if (q.*.b != null) { // else part
        if (context.sep[@intCast(ix)].P_debug == 2) {
            value.doindent();
            _ = externs.printf("Else\n");
        }
        if (q.*.rgt != null and q.*.rgt.*.typ == context.GOTO and q.*.b.*.typ == context.NAME) {
            q.*.b = @import("zibra_parse").tree.find_label(q.*.b.*.s);
        }
        d.q = q.*.b;
        d.restart = true;
    } else { // no else
        d.rv.*.rtyp = context.PRCD;
        if (context.sep[@intCast(ix)].P_debug == 2) {
            value.doindent();
            _ = externs.printf("Up\n");
        }
    }
}
/// `call`: enter the callee body, or stop when the function is unknown.
fn do_call(d: *program.Driver) void {
    assert(d.q != null);
    const q = d.q;
    const ix = d.ix;
    const function = q.*.f;
    if (function == null) {
        @import("zibra_parse").fsm.find_fct(q, ix); // sets q->f and q->a
    }
    const f: ?*context.Function = @ptrCast(@alignCast(q.*.f));
    if (f == null or q.*.a == null) {
        d.rv.*.rtyp = context.STP;
        d.q = null;
        return;
    }
    calls.cpush(d.ref_p, f.?.nm.*.s, f.?.formal, q.*.rgt, q.*.c, ix);
    if (guard.stopped(ix)) {
        d.rv.*.rtyp = context.STP;
        d.q = null;
    } else {
        d.q = q.*.a;
        d.restart = true;
    }
}
