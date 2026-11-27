// SPDX-License-Identifier: Apache-2.0

//! The primitive pattern compiler: Cobra's `Put`/`Lnk` brackets, reshaped.
//!
//! `cobra_prim.c:single` walks one token at a time and keeps a per-worker
//! opener stack (`Pre.lex_range` plus `lex_curly`/`lex_roundb`/`lex_bracket`):
//! an opener is recorded at its level and raises the level (`Put`), a closer
//! lowers the level and links to whatever opener sits there (`Lnk`). Later
//! passes walk the chain and jump over balanced spans, which is why the
//! nesting levels and the `jmp` links are data rather than a separate tree.
//!
//! This file owns two things that are algorithms, not types:
//!
//!   * `PrimitiveStack`, the per-worker opener stack replacing `Pre.lex_range`
//!     and the `Put`/`Lnk` macros, including Cobra's `sanitycheck` imbalance
//!     mask.
//!   * `rebind_curly`, the part of the C's tree repair that acts only on
//!     tokens, plus `range_count`/`range_at`, the allocation-free form of
//!     `cobra_range` for output code to drive.
//!
//! The shared records themselves (`Token`, `Pattern`, the operator and kind
//! enums) live in `src/types.zig` and are imported: stream 1a declared them
//! here and re-exported them, which is exactly the duplication stream 0.5
//! removed.
//!
//! Layout facts that a later stream must preserve:
//!
//!   * `Operator` values 0, 1, 2 are `CURLY_b`, `ROUND_b`, `BRACKET_b`; the
//!     opener stack is indexed by them and `reset` returns the C imbalance
//!     bitmask `1 << operator`.
//!   * Each opener column has exactly `nesting_depth_max` (C `NDEPTH`) slots,
//!     indexed by the level *before* the opener increments it.
//!   * A closer does not clear the slot it used. Cobra's `Lnk`, therefore, can
//!     link an extra closer at level 0 to the most recent stale opener; this
//!     file reproduces that (see the property test), because `cobra_cfg.c` and
//!     `cobra_eval.c` were written against it.
//!
//! `try_fix`/`fix_imbalance` are not here: they need the file registry
//! (`Files`) and the type table, which belong to a later stream.

const std = @import("std");
const assert = std.debug.assert;
const constants = @import("../constants.zig");
const types = @import("../types.zig");

const Token = types.Token;
const Operator = types.Operator;

/// C `NDEPTH` as this module names it; the limit itself lives in
/// `constants.zig` and is re-exported by `types.zig`.
pub const nesting_depth_max: usize = types.nesting_depth_max;

/// Number of bracket families, re-exported for the opener-stack arithmetic.
pub const operator_count: usize = types.operator_count;

/// Handled failure replacing the C's silent link loss past `NDEPTH`.
pub const Error = error{NestingTooDeep};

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
        const op = types.operator_of(kind) orelse {
            assert(types.side_of(kind) == null);
            assert(token.jump == null);
            return;
        };
        switch (types.side_of(kind).?) {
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
    assert(types.operator_of(opener.kind()) != null);
    assert(types.operator_of(opener.kind()) == types.operator_of(closer.kind()));
    assert(types.side_of(opener.kind()) != types.side_of(closer.kind()));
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
