// SPDX-License-Identifier: Apache-2.0

//! Syntax-error reporting for the hand-written inline-program parser.
//!
//! The C grammar reports errors through `yyerror`, which prints to stdout and
//! bumps `sep[0].T_stop`. Bison's generated parser also increments its own
//! `yynerrs` counter and then tries to recover; the hand-written parser has no
//! recovery productions to try, so it reports once and aborts the parse. That
//! is the one deliberate behavioural difference and it is documented in
//! `docs/stream4.md`.

const std = @import("std");
const assert = std.debug.assert;
const context = @import("context.zig");
const c = context;
const tree = @import("tree.zig");

/// Report an unexpected token. `expected` is the token number the grammar
/// wanted, or 0 when the caller has no single expected token.
///
/// The grammar has no `error` rule, so Bison aborts after one syntax error:
/// a second report would print the message twice and count it twice in
/// `sep[0].T_stop`, which `prep_prog` prints. The first report therefore wins
/// and later ones are dropped while the parse unwinds.
pub fn unexpected(expected: c_int) void {
    assert(expected >= 0);
    if (c.parse_failed) return;
    c.xxnerrs += 1;
    syntax_error();
}

/// Report a syntax error at the current token. Mirrors the C `yyerror` call
/// Bison makes for a syntax error: the message is "syntax error".
pub fn syntax_error() void {
    c.parse_failed = true;
    tree.yyerror("syntax error");
}

/// Report a semantic error the grammar itself raises. These are the direct
/// `yyerror(...)` calls in the C actions (`check_global`, `mk_foreach`, …).
pub fn semantic(msg: [*:0]const u8) void {
    assert(@intFromPtr(msg) != 0);
    tree.yyerror(msg);
}
