// SPDX-License-Identifier: Apache-2.0

//! The evaluator's own file-scope state, and the engine-heap helpers built on
//! it.
//!
//! `cobra_prog.y` keeps a handful of statics that only the evaluator touches:
//! the compiled-regex free lists, the argument list `print_format` builds, the
//! string-recycling table `plus` fills, and the comma counter the parameter
//! check uses. They are defined here with the C names and `pub export`, and
//! `tools/patch_prog.zig` turns the copy's definitions into `extern`
//! declarations, so the two halves share one instance — exactly as the shared
//! parser statics do.
//!
//! These tables are process-wide on purpose: the C had one `argfrst` and one
//! `ncommas` for every worker, and `print_format`/`bad_param_counts` hold
//! `lock_print` while they use them. That is a compatibility constraint, not a
//! design choice; a per-worker copy would let two workers interleave their
//! argument lists where the original serialised them.
//!
//! The allocation helpers convert the engine heap's `void *`/`size_t *` into
//! the byte pointers the evaluator stores. The engine heap aborts on
//! exhaustion, so the conversion cannot fail; the assertions document the
//! size and the pointer they return.

const std = @import("std");
const assert = std.debug.assert;
const context = @import("zibra_parse").context;
const externs = @import("externs.zig");

pub const Lextok = context.Lexptr;
pub const Node = context.Lextok;
pub const Prim = context.Prim;
pub const Rtype = context.Rtype;

/// One entry of `print_format`'s flattened argument list: `ArgLst`.
pub const ArgLst = extern struct {
    e: [*c]Node,
    nxt: [*c]ArgLst,
};

/// One recycled string buffer: `R_S`.
pub const R_S = extern struct {
    s: [*c]u8,
    nxt: [*c]R_S,
};

/// `MAXSTR`: the largest string `plus` recycles by length.
pub const max_str: usize = 4096;

pub export var re_lst: [*c]context.REX = null;
pub export var re_free: [*c]context.REX = null;

pub export var argfrst: [*c]ArgLst = null;
pub export var arglast: [*c]ArgLst = null;
pub export var argcnt: c_int = 0;

pub export var r_str: [max_str][*c]R_S = std.mem.zeroes([max_str][*c]R_S);
pub export var r_free: [*c]R_S = null;

pub export var ncommas: c_int = 0;

/// The single-digit spellings `val2str` reuses: `nr_tbl` in the grammar. The
/// strings are literals, never written through and never freed.
pub export var nr_tbl: [10][*c]u8 = .{
    @constCast("0"), @constCast("1"), @constCast("2"), @constCast("3"), @constCast("4"),
    @constCast("5"), @constCast("6"), @constCast("7"), @constCast("8"), @constCast("9"),
};

comptime {
    assert(@sizeOf(ArgLst) == 16);
    assert(@sizeOf(R_S) == 16);
    assert(max_str == 4096);
}

/// `hmalloc` as the byte pointer the evaluator stores, or null when the size
/// is zero (the C never asks for zero, and the heap would round it up).
pub fn bytes(size: usize, ix: c_int, caller: c_int) [*c]u8 {
    assert(ix >= 0);
    assert(caller > 0);
    if (size == 0) return @ptrCast(@constCast(""));
    const raw = externs.hmalloc(size, ix, caller);
    assert(raw != null);
    return @ptrCast(raw);
}

/// A `Prim` record from the engine heap, zeroed except for the four string
/// fields the three call sites set themselves.
pub fn new_prim(ix: c_int, caller: c_int) [*c]Prim {
    assert(ix >= 0);
    assert(caller > 0);
    const raw = externs.hmalloc(@sizeOf(Prim), ix, caller);
    assert(raw != null);
    const p: [*c]Prim = @ptrCast(@alignCast(raw));
    p.* = std.mem.zeroes(Prim);
    return p;
}

/// A NUL-terminated copy of `text` in the engine heap.
pub fn dupe(text: [*c]const u8, ix: c_int, caller: c_int) [*c]u8 {
    assert(text != null);
    assert(ix >= 0);
    const n = externs.strlen(text) + 1;
    const copy = bytes(n, ix, caller);
    _ = externs.strcpy(copy, text);
    assert(externs.strlen(copy) + 1 == n);
    return copy;
}
