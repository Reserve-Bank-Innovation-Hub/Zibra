// SPDX-License-Identifier: Apache-2.0

//! `set_multi` from `c_util.c`: the `Ncore` token windows, and the pool call.
//!
//! The C divided the token list into one window per core with
//! `span = count / Ncore`, the last window taking the remainder, and passed
//! each worker a pointer to its window's `seq`. `cobra_prep.c` had already done
//! the same division when it read the files, but preprocessing can shorten the
//! list, so the CWE family recomputed it here and so does the port: the ranges
//! must describe the list `cobra_main` sees, not the one the lexer produced.
//!
//! The windows live in one reserved array and are published through the
//! engine's own `tokrange` global, which is what the worker pool reads. When
//! `-N` asks for more cores than `count` tokens, `span` is zero and every
//! window but the last is `prim .. prim->prv` — that is, its `upto` is null and
//! the first rule that dereferences it dies on SIGSEGV, exactly as the C does
//! (measured against the pinned build, see `docs/apps.md`). The port keeps that
//! shape rather than repairing it: a repaired range would change which tokens
//! each core visits, and therefore the output.
//!
//! Scheduling: `run_threads` hands the same callback, once per window and in
//! `seq` order, to the hand-written pool in `src/workers/`, whose single-core
//! path is the C's direct call and whose multi-core path creates one task per
//! window. `c_util.c` created one pthread per window instead; the workers see
//! the same window, the same index and the same callback, and the pool joins
//! before returning, so nothing in the output can see the difference.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const pool = @import("pool.zig");
const token = @import("zibra_checkers").token;

/// The C's `TokRange **tokrange`, one slot per core.
var windows: [pool.cores_max]abi.TokRange = @splat(.{
    .seq = 0,
    .param = 0,
    .from = null,
    .upto = null,
});
var pointers: [pool.cores_max][*c]abi.TokRange = @splat(null);

/// `set_multi`: publish `Ncore` windows over `prim .. plst` to the engine.
pub fn set_multi() void {
    assert(abi.Ncore >= 1);
    assert(abi.Ncore <= pool.cores_max);
    assert(abi.prim != null);
    assert(abi.plst != null);
    const span = @divTrunc(abi.count, abi.Ncore);
    var cursor = abi.prim;
    var index: c_int = 0;
    while (index < abi.Ncore) : (index += 1) {
        const slot = &windows[@intCast(index)];
        slot.* = .{ .seq = index, .param = 0, .from = cursor, .upto = null };
        var steps: c_int = 0;
        while (cursor != null and steps < span) : (steps += 1) cursor = cursor.?.nxt;
        if (cursor) |here| {
            slot.upto = here.prv;
        } else {
            slot.upto = abi.plst;
            // Only the last window can walk off the end of the list.
            assert(index == abi.Ncore - 1);
        }
        pointers[@intCast(index)] = slot;
    }
    windows[@intCast(abi.Ncore - 1)].upto = abi.plst;
    abi.tokrange = @ptrCast(&pointers);
}

/// One rule's run: `run_threads(f)` over the windows this file published.
pub fn run_ranges(f: *const fn (?*anyopaque) callconv(.c) ?*anyopaque) void {
    assert(@intFromPtr(f) != 0);
    assert(abi.Ncore >= 1);
    assert(abi.tokrange != null);
    abi.run_threads(f);
}

/// The end of a worker's window, or the C's crash when it has none.
///
/// A window is `from .. upto` and every rule compares `mycur->seq` against
/// `upto->seq`; with `-N` larger than the token count the C built windows
/// whose `upto` is null, and the first such comparison died there.
pub fn limit_of(upto: ?*abi.Prim) *abi.Prim {
    assert(@sizeOf(?*abi.Prim) == 8);
    assert(upto == null or @intFromPtr(upto.?) != 0);
    return upto orelse token.die_like_c();
}

/// A worker's window by index, as `tokrange[cid]` was read in the C.
pub fn window(cid: c_int) abi.TokRange {
    assert(cid >= 0);
    assert(cid < abi.Ncore);
    assert(abi.tokrange != null);
    const at = abi.tokrange[@intCast(cid)];
    assert(at != null);
    return at.*;
}
