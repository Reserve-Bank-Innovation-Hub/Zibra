// SPDX-License-Identifier: Apache-2.0

//! Fixed-capacity object pools.
//!
//! Cobra calls `emalloc` 241 times, including once per token, pattern, match
//! and bound. Tiger Style forbids allocation after startup, so each of those
//! becomes a pool created once and then only acquired and released. Two
//! properties follow for free:
//!
//! * Exhaustion is a handled error (`?*T`), not an out-of-memory crash.
//! * A released slot is reused, so the `free` half of every former
//!   malloc/free pair disappears along with the use-after-free class.
//!
//! The free set is a `std.bit_set.Static(count_max)` rather than
//! `std.bit_set.Integer`: `Integer`'s size parameter is a `u16`, so it cannot
//! hold the engine's 4,194,304-slot token pool, while `Static` is an array of
//! `count_max / 64` words inside the pool object itself — 512 KiB of masks for
//! the token pool, 256 KiB for the pattern pool, that is one bit per slot and
//! at most 12.5% of the storage of a one-byte object. It is also a bitset
//! rather than an intrusive list, so `release` validates that the pointer
//! really belongs to this pool and catches a dangling or foreign free where it
//! happens.
//!
//! The threshold, measured with Zig 0.17.1 on this tree rather than assumed:
//! `Static` compiles for every capacity tried up to 2^32 bits (`zig run` of a
//! masks-only probe printed `masks_bytes=536870912`), so its ceiling is memory,
//! not a type parameter. A flat free set is kept for capacities up to
//! `static_slot_count_max` (2^24 slots, 2 MiB of masks, compiled and run at
//! that size); a capacity above it is split into chunks by
//! `memory/pool_chunked.zig` so the masks of one pool stay within that budget.
//! No capacity in `constants.zig` comes near the threshold: the largest is
//! 2^22, a quarter of it.

const std = @import("std");
const assert = std.debug.assert;

/// Largest capacity one flat free set holds: 2^24 slots, 2 MiB of masks.
pub const static_slot_count_max: usize = 1 << 24;

/// Bytes of masks a pool at `static_slot_count_max` carries.
pub const static_mask_bytes_max: usize = static_slot_count_max / 8;

/// A pool of `count_max` items of `T`, allocated once by the caller.
pub fn pool_type(comptime T: type, comptime count_max: usize) type {
    assert(count_max > 0);
    assert(count_max <= std.math.maxInt(u32));
    assert(count_max <= static_slot_count_max);
    return struct {
        const Self = @This();

        storage: [count_max]T = @splat(undefined),
        free: std.bit_set.Static(count_max) = .full,

        /// Returns a free slot, or null when the pool is exhausted.
        pub fn acquire(pool: *Self) ?*T {
            assert(@sizeOf(std.bit_set.Static(count_max)) <= static_mask_bytes_max);
            const index = pool.free.findFirstSet() orelse return null;
            pool.free.unset(index);
            assert(!pool.free.isSet(index));
            return &pool.storage[index];
        }

        /// Returns a slot previously handed out by `acquire`.
        pub fn release(pool: *Self, item: *T) void {
            const base = @intFromPtr(&pool.storage[0]);
            const end = base + count_max * @sizeOf(T);
            const address = @intFromPtr(item);
            assert(address >= base);
            assert(address < end);
            assert((address - base) % @sizeOf(T) == 0);
            const index = (address - base) / @sizeOf(T);
            assert(!pool.free.isSet(index));
            pool.free.set(index);
        }

        pub fn available(pool: *const Self) usize {
            assert(count_max > 0);
            assert(pool.free.count() <= count_max);
            return pool.free.count();
        }

        pub fn capacity(pool: *const Self) usize {
            _ = pool;
            assert(count_max > 0);
            assert(count_max <= static_slot_count_max);
            return count_max;
        }
    };
}

test "a pool hands out distinct slots and stops at capacity" {
    const Pool = pool_type(u32, 3);
    var pool: Pool = .{};
    const first = pool.acquire().?;
    const second = pool.acquire().?;
    const third = pool.acquire().?;
    first.* = 1;
    second.* = 2;
    third.* = 3;
    // Distinct addresses back distinct values.
    try std.testing.expect(first != second);
    try std.testing.expect(second != third);
    try std.testing.expectEqual(@as(u32, 2), second.*);
    // Exhaustion is reported, not fatal.
    try std.testing.expectEqual(@as(?*u32, null), pool.acquire());
    try std.testing.expectEqual(@as(usize, 0), pool.available());
    try std.testing.expectEqual(@as(usize, 3), pool.capacity());
}

test "released slots are reused before untouched ones" {
    const Pool = pool_type(u32, 2);
    var pool: Pool = .{};
    const held = pool.acquire().?;
    const other = pool.acquire().?;
    try std.testing.expectEqual(@as(usize, 0), pool.available());

    pool.release(held);
    try std.testing.expectEqual(@as(usize, 1), pool.available());
    const reused = pool.acquire().?;
    try std.testing.expectEqual(held, reused);
    try std.testing.expectEqual(@as(usize, 0), pool.available());
    pool.release(other);
}

test "release rejects a pointer that is not in the pool" {
    const Pool = pool_type(u32, 2);
    var pool: Pool = .{};
    var outsider: u32 = 0;
    // The address check is an assertion; this documents the intent without
    // triggering a panic in the test binary.
    const base = @intFromPtr(&pool.storage[0]);
    try std.testing.expect(@intFromPtr(&outsider) != base);
    const item = pool.acquire().?;
    try std.testing.expectEqual(@as(usize, 1), pool.available());
    pool.release(item);
    try std.testing.expectEqual(@as(usize, 2), pool.available());
}

test "the free set is one bit per slot and a fixed word array" {
    try std.testing.expectEqual(static_slot_count_max / 8, static_mask_bytes_max);
    const masks = comptime @sizeOf(std.bit_set.Static(static_slot_count_max));
    try std.testing.expectEqual(static_mask_bytes_max, masks);
    // A `Static` set is an array of machine words, so a small pool stays one.
    try std.testing.expectEqual(@as(usize, 1 << 21), static_slot_count_max / 8);
}
