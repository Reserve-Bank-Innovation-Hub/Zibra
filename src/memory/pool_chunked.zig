// SPDX-License-Identifier: Apache-2.0

//! Fixed-capacity pools for capacities larger than one flat free set.
//!
//! `memory/pool.zig` backs its free set with `std.bit_set.Static(count_max)`, a
//! fixed array of `count_max / 64` words inside the pool object. That array is
//! not limited by a type parameter (the old `std.bit_set.Integer` took a `u16`,
//! which is why this helper was written), so the only reason to split a pool is
//! the mask budget: `memory.static_slot_count_max` is 2^24 slots, 2 MiB of
//! masks. This module composes flat pools into chunks of at most that size and
//! keeps one exact `in_use` counter for the requested capacity.
//!
//! Measured with Zig 0.17.1 on this tree: `std.bit_set.Static` compiles at
//! every capacity tried up to 2^32 bits (512 MiB of masks), so the threshold is
//! a budget this file chooses, not a compiler ceiling. No capacity in
//! `constants.zig` exceeds it — the token pool is 2^22 slots, the pattern pool
//! 2^21 — so the engine instantiates the flat pool directly
//! (`token/token_pool.zig`, `pattern/pattern_pool.zig`) and this helper serves
//! only a hypothetical larger pool, plus the chunked pool tests.
//!
//! The last chunk is rounded up so every chunk has the same type; its padding
//! slots are never handed out because `acquire` stops at `count_max`. Releasing
//! scans at most `chunk_count` chunk ranges, which is bounded and off the hot
//! path compared with a token's lifetime.

const std = @import("std");
const assert = std.debug.assert;
const memory = @import("pool.zig");

/// Largest chunk a flat free set holds (`memory.static_slot_count_max`).
pub const chunk_size_max: usize = memory.static_slot_count_max;

/// A pool of exactly `count_max` items of `T`, split into chunks of at most
/// `chunk_size_limit` slots.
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
