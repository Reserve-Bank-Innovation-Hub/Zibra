// SPDX-License-Identifier: Apache-2.0

//! C `eval_eq`: the `==` and `!=` operators.
//!
//! The two operands usually have the same type, but a failed array lookup can
//! leave one a string and the other a number (`. == 0`). The C coerces in both
//! directions when the string starts with a digit, and answers `eq ? 0 : 1`
//! when the coercion is not possible, so `"a" != 3` is true and `"a" == 3` is
//! false without a diagnostic.
//!
//! Strings compare with `strcmp`, except one case the language needs: a token
//! whose text is a single backslash compares equal to the two-character
//! spelling `"\\"`, because a one-character string cannot be written that way
//! in the source. Pointers compare by identity, and values compare as `float`s
//! (`C_FLOAT` is the pinned build). An operand of another type is a grammar
//! error and is reported once through the parser's `yyerror`, which stops the
//! program the way a syntax error does.

const std = @import("std");
const assert = std.debug.assert;
const context = @import("zibra_parse").context;
const parse_tree = @import("zibra_parse").tree;
const externs = @import("externs.zig");

const Rtype = context.Rtype;

/// C `eval_eq`: `eq` is 1 for `==` and 0 for `!=`.
pub export fn eval_eq(eq: c_int, a: [*c]Rtype, rv: [*c]Rtype) void {
    assert(a != null);
    assert(rv != null);
    assert(eq == 0 or eq == 1);
    if (a.*.rtyp != rv.*.rtyp) {
        if (!coerce(a.*.rtyp, rv) and !coerce(rv.*.rtyp, a)) {
            rv.*.rtyp = context.VAL;
            rv.*.val = if (eq != 0) 0 else 1;
            return;
        }
    }
    rv.*.rtyp = context.VAL;
    switch (a.*.rtyp) {
        context.STR => rv.*.val = compare_strings(eq, a, rv),
        context.VAL => rv.*.val = flag(if (eq != 0) a.*.val == rv.*.val else a.*.val != rv.*.val),
        context.PTR => rv.*.val = flag(if (eq != 0) a.*.ptr == rv.*.ptr else a.*.ptr != rv.*.ptr),
        else => parse_tree.yyerror("bad eq/ne types"),
    }
    assert(rv.*.rtyp == context.VAL);
}

/// A C truth value as the float the interpreter stores.
fn flag(held: bool) f32 {
    assert(@as(u1, @intFromBool(held)) == @intFromBool(held));
    return @floatFromInt(@intFromBool(held));
}

/// Turns `other` into a number when `wanted_tag` is `VAL`, `other` is a string
/// and that string starts with a digit. True when the coercion happened.
fn coerce(wanted_tag: c_uint, other: [*c]Rtype) bool {
    assert(other != null);
    assert(wanted_tag <= context.PRCD);
    if (wanted_tag != context.VAL) return false;
    if (other.*.rtyp != context.STR or other.*.s == null) return false;
    if (externs.isdigit(other.*.s[0]) == 0) return false;
    other.*.rtyp = context.VAL;
    other.*.val = @floatCast(externs.atof(other.*.s));
    return true;
}

/// The string arm, including the single-backslash spelling rule.
fn compare_strings(eq: c_int, a: [*c]Rtype, rv: [*c]Rtype) f32 {
    assert(eq == 0 or eq == 1);
    assert(a.*.rtyp == context.STR);
    if (a.*.s == null) a.*.s = @constCast("");
    if (a.*.s[0] == '\\' and a.*.s[1] == 0 and
        rv.*.s[0] == '\\' and rv.*.s[1] == '\\' and rv.*.s[2] == 0)
    {
        return if (eq != 0) 1 else 0;
    }
    const same = externs.strcmp(a.*.s, rv.*.s) == 0;
    return flag(if (eq != 0) same else !same);
}
