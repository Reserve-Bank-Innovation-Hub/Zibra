// SPDX-License-Identifier: Apache-2.0

//! The token pool: every token the engine will ever hold, reserved once.
//!
//! Cobra allocates a `Prim` and a copy of its text on every lexer step and
//! frees them in `recycle_token`. Tiger Style forbids allocation after startup,
//! so the rewrite reserves `constants.token_count_max` token slots before
//! tokenizing and only ever acquires and releases them. Exhaustion is the
//! handled `null` from the pool, never a crash.
//!
//! Ownership and lifetime: the pool owns the `Token` records, not their text.
//! `Token.text`, `.class` and `.filename` are slices borrowed from the lexer's
//! source buffer and must outlive every token that points at them. Releasing a
//! token clears the record, which is the rewrite's replacement for the C
//! `memset(w, 0, sizeof(Prim))`; unlike C we do not keep the text buffer,
//! because no buffer was copied in the first place.
//!
//! Capacity is fixed at comptime so the tests can use a handful of slots;
//! `TokenPool` below is the production instantiation sized by
//! `constants.zig`. Slots come from `memory/pool_chunked.zig`, which composes
//! foundation pools because a single `memory.pool_type` free set is limited to
//! 65,535 slots while `token_count_max` is 4,194,304.

const std = @import("std");
const assert = std.debug.assert;
const constants = @import("../constants.zig");
const pool_chunked = @import("../memory/pool_chunked.zig");
const token_mod = @import("token.zig");

const Token = token_mod.Token;

/// A pool of `count_max` tokens, created empty (all slots free).
pub fn token_pool_type(comptime count_max: usize) type {
    assert(count_max > 0);
    assert(pool_chunked.chunk_size_max > 0);
    return token_pool_chunked_type(count_max, pool_chunked.chunk_size_max);
}

/// The chunk-size-parameterised form, so tests can force several chunks.
pub fn token_pool_chunked_type(
    comptime count_max: usize,
    comptime chunk_size_limit: usize,
) type {
    assert(count_max > 0);
    assert(count_max <= std.math.maxInt(u32));
    const Inner = pool_chunked.pool_type(Token, count_max, chunk_size_limit);
    return struct {
        const Self = @This();

        pool: Inner = .{},

        /// Returns a cleared token, or null when every slot is in use.
        pub fn acquire(token_pool: *Self) ?*Token {
            const token = token_pool.pool.acquire() orelse return null;
            token.* = .{};
            assert(token.next == null and token.previous == null);
            assert(token_pool.pool.in_use > 0);
            return token;
        }

        /// Clears and returns a token previously handed out by `acquire`.
        pub fn release(token_pool: *Self, token: *Token) void {
            assert(token.text.len <= constants.token_text_max);
            token_pool.pool.release(token);
            token.* = .{};
            assert(token.jump == null and token.bound == null);
        }

        pub fn available(token_pool: *const Self) usize {
            assert(token_pool.pool.in_use <= count_max);
            assert(count_max > 0);
            return token_pool.pool.available();
        }

        pub fn capacity(token_pool: *const Self) usize {
            _ = token_pool;
            assert(count_max > 0);
            assert(count_max <= std.math.maxInt(u32));
            return count_max;
        }
    };
}

/// Production capacity: every token of the largest accepted input, across all
/// workers, from `constants.token_count_max`.
pub const TokenPool = token_pool_type(constants.token_count_max);
