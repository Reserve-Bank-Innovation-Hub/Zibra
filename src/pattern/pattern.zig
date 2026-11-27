// SPDX-License-Identifier: Apache-2.0

//! The primitive pattern chain: Cobra's `prim`/`plst`/`cur` globals, reshaped.
//!
//! `cobra_prim.c` keeps one flat, doubly linked chain of `Prim` nodes per run
//! (`prim`, `plst`, `count`) plus a cursor `cur`. The pattern language is
//! compiled onto that same chain: `{`/`}` group a sequence, `(`/`)` and `[`/`]`
//! group alternatives, and the `Put`/`Lnk` macros in the C record each opener
//! in a per-worker stack (`Pre.lex_range`) and set `jmp` on both ends when the
//! closer arrives. Later passes walk `nxt`/`prv` and jump over balanced spans,
//! which is why the links and the nesting levels are data, not a separate tree
//! allocation.
//!
//! This file owns three things:
//!
//!   * `Pattern` (C's chain root and cursor), with the accessors the rest of
//!     the engine calls (`cobra_nxt`, `cobra_prv`, `cobra_txt`, `cobra_fnm`,
//!     `cobra_lnr`, `cobra_typ`, `cobra_rewind`).
//!   * `PrimitiveStack`, the per-worker opener stack that replaces
//!     `Pre.lex_range` and the `Put`/`Lnk` macros.
//!   * `rebind_curly`, the tree repair the C performs after an imbalance.
//!
//! Layout facts that a later stream must preserve:
//!
//!   * `Operator` values 0, 1, 2 are `CURLY_b`, `ROUND_b`, `BRACKET_b`; the
//!     opener stack is indexed by them and `reset` returns the C imbalance
//!     bitmask `1 << operator`.
//!   * Each opener column has exactly `nesting_depth_max` (C `NDEPTH`) slots,
//!     indexed by the level *before* the opener increments it.
//!   * A closer does not clear the slot it used. Cobra's `Lnk` therefore links
//!     an extra closer at level 0 to the most recent stale opener; this file
//!     reproduces that (see the property test), because `cobra_cfg.c` and
//!     `cobra_eval.c` were written against it.
//!
//! `try_fix`/`fix_imbalance` are not here: they need the file registry
//! (`Files`) and the type table, which belong to a later stream. `rebind_curly`
//! is the part of the repair that acts only on tokens.

const std = @import("std");
const assert = std.debug.assert;
const constants = @import("../constants.zig");
const token_mod = @import("../token/token.zig");

pub const Token = token_mod.Token;
pub const Operator = token_mod.Operator;
pub const Side = token_mod.Side;
pub const Kind = token_mod.Kind;

/// C `NDEPTH`: each opener column holds this many levels.
pub const nesting_depth_max: usize = token_mod.nesting_depth_max;

pub const operator_count: usize = token_mod.operator_count;

/// Handled failure replacing the C's silent link loss past `NDEPTH`.
pub const Error = error{NestingTooDeep};

