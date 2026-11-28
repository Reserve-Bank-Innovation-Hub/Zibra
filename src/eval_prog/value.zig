// SPDX-License-Identifier: Apache-2.0

//! Value conversion and the small value-level actions of the evaluator:
//! `what_type`, `str2val`, `val2str`, `set_string_type`, `reset_int`,
//! `nr_marks_int` and `doindent`.
//!
//! A `Rtype` is a tagged C union: `rtyp` says which of `val`, `s` and `ptr` is
//! live. These functions are the only place that changes the tag from outside
//! an operator, and every one of them keeps a C quirk that is visible:
//!
//! * `str2val` converts a string only when its first character is a digit, so
//!   `"-1"` stays a string and `"1x"` becomes `1` (`atof` stops at `x`).
//! * `val2str` prints the digits `0`–`9` from `nr_tbl` — a table of shared
//!   literals, not fresh allocations — and allocates a buffer sized in 64/4/8
//!   byte classes for everything else, formatted with `%d` for integral values
//!   and `%f` for fractions.
//! * `reset_int` and `nr_marks_int` pass the address of their own parameter to
//!   the array unit, which reads that integer back. The address of the local
//!   is part of the interface, so the parameters are copied into a local first.
//!
//! `doindent` prints `nest` two-space indents for the `-debug 2` trace; the
//! indentation comes from the per-worker `Nest` counter the C stores in
//! `sep[ix]`, copied into the global `nest` by `eval_prog`.

const std = @import("std");
const assert = std.debug.assert;
const context = @import("zibra_parse").context;
const externs = @import("externs.zig");
const guard = @import("guard.zig");
const state = @import("state.zig");

const Rtype = context.Rtype;
const Lextok = context.Lexptr;
const FILE = context.File;

/// C `what_type`: the C name of a value tag, as printed in diagnostics.
pub export fn what_type(fd: ?*FILE, t: c_uint) void {
    assert(fd != null);
    assert(@intFromPtr(fd) != 0);
    switch (t) {
        context.VAL => _ = externs.fprintf(fd, "number"),
        context.STR => _ = externs.fprintf(fd, "string"),
        context.PTR => _ = externs.fprintf(fd, "pointer"),
        context.STP => _ = externs.fprintf(fd, "stop"),
        context.PRCD => _ = externs.fprintf(fd, "proceed"),
        else => _ = externs.fprintf(fd, "-unknown-"),
    }
}

/// C `str2val`: a numeric-looking string becomes a value; an unset value
/// becomes `VAL 0`. Anything else is left alone.
pub export fn str2val(rv: [*c]Rtype) void {
    assert(rv != null);
    assert(rv.*.rtyp <= context.PRCD);
    if (rv.*.rtyp == context.STR and externs.isdigit(rv.*.s[0]) != 0) {
        rv.*.rtyp = context.VAL;
        rv.*.val = @floatCast(externs.atof(rv.*.s));
    } else if (rv.*.rtyp == context.UNDEF) {
        rv.*.rtyp = context.VAL;
        rv.*.val = 0;
    }
}

/// C `val2str`: render a value as a string, reusing the `nr_tbl` digits.
pub export fn val2str(rv: [*c]Rtype, ix: c_int) void {
    assert(rv != null);
    assert(ix >= 0);
    var aw: c_int = 64;
    if (rv.*.rtyp == context.VAL) {
        if (rv.*.val >= 0 and rv.*.val <= 9 and
            @as(f32, @floatFromInt(guard.to_int(rv.*.val))) == rv.*.val)
        {
            rv.*.s = state.nr_tbl[@intCast(guard.to_int(rv.*.val))];
            rv.*.rtyp = context.STR;
            return;
        }
        if (rv.*.val >= 0) {
            if (rv.*.val < 1000) {
                aw = 4;
            } else if (rv.*.val < 10000000) {
                aw = 8;
            }
        }
        if (@as(f32, @floatFromInt(guard.to_int(rv.*.val))) == rv.*.val) {
            rv.*.s = state.bytes(@intCast(aw), ix, 135); // val2str
            _ = externs.snprintf(rv.*.s, @intCast(aw), "%d", guard.to_int(rv.*.val));
        } else {
            aw += 8;
            rv.*.s = state.bytes(@intCast(aw), ix, 135); // val2str
            _ = externs.snprintf(rv.*.s, @intCast(aw), "%f", @as(f64, rv.*.val));
        }
    } else if (rv.*.rtyp == context.UNDEF) {
        rv.*.s = @constCast("");
    }
    rv.*.rtyp = context.STR;
}

/// C `set_string_type`: make a token a string token naming `s`.
pub export fn set_string_type(t: Lextok, s: [*c]u8) void {
    assert(@intFromPtr(s) != 0 or s == null);
    assert(t == null or @intFromPtr(t) != 0);
    if (t) |node| {
        node.*.typ = context.STRING;
        node.*.s = s;
    }
}

/// C `reset_int`: clear the per-array counters of one worker.
pub export fn reset_int(ix_in: c_int) void {
    assert(ix_in >= 0);
    assert(externs.Ncore > 0);
    var ix = ix_in;
    _ = externs.clear_range(@ptrCast(&ix));
}

/// C `nr_marks_int`: count the marks in the worker's current range.
pub export fn nr_marks_int(a: c_int, ix_in: c_int) c_int {
    assert(ix_in >= 0);
    assert(externs.Ncore > 0);
    var ix = ix_in;
    externs.global_n = a;
    _ = externs.nr_marks_range(@ptrCast(&ix));
    return externs.tokrange[@intCast(ix)].param;
}
/// C `doindent`: one two-space indent per open evaluation level.
pub export fn doindent() void {
    assert(context.nest >= 0);
    assert(context.nest <= context.max_depth);
    var i: c_int = 0;
    while (i < context.nest) : (i += 1) _ = externs.printf("  ");
}
