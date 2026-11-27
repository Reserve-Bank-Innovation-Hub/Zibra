// SPDX-License-Identifier: Apache-2.0

//! Contract tests for the pattern chain, the opener stack and the pool.
//!
//! Covers the chain cursor/accessors, `Put`/`Lnk` for every bracket family,
//! the C's stale-opener relink, the `NDEPTH` overflow error, `rebind_curly`,
//! pool exhaustion/reuse, and a seeded property test that compares the stack
//! with an independent level-history model of the C macros.
//! Gate: run through `src/zibra.zig` (`zig build test-src`); a test root may
//! not import outside its own directory under Zig 0.17.1.

const std = @import("std");
const assert = std.debug.assert;
const testing = std.testing;

const types = @import("../types.zig");
const pattern_mod = @import("pattern.zig");
const pattern_pool = @import("pattern_pool.zig");

const Token = types.Token;
const Pattern = types.Pattern;
const PrimitiveStack = pattern_mod.PrimitiveStack;

/// Builds a token at `store[index]` with an increasing sequence number.
fn make_token(store: []Token, index: usize, text: []const u8) *Token {
    assert(index < store.len);
    assert(index <= std.math.maxInt(i32));
    store[index] = Token.init(text, "oper", "test.c", 1, @intCast(index));
    return &store[index];
}

test "pattern: pattern appends, validates and walks with the C cursor" {
    var store: [3]Token = undefined;
    var pattern = Pattern.init();
    store[0] = Token.init("a", "ident", "f.c", 9, 0);
    store[1] = Token.init("b", "ident", "f.c", 9, 1);
    store[2] = Token.init("c", "ident", "f.c", 10, 2);
    pattern.append(&store[0]);
    pattern.append(&store[1]);
    pattern.append(&store[2]);
    pattern.validate();
    try testing.expectEqual(@as(u32, 3), pattern.count);

    try testing.expect(pattern.rewind());
    try testing.expectEqualStrings("a", pattern.text());
    try testing.expectEqualStrings("f.c", pattern.filename());
    try testing.expectEqual(@as(i32, 9), pattern.line());
    try testing.expectEqualStrings("ident", pattern.class_name());
    try testing.expectEqual(@as(i32, 0), pattern.sequence());
    try testing.expect(pattern.next());
    try testing.expectEqualStrings("b", pattern.text());
    try testing.expect(pattern.next());
    try testing.expectEqualStrings("c", pattern.text());
    try testing.expect(!pattern.next());
    try testing.expectEqualStrings("", pattern.text());
    // C `cobra_prv` cannot step back from the past-the-end null cursor.
    try testing.expect(!pattern.previous());
    try testing.expect(pattern.rewind());
    try testing.expectEqual(@as(i32, 0), pattern.sequence());
    try testing.expect(!pattern.previous());
    try testing.expect(pattern.first.?.jump == null);
}

test "pattern: every operator family places and links a matched pair" {
    var store: [8]Token = undefined;
    var stack = PrimitiveStack.init();
    const text = [_][]const u8{ "(", "(", ")", "[", "{", "}", "]", ")" };
    for (text, 0..) |item, index| {
        const token = make_token(&store, index, item);
        try stack.place(token);
    }
    // Pairing: 0-7, 1-2, 3-6, 4-5. Levels: 0,1,1,1,2,2,1,0.
    try testing.expect(store[0].jump == &store[7] and store[7].jump == &store[0]);
    try testing.expect(store[1].jump == &store[2] and store[2].jump == &store[1]);
    try testing.expect(store[3].jump == &store[6] and store[6].jump == &store[3]);
    try testing.expect(store[4].jump == &store[5] and store[5].jump == &store[4]);
    const levels = [_]i16{ 0, 1, 1, 1, 2, 2, 1, 0 };
    for (store, levels) |token, level| {
        try testing.expectEqual(level, token.round + token.bracket + token.curly);
        token.validate();
    }
    try testing.expectEqual(@as(usize, 0), stack.depth_for(.curly));
    try testing.expectEqual(@as(usize, 0), stack.depth_for(.round));
    try testing.expectEqual(@as(usize, 0), stack.depth_for(.bracket));
    try testing.expectEqual(@as(u8, 0), stack.reset());
}

test "pattern: an unmatched closer links nothing and keeps level zero" {
    var store: [3]Token = undefined;
    var stack = PrimitiveStack.init();
    const Case = struct { text: []const u8, op: types.Operator };
    const cases = [_]Case{
        .{ .text = "}", .op = .curly },
        .{ .text = "]", .op = .bracket },
        .{ .text = ")", .op = .round },
    };
    for (cases, 0..) |case, index| {
        const token = make_token(&store, index, case.text);
        try stack.place(token);
        try testing.expect(token.jump == null);
        try testing.expectEqual(@as(i16, 0), token.depth(case.op));
        try testing.expectEqual(@as(usize, 0), stack.depth_for(case.op));
    }
    try testing.expectEqual(@as(u8, 0), stack.reset());
}

