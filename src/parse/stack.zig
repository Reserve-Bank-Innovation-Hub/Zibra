// SPDX-License-Identifier: Apache-2.0

//! A fixed-capacity stack for the tree walks in `src/parse/`.
//!
//! `cobra_prog.y` walks the statement tree with C recursion
//! (`fix_while`, `mk_fsm`, `dup_tree`, `clr_marks`, `opt_fsm`). Tiger Style
//! replaces recursion with explicit, bounded state, so each walk keeps its
//! pending work here instead of on the C stack. The capacity is compile-time
//! and one instance is a module global: `prep_prog` runs on the single thread
//! that parses, so no walk can be entered twice at once (asserted at entry by
//! the callers that share an instance).
//!
//! The bound is `tree_depth_max` pending frames, which is far above the C
//! stack it replaces: the C frames for the same walks are ~100 bytes each and
//! the process stack is 8 MiB, so the C dies at roughly 80k levels of nesting.
//! Exhaustion is a loud panic naming the limit, never silent truncation.

const std = @import("std");
const assert = std.debug.assert;

/// Pending work frames a tree walk may keep at once. A statement tree deeper
/// than this (a chain of `;` nodes is as deep as the program is long) is
/// rejected by name instead of overrunning a stack.
pub const tree_depth_max: usize = 1 << 16;

/// A stack of `T` with `count_max` slots.
pub fn stack_type(comptime T: type, comptime count_max: usize) type {
    assert(count_max > 0);
    assert(@sizeOf(T) > 0);
    return struct {
        const Self = @This();

        items: [count_max]T = undefined,
        len: usize = 0,

        pub fn push(stack: *Self, item: T) void {
            assert(stack.len <= count_max);
            if (stack.len == count_max) @panic("parse: statement tree deeper than its walk stack");
            stack.items[stack.len] = item;
            stack.len += 1;
        }

        pub fn pop(stack: *Self) ?T {
            assert(stack.len <= count_max);
            if (stack.len == 0) return null;
            stack.len -= 1;
            return stack.items[stack.len];
        }

        pub fn top(stack: *Self) *T {
            assert(stack.len > 0);
            assert(stack.len <= count_max);
            return &stack.items[stack.len - 1];
        }

        pub fn empty(stack: *const Self) bool {
            assert(stack.len <= count_max);
            return stack.len == 0;
        }
    };
}
