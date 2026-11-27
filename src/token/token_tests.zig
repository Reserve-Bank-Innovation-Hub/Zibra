// SPDX-License-Identifier: Apache-2.0

//! Contract tests for the token foundation.
//!
//! Covers construction, the `struct Prim` field mapping, every invariant
//! `Token.validate` asserts (through the non-fatal `is_valid`), classification
//! for all six bracket operators plus non-operators, and the pool's exhaustion
//! and reuse behaviour. Gate: `zig test src/token/token_tests.zig`.

const std = @import("std");
const assert = std.debug.assert;
const testing = std.testing;

const constants = @import("../constants.zig");
const token_mod = @import("token.zig");
const token_pool = @import("token_pool.zig");

const Token = token_mod.Token;

/// Builds a token at `store[index]` with an increasing sequence number.
fn make_token(store: []Token, index: usize, text: []const u8) *Token {
    assert(index < store.len);
    assert(index <= std.math.maxInt(i32));
    store[index] = Token.init(text, "oper", "test.c", 1, @intCast(index));
    return &store[index];
}

test "token: construction sets the C defaults and validates" {
    var token = Token.init("name", "ident", "a.c", 7, 42);
    try testing.expectEqualStrings("name", token.text);
    try testing.expectEqualStrings("ident", token.class);
    try testing.expectEqualStrings("a.c", token.filename.?);
    try testing.expectEqual(@as(i32, 7), token.line);
    try testing.expectEqual(@as(i32, 42), token.sequence);
    try testing.expectEqual(@as(usize, 4), token.length());
    try testing.expectEqual(@as(i32, 0), token.mark);
    try testing.expectEqual(@as(i16, 0), token.curly);
    try testing.expectEqual(@as(i16, 0), token.round);
    try testing.expectEqual(@as(i16, 0), token.bracket);
    try testing.expect(token.next == null);
    try testing.expect(token.previous == null);
    try testing.expect(token.jump == null);
    try testing.expect(token.bound == null);
    try testing.expectEqualSlices(i16, &[_]i16{ 0, 0, 0, 0 }, &token.marks);
    try testing.expectEqual(@as(?*Token, null), token.bounds[0]);
    token.validate();
}

test "token: field order matches struct Prim" {
    const expected = [_][]const u8{
        "filename", "class", "text",   "line",    "sequence",
        "mark",     "curly", "round",  "bracket", "next",
        "previous", "marks", "bounds", "bound",   "jump",
    };
    const names = @typeInfo(Token).@"struct".field_names;
    try testing.expectEqual(expected.len, names.len);
    for (expected, names) |name, name_actual| {
        try testing.expectEqualStrings(name, name_actual);
    }
    // Declaration order is what Zig promises (`field_names`); physical offsets
    // are the compiler's to choose, so they are not asserted here.
}

test "token: kind classifies every operator the C switch knows" {
    const Case = struct { text: []const u8, kind: token_mod.Kind };
    const cases = [_]Case{
        .{ .text = "{", .kind = .curly_open },
        .{ .text = "}", .kind = .curly_close },
        .{ .text = "(", .kind = .round_open },
        .{ .text = ")", .kind = .round_close },
        .{ .text = "[", .kind = .bracket_open },
        .{ .text = "]", .kind = .bracket_close },
        .{ .text = "", .kind = .other },
        .{ .text = "+", .kind = .other },
        .{ .text = "ident", .kind = .other },
        // `single` switches on the first byte, so a two-byte text still
        // classifies by its first character.
        .{ .text = "{}", .kind = .curly_open },
    };
    for (cases) |case| {
        var token = Token.init(case.text, "oper", null, 1, 0);
        try testing.expectEqual(case.kind, token.kind());
        const op = token_mod.operator_of(case.kind);
        const side = token_mod.side_of(case.kind);
        try testing.expectEqual(case.kind == .other, op == null);
        try testing.expectEqual(case.kind == .other, side == null);
        token.validate();
    }
}

test "token: operator families keep the C numeric values" {
    try testing.expectEqual(@as(u2, 0), @backingInt(token_mod.Operator.curly));
    try testing.expectEqual(@as(u2, 1), @backingInt(token_mod.Operator.round));
    try testing.expectEqual(@as(u2, 2), @backingInt(token_mod.Operator.bracket));
    try testing.expectEqual(@as(usize, 3), token_mod.operator_count);
    try testing.expectEqual(@as(usize, 256), token_mod.nesting_depth_max);
    const open = Token.init("{", "oper", null, 1, 0);
    const middle = Token.init("x", "ident", null, 1, 1);
    const close = Token.init("}", "oper", null, 1, 2);
    try testing.expectEqual(token_mod.Side.open, token_mod.side_of(open.kind()).?);
    try testing.expectEqual(token_mod.Side.close, token_mod.side_of(close.kind()).?);
    try testing.expect(token_mod.side_of(middle.kind()) == null);
}

test "token: is_valid rejects each invariant violation" {
    const base = Token.init("(", "oper", "a.c", 1, 1);
    try testing.expect(base.is_valid());

    var negative_line = base;
    negative_line.line = -1;
    try testing.expect(!negative_line.is_valid());

    var negative_sequence = base;
    negative_sequence.sequence = -1;
    try testing.expect(!negative_sequence.is_valid());

    var negative_depth = base;
    negative_depth.curly = -1;
    try testing.expect(!negative_depth.is_valid());

    var deep = base;
    deep.curly = @intCast(token_mod.nesting_depth_max + 1);
    try testing.expect(!deep.is_valid());

    var long = base;
    var bytes: [constants.token_text_max + 1]u8 = @splat('a');
    long.text = &bytes;
    try testing.expect(!long.is_valid());

    var self_jump = base;
    self_jump.jump = &self_jump;
    try testing.expect(!self_jump.is_valid());

    var curly_close = Token.init("}", "oper", null, 1, 2);
    var wrong_family = base;
    wrong_family.jump = &curly_close;
    try testing.expect(!wrong_family.is_valid());

    curly_close.jump = &wrong_family;
    try testing.expect(!curly_close.is_valid());
}

test "token: validate accepts a matched pair" {
    var store: [2]Token = undefined;
    const opener = make_token(&store, 0, "(");
    const closer = make_token(&store, 1, ")");
    opener.next = closer;
    closer.previous = opener;
    opener.jump = closer;
    closer.jump = opener;
    opener.validate();
    closer.validate();
    try testing.expect(opener.jump.?.jump == opener);
    try testing.expectEqual(@as(i32, 1), closer.sequence);
}

test "token: depth accessors round-trip every family" {
    var token = Token.init("x", "ident", null, 1, 0);
    const ops = [_]token_mod.Operator{ .curly, .round, .bracket };
    for (ops, 0..) |op, index| {
        const value = index + 1;
        token.set_depth(op, @intCast(value));
        try testing.expectEqual(@as(i16, @intCast(value)), token.depth(op));
    }
    token.validate();
    try testing.expectEqual(@as(i16, 1), token.curly);
    try testing.expectEqual(@as(i16, 3), token.bracket);
}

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
