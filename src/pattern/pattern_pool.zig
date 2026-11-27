// SPDX-License-Identifier: Apache-2.0

//! The pattern pool: every `Pattern` root the engine can hold, reserved once.
//!
//! `types.Pattern` is the owner of one primitive chain (Cobra's
//! `prim`/`plst`/`count`/`cur`). Cobra creates a fresh chain for each pattern
//! set and for each evaluation, allocating the root on demand; the rewrite
//! takes those roots from this pool instead. A `Pattern` is four words, so the
//! production capacity (`constants.pattern_count_max`) is a type the caller
//! instantiates once at startup; nothing is allocated after init.
//!
//! Ownership: the pooled object is the chain root, not the tokens. Tokens come
//! from `token/token_pool.zig`, and their class and file name from
//! `src/owner.zig`'s name table. Destroying a pattern releases only the root
//! and deliberately does not walk the chain; the chain's tokens are owned by
//! whoever filled it and are released through the token pool when the whole
//! worker is finished.
//!
//! Exhaustion is the handled `null` from the pool. `pattern_count_max` (2^21)
//! is an eighth of `memory.static_slot_count_max`, so the production pool is one
//! flat `std.bit_set.Static` free set (256 KiB of masks); the chunked form is
//! kept for a capacity above that budget and exercised by the pattern tests.

const std = @import("std");
const assert = std.debug.assert;
const constants = @import("../constants.zig");
const memory = @import("../memory/pool.zig");
const pool_chunked = @import("../memory/pool_chunked.zig");
const types = @import("../types.zig");

const Pattern = types.Pattern;

/// A pool of `count_max` pattern roots.
pub fn pattern_pool_type(comptime count_max: usize) type {
    assert(count_max > 0);
    assert(count_max <= memory.static_slot_count_max);
    return pattern_pool_over(memory.pool_type(Pattern, count_max), count_max);
}

/// The chunked form, for a capacity above `memory.static_slot_count_max`, and
/// the form that lets tests force several chunks.
pub fn pattern_pool_chunked_type(
    comptime count_max: usize,
    comptime chunk_size_limit: usize,
) type {
    assert(count_max > 0);
    assert(count_max <= std.math.maxInt(u32));
    return pattern_pool_over(
        pool_chunked.pool_type(Pattern, count_max, chunk_size_limit),
        count_max,
    );
}

/// The pool operations every backend shares, so the flat and chunked forms
/// cannot drift apart.
fn pattern_pool_over(comptime Inner: type, comptime count_max: usize) type {
    assert(count_max > 0);
    return struct {
        const Self = @This();

        pool: Inner = .{},

        /// Returns an empty pattern, or null when every root is in use.
        pub fn create(pattern_pool: *Self) ?*Pattern {
            const pattern = pattern_pool.pool.acquire() orelse return null;
            pattern.* = Pattern.init();
            assert(pattern.count == 0);
            assert(pattern_pool.pool.available() < pattern_pool.pool.capacity());
            return pattern;
        }

        /// Returns a root previously handed out by `create`.
        pub fn destroy(pattern_pool: *Self, pattern: *Pattern) void {
            assert(pattern.count <= std.math.maxInt(u32));
            pattern_pool.pool.release(pattern);
            pattern.* = .{};
            assert(pattern.first == null and pattern.last == null);
        }

        pub fn available(pattern_pool: *const Self) usize {
            assert(pattern_pool.pool.available() <= count_max);
            assert(count_max > 0);
            return pattern_pool.pool.available();
        }

        pub fn capacity(pattern_pool: *const Self) usize {
            _ = pattern_pool;
            assert(count_max > 0);
            assert(count_max <= std.math.maxInt(u32));
            return count_max;
        }
    };
}

/// Production capacity from `constants.pattern_count_max`.
pub const PatternPool = pattern_pool_type(constants.pattern_count_max);
