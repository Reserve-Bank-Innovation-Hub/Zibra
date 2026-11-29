// SPDX-License-Identifier: Apache-2.0

//! The `PrimStack` shadow stack and the brace/bracket level tracking. The C's
//! `move2free`, `clr_stacks`, `get_prim`, `mark_prim`, `check_match`,
//! `push_prim`, `pop_prim` and `check_level`.
//!
//! The stack records which explicit braces, brackets and parentheses the engine
//! has seen. The snapshots keep one stack per active state so a state's level
//! survives a transition. The C's comments call the snapshots "shadow structs";
//! the port keeps the same two lists and the same ordering.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");

/// Appends a whole stack to the worker's free list. The C's `move2free`.
pub fn move2free(n: [*c]abi.PrimStack, ix: c_int) void {
    assert(ix >= 0 and ix < abi.Ncore);
    assert(n == null or @intFromPtr(n) != 0);
    if (n == null) return;
    var tail = n;
    while (tail.*.nxt != null) tail = tail.*.nxt;
    tail.*.nxt = abi.thrl[@intCast(ix)].prim_free;
    abi.thrl[@intCast(ix)].prim_free = n;
}

/// Drops the worker's stack and clears every active state's snapshot. The C's
/// `clr_stacks`.
pub fn clr_stacks(ix: c_int) void {
    move2free(abi.thrl[@intCast(ix)].prim_stack, ix);
    abi.thrl[@intCast(ix)].prim_stack = null;
    var entry = abi.thrl[@intCast(ix)].curstates[@intCast(abi.thrl[@intCast(ix)].current)];
    while (entry != null) : (entry = entry.*.nxt) {
        const d = entry.*.s.*.seq;
        assert(d >= 0 and d <= abi.seq);
        assert(abi.thrl[@intCast(ix)].snapshot[@intCast(d)] != null);
        abi.thrl[@intCast(ix)].snapshot[@intCast(d)].*.p = null;
        abi.thrl[@intCast(ix)].snapshot[@intCast(d)].*.n = 0;
    }
}

/// Takes a record from the free list or allocates one. The C's `get_prim`.
pub fn get_prim(ix: c_int) [*c]abi.PrimStack {
    assert(ix >= 0 and ix < abi.Ncore);
    var n: [*c]abi.PrimStack = null;
    if (abi.thrl[@intCast(ix)].prim_free != null) {
        n = abi.thrl[@intCast(ix)].prim_free;
        n.*.type = 0;
        n.*.i_state = 0;
        abi.thrl[@intCast(ix)].prim_free = abi.thrl[@intCast(ix)].prim_free.*.nxt;
    } else {
        n = abi.alloc_obj(abi.PrimStack, ix, 109);
    }
    n.*.t = abi.thrl[@intCast(ix)].q_now;
    return n;
}

/// Marks the top stack entry and the matching snapshot. The C's `mark_prim`.
pub fn mark_prim(d: c_int, m: c_int, ix: c_int) void {
    abi.thrl[@intCast(ix)].prim_stack.*.type |= @intCast(m);
    assert(d >= 0 and d <= abi.seq);
    assert(abi.thrl[@intCast(ix)].snapshot[@intCast(d)].*.p != null);
    abi.thrl[@intCast(ix)].snapshot[@intCast(d)].*.p.*.type |= @intCast(m);
}

/// Reconciles a popped snapshot's type with the previous match. The C's
/// `check_match`.
pub fn check_match(d: c_int, m: c_int, old: c_int, ix: c_int) c_int {
    assert(d >= 0 and d <= abi.seq);
    if (abi.thrl[@intCast(ix)].snap_pop[@intCast(d)].*.p == null) {
        if (abi.verbose != 0) {
            _ = abi.fprintf(abi.stderr(), "assert fails: snap_pop[d]->p == NULL\n");
        }
        return old;
    }
    const found = abi.thrl[@intCast(ix)].snap_pop[@intCast(d)].*.p.*.type &
        @as(c_uint, @intCast(m));
    if ((found == @as(c_uint, @intCast(m))) != (old == 0)) {
        if (abi.verbose != 0) {
            _ = abi.printf(
                "\n%s:%d: MATCH  new: %s <%d>  old: %s <%d>  -- %d %d --)\n",
                abi.opt_str(abi.thrl[@intCast(ix)].q_now.*.fnm),
                abi.thrl[@intCast(ix)].q_now.*.lnr,
                if (found != 0) abi.cstr("match ") else abi.cstr("mismatch"),
                abi.thrl[@intCast(ix)].snap_pop[@intCast(d)].*.p.*.type,
                if (old != 0) abi.cstr("mismatch") else abi.cstr("match"),
                abi.thrl[@intCast(ix)].prim_free.*.i_state,
                d,
                @as(c_int, 1) << @intCast(d),
            );
        }
        return if (found != 0) 0 else 1;
    }
    return old;
}

