// SPDX-License-Identifier: Apache-2.0

//! The value actions of `eval_prog` and the `fail` label the other statement
//! groups share: `marks`, `toint`, `tofloat`, `size`, `sum`, `retrieve`,
//! `setRanges`, `substr`, `list2set`, `split`, `gsub`, the string comparisons,
//! `strlen`, the `,`list derivation and the "cannot happen" arm.
//!
//! The other groups live beside this file: `control.zig` (`if`, calls,
//! `return`), `io.zig` (files and processes), `sets.zig` (patterns, hashes,
//! `assert`, `src_ln`), `misc.zig` (ranges, tokens, separators) and
//! `lists.zig` (token lists).
//!
//! Each function here answers whether it handled the current node. That is the
//! same switch the C wrote in one place, split by subject so no function is a
//! screen long; the `else` arm belongs to `misc`'s caller, which reports the
//! C's "cannot happen" line.
//!
//! The C's `error_case:` label is `fail` here: it reports the source line,
//! unwinds the call stack, stops the worker and types the value `STP`. Two
//! actions deliberately do not go through it (`unlink`/`exec` report without
//! unwinding, as the C did) and `list2set` keeps the C's `STOP` type.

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

/// How the C's tail treats the node after its action.
pub const Chain = enum { chain, stop };

/// The C's `error_case:` label, shared by the statement groups.
pub fn fail(d: *program.Driver) void {
    assert(d.q != null);
    externs.show_error(externs.stderr(), d.q.*.lnr);
    calls.unwind_stack(d.ix);
    guard.stop(d.ix);
    d.rv.*.rtyp = context.STP;
}

/// `marks`, `toint`, `tofloat`, `size`, `sum`, `retrieve`, `setRanges`,
/// `substr`, `list2set`, `split`, `gsub`, the string comparisons and `strlen`.
pub fn value_ops(d: *program.Driver) bool {
    assert(d.q != null);
    const q = d.q;
    const ix = d.ix;
    switch (q.*.typ) {
        context.MARKS, context.INT, context.FLOAT => convert_ops(d), // NOLINT
        context.SIZE => {
            if (!guard.check(
                q.*.rgt != null and q.*.rgt.*.typ == context.NAME,
                "size",
                "q->rgt && q->rgt->typ == NAME",
                q.*.rgt,
                d.rv,
                ix,
            )) return true;
            d.rv.*.val = @floatFromInt(externs.array_sz(q.*.rgt.*.s, ix));
        },
        context.SUM => d.rv.*.val = @floatFromInt(arith.do_sum(d.ref_p, q.*.rgt, d.rv, ix)),
        context.RETRIEVE => retrieve(d),
        context.SET_RANGES => set_ranges(d),
        context.SUBSTR => string_op(d),
        context.LIST2SET => arith.convert_list2set(d.ref_p, q, d.rv, ix),
        context.SPLIT,
        context.GSUB,
        context.STRSTR,
        context.STRRSTR,
        context.STRCMP,
        => string_op(d),
        context.STRLEN => {
            program.eval_prog(d.ref_p, q.*.lft, d.rv, ix);
            if (!guard.check(
                d.rv.*.rtyp == context.STR,
                "strlen",
                "rv->rtyp == STR",
                q.*.lft,
                d.rv,
                ix,
            )) return true;
            d.rv.*.rtyp = context.VAL;
            d.rv.*.val = @floatFromInt(externs.strlen(d.rv.*.s));
        },
        else => return false,
    }
    return true;
}

/// `marks`, `toint` and `tofloat`.
fn convert_ops(d: *program.Driver) void {
    assert(d.q != null);
    const q = d.q;
    const ix = d.ix;
    switch (q.*.typ) {
        context.MARKS => {
            program.eval_prog(d.ref_p, q.*.lft, d.rv, ix);
            if (!guard.check(
                d.rv.*.rtyp == context.VAL,
                "marks",
                "rv->rtyp == VAL",
                q.*.lft,
                d.rv,
                ix,
            )) return;
            d.rv.*.val = @floatFromInt(value.nr_marks_int(guard.to_int(d.rv.*.val), ix));
        },
        context.INT => {
            program.eval_prog(d.ref_p, q.*.lft, d.rv, ix);
            if (!guard.check(
                d.rv.*.rtyp == context.STR,
                "int",
                "rv->rtyp == STR",
                q.*.lft,
                d.rv,
                ix,
            )) return;
            const rounded = externs.round(externs.atof(d.rv.*.s));
            _ = externs.sprintf(d.rv.*.s, "%d", guard.to_int(@floatCast(rounded)));
        },
        context.FLOAT => {
            program.eval_prog(d.ref_p, q.*.lft, d.rv, ix);
            if (!guard.check(
                d.rv.*.rtyp == context.STR,
                "tofloat",
                "rv->rtyp == STR",
                q.*.lft,
                d.rv,
                ix,
            )) return;
            _ = externs.sprintf(d.rv.*.s, "%f", externs.atof(d.rv.*.s));
        },
        else => assert(false),
    }
}

