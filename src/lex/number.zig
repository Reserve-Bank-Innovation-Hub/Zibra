// SPDX-License-Identifier: Apache-2.0

//! Numeric literals, and the five classes the engine distinguishes.
//!
//! The pinned lexer does not validate numbers; it splits them into families and
//! hands the text on. The families are `const_int` (`42`), `const_flt` (`.5`,
//! `1.`, `1e9`, `1.5f`), `const_oct` (`017`, but a bare `0` stays
//! `const_int`), `const_hex` (`0xFF`) and `const_bin` (`0b1010`). Only the last
//! is C++-map data, and `1'000` digit separators likewise: both are gated on
//! the map's `Numbers` flags (`src/lang/engine_map.zig`), exactly where the C
//! gates them on the `cplusplus` global.
//!
//! The C is one 100-line function with two `goto`s into the middle of a loop.
//! Here it is three: the leading-`0` families, the decimal loop with its
//! exponent and fraction states, and the suffix run. No state is shared, so no
//! `goto` is needed; the shapes of the results are unchanged, including the
//! details that look accidental:
//!
//!   * A `0` followed by `.` is a float whose text starts `0.`; a leading `.`
//!     is a float whose text starts `.`.
//!   * `1e` with no digits after the exponent is still a float, class
//!     `const_flt`, because the class is decided before the digits are counted.
//!   * `1f` is not a suffix in `const_int`, but `1.0f` is in `const_flt`; and
//!     `0x1f` keeps the `f` because the hex loop consumed it.
//!   * One character past the literal is always pushed back, even at end of
//!     input, because the loop that decides the suffix does that unconditionally.
//!
//! Bounds: a literal is truncated at the engine's text limit by `source.append`
//! (2048 bytes), which is the C's `append_char` behaviour; the scan itself is
//! bounded by end of input.

const std = @import("std");
const assert = std.debug.assert;
const token_class = @import("zibra_token_class");
const character = @import("character.zig");
const engine = @import("engine.zig");
const source = @import("source.zig");
const profile_mod = @import("zibra_profile");

/// Class of the literal that starts at `c`, already consumed.
pub fn scan(cid: c_int, c: c_int) token_class.TokenClass {
    assert(cid >= 0);
    assert(c >= -128 and c <= 127);
    assert(character.is_digit(c) or c == '.');
    source.set_text("", cid);
    const m = source.append(c, 0, cid);
    if (c == '.') return decimal(cid, m, .const_flt);
    assert(m == 1);
    if (c == '0') return leading_zero(cid, m);
    return decimal(cid, m, .const_int);
}

/// The C's `goto F` state after `0`: a fraction follows, so it is a float.
fn leading_zero(cid: c_int, m_start: c_int) token_class.TokenClass {
    assert(cid >= 0);
    assert(m_start >= 1);
    const profile = profile_mod.for_run();
    var m = m_start;
    const n = source.nextchar(cid);
    if (n == '.') {
        m = source.append(n, m, cid);
        return decimal(cid, m, .const_flt);
    }
    if (profile.binary_literals and (n == 'b' or n == 'B')) {
        m = source.append(n, m, cid);
        return based(cid, m, .const_bin);
    }
    if (n == 'x' or n == 'X') {
        m = source.append(n, m, cid);
        return based(cid, m, .const_hex);
    }
    return octal(cid, m, n);
}

/// `0b`/`0B` and `0x`/`0X` bodies: the digits of the family, then a suffix.
fn based(cid: c_int, m_start: c_int, class: token_class.TokenClass) token_class.TokenClass {
    assert(cid >= 0);
    assert(class == .const_bin or class == .const_hex);
    const profile = profile_mod.for_run();
    var m = m_start;
    var n = source.nextchar(cid);
    while (digit_in_family(n, class) or (profile.digit_separators and n == '\'')) {
        m = source.append(n, m, cid);
        n = source.nextchar(cid);
    }
    m = integer_suffix(cid, m, n);
    source.terminate(m, cid);
    return class;
}

/// True when `n` is a digit the family accepts: `0`/`1`, or a hex digit.
fn digit_in_family(n: c_int, class: token_class.TokenClass) bool {
    assert(class == .const_bin or class == .const_hex);
    assert(n >= -128 and n <= 255);
    if (class == .const_bin) return n == '0' or n == '1';
    return character.is_hex(n);
}

