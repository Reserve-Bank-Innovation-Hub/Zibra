// SPDX-License-Identifier: Apache-2.0

//! Fixed-capacity pools for capacities larger than one `memory.pool_type`.
//!
//! `memory/pool.zig` backs its free set with `std.bit_set.Integer`, whose size
//! parameter is a `u16`, so a single foundation pool cannot exceed 65,535
//! slots. The token pool (4,194,304 slots) and the pattern pool (2,097,152
//! slots) are both larger. Rather than change the foundation (out of this
//! stream's scope), this module composes foundation pools into fixed chunks of
//! at most `chunk_size_max` slots and keeps a single `in_use` counter for the
//! exact capacity. Nothing is allocated after the value is created.
//!
//! The last chunk is rounded up so every chunk has the same type; its padding
//! slots are never handed out because `acquire` stops at `count_max`. Releasing
//! scans at most `chunk_count` chunk ranges, which is 65 for the token pool and
//! 33 for the pattern pool: bounded, and off the hot path compared with a
//! token's lifetime.

const std = @import("std");
const assert = std.debug.assert;
const memory = @import("pool.zig");

/// Largest free set a foundation pool can hold (`u16` size parameter).
pub const chunk_size_max: usize = std.math.maxInt(u16);

/// A pool of exactly `count_max` items of `T`, split into chunks of at most
/// `chunk_size_max` slots.
pub fn pool_type(
    comptime T: type,
    comptime count_max: usize,
    comptime chunk_size_limit: usize,
) type {
    assert(@sizeOf(T) > 0);
    assert(count_max > 0);
    assert(chunk_size_limit > 0 and chunk_size_limit <= chunk_size_max);
    const chunk_count = (count_max + chunk_size_limit - 1) / chunk_size_limit;
    const chunk_size = (count_max + chunk_count - 1) / chunk_count;
    assert(chunk_count > 0);
    assert(chunk_size > 0 and chunk_size <= chunk_size_limit);
    assert(chunk_size * chunk_count >= count_max);

    const Chunk = memory.pool_type(T, chunk_size);
    return struct {
        const Self = @This();

        chunks: [chunk_count]Chunk = @splat(Chunk{}),
        in_use: usize = 0,

        /// Returns a free slot, or null when all `count_max` are in use.
        pub fn acquire(pool: *Self) ?*T {
            assert(pool.in_use <= count_max);
            if (pool.in_use == count_max) return null;
            for (&pool.chunks) |*chunk| {
                const item = chunk.acquire() orelse continue;
                pool.in_use += 1;
                assert(pool.in_use <= count_max);
                return item;
            }
            // All chunks are full, so the cap and the chunk arithmetic agree.
            assert(pool.in_use == count_max);
            return null;
        }

        /// Returns a slot previously handed out by `acquire`.
        pub fn release(pool: *Self, item: *T) void {
            assert(pool.in_use > 0);
            const address = @intFromPtr(item);
            var found = false;
            for (&pool.chunks) |*chunk| {
                const base = @intFromPtr(&chunk.storage[0]);
                const end = base + chunk_size * @sizeOf(T);
                if (address < base or address >= end) continue;
                chunk.release(item);
                pool.in_use -= 1;
                found = true;
                break;
            }
            assert(found);
            assert(pool.in_use < count_max);
        }

        pub fn available(pool: *const Self) usize {
            assert(pool.in_use <= count_max);
            assert(count_max > 0);
            return count_max - pool.in_use;
        }

        pub fn capacity(pool: *const Self) usize {
            _ = pool;
            assert(count_max > 0);
            assert(chunk_size * chunk_count >= count_max);
            return count_max;
        }
    };
}
