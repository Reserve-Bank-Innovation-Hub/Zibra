// SPDX-License-Identifier: Apache-2.0

//! Safe accessors for the optional pointer fields of a `Prim`.
//!
//! The expression ABI (`src/pattern/abi.zig`) writes `Prim`'s links as
//! `?*prim`, because the pattern units test them for null. The evaluator walks
//! them as C pointers, and the C let a null link flow into places that only
//! ever see a non-null one (`next` of the last token is null, and every loop
//! stops before dereferencing it). Converting at the boundary keeps the ABI
//! and makes the null case explicit at each site instead of hiding it behind
//! a cast to a non-optional pointer.

const std = @import("std");
const assert = std.debug.assert;
const context = @import("zibra_parse").context;

pub const Prim = context.Prim;

/// `p->nxt`, or null.
pub fn next(p: [*c]const Prim) [*c]Prim {
    assert(p != null);
    return @ptrCast(p.*.nxt);
}

/// `p->prv`, or null.
pub fn prev(p: [*c]const Prim) [*c]Prim {
    assert(p != null);
    return @ptrCast(p.*.prv);
}

/// `p->jmp`, or null.
pub fn jump(p: [*c]const Prim) [*c]Prim {
    assert(p != null);
    return @ptrCast(p.*.jmp);
}

/// `p->bound`, or null.
pub fn bound(p: [*c]const Prim) [*c]Prim {
    assert(p != null);
    return @ptrCast(p.*.bound);
}

/// `p->mbnd[i]`, or null.
pub fn match_bound(p: [*c]const Prim, index: usize) [*c]Prim {
    assert(p != null);
    assert(index < 4);
    return @ptrCast(p.*.mbnd[index]);
}

pub fn set_next(p: [*c]Prim, value: [*c]Prim) void {
    assert(p != null);
    p.*.nxt = @ptrCast(value);
}

pub fn set_prev(p: [*c]Prim, value: [*c]Prim) void {
    assert(p != null);
    p.*.prv = @ptrCast(value);
}

pub fn set_jump(p: [*c]Prim, value: [*c]Prim) void {
    assert(p != null);
    p.*.jmp = @ptrCast(value);
}

pub fn set_bound(p: [*c]Prim, value: [*c]Prim) void {
    assert(p != null);
    p.*.bound = @ptrCast(value);
}
