// SPDX-License-Identifier: Apache-2.0

//! The two printing helpers the C checkers share, in hand-written Zig.
//!
//! `cobra_tag` and `cobra_range` live in `cobra_prim.c` and were used by
//! `igrep`, `lf` and `float`. They are two `printf` loops over tokens that
//! already exist, so a port would rather not run them through the translated
//! unit: this file is the same text, printed from the same token fields.
//!
//! Neither function moves the walk cursor. `cobra_tag` sets the cursor to its
//! argument, prints, and restores it; the port reads the token directly, so
//! the cursor is not touched at all.

const std = @import("std");
const assert = std.debug.assert;
const token = @import("token.zig");

extern fn printf(format: [*c]const u8, ...) c_int;

/// `cobra_tag(q)`: `base_name(q):line(q): `.
pub fn tag(which: *const token.Prim) void {
    assert(@intFromPtr(which) != 0);
    assert(@offsetOf(token.Prim, "lnr") == 24);
    _ = printf("%s:%d: ", token.base_name_of(which), @as(c_int, token.line_of(which)));
}

/// `cobra_range(a, b)`: every token from `a` to `b` inclusive (`seq` order),
/// each followed by one space.
///
/// The C walks `q->nxt` while `q->seq <= b->seq`, so it depends on the list
/// being in `seq` order and stops at the first token past `b`. A `b` that is
/// not in the list would walk to the end and then read through null; the port
/// stops at the end of the list and dies the way the C does.
pub fn range(from: *const token.Prim, to: *const token.Prim) void {
    assert(@intFromPtr(from) != 0);
    assert(@intFromPtr(to) != 0);
    assert(@offsetOf(token.Prim, "seq") == 28);
    var scan: ?*const token.Prim = from;
    while (scan) |current| : (scan = current.nxt) {
        if (current.seq > to.seq) return;
        _ = printf("%s ", token.string(current.txt));
    }
    token.die_like_c();
}