/// The five string operators `value_ops` shares with `print`.
fn string_op(d: *program.Driver) void {
    assert(d.q != null);
    const q = d.q;
    switch (q.*.typ) {
        context.SUBSTR => strings.substr(d.ref_p, q, d.rv, d.ix),
        context.SPLIT => strings.split(d.ref_p, q, d.rv, d.ix),
        context.GSUB => strings.gsub(d.ref_p, q, d.rv, d.ix),
        context.STRSTR => strings.do_strstr(d.ref_p, q, d.rv, d.ix),
        context.STRRSTR => strings.do_strrstr(d.ref_p, q, d.rv, d.ix),
        context.STRCMP => strings.do_strcmp(d.ref_p, q, d.rv, d.ix),
        else => assert(false),
    }
}

/// `retrieve`: set an array element's string by index.
fn retrieve(d: *program.Driver) void {
    assert(d.q != null);
    const q = d.q;
    if (!guard.check(
        q.*.rgt != null and q.*.rgt.*.typ == context.NAME,
        "retrieve",
        "q->rgt && q->rgt->typ == NAME",
        q.*.rgt,
        d.rv,
        d.ix,
    )) return;
    program.eval_prog(d.ref_p, q.*.lft, d.rv, d.ix);
    if (!guard.check(
        d.rv.*.rtyp == context.VAL,
        "index2",
        "rv->rtyp == VAL",
        q.*.lft,
        d.rv,
        d.ix,
    )) return;
    d.rv.*.rtyp = context.STR;
    d.rv.*.s = externs.array_ix(q.*.rgt.*.s, guard.to_int(d.rv.*.val), d.ix);
}

/// `setRanges`: mark the range between two token references.
fn set_ranges(d: *program.Driver) void {
    assert(d.q != null);
    const q = d.q;
    program.eval_prog(d.ref_p, q.*.lft, d.rv, d.ix); // from
    if (!guard.check(
        d.rv.*.rtyp == context.PTR,
        "set_range1",
        "rv->rtyp == PTR",
        q.*.lft,
        d.rv,
        d.ix,
    )) return;
    const a = d.rv.*.ptr;
    program.eval_prog(d.ref_p, q.*.rgt, d.rv, d.ix); // upto
    if (!guard.check(
        d.rv.*.rtyp == context.PTR,
        "set_range2",
        "rv->rtyp == PTR",
        q.*.rgt,
        d.rv,
        d.ix,
    )) return;
    const b = d.rv.*.ptr;
    externs.set_ranges(a, b, 10);
    d.rv.*.rtyp = context.VAL;
    d.rv.*.val = 0;
}

/// The C's tail decision for a node type: `chain` for the statements whose
/// successor is `q->a`, `stop` for everything else.
pub fn is_chained(typ: c_int) Chain {
    assert(typ >= 0);
    assert(typ <= 512);
    return switch (typ) {
        ';',
        '=',
        context.ADD_PATTERN,
        context.DEL_PATTERN,
        context.ASSERT,
        context.INCR,
        context.DECR,
        context.OPEN,
        context.CLOSE,
        context.GETS,
        context.PUTS,
        context.UNLINK,
        context.EXEC,
        context.PRINT,
        context.BREAK,
        context.CONTINUE,
        context.GLOBAL,
        context.LIST2SET,
        context.GOTO,
        context.SKIP,
        context.ELSE,
        context.UNSET,
        context.FUNCTION,
        context.RETURN,
        context.A_UNIFY,
        context.LOCK,
        context.UNLOCK,
        context.FCTS,
        context.SAVE,
        context.RESET,
        context.SRC_LN,
        context.SRC_NM,
        context.TOP,
        context.BOT,
        context.ADD_TOP,
        context.ADD_BOT,
        context.POP_TOP,
        context.POP_BOT,
        context.OBTAIN_EL,
        context.RELEASE_EL,
        context.UNLIST,
        context.LLENGTH,
        context.RESTORE,
        => .chain,
        else => .stop,
    };
}

/// The C's `default:` arm: a node the machine cannot evaluate.
pub fn unexpected(d: *program.Driver) void {
    assert(d.q != null);
    _ = externs.printf(
        "line %d: cannot happen: %d (%s) ",
        d.q.*.lnr,
        d.q.*.typ,
        d.q.*.s,
    );
    debug.tok2txt(d.q, externs.stdout());
    d.rv.*.rtyp = context.STP;
}