/// The octal body after a leading `0`; `0` alone is still an integer.
fn octal(cid: c_int, m_start: c_int, first: c_int) token_class.TokenClass {
    assert(cid >= 0);
    assert(m_start >= 1);
    const profile = profile_mod.for_run();
    var m = m_start;
    var n = first;
    while (character.is_octal(n) or (profile.digit_separators and n == '\'')) {
        m = source.append(n, m, cid);
        n = source.nextchar(cid);
    }
    const class: token_class.TokenClass = if (m == 1) .const_int else .const_oct;
    m = integer_suffix(cid, m, n);
    source.terminate(m, cid);
    assert(class == .const_int or source.text(cid).len >= 2);
    return class;
}

/// The decimal loop: digits, one fraction, one exponent, then a suffix.
fn decimal(cid: c_int, m_start: c_int, class_start: token_class.TokenClass) token_class.TokenClass {
    assert(cid >= 0);
    assert(class_start == .const_int or class_start == .const_flt);
    const profile = profile_mod.for_run();
    var m = m_start;
    var class = class_start;
    while (true) {
        const n = source.nextchar(cid);
        if (n == engine.eof) break;
        if (character.is_digit(n)) {
            m = source.append(n, m, cid);
            continue;
        }
        if (profile.digit_separators and n == '\'') {
            m = source.append(n, m, cid);
            continue;
        }
        if (n == '.') {
            m = source.append(n, m, cid);
            class = .const_flt;
            continue;
        }
        if (n == 'e' or n == 'E') {
            m = source.append(n, m, cid);
            class = .const_flt;
            m = exponent_sign(cid, m);
            continue;
        }
        m = suffix(cid, m, n, class == .const_flt);
        break;
    }
    source.terminate(m, cid);
    assert(source.text(cid).len >= 1);
    return class;
}

/// The optional sign of an exponent: consumed when present, pushed back
/// otherwise, so `1e+2` and `1e2` both continue in the same state.
fn exponent_sign(cid: c_int, m_start: c_int) c_int {
    assert(cid >= 0);
    assert(m_start >= 1);
    var m = m_start;
    const n = source.nextchar(cid);
    if (n == '-' or n == '+') {
        m = source.append(n, m, cid);
    } else {
        source.pushback(n, cid);
    }
    assert(m >= m_start);
    return m;
}

/// The suffix run of a decimal literal, starting from `first` (the character
/// that ended the digits). `f`/`F` is only a suffix of a float.
fn suffix(cid: c_int, m_start: c_int, first: c_int, is_float: bool) c_int {
    assert(cid >= 0);
    assert(m_start >= 1);
    var m = m_start;
    var n = first;
    while (is_suffix(n) or (is_float and (n == 'f' or n == 'F'))) {
        m = source.append(n, m, cid);
        n = source.nextchar(cid);
    }
    source.pushback(n, cid);
    assert(m >= m_start);
    return m;
}

/// The integer suffix run, which never accepts `f`/`F`.
fn integer_suffix(cid: c_int, m_start: c_int, first: c_int) c_int {
    assert(cid >= 0);
    assert(m_start >= 1);
    var m = m_start;
    var n = first;
    while (is_suffix(n)) {
        m = source.append(n, m, cid);
        n = source.nextchar(cid);
    }
    source.pushback(n, cid);
    assert(m >= m_start);
    return m;
}

/// The suffix letters an integer and a float share.
fn is_suffix(n: c_int) bool {
    assert(n >= -128 and n <= 127);
    assert(@bitSizeOf(c_int) >= 16);
    return n == 'l' or n == 'L' or n == 'u' or n == 'U';
}

test "number: the five classes" {
    try std.testing.expectEqual(token_class.TokenClass.const_int, .const_int);
    try std.testing.expectEqualStrings("const_flt", token_class.text(.const_flt));
    try std.testing.expectEqualStrings("const_oct", token_class.text(.const_oct));
    try std.testing.expectEqualStrings("const_bin", token_class.text(.const_bin));
    try std.testing.expectEqualStrings("const_hex", token_class.text(.const_hex));
    try std.testing.expect(is_suffix('u') and is_suffix('L'));
    try std.testing.expect(!is_suffix('f'));
    try std.testing.expect(digit_in_family('1', .const_bin));
    try std.testing.expect(!digit_in_family('2', .const_bin));
    try std.testing.expect(digit_in_family('f', .const_hex));
}