/// C `prim` + `plst` + `count` + `cur`: one chain, its ends, its length and the
/// walk cursor. The C keeps these as globals; one `Pattern` per worker keeps
/// them from leaking between workers while preserving the same shape.
pub const Pattern = struct {
    first: ?*Token = null,
    last: ?*Token = null,
    cursor: ?*Token = null,
    count: u32 = 0,

    pub fn init() Pattern {
        assert(nesting_depth_max > 0);
        const pattern = Pattern{};
        assert(pattern.count == 0);
        assert(pattern.first == null and pattern.last == null);
        return pattern;
    }

    /// C `new_prim`'s list half: link the token after `plst`, or make it the
    /// first token. `new_prim` also resets `nxt`, `jmp` and `bound`, which is
    /// repeated here so a recycled token cannot smuggle old links in.
    pub fn append(pattern: *Pattern, token: *Token) void {
        assert(pattern.count < std.math.maxInt(u32));
        assert(token.next == null);
        token.previous = pattern.last;
        token.jump = null;
        token.bound = null;
        if (pattern.last) |last| {
            assert(last.next == null);
            last.next = token;
        } else {
            assert(pattern.first == null);
            pattern.first = token;
        }
        pattern.last = token;
        pattern.count += 1;
        assert(pattern.last == token);
    }

    pub fn current(pattern: *const Pattern) ?*Token {
        assert(pattern.count <= std.math.maxInt(u32));
        assert(pattern.cursor == null or pattern.first != null);
        return pattern.cursor;
    }

    /// C `cobra_nxt`: advance one token, false at the end.
    pub fn next(pattern: *Pattern) bool {
        assert(pattern.count <= std.math.maxInt(u32));
        assert(pattern.cursor == null or pattern.last != null);
        pattern.cursor = if (pattern.cursor) |token| token.next else null;
        assert(pattern.cursor == null or pattern.count != 0);
        return pattern.cursor != null;
    }

    /// C `cobra_prv`: step back one token, false at the start.
    pub fn previous(pattern: *Pattern) bool {
        assert(pattern.count <= std.math.maxInt(u32));
        assert(pattern.cursor == null or pattern.first != null);
        pattern.cursor = if (pattern.cursor) |token| token.previous else null;
        assert(pattern.cursor == null or pattern.count != 0);
        return pattern.cursor != null;
    }

    /// C `cobra_rewind`: put the cursor back on the first token.
    pub fn rewind(pattern: *Pattern) bool {
        assert(pattern.first != null or pattern.count == 0);
        pattern.cursor = pattern.first;
        assert((pattern.cursor != null) == (pattern.count != 0));
        return pattern.cursor != null;
    }

    /// C `cobra_txt`: the current token's text, `""` when there is no cursor.
    pub fn text(pattern: *const Pattern) []const u8 {
        assert(pattern.count <= std.math.maxInt(u32));
        assert(pattern.cursor == null or pattern.cursor.?.text.len <= constants.token_text_max);
        return if (pattern.cursor) |token| token.text else "";
    }

    /// C `cobra_fnm`: the current token's file, `""` when unknown.
    pub fn filename(pattern: *const Pattern) []const u8 {
        assert(pattern.count <= std.math.maxInt(u32));
        assert(pattern.cursor == null or pattern.first != null);
        const token = pattern.cursor orelse return "";
        return token.filename orelse "";
    }

    /// C `cobra_lnr`: the current token's line, 0 without a cursor.
    pub fn line(pattern: *const Pattern) i32 {
        assert(pattern.count <= std.math.maxInt(u32));
        assert(pattern.cursor == null or pattern.cursor.?.line >= 0);
        return if (pattern.cursor) |token| token.line else 0;
    }

    /// C `cobra_typ`: the current token's class, `""` without a cursor.
    pub fn class_name(pattern: *const Pattern) []const u8 {
        assert(pattern.count <= std.math.maxInt(u32));
        assert(pattern.cursor == null or pattern.cursor.?.text.len <= constants.token_text_max);
        return if (pattern.cursor) |token| token.class else "";
    }

    /// C `cobra_lnr`'s sibling for the sequence number, used by `-tok` output.
    pub fn sequence(pattern: *const Pattern) i32 {
        assert(pattern.count <= std.math.maxInt(u32));
        assert(pattern.cursor == null or pattern.cursor.?.sequence >= 0);
        return if (pattern.cursor) |token| token.sequence else 0;
    }

    /// Checks the chain Cobra assumes: ends, length, back links and the
    /// non-decreasing `seq` order `post_process` relies on.
    pub fn validate(pattern: *const Pattern) void {
        assert(pattern.count <= std.math.maxInt(u32));
        if (pattern.first) |first| {
            assert(first.previous == null);
        } else {
            assert(pattern.last == null);
            assert(pattern.count == 0);
        }
        var seen: u32 = 0;
        var prior: ?*Token = null;
        var cursor = pattern.first;
        while (cursor) |token| {
            token.validate();
            assert(token.previous == prior);
            if (prior) |before| {
                assert(before.next == token);
                assert(before.sequence <= token.sequence);
            }
            prior = token;
            cursor = token.next;
            seen += 1;
            assert(seen <= pattern.count);
        }
        assert(seen == pattern.count);
        assert(prior == pattern.last);
    }
};

