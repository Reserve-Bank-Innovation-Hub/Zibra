// SPDX-License-Identifier: Apache-2.0
//! Probe: confirm every 0.17.1 idiom in docs/evidence/rewrite-plan.md compiles and
//! behaves, using the same toolchain the engine builds with (/usr/bin/zig).
const std = @import("std");
const assert = std.debug.assert;

test "0.17.1 unmanaged ArrayList takes the allocator per call" {
    var list: std.ArrayList(u32) = .empty;
    defer list.deinit(std.testing.allocator);
    try list.append(std.testing.allocator, 7);
    try list.append(std.testing.allocator, 9);
    assert(list.items.len == 2);
    try std.testing.expectEqual(@as(u32, 9), list.items[1]);
}

test "0.17.1 managed ArrayList stores the allocator" {
    var list = std.array_list.Managed(u32).init(std.testing.allocator);
    defer list.deinit();
    try list.append(11);
    try std.testing.expectEqual(@as(usize, 1), list.items.len);
}

test "0.17.1 replaces indexOf with find" {
    const hay = "alpha beta";
    const at = std.mem.find(u8, hay, "beta") orelse unreachable;
    try std.testing.expectEqual(@as(usize, 6), at);
}

test "0.17.1 allocation helpers replace malloc and free" {
    const a = std.testing.allocator;
    const cell = try a.create(u64);
    defer a.destroy(cell);
    cell.* = 5;
    try std.testing.expectEqual(@as(u64, 5), cell.*);

    const block = try a.alloc(u8, 4);
    defer a.free(block);
    @memset(block, 0);
    try std.testing.expectEqual(@as(u8, 0), block[3]);
}

test "0.17.1 uses @splat instead of array multiplication" {
    const zeros: [16]u8 = @splat(0);
    try std.testing.expectEqual(@as(usize, 16), zeros.len);
}

test "0.17.1 enum conversion uses backingInt" {
    const Mode = enum(u8) { idle = 1, busy = 2 };
    const value: Mode = .busy;
    const raw: u8 = @backingInt(value);
    try std.testing.expectEqual(@as(u8, 2), raw);
    const back: Mode = @fromBackingInt(raw);
    try std.testing.expectEqual(Mode.busy, back);
}

test "0.17.1 bitset uses bit_set.Integer" {
    var bits = std.bit_set.Integer(8).empty;
    bits.set(3);
    try std.testing.expect(bits.isSet(3));
    try std.testing.expect(!bits.isSet(4));
}

test "0.17.1 string map is unchanged" {
    var map = std.StringHashMap(u32).init(std.testing.allocator);
    defer map.deinit();
    try map.put("core", 4);
    try std.testing.expectEqual(@as(u32, 4), map.get("core").?);
}

test "0.17.1 type punning an extern struct uses ptrCast, not bitCast" {
    const Pair = extern struct { lo: u8, hi: u8 };
    var pair: Pair = .{ .lo = 0x12, .hi = 0xab };
    const as_short: *align(1) u16 = @ptrCast(&pair);
    switch (std.lang.Endian.native) {
        .little => try std.testing.expectEqual(@as(u16, 0xab12), as_short.*),
        .big => try std.testing.expectEqual(@as(u16, 0x12ab), as_short.*),
    }
}

test "0.17.1 arena replaces paired malloc and free" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const a = arena.allocator();
    const first = try a.dupe(u8, "one");
    const second = try a.dupe(u8, "two");
    // One deinit releases every allocation made above.
    try std.testing.expectEqualStrings("one", first);
    try std.testing.expectEqualStrings("two", second);
}
