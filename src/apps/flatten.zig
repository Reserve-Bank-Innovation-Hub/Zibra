// SPDX-License-Identifier: Apache-2.0

//! Module root for `zibra-flatten`: the source with every line joined.
//!
//! The C (`src_app/flatten.c`, 21 lines) prints only the tokens that are not
//! inside `{}`, `()` or `[]` (`curly + round + bracket == 0`), starting a new
//! output line with the source line number whenever the line changes. The
//! comment in the C says this compiled version is faster than
//! `play/flatten.cobra` because it does not fork a shell per line; the port
//! keeps that property — one walk, one `printf` per token, no allocation.

const std = @import("std");
const assert = std.debug.assert;
const token = @import("zibra_checkers").token;

extern fn printf(format: [*c]const u8, ...) c_int;

/// `cobra_main`: the flattening walk, from the head of the list.
pub fn run() void {
    assert(@sizeOf(token.Prim) == 120);
    // The C starts `ln` at 0, so a first token on line 0 would not print a
    // line header. Line numbers start at 1, so the first token always does.
    var line: c_int = 0;
    token.rewind();
    assert(token.at() == token.prim);
    while (token.at()) |current| : (token.next()) {
        if (!outside_delimiters(current)) continue;
        if (current.lnr != line) {
            _ = printf("\n%3d ", @as(c_int, current.lnr));
            line = current.lnr;
        }
        _ = printf("%s ", token.string(current.txt));
    }
    _ = printf("\n");
}

/// `cur->curly + cur->round + cur->bracket == 0`, in the C's `short` arithmetic.
fn outside_delimiters(current: *const token.Prim) bool {
    assert(@sizeOf(c_short) == 2);
    assert(@offsetOf(token.Prim, "curly") == 36);
    assert(@offsetOf(token.Prim, "round") == 38);
    assert(@offsetOf(token.Prim, "bracket") == 40);
    const depth: c_int = @as(c_int, current.curly) + @as(c_int, current.round) +
        @as(c_int, current.bracket);
    return depth == 0;
}
