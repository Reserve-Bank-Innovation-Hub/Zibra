// SPDX-License-Identifier: Apache-2.0

//! Bounded, re-entrant work stacks for the evaluator's iterative walks.
//!
//! Tiger Style forbids recursion, so every walk that the C expressed as a
//! recursive call keeps its pending work here. The storage is one
//! thread-local array per element type, shared by every nesting of the same
//! walk: a `begin` records the current top, the walk pushes and pops above it,
//! and `finish` restores it. That is what makes the walks re-entrant — a
//! `print` inside the argument list of another `print`, or a function call
//! inside an array index, starts its own region above the outer one instead of
//! overwriting it.
//!
//! The capacity is `frames_max` frames in total per thread, not per walk. The
//! engine caps an inline program line at 2048 bytes, so a single expression
//! tree cannot be deeper than a few hundred nodes; 8k frames leave room for
//! dozens of nested walks at that size. Exhaustion is a loud panic naming the
//! limit, never silent truncation or a corrupted result.
//!
//! The storage is thread-local because workers evaluate in parallel and share
//! one statement tree; a plain module global would let two workers push onto
//! the same stack.

const std = @import("std");
const assert = std.debug.assert;

/// Frames all walks of one thread may hold at once.
pub const frames_max: usize = 8192;

/// A stack of `T` with `frames_max` slots per thread.
pub fn stack(comptime T: type) type {
    assert(@sizeOf(T) > 0);
    assert(frames_max > 0);
    return struct {
        const Self = @This();

        threadlocal var items: [frames_max]T = undefined;
        threadlocal var used: usize = 0;

        /// Index of this walk's first free frame.
        base: usize,

        /// Reserves a region above the caller's frames.
        pub fn begin() Self {
            assert(used <= frames_max);
            return .{ .base = used };
        }

        pub fn push(walk: *Self, item: T) void {
            assert(walk.base <= used);
            if (used == frames_max) @panic("eval: walk stack deeper than its bound");
            items[used] = item;
            used += 1;
        }

        pub fn pop(walk: *Self) ?T {
            assert(walk.base <= used);
            if (used == walk.base) return null;
            used -= 1;
            return items[used];
        }

        /// Releases the region; every walk ends with this.
        pub fn finish(walk: *Self) void {
            assert(walk.base <= used);
            used = walk.base;
            assert(walk.base == used);
        }
    };
}
