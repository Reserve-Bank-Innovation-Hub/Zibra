// SPDX-License-Identifier: Apache-2.0

//! Module root for `zibra-ident_length`: one line per identifier.
//!
//! The C (`src_app/ident_length.c`, 16 lines) rewinds to `prim` and prints
//! `len`, text, file and line for every `ident` token. It is a pure report of
//! what the lexer recorded, so the port is the same walk and one `printf`.

const std = @import("std");
const assert = std.debug.assert;
const token = @import("zibra_checkers").token;

extern fn printf(format: [*c]const u8, ...) c_int;

/// `cobra_main`: report every identifier from the head of the list.
pub fn run() void {
    assert(@sizeOf(token.Prim) == 120);
    token.rewind();
    assert(token.at() == token.prim);
    while (token.at()) |current| : (token.next()) {
        if (!token.of_type("ident")) continue;
        report(current);
    }
}

/// The C's `printf("%d\t%s\t%s:%d\n", cur->len, cur->txt, cur->fnm, cur->lnr)`.
///
/// `cur->len` is a `short` and `cur->lnr` an `int`; both travel through the
/// varargs list as `int`, which is what the casts say.
fn report(current: *const token.Prim) void {
    assert(@sizeOf(c_short) == 2);
    assert(@sizeOf(c_int) == 4);
    assert(current.len >= 0);
    _ = printf("%d\t%s\t%s:%d\n", @as(c_int, current.len), token.string(current.txt), //
        token.string(current.fnm), @as(c_int, current.lnr));
}
