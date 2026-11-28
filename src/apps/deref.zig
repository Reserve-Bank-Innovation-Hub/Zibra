// SPDX-License-Identifier: Apache-2.0

//! Module root for `zibra-deref`: `*` used as an operator, not a dereference.
//!
//! The C (`src_app/deref.c`, 42 lines) keeps one flag (`last_op`, a `char *`
//! that only ever holds `"*"` or `""`). On a `*` token it looks at the token
//! before it: an identifier there means a multiplication, a one-character
//! operator or bracket there means a dereference, and anything else leaves the
//! flag as it was. The walk then advances to the token after the `*` and
//! examines it on the next iteration, so `a = * b` is reported at `b`.
//!
//! The port keeps `s_match`'s rule exactly: a one-character token counts when
//! that character is one of `+-*/{};,()`. Nothing else about the previous token
//! matters, so the flag is a `bool` instead of a shared string constant; the
//! "leave it alone" case is why `classify_star` takes the old value.

const std = @import("std");
const assert = std.debug.assert;
const token = @import("zibra_checkers").token;

extern fn printf(format: [*c]const u8, ...) c_int;

/// The characters the C's `s_match(…, "+-*/{};,()")` accepts.
const operators = "+-*/{};,()";

/// `cobra_main`: report identifiers that follow a dereference `*`.
pub fn run() void {
    assert(operators.len == 10);
    var after_operator = false;
    while (token.at()) |current| : (token.next()) {
        if (token.matches("*")) {
            after_operator = classify_star(after_operator);
            // The C's explicit `NEXT` after the branch: back onto the `*`, so
            // the loop's own advance lands on the token after it.
            token.next();
            continue;
        }
        if (!token.of_type("ident")) {
            after_operator = false;
            continue;
        }
        if (!after_operator) continue;
        report(current);
        after_operator = false;
    }
    assert(token.at() == null);
}

/// The `MATCH("*")` branch: look at the token before the `*` and decide
/// whether it makes the `*` a dereference.
///
/// `after_operator` is returned unchanged when the previous token is neither
/// an identifier nor a single-character operator, which is what the C does by
/// not assigning `last_op` in that case.
fn classify_star(after_operator: bool) bool {
    assert(token.at() != null);
    assert(@offsetOf(token.Prim, "prv") == 56);
    token.prev();
    if (token.of_type("ident")) return false;
    if (token.text_len() != 1) return after_operator;
    if (s_match(token.text(), operators)) return true;
    return after_operator;
}

/// `s_match(t, s)`: true when at least one character of `s` appears in `t`.
fn s_match(text: [*c]const u8, set: []const u8) bool {
    assert(text != null);
    assert(set.len == 10);
    const haystack = std.mem.span(text);
    for (set) |candidate| {
        if (std.mem.indexOfScalar(u8, haystack, candidate) != null) return true;
    }
    return false;
}

/// `printf("%s:%d: dereference of: %s\n", cobra_bfnm(), cobra_lnr(), cobra_txt())`.
fn report(current: *const token.Prim) void {
    assert(current.len >= 0);
    assert(@offsetOf(token.Prim, "lnr") == 24);
    _ = printf("%s:%d: dereference of: %s\n", token.base_name(), //
        @as(c_int, current.lnr), token.string(current.txt));
}
