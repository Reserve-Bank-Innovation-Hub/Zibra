// SPDX-License-Identifier: Apache-2.0

//! Contract tests for the token pool.
//!
//! Exhaustion, reuse, clearing, the production capacity and the chunked form
//! are stream 1a's pool tests, moved out of `token_tests.zig` when the record
//! itself moved into `src/types.zig`; every assertion is unchanged.
//! Gate: run through `src/zibra.zig` (`zig build test-src`).

const std = @import("std");
const testing = std.testing;

const constants = @import("../constants.zig");
const token_pool = @import("token_pool.zig");
const types = @import("../types.zig");

const Token = types.Token;

test "token: token pool hands out distinct slots until exhausted" {
    const Pool = token_pool.token_pool_type(3);
    var pool: Pool = .{};
    const first = pool.acquire().?;
    const second = pool.acquire().?;
    const third = pool.acquire().?;
    try testing.expect(first != second and second != third and first != third);
    first.text = "alpha";
    try testing.expectEqualStrings("alpha", first.text);
    try testing.expectEqual(@as(?*Token, null), pool.acquire());
    try testing.expectEqual(@as(usize, 0), pool.available());
    try testing.expectEqual(@as(usize, 3), pool.capacity());
}

test "token: token pool clears and reuses a released slot" {
    const Pool = token_pool.token_pool_type(2);
    var pool: Pool = .{};
    const held = pool.acquire().?;
    const other = pool.acquire().?;
    held.text = "stale";
    held.jump = other;
    pool.release(held);
    try testing.expectEqualStrings("", held.text);
    try testing.expect(held.jump == null);
    try testing.expectEqual(@as(usize, 1), pool.available());
    const reused = pool.acquire().?;
    try testing.expectEqual(held, reused);
    try testing.expectEqualStrings("", reused.text);
    try testing.expectEqual(@as(usize, 0), pool.available());
    pool.release(other);
    pool.release(reused);
    try testing.expectEqual(@as(usize, 2), pool.available());
}

test "token: the production token pool reserves token_count_max slots" {
    try testing.expect(constants.token_count_max > 0);
    try testing.expect(@sizeOf(token_pool.TokenPool) >=
        constants.token_count_max * @sizeOf(Token));
}

test "token: the chunked pool spans chunks and caps capacity" {
    const Pool = token_pool.token_pool_chunked_type(5, 2);
    var pool: Pool = .{};
    var held: [5]*Token = undefined;
    for (&held) |*slot| slot.* = pool.acquire().?;
    try testing.expectEqual(@as(usize, 5), pool.capacity());
    try testing.expectEqual(@as(usize, 0), pool.available());
    for (held, 0..) |first, outer| {
        for (held, 0..) |second, inner| {
            if (outer != inner) try testing.expect(first != second);
        }
    }
    try testing.expect(pool.acquire() == null);
    // The fifth slot lives in the third chunk; releasing it must find it.
    pool.release(held[4]);
    try testing.expectEqual(@as(usize, 1), pool.available());
    const reused = pool.acquire().?;
    try testing.expectEqual(held[4], reused);
    try testing.expect(pool.acquire() == null);
}

test "token: the production pools are flat Static free sets at engine capacity" {
    const memory = @import("../memory/pool.zig");
    const pattern_pool = @import("../pattern/pattern_pool.zig");
    // Both engine capacities fit the flat free set and are instantiated flat,
    // so acquire never scans a chunk list.
    try testing.expect(constants.token_count_max <= memory.static_slot_count_max);
    try testing.expect(constants.pattern_count_max <= memory.static_slot_count_max);
    try testing.expect(!@hasField(token_pool.TokenPool, "chunks"));
    try testing.expect(!@hasField(pattern_pool.PatternPool, "chunks"));
    const token_masks = @sizeOf(std.bit_set.Static(constants.token_count_max));
    const pattern_masks = @sizeOf(std.bit_set.Static(constants.pattern_count_max));
    try testing.expectEqual(constants.token_count_max / 8, token_masks);
    try testing.expectEqual(constants.pattern_count_max / 8, pattern_masks);
    try testing.expect(@sizeOf(token_pool.TokenPool) >=
        constants.token_count_max * @sizeOf(Token));
    try testing.expect(@sizeOf(pattern_pool.PatternPool) >=
        constants.pattern_count_max * @sizeOf(@import("../types.zig").Pattern));
}
