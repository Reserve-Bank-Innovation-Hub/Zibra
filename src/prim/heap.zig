// SPDX-License-Identifier: Apache-2.0

//! The two allocation idioms `cobra_prim.c` repeats, in one place.
//!
//! Every block this unit takes from a worker's heap is one of two shapes: a
//! typed record (`Prim`, `Files`, `JumpTbl`) or a copy of a C string
//! (`hmalloc(strlen(s)+1, …)` followed by `strcpy`). The C spells both out at
//! each site with its own caller id, and those ids are what the heap's `-vv`
//! accounting attributes memory to, so they stay at the call sites: `127`/`144`
//! for token text, `128` for a token record, `129` for a token's class, `130`
//! for a file record and its strings, `70`/`71` for the `{}` repair's opener
//! nodes.
//!
//! `hmalloc` never returns null — the hand-written heap reports the shortfall
//! and exits — so the `orelse unreachable` below is a statement of that
//! contract, not a fallback. Allocation is from the fixed arena the heap
//! reserves at start-up: there is no growth path here, and an exhausted arena
//! is the heap's reported abort.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");

/// A typed, zero-holding block of `bytes` from worker `cid`'s heap.
pub fn block(comptime T: type, bytes: usize, cid: c_int, caller: c_int) *T {
    assert(bytes >= @sizeOf(T));
    assert(cid >= 0);
    assert(cid < abi.Ncore);
    const memory = abi.hmalloc(bytes, cid, caller) orelse unreachable;
    const typed: *T = @ptrCast(@alignCast(memory));
    assert(@intFromPtr(typed) == @intFromPtr(memory));
    return typed;
}

/// The C's `hmalloc(strlen(s)+1, cid, caller)` + `strcpy`: a string copy.
pub fn dupe(source: [*c]const u8, cid: c_int, caller: c_int) [*c]u8 {
    assert(source != null);
    assert(cid >= 0);
    const bytes = abi.strlen(source) + 1;
    assert(bytes >= 1);
    const copy: [*]u8 = @ptrCast(block(u8, bytes, cid, caller));
    _ = abi.strcpy(copy, source);
    assert(abi.strlen(copy) + 1 == bytes);
    return copy;
}
