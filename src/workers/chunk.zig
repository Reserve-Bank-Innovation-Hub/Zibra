// SPDX-License-Identifier: Apache-2.0

//! Chunked submission into the bounded worker pool.
//!
//! `pool.Pool.submit_range` already batches as many tasks as fit in one
//! critical section.  The engine still hands over its ranges in explicit
//! chunks so a large `-N` cannot create one unbounded submission burst: the
//! caller states the chunk size, the pool's queue states the hard bound, and
//! the producer parks on the pool's `not_full` condition when the queue is
//! full.  No new queue is created here; this is a thin loop over the pool.

const std = @import("std");
const assert = std.debug.assert;
const pool = @import("pool.zig");

/// The largest chunk the engine submits in one call.  The pool's queue is the
/// real bound; this keeps the producer's lock hold short and the wakeups
/// evenly spaced.
pub const chunk_default: usize = 64;

/// Submits `tasks` in chunks of at most `chunk`, blocking on the pool's
/// bounded queue between chunks.  The pool owns the tasks' storage only for
/// the duration of each submission; the caller keeps the slice alive until
/// `wait` returns.
pub fn submit_chunked(
    worker_pool: *pool.Pool,
    tasks: []const pool.Task,
    chunk: usize,
) pool.Error!void {
    assert(@intFromPtr(worker_pool) != 0);
    assert(tasks.len > 0);
    assert(chunk > 0);
    assert(chunk <= pool.queue_capacity_max);
    var first: usize = 0;
    while (first < tasks.len) {
        const last = @min(first + chunk, tasks.len);
        try worker_pool.submit_range(tasks[first..last]);
        first = last;
    }
}
