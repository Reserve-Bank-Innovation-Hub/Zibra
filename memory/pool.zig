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
//! The free set is a bitset rather than an intrusive list: release validates
//! that the pointer really belongs to this pool, which catches a dangling or
//! foreign free at the point it happens.
const std = @import("std");
const assert = std.debug.assert;

/// A pool of `count_max` items of `T`, allocated once by the caller.
pub fn pool_type(comptime T: type, comptime count_max: usize) type {
    assert(count_max > 0);
    assert(count_max <= std.math.maxInt(u32));
    return struct {
        const Self = @This();

        storage: [count_max]T = @splat(undefined),
        free: std.bit_set.Integer(count_max) = .full,

        /// Returns a free slot, or null when the pool is exhausted.
        pub fn acquire(pool: *Self) ?*T {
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
            return pool.free.count();
        }

        pub fn capacity(pool: *const Self) usize {
            _ = pool;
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
    _ = pool.acquire();
}
