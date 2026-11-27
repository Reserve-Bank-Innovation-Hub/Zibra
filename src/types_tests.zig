// SPDX-License-Identifier: Apache-2.0

//! Contract tests for the shared engine types and their ownership rows.
//!
//! Covers the `Token` record's construction, defaults, C field order,
//! classification for all six bracket operators plus non-operators, the
//! operator numeric values, one negative case per `is_valid` invariant, and
//! the depth accessors. These are stream 1a's token-record tests, moved here
//! when the record moved into `src/types.zig`; every assertion is unchanged.
//!
//! It also enforces the ownership table: `owner.require_complete` refuses to
//! compile when a reference field of `Token` or `Pattern` has no row in
//! `src/owner.zig`. Gate: run through `src/zibra.zig` (`zig build test-src`).

const std = @import("std");
const assert = std.debug.assert;
const testing = std.testing;

const constants = @import("constants.zig");
const owner = @import("owner.zig");
const types = @import("types.zig");

const Token = types.Token;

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
    const Case = struct { text: []const u8, kind: types.Kind };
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
        const op = types.operator_of(case.kind);
        const side = types.side_of(case.kind);
        try testing.expectEqual(case.kind == .other, op == null);
        try testing.expectEqual(case.kind == .other, side == null);
        token.validate();
    }
}

test "token: operator families keep the C numeric values" {
    try testing.expectEqual(@as(u2, 0), @backingInt(types.Operator.curly));
    try testing.expectEqual(@as(u2, 1), @backingInt(types.Operator.round));
    try testing.expectEqual(@as(u2, 2), @backingInt(types.Operator.bracket));
    try testing.expectEqual(@as(usize, 3), types.operator_count);
    try testing.expectEqual(@as(usize, 256), types.nesting_depth_max);
    const open = Token.init("{", "oper", null, 1, 0);
    const middle = Token.init("x", "ident", null, 1, 1);
    const close = Token.init("}", "oper", null, 1, 2);
    try testing.expectEqual(types.Side.open, types.side_of(open.kind()).?);
    try testing.expectEqual(types.Side.close, types.side_of(close.kind()).?);
    try testing.expect(types.side_of(middle.kind()) == null);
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
    deep.curly = @intCast(types.nesting_depth_max + 1);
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
    const ops = [_]types.Operator{ .curly, .round, .bracket };
    for (ops, 0..) |op, index| {
        const value = index + 1;
        token.set_depth(op, @intCast(value));
        try testing.expectEqual(@as(i16, @intCast(value)), token.depth(op));
    }
    token.validate();
    try testing.expectEqual(@as(i16, 1), token.curly);
    try testing.expectEqual(@as(i16, 3), token.bracket);
}

test "types: every reference field of Token and Pattern has an ownership row" {
    owner.require_complete(Token, &owner.token_rows);
    owner.require_complete(types.Pattern, &owner.pattern_rows);
    // The predicate itself: slices, pointers and arrays of pointers hold
    // references; scalars and arrays of scalars do not.
    try testing.expect(owner.holds_reference([]const u8));
    try testing.expect(owner.holds_reference(?[]const u8));
    try testing.expect(owner.holds_reference(?*Token));
    try testing.expect(owner.holds_reference([4]?*Token));
    try testing.expect(!owner.holds_reference(i32));
    try testing.expect(!owner.holds_reference([4]i16));
}

test "types: the text row borrows the source, the class row is interned" {
    var found_text = false;
    var found_class = false;
    for (owner.token_rows) |row| {
        assert(row.field.len > 0);
        if (std.mem.eql(u8, row.field, "text")) {
            found_text = true;
            try testing.expectEqual(owner.Holder.source, row.holder);
        }
        if (std.mem.eql(u8, row.field, "class")) {
            found_class = true;
            try testing.expectEqual(owner.Holder.interned, row.holder);
        }
    }
    try testing.expect(found_text and found_class);
    try testing.expectEqual(owner.token_rows.len, 8);
    try testing.expectEqual(owner.pattern_rows.len, 3);
}
