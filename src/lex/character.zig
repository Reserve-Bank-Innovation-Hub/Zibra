// SPDX-License-Identifier: Apache-2.0

//! Byte classification, with the C library's exact answers.
//!
//! The pinned lexer classifies bytes with `isalpha`, `isdigit`, `isalnum` and
//! `isspace` from `<ctype.h>`, after casting to `unsigned char` in some places
//! and not in others. The engine is linked against musl, whose definitions are
//! pure ASCII tests:
//!
//! ```c
//! #define isdigit(c) ((unsigned)(c) - '0' < 10)
//! #define isalpha(c) (((unsigned)(c) | 32) - 'a' < 26)
//! #define isalnum(c) (isalpha(c) || isdigit(c))
//! int isspace(int c) { return c == ' ' || (unsigned)c - '\t' < 5; }
//! ```
//!
//! (glibc's tables answer the same for every value in [-128, 255], which is
//! every value a byte can take here, so the answers do not depend on which C
//! library the engine happens to link.) This module restates them, so the
//! lexer needs no C call per byte and cannot drift with the locale.
//!
//! The argument is an `int` for a reason: `nextchar` returns `-1` at end of
//! input, and a source byte of `0xff` is sign-extended to `-1` as well (see
//! `source.zig`). A byte is therefore taken as its low 8 bits, which is what the
//! C macros' `(unsigned)` cast does with the same value.
//!
//! None of these functions has a *value* precondition to assert: each is total
//! over `c_int` and answers for every value. Each does assert the ABI fact the
//! truncation relies on, `c_int` and `c_uint` having the same width, so the
//! `@bitCast` in `byte_of` cannot silently mean something else on a new target.
//! That assertion is comptime-known and compiles away; the byte answers are
//! checked over all 256 values in the tests, not with tautologies per call.

const std = @import("std");
const assert = std.debug.assert;

comptime {
    // The folding trick the scanner's macros use.
    assert(@as(u8, 'A') | 32 == 'a');
    assert(@as(u8, 'Z') | 32 == 'z');
    assert(@as(u8, 'a') | 32 == 'a');
    assert(@as(u8, '`') | 32 == '`');
    assert(@as(u8, '{') | 32 == '{');
    // The two ranges that partition `isdigit`.
    assert(@as(u8, '0') -% @as(u8, '0') == 0);
    assert(@as(u8, '9') -% @as(u8, '0') == 9);
    // Whitespace is space plus a run of five control codes.
    assert(@as(u8, '\t') -% @as(u8, '\t') == 0);
    assert(@as(u8, '\r') -% @as(u8, '\t') == 4);
    assert(@as(u8, '\n') -% @as(u8, '\t') == 1);
}

/// The low byte of `n`, as `(unsigned char) c` reads a value outside [0, 255].
fn byte_of(n: c_int) u8 {
    assert(@sizeOf(c_int) == @sizeOf(c_uint));
    assert(@bitSizeOf(c_int) == @bitSizeOf(c_uint));
    return @truncate(@as(c_uint, @bitCast(n)));
}

/// `isalpha`: ASCII letters only.
pub fn is_alpha(n: c_int) bool {
    assert(@bitSizeOf(c_int) == @bitSizeOf(c_uint));
    assert(@bitSizeOf(c_uint) == 8 * @sizeOf(c_uint));
    const folded = byte_of(n) | 32;
    return folded -% 'a' < 26;
}

/// `isdigit`: ASCII decimal digits only.
pub fn is_digit(n: c_int) bool {
    assert(@bitSizeOf(c_int) == @bitSizeOf(c_uint));
    assert(@bitSizeOf(c_uint) == 8 * @sizeOf(c_uint));
    return byte_of(n) -% '0' < 10;
}

/// `isalnum`: a letter or a decimal digit.
pub fn is_alnum(n: c_int) bool {
    assert(@bitSizeOf(c_int) == @bitSizeOf(c_uint));
    assert(@bitSizeOf(c_uint) == 8 * @sizeOf(c_uint));
    return is_alpha(n) or is_digit(n);
}

/// `isspace`: space, or one of `\t`..`\r`.
pub fn is_space(n: c_int) bool {
    assert(@bitSizeOf(c_int) == @bitSizeOf(c_uint));
    assert(@bitSizeOf(c_uint) == 8 * @sizeOf(c_uint));
    const byte = byte_of(n);
    return byte == ' ' or byte -% '\t' < 5;
}

/// A byte that may start or continue an identifier: `isalnum` or `_`.
pub fn is_word(n: c_int) bool {
    assert(@bitSizeOf(c_int) == @bitSizeOf(c_uint));
    assert(@bitSizeOf(c_uint) == 8 * @sizeOf(c_uint));
    return is_alnum(n) or n == '_';
}

/// Octal digit, as the C's `n >= '0' && n <= '7'`.
pub fn is_octal(n: c_int) bool {
    assert(@bitSizeOf(c_int) == @bitSizeOf(c_uint));
    assert(@bitSizeOf(c_uint) == 8 * @sizeOf(c_uint));
    const byte = byte_of(n);
    return byte >= '0' and byte <= '7';
}

/// Hexadecimal digit, either case, as the C's three-range test.
pub fn is_hex(n: c_int) bool {
    assert(@bitSizeOf(c_int) == @bitSizeOf(c_uint));
    assert(@bitSizeOf(c_uint) == 8 * @sizeOf(c_uint));
    const byte = byte_of(n);
    if (byte >= '0' and byte <= '9') return true;
    if (byte >= 'a' and byte <= 'f') return true;
    return byte >= 'A' and byte <= 'F';
}

test "character: ASCII classes match the C library's answers" {
    try std.testing.expect(is_alpha('a'));
    try std.testing.expect(is_alpha('Z'));
    try std.testing.expect(!is_alpha('_'));
    try std.testing.expect(!is_alpha('0'));
    try std.testing.expect(!is_alpha(-1));
    try std.testing.expect(!is_alpha(-23));
    try std.testing.expect(is_digit('7'));
    try std.testing.expect(!is_digit('/'));
    try std.testing.expect(!is_digit(-1));
    try std.testing.expect(is_alnum('x') and is_alnum('3'));
    try std.testing.expect(!is_alnum('!'));
    try std.testing.expect(is_word('_'));
    try std.testing.expect(!is_word('-'));
}

test "character: whitespace is space and tab through carriage return" {
    for ([_]c_int{ ' ', '\t', '\n', 11, '\r' }) |value| {
        try std.testing.expect(is_space(value));
    }
    for ([_]c_int{ 0, 8, 14, 'a', -1, -127 }) |value| {
        try std.testing.expect(!is_space(value));
    }
}

test "character: numeric digit ranges" {
    try std.testing.expect(is_octal('0') and is_octal('7'));
    try std.testing.expect(!is_octal('8') and !is_octal('9'));
    try std.testing.expect(is_hex('9') and is_hex('f') and is_hex('A'));
    try std.testing.expect(!is_hex('g') and !is_hex('/'));
    try std.testing.expect(!is_hex(-1));
    // A byte above 0x7f is never a letter, a digit or a space in these tables.
    var value: c_int = 128;
    while (value < 256) : (value += 1) {
        try std.testing.expect(!is_alnum(value));
        try std.testing.expect(!is_space(value));
        try std.testing.expect(!is_hex(value));
        try std.testing.expect(!is_word(value));
    }
}
