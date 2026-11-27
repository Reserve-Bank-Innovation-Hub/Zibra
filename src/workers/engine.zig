// SPDX-License-Identifier: Apache-2.0

//! Pool integration for the translated engine's token scan.
//!
//! The generated `run_threads` creates one pthread per core and passes each
//! callback a pointer to its `TokRange.seq`.  This module replaces that handoff
//! with the bounded pool in `pool.zig`: one task per core, submitted in chunks,
//! merged in submission order, and completed by the pool's wait group.  The
//! pool parks on a futex when idle and when its queue is full; there is no
//! spin loop here.
//!
//! The pool is process-global because the engine calls `run_threads` many
//! times and its worker count changes only through `-N`.  Storage is a fixed
//! buffer, so a run never allocates.  The pool grows only when `-N` asks for
//! more workers than the current pool; it never shrinks.  `run_single` keeps
//! the original one-core path, which calls the callback directly and avoids
//! waking a pool for a single range.

const std = @import("std");
const assert = std.debug.assert;
const pool = @import("pool.zig");
const range = @import("range.zig");
const chunk = @import("chunk.zig");

/// The largest worker count the engine accepts.  `constants.core_count_max`
/// is 1024; the pool's `threads_max` agrees.  A larger `-N` falls back to the
/// serial path below rather than growing the fixed buffer.
pub const max_tasks: usize = 1024;

/// Fixed storage for the pool's queue and thread handles.  The pool's largest
/// queue is 8192 tasks; this engine caps tasks at 1024 and leaves headroom.
const pool_buffer_bytes: usize = 256 * 1024;

var pool_buffer: [pool_buffer_bytes]u8 align(16) = undefined;
var pool_allocator: std.heap.FixedBufferAllocator = undefined;
var worker_pool: pool.Pool = undefined;
var pool_ready: bool = false;
var running: bool = false;

/// Results the pool writes for each task.  The engine reads `TokRange.param`
/// after the wait, so these slots only satisfy the pool's in-place contract.
var results: [max_tasks]u64 = undefined;

/// What every worker needs: the callback and the borrowed range view.  The
/// context lives on the caller's stack and is valid until `wait` returns.
const Context = struct {
    f: *const fn (?*anyopaque) callconv(.c) ?*anyopaque,
    ranges: range.Ranges,
};

/// Calls the engine's range callback for one core.  The pool's `first` is the
/// core index; `last` is `first + 1`.  The callback writes `TokRange.param`
/// itself, so the pool's `out` slot is a dummy.
fn run_task(context: *anyopaque, first: usize, last: usize) u64 {
    assert(@intFromPtr(context) != 0);
    assert(first < last);
    const ctx: *Context = @ptrCast(@alignCast(context));
    assert(ctx.ranges.len > 0);
    const item = ctx.ranges.at(first);
    _ = ctx.f(@ptrCast(&item.seq));
    return 0;
}

/// Grows the process-global pool to at least `threads` workers.  Returns false
/// when the pool cannot start; the caller then runs the ranges serially.
fn ensure_pool(threads: u16) bool {
    assert(threads > 0);
    assert(threads <= max_tasks);
    if (pool_ready) {
        if (worker_pool.thread_count() >= threads) return true;
        worker_pool.deinit();
        pool_ready = false;
    }
    pool_allocator = std.heap.FixedBufferAllocator.init(&pool_buffer);
    worker_pool.init(pool_allocator.allocator(), threads, threads) catch return false;
    pool_ready = true;
    return true;
}

/// The original one-core path: call the callback directly with a local index.
fn run_single(
    f: *const fn (?*anyopaque) callconv(.c) ?*anyopaque,
    ranges: *const range.Ranges,
    count: *c_int,
) void {
    assert(@intFromPtr(f) != 0);
    assert(ranges.len == 1);
    assert(@intFromPtr(count) != 0);
    var index: c_int = 0;
    start_timer(0);
    _ = f(@ptrCast(&index));
    stop_timer(0, 0, "A");
    count.* = ranges.at(0).param;
}

/// Serial fallback for a worker count the fixed pool cannot hold or start.
fn run_serial(
    f: *const fn (?*anyopaque) callconv(.c) ?*anyopaque,
    ranges: *const range.Ranges,
    count: *c_int,
) void {
    assert(@intFromPtr(f) != 0);
    assert(ranges.len > 0);
    assert(@intFromPtr(count) != 0);
    ranges.zero_params();
    count.* = 0;
    var index: usize = 0;
    while (index < ranges.len) : (index += 1) {
        start_timer(@intCast(index));
        const item = ranges.at(index);
        _ = f(@ptrCast(&item.seq));
        stop_timer(@intCast(index), 0, "B");
    }
    count.* = ranges.sum_params();
}

/// The pooled multi-core path.  Tasks are submitted in chunks, the pool parks
/// the producer on a full queue, and `wait` returns when the last task's wait
/// group count reaches zero.  The sum is in submission order, not completion
/// order, so the result is deterministic.
fn run_many(
    f: *const fn (?*anyopaque) callconv(.c) ?*anyopaque,
    ranges: *const range.Ranges,
    count: *c_int,
) void {
    assert(@intFromPtr(f) != 0);
    assert(ranges.len > 1);
    assert(@intFromPtr(count) != 0);
    assert(ranges.len <= max_tasks);
    const threads: u16 = @intCast(ranges.len);
    if (!ensure_pool(threads)) {
        run_serial(f, ranges, count);
        return;
    }
    ranges.zero_params();
    count.* = 0;
    var index: usize = 0;
    while (index < ranges.len) : (index += 1) start_timer(@intCast(index));
    var context = Context{ .f = f, .ranges = ranges.* };
    var tasks: [max_tasks]pool.Task = undefined;
    index = 0;
    while (index < ranges.len) : (index += 1) {
        tasks[index] = .{
            .index = @intCast(index),
            .first = index,
            .last = index + 1,
            .run = run_task,
            .context = @ptrCast(&context),
            .out = &results[index],
        };
    }
    chunk.submit_chunked(&worker_pool, tasks[0..ranges.len], chunk.chunk_default) catch unreachable;
    worker_pool.wait();
    index = 0;
    while (index < ranges.len) : (index += 1) {
        stop_timer(@intCast(index), 0, "B");
        count.* += ranges.at(index).param;
    }
}

/// Entry point called by the generated `run_threads` wrapper.  `tokrange` is
/// the engine's C array of range pointers; `count` is the engine's `cnt`.
pub fn run(
    arg_f: ?*const fn (?*anyopaque) callconv(.c) ?*anyopaque,
    tokrange: [*c][*c]range.TokRange,
    ncore: c_int,
    count: *c_int,
) void {
    assert(arg_f != null);
    assert(tokrange != null);
    assert(ncore >= 1);
    assert(@intFromPtr(count) != 0);
    assert(!running);
    running = true;
    defer running = false;
    const f = arg_f.?;
    const ranges = range.Ranges.init(tokrange, @intCast(ncore));
    if (ncore == 1) {
        run_single(f, &ranges, count);
    } else {
        run_many(f, &ranges, count);
    }
}

extern fn start_timer(c_int) void;
extern fn stop_timer(c_int, c_int, [*c]const u8) void;