/// The C name for the same object (`Prim`); kept as an alias so later streams
/// can use whichever name the surrounding code uses without a second type.
pub const Prim = Pattern;

/// Counts tokens from `from` through `upto` inclusive; null when `upto` is not
/// reachable from `from` in the same chain. C `cobra_range` walks until the
/// sequence passes `upto`; a bounded count is the allocation-free equivalent.
pub fn range_count(from: *const Token, upto: *const Token) ?usize {
    assert(from.sequence <= upto.sequence);
    var count: usize = 0;
    var cursor: ?*const Token = from;
    while (cursor) |token| {
        assert(count < constants.token_count_max);
        if (token.sequence > upto.sequence) return null;
        count += 1;
        if (token == upto) return count;
        cursor = token.next;
    }
    return null;
}

/// The `index`-th token of the inclusive range, or null past its end. This is
/// `cobra_range`'s iteration without printing, for output code to drive.
pub fn range_at(from: *const Token, upto: *const Token, index: usize) ?*const Token {
    assert(from.sequence <= upto.sequence);
    var remaining = index;
    var cursor: ?*const Token = from;
    while (cursor) |token| {
        assert(token.sequence >= from.sequence);
        if (token.sequence > upto.sequence) return null;
        if (remaining == 0) return token;
        remaining -= 1;
        cursor = token.next;
    }
    return null;
}

/// `Pre.lex_range` plus `lex_curly`/`lex_roundb`/`lex_bracket`: the per-worker
/// opener stack. One per worker, never allocated after startup.
pub const PrimitiveStack = struct {
    depth: [operator_count]i16 = @splat(0),
    openers: [operator_count][nesting_depth_max]?*Token = @splat(@splat(null)),

    pub fn init() PrimitiveStack {
        assert(operator_count == 3);
        const stack = PrimitiveStack{};
        assert(stack.depth[0] == 0 and stack.depth[1] == 0);
        assert(stack.openers[0][0] == null);
        return stack;
    }

    pub fn depth_for(stack: *const PrimitiveStack, op: Operator) usize {
        assert(@backingInt(op) < operator_count);
        const depth = stack.depth[@backingInt(op)];
        assert(depth >= 0 and depth <= @as(i16, @intCast(nesting_depth_max)));
        return @intCast(depth);
    }

    /// C `single`: set every nesting field from the current counters, then
    /// apply the `Put`/`Lnk` rule for the token's bracket character.
    pub fn place(stack: *PrimitiveStack, token: *Token) Error!void {
        assert(@backingInt(Operator.curly) == 0);
        token.set_depth(.curly, stack.depth[@backingInt(Operator.curly)]);
        token.set_depth(.round, stack.depth[@backingInt(Operator.round)]);
        token.set_depth(.bracket, stack.depth[@backingInt(Operator.bracket)]);
        const kind = token.kind();
        const op = token_mod.operator_of(kind) orelse {
            assert(token_mod.side_of(kind) == null);
            assert(token.jump == null);
            return;
        };
        switch (token_mod.side_of(kind).?) {
            .open => try stack.open(op, token),
            .close => stack.close(op, token),
        }
        assert(token.curly >= 0);
        assert(token.round >= 0 and token.bracket >= 0);
    }

    /// C `Put`: record the opener at the current level, then raise the level.
    fn open(stack: *PrimitiveStack, op: Operator, token: *Token) Error!void {
        const index = @backingInt(op);
        assert(index < operator_count);
        const depth = stack.depth[index];
        assert(depth >= 0 and depth <= @as(i16, @intCast(nesting_depth_max)));
        if (@as(usize, @intCast(depth)) >= nesting_depth_max) {
            return Error.NestingTooDeep;
        }
        stack.openers[index][@intCast(depth)] = token;
        stack.depth[index] = depth + 1;
        assert(stack.openers[index][@intCast(depth)] == token);
        assert(stack.depth[index] == depth + 1);
    }

    /// C `Lnk`: lower the level (never below zero), link to whatever opener is
    /// recorded at the new level, then give the closer the opener's level. The
    /// slot is left in place: that is the C's stale-opener behaviour.
    fn close(stack: *PrimitiveStack, op: Operator, token: *Token) void {
        const index = @backingInt(op);
        assert(index < operator_count);
        const before = stack.depth[index];
        assert(before >= 0 and before <= @as(i16, @intCast(nesting_depth_max)));
        if (before > 0) stack.depth[index] = before - 1;
        const depth: usize = @intCast(stack.depth[index]);
        assert(depth < nesting_depth_max);
        if (stack.openers[index][depth]) |opener| {
            link(opener, token);
        }
        if (token.depth(op) > 0) {
            token.set_depth(op, token.depth(op) - 1);
        }
        assert(token.depth(op) >= 0);
    }

    /// C `sanitycheck`: report non-zero levels as the C imbalance mask
    /// (`1 << CURLY_b`, ...), zero the levels and clear every opener slot.
    pub fn reset(stack: *PrimitiveStack) u8 {
        var imbalance: u8 = 0;
        inline for (0..operator_count) |index| {
            assert(index < operator_count);
            if (stack.depth[index] != 0) {
                imbalance |= @as(u8, 1) << @intCast(index);
                stack.depth[index] = 0;
            }
            for (&stack.openers[index]) |*slot| slot.* = null;
        }
        assert(imbalance < (@as(u8, 1) << operator_count));
        return imbalance;
    }
};

