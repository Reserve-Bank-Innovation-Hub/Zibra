// SPDX-License-Identifier: Apache-2.0

//! Module root for `zibra-igrep`: every line that contains an expression
//! inside one function.
//!
//! The C (`src_app/igrep.c`, 63 lines) needs `-e <text>`; without it it prints
//! a usage line and exits 1. With `-f <name>` it first finds that function and
//! stops at its closing brace; without `-f` it walks the whole file. Every
//! identifier whose text equals `-e`'s text is reported once per line, together
//! with the whole line.
//!
//! Three C details are kept because they are observable:
//!
//!   * the line filter remembers only the *line number* (`static int last`), so
//!     a hit on the same line number in a second file is suppressed;
//!   * the line's tokens are found by rescanning from `prim` and comparing the
//!     file name by **pointer**, not by text;
//!   * without `-f`, `stop` stays null and the walk ends at the list's end
//!     (`cur != stop` with both null).
//!
//! Nothing is allocated: the scan reads the token list the engine built.

const std = @import("std");
const assert = std.debug.assert;
const token = @import("zibra_checkers").token;
const emit = @import("zibra_checkers").emit;
const c_stdio = @import("zibra_compat").stdio;

extern fn printf(format: [*c]const u8, ...) c_int;
extern fn fprintf(stream: ?*anyopaque, format: [*c]const u8, ...) c_int;
extern fn exit(status: c_int) noreturn;
/// `-e`: the identifier text to report.
extern var cobra_texpr: [*c]u8;
/// `-f`: the function the search is limited to, or null.
extern var cobra_target: [*c]u8;

/// The token that ends the walk: the closing brace of `-f`'s body, or null.
var stop: ?*token.Prim = null;
/// The C's `static int last` in `cobra_line`.
var last_line: c_int = 0;

/// `cobra_main`: one block per matching line.
pub fn run() void {
    assert(@offsetOf(token.Prim, "jmp") == 112);
    assert(@sizeOf(?*token.Prim) == 8);
    if (cobra_texpr == null) {
        _ = fprintf(c_stdio.stderr(), "usage: igrep -e name [-f fctname] file.c\n");
        exit(1);
    }
    stop = null;
    token.cur = function_start();
    while (token.at() != stop) : (token.next()) {
        if (!token.of_type("ident")) continue;
        if (!token.eql(cobra_texpr, token.text())) continue;
        cobra_line(token.at().?);
    }
}

/// `fct_start`: the `-f` function's name token, or the head when no `-f` was
/// given. Sets `stop` to the body's closing brace.
fn function_start() ?*token.Prim {
    assert(@sizeOf(token.Prim) == 120);
    assert(stop == null);
    if (cobra_target == null) return token.prim;
    while (token.at()) |current| : (token.next()) {
        if (!token.of_type("ident")) continue;
        if (!token.eql(cobra_target, token.string(current.txt) orelse "")) continue;
        token.next();
        if (!token.matches("(")) continue;
        const open_paren = token.at().?;
        const close_paren = open_paren.jmp orelse return null;
        token.cur = close_paren;
        token.next();
        if (!token.matches("{")) continue;
        stop = token.at().?.jmp;
        return current;
    }
    return null;
}

/// `cobra_line`: report one line, once.
fn cobra_line(which: *const token.Prim) void {
    assert(@intFromPtr(which) != 0);
    assert(which.lnr >= 1);
    if (which.lnr == last_line) return;
    last_line = which.lnr;
    emit.tag(which);
    var scan = token.prim;
    while (scan) |current| : (scan = current.nxt) {
        if (current.lnr != which.lnr) continue;
        if (current.fnm != which.fnm) continue;
        _ = printf("%s ", token.string(current.txt));
    }
    _ = printf("\n");
}
