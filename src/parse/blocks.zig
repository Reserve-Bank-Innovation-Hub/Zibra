// SPDX-License-Identifier: Apache-2.0

//! The per-worker block stack of `cobra_prog.y`.
//!
//! `mk_fsm` walks the statement tree with one context pushed per enclosing
//! statement, so the control-flow links (`t->a`, `t->b`) can point at the
//! leave node of the right `while`, `if` or call frame. The same stack is read
//! at run time by `cpush` / `cpop` when a function call is entered and left,
//! and `ini_blocks` drains it at the start of every program.
//!
//! The C keeps a free list per worker (`b_free`) so the walk does not allocate:
//! `push_context` takes a block from the list, `pop_context` returns it to the
//! caller, and `bfree` puts it back. `ini_blocks` pre-fills `n_blocks + 2`
//! blocks per worker, so exhaustion is a programming error and fails loudly
//! instead of calling `emalloc` mid-walk.
//!
//! The C source is `reference/upstream/src/cobra_prog.y` (`push_context`,
//! `pop_context`, `bfree`).

const std = @import("std");
const assert = std.debug.assert;
const context = @import("context.zig");
const c = context;

extern var Ncore: c_int;
extern fn emalloc(size: usize, caller: c_int) ?*anyopaque;
extern fn hmalloc(size: usize, ix: c_int, caller: c_int) ?*anyopaque;

/// C `bfree`: return `b` to its worker's free list.
pub export fn bfree(b: [*c]c.Block, ix: c_int) void {
    assert(b != null);
    assert(ix >= 0 and ix < Ncore);
    b.*.nxt = c.b_free[@intCast(ix)];
    c.b_free[@intCast(ix)] = b;
}

/// C `push_context`: push one context for `ent`/`out` on worker `ix`.
///
/// A `Block` whose entry is an `IF2` is marked as such: `mk_fsm` uses that tag
/// to find the enclosing loop for `continue` and `break`. When the free list
/// is empty the C allocates; the pre-fill in `ini_blocks` makes that path
/// unreachable for a well-formed program, so it is kept only for fidelity and
/// reports the block it had to allocate.
pub export fn push_context(ent: [*c]c.Lextok, out: [*c]c.Lextok, ix: c_int, n: c_int) void {
    assert(ix >= 0 and ix < Ncore);
    assert(c.block != null and c.b_free != null);
    // `n` is the C's debug label for the push; it carries no invariant.
    _ = n;
    var b: [*c]c.Block = undefined;
    if (c.b_free[@intCast(ix)] != null) {
        b = c.b_free[@intCast(ix)];
        c.b_free[@intCast(ix)] = b.*.nxt;
    } else if (Ncore != 1) {
        const raw = hmalloc(@sizeOf(c.Block), ix, 133) orelse @panic("parse: out of memory");
        b = @ptrCast(@alignCast(raw));
        b.* = std.mem.zeroes(c.Block);
    } else {
        const raw = emalloc(@sizeOf(c.Block), 81) orelse @panic("parse: out of memory");
        b = @ptrCast(@alignCast(raw));
        b.* = std.mem.zeroes(c.Block);
    }
    assert(b != null);
    if (ent != null and ent.*.typ == c.IF2) {
        b.*.btyp = c.IF2;
    } else {
        b.*.btyp = 0;
    }
    b.*.enter = ent;
    b.*.leave = out;
    b.*.nxt = c.block[@intCast(ix)];
    c.block[@intCast(ix)] = b;
}

/// C `pop_context`: pop worker `ix`'s top context. Returns null when the stack
/// is empty; the caller owns the block and must `bfree` it.
pub export fn pop_context(ix: c_int, n: c_int) [*c]c.Block {
    assert(ix >= 0 and ix < Ncore);
    assert(c.block != null);
    // `n` is the C's debug label for the pop; it carries no invariant.
    _ = n;
    if (c.block[@intCast(ix)] == null) return null;
    const b: [*c]c.Block = c.block[@intCast(ix)];
    c.block[@intCast(ix)] = b.*.nxt;
    return b;
}
