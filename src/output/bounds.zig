// SPDX-License-Identifier: Apache-2.0

//! Bound-record recycling for the JSON output unit.
//!
//! `cobra_json.c` keeps a file-static free list of `Bound` records and three
//! helpers that walk it.  The C's `clear_bounds` recurses down the token's
//! `bound` chain; the hand-written version walks it iteratively because Tiger
//! Style forbids recursion.  The C clears the child before the parent; the
//! iteration clears the parent first and keeps the child in a local.  The final
//! memory is identical for an acyclic chain.  A cyclic chain overflows the C
//! stack and never terminates here; valid chains are acyclic, so the difference
//! is unreachable.  The free list stays module-private, as the C's `static` was.

const std = @import("std");
const assert = std.debug.assert;
const engine = @import("engine.zig");

/// The C's `static Bound *free_bound;`.
var free_bound: [*c]engine.Bound = null;

/// Returns a bound record to the free list, clearing its links first.
///
/// The C does not check `n`; a null argument is a caller bug and would crash
/// on the first store, so the assertion documents the precondition rather than
/// changing behaviour.
pub export fn put_bound(n: [*c]engine.Bound) void {
    assert(n != null);
    assert(@sizeOf(engine.Bound) >= @sizeOf([*c]engine.Prim));
    n.*.bdef = null;
    n.*.ref = null;
    n.*.aref = null;
    n.*.nxt = free_bound;
    free_bound = n;
}

/// Clears the `bound` chain hanging off a token, iteratively.
///
/// The C recurses: `clear_bounds(b->bound)` then `b->bound = 0`.  The iteration
/// reads the next link before clearing it, so the sequence of stores is the
/// same.  A null token is the C's no-op and is allowed.
pub export fn clear_bounds(b: [*c]engine.Prim) void {
    assert(@sizeOf(engine.Prim) >= @sizeOf([*c]engine.Prim));
    assert(@alignOf(engine.Prim) >= 1);
    var item = b;
    while (item != null) {
        const next = item.*.bound;
        item.*.bound = null;
        item = next;
    }
}

/// Takes a bound record from the free list, allocating when it is empty.
///
/// The C's `emalloc` argument is the caller tag 106; the generated prelude
/// asserts the returned pointer is non-null, and so does this function.
pub export fn get_bound() [*c]engine.Bound {
    assert(@sizeOf(engine.Bound) > 0);
    var n: [*c]engine.Bound = undefined;
    if (free_bound != null) {
        n = free_bound;
        free_bound = n.*.nxt;
    } else {
        n = @ptrCast(@alignCast(engine.emalloc(@sizeOf(engine.Bound), 106)));
    }
    assert(n != null);
    return n;
}
