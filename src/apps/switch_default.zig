// SPDX-License-Identifier: Apache-2.0

//! Module root for `zibra-switch_default`: switch statements without `default`.
//!
//! The C (`src_app/switch_default.c`, 27 lines) finds `switch`, follows the
//! linked condition to its closing `)`, requires a `{`, and then scans to the
//! matching `}` for a `default` token at the switch's own brace depth. A
//! `default` on a deeper level belongs to an inner switch and does not count.
//!
//! Three C behaviours the port keeps and a reader would otherwise guess wrong:
//!
//!   * The walk starts at the engine's cursor, which is not the head.
//!   * A `switch` that is not followed by `( … ) {` is skipped by *resuming at
//!     the `switch` token* and letting the walk advance: the tokens after it
//!     are scanned again, so `switch` inside the condition of an outer
//!     `switch` is examined on its own.
//!   * The scan compares the cursor against the `}` token itself, so a scan
//!     that falls off the end of the list (no matching `}`) reports the switch
//!     as missing `default`, and a `default` found while the closing brace is
//!     missing dereferences the null brace, which `die_like_c` reproduces.

const std = @import("std");
const assert = std.debug.assert;
const token = @import("zibra_checkers").token;

extern fn printf(format: [*c]const u8, ...) c_int;

/// `cobra_main`: one diagnostic per `switch` without a `default` clause.
pub fn run() void {
    assert(@sizeOf(token.Prim) == 120);
    while (token.at() != null) : (token.next()) {
        if (!token.matches("switch")) continue;
        token.next();
        if (!token.matches("(")) continue;
        const condition = token.at().?;
        const close_paren = condition.jmp orelse continue;
        token.cur = close_paren;
        token.next();
        if (!token.matches("{")) continue;
        const brace = token.at().?;
        const close_brace = brace.jmp;
        if (!has_default(close_brace)) report(brace);
        // The C resumes at the `{`; the walk then advances past it.
        token.cur = brace;
    }
    assert(token.at() == null);
}

/// `for ( ; cur != q; NEXT)`: true when a `default` at the switch's depth is
/// found before the closing brace.
///
/// `q` is the `}` token. When there is none (`q` null) the C still scans and
/// compares `cur->curly == q->curly` for every `default` it meets, which reads
/// through null; that read is reproduced rather than skipped.
fn has_default(close_brace: ?*token.Prim) bool {
    assert(token.at() != null);
    assert(close_brace == null or close_brace.?.curly >= 0);
    while (token.at() != close_brace) : (token.next()) {
        if (!token.matches("default")) continue;
        const here = token.at() orelse token.die_like_c();
        const close = close_brace orelse token.die_like_c();
        if (here.curly == close.curly) return true;
    }
    return false;
}

/// `printf("%s:%d: switch without default clause\n", cobra_bfnm(), pm->lnr)`.
fn report(brace: *const token.Prim) void {
    assert(brace.lnr >= 1);
    assert(@offsetOf(token.Prim, "lnr") == 24);
    _ = printf("%s:%d: switch without default clause\n", token.base_name(), //
        @as(c_int, brace.lnr));
}