/// Pushes a fresh stack entry and a shadow entry for each active state. The C's
/// `push_prim`.
pub fn push_prim(ix: c_int) void {
    var n = get_prim(ix);
    n.*.nxt = abi.thrl[@intCast(ix)].prim_stack;
    abi.thrl[@intCast(ix)].prim_stack = n;
    var entry = abi.thrl[@intCast(ix)].curstates[@intCast(abi.thrl[@intCast(ix)].current)];
    while (entry != null) : (entry = entry.*.nxt) {
        if (entry.*.s == null) {
            _ = abi.fprintf(abi.stderr(), "push_prim: error\n");
            continue;
        }
        const d = entry.*.s.*.seq;
        assert(d >= 0 and d <= abi.seq);
        n = get_prim(ix);
        n.*.nxt = abi.thrl[@intCast(ix)].snapshot[@intCast(d)].*.p;
        abi.thrl[@intCast(ix)].snapshot[@intCast(d)].*.p = n;
        abi.thrl[@intCast(ix)].snapshot[@intCast(d)].*.n += 1;
        if (abi.verbose != 0) {
            _ = abi.printf("Push_prim %s >>> %d\n", abi.opt_str(n.*.t.*.txt), d);
        }
    }
}

/// Pops the top stack entry and each active state's shadow entry. The C's
/// `pop_prim`.
pub fn pop_prim(ix: c_int) void {
    var n = abi.thrl[@intCast(ix)].prim_stack;
    if (n == null) return;
    abi.thrl[@intCast(ix)].prim_stack = n.*.nxt;
    n.*.nxt = abi.thrl[@intCast(ix)].prim_free;
    abi.thrl[@intCast(ix)].prim_free = n;
    var entry = abi.thrl[@intCast(ix)].curstates[@intCast(abi.thrl[@intCast(ix)].current)];
    while (entry != null) : (entry = entry.*.nxt) {
        if (entry.*.s == null) {
            _ = abi.fprintf(abi.stderr(), "pop_prim:%d: error\n", ix);
            continue;
        }
        const d = entry.*.s.*.seq;
        assert(d >= 0 and d <= abi.seq);
        n = abi.thrl[@intCast(ix)].snapshot[@intCast(d)].*.p;
        if (n != null) {
            abi.thrl[@intCast(ix)].snapshot[@intCast(d)].*.p = n.*.nxt;
            abi.thrl[@intCast(ix)].snap_pop[@intCast(d)].*.p = n;
            abi.thrl[@intCast(ix)].snapshot[@intCast(d)].*.n -= 1;
            if (abi.verbose != 0) {
                _ = abi.printf("Pop_prim %s <<< %d\n", abi.opt_str(n.*.t.*.txt), d);
            }
        }
    }
}

/// Tracks a brace, bracket or parenthesis and returns 2 for an explicit close,
/// 1 for a plain close and 0 otherwise. The C's `check_level`.
pub fn check_level(ix: c_int) c_int {
    assert(ix >= 0 and ix < abi.Ncore);
    var rv: c_int = 0;
    const first = abi.thrl[@intCast(ix)].q_now.*.txt;
    if (first == null) return 0;
    switch (first.?[0]) {
        '}', ')', ']' => {
            if (abi.thrl[@intCast(ix)].prim_stack == null or
                abi.thrl[@intCast(ix)].prim_stack.*.t == null) return rv;
            if (abi.thrl[@intCast(ix)].prim_stack.*.t.*.jmp == abi.thrl[@intCast(ix)].q_now) {
                rv = 2;
            } else {
                rv = 1;
            }
            pop_prim(ix);
        },
        '{', '(', '[' => push_prim(ix),
        else => {},
    }
    return rv;
}
