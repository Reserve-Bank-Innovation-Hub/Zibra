// SPDX-License-Identifier: Apache-2.0

//! Module root for `zibra-ifelseif`: `else if` that should be `else`+`if`.
//!
//! The C (`src_app/ifelseif.c`, 36 lines) looks for `else` `if` `( … )` `{`,
//! then walks the body until the brace depth returns to the level of the
//! closing `)`. If the token at that level is not `else`, or the depth drops
//! below it first, the `else if` is reported. The report names the line before
//! the condition's closing parenthesis, not the `else`.
//!
//! The body walk starts at the `{` and advances *before* every test, so the
//! first body token is examined like the rest. A body that ends with the token
//! list (unbalanced braces) makes the C read `cur->curly` through a null
//! cursor; `die_like_c` reproduces that termination instead of inventing a
//! bound the C did not have.

const std = @import("std");
const assert = std.debug.assert;
const token = @import("zibra_checkers").token;

extern fn printf(format: [*c]const u8, ...) c_int;

/// `cobra_main`: one diagnostic per `else if ( … ) { … }` whose body is not
/// closed by a plain `else`.
pub fn run() void {
    assert(@sizeOf(token.Prim) == 120);
    while (token.at() != null) : (token.next()) {
        if (!token.matches("else")) continue;
        token.next();
        if (!token.matches("if")) continue;
        token.next();
        if (!token.matches("(")) continue;
        const open_paren = token.at().?;
        // `ptr = cur = cur->jmp`: the condition's closing `)`. With no link the
        // C walks to null, fails to find `{` and skips the candidate.
        const condition = open_paren.jmp orelse continue;
        token.cur = condition;
        token.next();
        if (!token.matches("{")) continue;
        token.next();
        scan_body(condition);
        // `cur = ptr`: resume the outer walk at the closing `)`, which the
        // loop then advances past.
        token.cur = condition;
    }
    assert(token.at() == null);
}

/// The C's `for (;;) { NEXT; … }`: walk until the condition's brace level is
/// reached again (report unless the token is `else`) or undercut (report).
fn scan_body(condition: *const token.Prim) void {
    assert(@intFromPtr(condition) != 0);
    assert(token.at() != null);
    token.next();
    while (token.at()) |current| {
        if (current.curly == condition.curly) {
            if (!token.matches("else")) report(condition);
            return;
        }
        if (current.curly < condition.curly) {
            report(condition);
            return;
        }
        token.next();
    }
    // The C reads `cur->curly` with `cur` null at the end of the list.
    token.die_like_c();
}

/// `bad(ptr)`: the file and line of the closing `)`, the token that ended the
/// body, and its line.
fn report(condition: *const token.Prim) void {
    assert(condition.lnr >= 1);
    assert(@offsetOf(token.Prim, "lnr") == 24);
    _ = printf("%s:%d: missing else - saw '%s' at line %d\n", //
        token.string(condition.fnm), @as(c_int, condition.lnr) - 1, //
        token.text(), @as(c_int, token.line()));
}