/// C `link`: both ends of a pair point at each other.
pub fn link(opener: *Token, closer: *Token) void {
    assert(opener != closer);
    assert(token_mod.operator_of(opener.kind()) != null);
    assert(token_mod.operator_of(opener.kind()) == token_mod.operator_of(closer.kind()));
    assert(token_mod.side_of(opener.kind()) != token_mod.side_of(closer.kind()));
    opener.jump = closer;
    closer.jump = opener;
    assert(opener.jump == closer);
    assert(closer.jump == opener);
}

/// C `rebind_curly`: recompute `curly` levels over `from..upto` and rebuild the
/// `{}` links. The C keeps its openers in a heap-allocated `JumpTbl` list; a
/// fixed LIFO array of `NDEPTH` slots does the same in bounded memory and turns
/// an impossible-depth input into `error.NestingTooDeep`.
pub fn rebind_curly(from: *Token, upto: *Token) Error!void {
    assert(from.sequence <= upto.sequence);
    var openers: [nesting_depth_max]*Token = undefined;
    var depth: usize = 0;
    var level: i16 = 0;
    var cursor: ?*Token = from;
    while (cursor) |token| : (cursor = token.next) {
        assert(depth <= nesting_depth_max);
        if (token.sequence > upto.sequence) break;
        token.curly = level;
        if (std.mem.eql(u8, token.text, "{")) {
            if (depth >= nesting_depth_max) return Error.NestingTooDeep;
            openers[depth] = token;
            depth += 1;
            level += 1;
        } else if (std.mem.eql(u8, token.text, "}")) {
            level = if (level > 0) level - 1 else 0;
            token.curly = level;
            if (depth > 0) {
                depth -= 1;
                link(openers[depth], token);
            }
        }
        assert(token.curly >= 0 and token.curly <= @as(i16, @intCast(nesting_depth_max)));
    }
    assert(level >= 0);
    assert(depth <= nesting_depth_max);
}
