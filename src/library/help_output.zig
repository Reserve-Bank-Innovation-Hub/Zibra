// SPDX-License-Identifier: Apache-2.0

//! The three output forms of the `help` summary.
//!
//! The C summary prints in exactly three shapes: a plain literal line, a
//! two-field row `  %8s  %c %s\n` and the `quit` row ` %c  %8s  %s\n`. Keeping
//! one helper per shape means the text table cannot drift in spacing, and the
//! format strings stay byte-identical to the C's. The arguments are runtime
//! slices of static text, so the table can be a compile-time array that
//! `emit_all` walks once.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");

/// One literal line, printed through `%s`.
pub fn line(bytes: [:0]const u8) void {
    assert(bytes.len > 0);
    assert(bytes.len < abi.max_yytext);
    _ = abi.printf("%s", @as([*c]const u8, @constCast(bytes.ptr)));
}

/// `printf("  %8s  %c %s\n", name, ' ', detail)`.
pub fn row2(name: [:0]const u8, detail: [:0]const u8) void {
    assert(name.len > 0);
    assert(detail.len > 0);
    _ = abi.printf(
        "  %8s  %c %s\n",
        @as([*c]const u8, @constCast(name.ptr)),
        @as(c_int, ' '),
        @as([*c]const u8, @constCast(detail.ptr)),
    );
}

/// `printf(" %c  %8s  %s\n", letter, name, detail)`.
pub fn row3(letter: c_int, name: [:0]const u8, detail: [:0]const u8) void {
    assert(letter > 0);
    assert(name.len > 0);
    assert(detail.len > 0);
    _ = abi.printf(
        " %c  %8s  %s\n",
        letter,
        @as([*c]const u8, @constCast(name.ptr)),
        @as([*c]const u8, @constCast(detail.ptr)),
    );
}
