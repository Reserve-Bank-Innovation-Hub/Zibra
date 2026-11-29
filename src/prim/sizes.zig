// SPDX-License-Identifier: Apache-2.0

//! The two mixed-width conversions C performs silently in `check_args`.
//!
//! The command line's reserved size `n` is an `int`, but every term added to it
//! is a `size_t` (`strlen`, `strlen - strlen`, `listfiles - strlen`). C's
//! arithmetic converts the `int` to `unsigned long`, adds, and converts back,
//! which wraps for a negative reservation and then truncates to `int`. That
//! wrap is not an accident to be tidied: it is the path that makes `$ARGS`
//! without any file reserve a huge block and end in the heap's reported abort,
//! and the path where a short line still allocates exactly what the C did.
//!
//! `as_ulong` is the C's `(ulong) n` from the capacity asserts: the `int` is
//! sign-extended into `long` and then widened unsigned, which is what makes a
//! negative `n` exceed every capacity it is compared against. These three
//! functions are pure, so `src/prim/prim_test.zig` checks them against values
//! taken from the C.

const std = @import("std");
const assert = std.debug.assert;

/// C's `n += x;` where `n` is an `int` and `x` a `size_t` expression.
pub fn add_size(n: c_int, x: usize) c_int {
    assert(@sizeOf(c_int) == 4);
    const start: usize = @bitCast(@as(isize, n));
    return @truncate(@as(isize, @bitCast(start +% x)));
}

/// C's `n -= x;` with the same unsigned wrap and truncation.
pub fn sub_size(n: c_int, x: usize) c_int {
    assert(@sizeOf(c_int) == 4);
    const start: usize = @bitCast(@as(isize, n));
    return @truncate(@as(isize, @bitCast(start -% x)));
}

/// C `(ulong) n` widened to the `size_t` the asserts compare `strlen`
/// results against.
///
/// The C's `ulong` is `unsigned long`, which is 64 bits where the engine has
/// long pointers but 32 on LLP64, so the conversion sign-extends the `int`
/// into `long` and then widens unsigned — 64 bits of ones for `-1` on LP64 and
/// 32 bits of ones on Windows, exactly as the C computes it. That is why the
/// result is returned as `usize`: the comparison it feeds is `size_t`.
pub fn as_ulong(n: c_int) usize {
    assert(@sizeOf(c_ulong) == @sizeOf(c_long));
    const narrowed: c_ulong = @bitCast(@as(c_long, n));
    return narrowed;
}

comptime {
    // `int` is 32 bits on every target the engine builds for; `long` and
    // `size_t` are equal on LP64 and not on LLP64, which is why only the
    // former pair is asserted.
    assert(@sizeOf(c_int) == 4);
    assert(@sizeOf(c_ulong) == @sizeOf(c_long));
}