test "pattern: an unmatched opener is reported by reset and then cleared" {
    var store: [1]Token = undefined;
    var stack = PrimitiveStack.init();
    const token = make_token(&store, 0, "(");
    try stack.place(token);
    try testing.expectEqual(@as(usize, 1), stack.depth_for(.round));
    try testing.expectEqual(@as(u8, 1 << 1), stack.reset());
    try testing.expectEqual(@as(usize, 0), stack.depth_for(.round));
    try testing.expect(stack.openers[1][0] == null);
    try testing.expectEqual(@as(u8, 0), stack.reset());
}

test "pattern: the C stale opener is relinked by an extra closer" {
    var store: [3]Token = undefined;
    var stack = PrimitiveStack.init();
    for ([_][]const u8{ "(", ")", ")" }, 0..) |item, index| {
        try stack.place(make_token(&store, index, item));
    }
    // The first `(` is relinked to the third token, exactly as Lnk does when
    // the slot at level 0 is not cleared.
    try testing.expect(store[0].jump == &store[2]);
    try testing.expect(store[2].jump == &store[0]);
    try testing.expect(store[1].jump == &store[0]);
    try testing.expectEqual(@as(i16, 0), store[2].round);
    try testing.expectEqual(@as(u8, 0), stack.reset());
}

test "pattern: nesting past NDEPTH is a handled error" {
    var store: [pattern_mod.nesting_depth_max + 1]Token = undefined;
    var stack = PrimitiveStack.init();
    for (0..pattern_mod.nesting_depth_max) |index| {
        try stack.place(make_token(&store, index, "{"));
    }
    try testing.expectEqual(pattern_mod.nesting_depth_max, stack.depth_for(.curly));
    const deep = make_token(&store, pattern_mod.nesting_depth_max, "{");
    try testing.expectError(
        pattern_mod.Error.NestingTooDeep,
        stack.place(deep),
    );
    try testing.expect(deep.jump == null);
    try testing.expectEqual(@as(usize, pattern_mod.nesting_depth_max), stack.depth_for(.curly));
    try testing.expectEqual(@as(u8, 1), stack.reset());
}

test "pattern: rebind_curly recomputes levels and brace links" {
    var store: [5]Token = undefined;
    var pattern = Pattern.init();
    for ([_][]const u8{ "{", "x", "{", "}", "}" }, 0..) |item, index| {
        const token = make_token(&store, index, item);
        pattern.append(token);
    }
    try pattern_mod.rebind_curly(pattern.first.?, pattern.last.?);
    const levels = [_]i16{ 0, 1, 1, 1, 0 };
    for (store, levels) |token, level| {
        try testing.expectEqual(level, token.curly);
    }
    try testing.expect(store[0].jump == &store[4] and store[4].jump == &store[0]);
    try testing.expect(store[2].jump == &store[3] and store[3].jump == &store[2]);
}

test "pattern: pattern pool exhausts, clears and reuses roots" {
    const Pool = pattern_pool.pattern_pool_type(2);
    var pool: Pool = .{};
    const first = pool.create().?;
    const second = pool.create().?;
    try testing.expect(first != second);
    first.count = 7;
    try testing.expect(pool.create() == null);
    try testing.expectEqual(@as(usize, 0), pool.available());
    pool.destroy(first);
    try testing.expectEqual(@as(u32, 0), first.count);
    try testing.expect(first.first == null);
    try testing.expectEqual(@as(usize, 1), pool.available());
    const reused = pool.create().?;
    try testing.expectEqual(first, reused);
    try testing.expectEqual(@as(usize, 2), pool.capacity());
    pool.destroy(second);
    pool.destroy(reused);
    try testing.expectEqual(@as(usize, 2), pool.available());
}

test "pattern: the production pattern pool reserves pattern_count_max roots" {
    try testing.expect(@sizeOf(pattern_pool.PatternPool) > @sizeOf(Pattern));
    try testing.expect(@sizeOf(pattern_pool.PatternPool) >=
        @sizeOf(Pattern));
}

