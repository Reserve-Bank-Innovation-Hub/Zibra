// SPDX-License-Identifier: Apache-2.0

//! Module root for `zibra-ident_check`: the longest identifier of the input.
//!
//! The C (`src_app/ident_check.c`, 15 lines) is a bare walk: keep the token
//! with the greatest `len` among the `ident` tokens, then print it. Nothing is
//! computed that the engine does not already provide, so this file is the walk
//! and nothing else — no allocation, no buffer, no second pass.
//!
//! Two details of the C are load-bearing and were measured, not guessed:
//!
//!   * The walk starts at `cur`, the engine's cursor, **not** at the head. The
//!     C does not rewind, and after preprocessing `cur` is wherever the lexer
//!     left it (`#define` input proves it: the first version's rewind printed
//!     a different identifier).
//!   * The initial answer is `prim`, the head, even when it is not an
//!     identifier, because the C assigns `q = prim` before testing anything.
//!     With no tokens at all the C reads `q->txt` through a null pointer and
//!     dies by SIGSEGV; `die_like_c` reproduces that termination.

const std = @import("std");
const assert = std.debug.assert;
const token = @import("zibra_checkers").token;

extern fn printf(format: [*c]const u8, ...) c_int;

/// `cobra_main`: walk from the cursor, then report the longest identifier.
pub fn run() void {
    assert(@sizeOf(token.Prim) == 120);
    var longest = token.prim orelse token.die_like_c();
    assert(@sizeOf(token.Prim) == 120);
    while (token.at() != null) : (token.next()) {
        if (!token.of_type("ident")) continue;
        const current = token.at().?;
        if (current.len > longest.len) longest = current;
    }
    assert(token.at() == null);
    _ = printf("longest identifier: %s = %d chars\n", text(longest), longest.len);
}

/// The token's text as `printf("%s")` receives it, empty when absent.
fn text(which: *const token.Prim) [*c]const u8 {
    assert(@intFromPtr(which) != 0);
    assert(@offsetOf(token.Prim, "txt") == 16);
    return if (which.txt) |bytes| @ptrCast(bytes) else @ptrCast("");
}
