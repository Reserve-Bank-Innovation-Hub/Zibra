// SPDX-License-Identifier: Apache-2.0

//! The token pool: every token the engine will ever hold, reserved once.
//!
//! Cobra allocates a `Prim` and a copy of its text on every lexer step and
//! frees them in `recycle_token`. Tiger Style forbids allocation after startup,
//! so the rewrite reserves `constants.token_count_max` token slots before
//! tokenizing and only ever acquires and releases them. Exhaustion is the
//! handled `null` from the pool, never a crash.
//!
//! Ownership, in full: the pool owns the `Token` records and nothing else.
//! `Token.text` borrows the lexer's source buffer and must not outlive it;
//! `Token.class` and `Token.filename` are interned in `src/owner.zig`'s name
//! table, which `acquire_interned` is the production path through. Releasing a
//! token clears the record, which is the rewrite's replacement for the C
//! `memset(w, 0, sizeof(Prim))`; unlike C we do not keep a text buffer, because
//! no buffer was copied in the first place. `src/owner.zig`'s table is the
//! authority; this file only obeys it.
//!
//! Capacity is fixed at comptime so the tests can use a handful of slots;
//! `TokenPool` below is the production instantiation sized by
//! `constants.zig`. `token_count_max` (2^22) is a quarter of
//! `memory.static_slot_count_max`, so the production pool is one flat
//! `std.bit_set.Static` free set (512 KiB of masks) with no chunk scan. The
//! chunked form is kept for a capacity above that budget and is exercised by
//! the tests at small chunk sizes.

const std = @import("std");
const assert = std.debug.assert;
const constants = @import("../constants.zig");
const memory = @import("../memory/pool.zig");
const pool_chunked = @import("../memory/pool_chunked.zig");
const owner = @import("../owner.zig");
const types = @import("../types.zig");

const Token = types.Token;

/// A pool of `count_max` tokens, created empty (all slots free).
pub fn token_pool_type(comptime count_max: usize) type {
    assert(count_max > 0);
    assert(count_max <= memory.static_slot_count_max);
    return token_pool_over(memory.pool_type(Token, count_max), count_max);
}

/// The chunked form, for a capacity above `memory.static_slot_count_max`, and
/// the form that lets tests force several chunks.
pub fn token_pool_chunked_type(
    comptime count_max: usize,
    comptime chunk_size_limit: usize,
) type {
    assert(count_max > 0);
    assert(count_max <= std.math.maxInt(u32));
    return token_pool_over(
        pool_chunked.pool_type(Token, count_max, chunk_size_limit),
        count_max,
    );
}

/// The pool operations every backend shares, so the flat and chunked forms
/// cannot drift apart.
fn token_pool_over(comptime Inner: type, comptime count_max: usize) type {
    assert(count_max > 0);
    return struct {
        const Self = @This();

        pool: Inner = .{},

        /// Returns a cleared token, or null when every slot is in use.
        pub fn acquire(token_pool: *Self) ?*Token {
            const token = token_pool.pool.acquire() orelse return null;
            token.* = .{};
            assert(token.next == null and token.previous == null);
            assert(token_pool.pool.available() < token_pool.pool.capacity());
            return token;
        }

        /// The production path: takes a slot and interns the class and file
        /// name, then clears the slot again on an intern failure so a caller's
        /// error never leaks capacity. `text` stays borrowed from the source.
        pub fn acquire_interned(
            token_pool: *Self,
            names: *owner.NameTable,
            text: []const u8,
            class: []const u8,
            filename: ?[]const u8,
            line: i32,
            sequence: i32,
        ) owner.Error!?*Token {
            assert(text.len <= constants.token_text_max);
            const token = token_pool.acquire() orelse return null;
            token.* = owner.intern_token(names, text, class, filename, line, sequence) catch |err| {
                token_pool.release(token);
                return err;
            };
            assert(owner.holds(names, token.class));
            assert(token.next == null and token.previous == null);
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
            assert(token_pool.pool.available() <= count_max);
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