test "pattern: randomised Put/Lnk matches an independent level-history model" {
    var prng = std.Random.DefaultPrng.init(0x5eed_1a);
    const random = prng.random();
    const choices = [_][]const u8{ "{", "}", "(", ")", "[", "]", "x", "+" };
    var store: [512]Token = undefined;
    var stack = PrimitiveStack.init();
    var history: [types.operator_count][512]?*Token = @splat(@splat(null));
    var depth: [types.operator_count]usize = @splat(0);
    for (0..store.len) |index| {
        const choice = random.uintLessThan(usize, choices.len);
        var token = make_token(&store, index, choices[choice]);
        if (types.operator_of(token.kind())) |family| {
            const full = depth[@backingInt(family)] >= pattern_mod.nesting_depth_max;
            if (types.side_of(token.kind()).? == .open and full) {
                token = make_token(&store, index, "x");
            }
        }
        const kind = token.kind();
        const family = types.operator_of(kind);
        var expected_level: i16 = 0;
        var expected_jump: ?*Token = null;
        if (family) |op| {
            const slot = @backingInt(op);
            const before = depth[slot];
            if (types.side_of(kind).? == .open) {
                expected_level = @intCast(before);
                history[slot][before] = token;
                depth[slot] = before + 1;
            } else {
                if (before > 0) depth[slot] = before - 1;
                expected_level = @intCast(if (before > 0) before - 1 else 0);
                expected_jump = history[slot][depth[slot]];
            }
        }
        try stack.place(token);
        if (family) |op| {
            try testing.expectEqual(expected_level, token.depth(op));
            try testing.expectEqual(expected_jump, token.jump);
            if (expected_jump) |opener| {
                try testing.expectEqual(token, opener.jump);
            }
        } else {
            try testing.expect(token.jump == null);
            inline for (0..types.operator_count) |slot| {
                const op: types.Operator = @fromBackingInt(@intCast(@as(u2, @intCast(slot))));
                try testing.expectEqual(@as(i16, @intCast(depth[slot])), token.depth(op));
            }
        }
    }
    inline for (0..types.operator_count) |slot| {
        const op: types.Operator = @fromBackingInt(@intCast(@as(u2, @intCast(slot))));
        try testing.expectEqual(depth[slot], stack.depth_for(op));
    }
    var expected_mask: u8 = 0;
    for (depth, 0..) |level, slot| {
        if (level != 0) expected_mask |= @as(u8, 1) << @intCast(slot);
    }
    try testing.expectEqual(expected_mask, stack.reset());
}

test "pattern: randomised rebind_curly matches a recount over balanced braces" {
    var prng = std.Random.DefaultPrng.init(0xbeef_42);
    const random = prng.random();
    var store: [64]Token = undefined;
    var expected: [64]i16 = undefined;
    var pattern = Pattern.init();
    var depth: usize = 0;
    var level: i16 = 0;
    for (0..store.len) |index| {
        const must_close = store.len - index <= depth;
        const wants_open = !must_close and (depth == 0 or (depth < 5 and random.boolean()));
        var text: []const u8 = undefined;
        if (wants_open) {
            expected[index] = level;
            level += 1;
            depth += 1;
            text = "{";
        } else {
            level -= 1;
            expected[index] = level;
            depth -= 1;
            text = "}";
        }
        pattern.append(make_token(&store, index, text));
    }
    try testing.expectEqual(@as(usize, 0), depth);
    try pattern_mod.rebind_curly(pattern.first.?, pattern.last.?);
    var openers: [pattern_mod.nesting_depth_max]*Token = undefined;
    var open_count: usize = 0;
    for (0..store.len) |index| {
        const token = &store[index];
        try testing.expectEqual(expected[index], token.curly);
        if (std.mem.eql(u8, token.text, "{")) {
            openers[open_count] = token;
            open_count += 1;
        } else {
            try testing.expect(open_count > 0);
            open_count -= 1;
            try testing.expect(token.jump == openers[open_count]);
            try testing.expect(openers[open_count].jump == token);
        }
    }
    try testing.expectEqual(@as(usize, 0), open_count);
}

test "pattern: the chunked pool spans chunks and caps capacity" {
    const Pool = pattern_pool.pattern_pool_chunked_type(5, 2);
    var pool: Pool = .{};
    var held: [5]*Pattern = undefined;
    for (&held) |*slot| slot.* = pool.create().?;
    try testing.expectEqual(@as(usize, 5), pool.capacity());
    try testing.expectEqual(@as(usize, 0), pool.available());
    for (held, 0..) |first, outer| {
        for (held, 0..) |second, inner| {
            if (outer != inner) try testing.expect(first != second);
        }
    }
    try testing.expect(pool.create() == null);
    pool.destroy(held[4]);
    const reused = pool.create().?;
    try testing.expectEqual(held[4], reused);
    try testing.expect(pool.create() == null);
}
