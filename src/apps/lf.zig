// SPDX-License-Identifier: Apache-2.0

//! Module root for `zibra-lf`: the preprocessed text of one function, or of
//! every copy of it in the file.
//!
//! The C (`src_app/lf.c`, 68 lines) requires `-f <name>` and then repeats: find
//! the next definition of that name, walk back to the start of its statement
//! (`;`, `}` or a preprocessor line), and print line by line until the token
//! before the body's closing brace. `-v` prefixes each line with `file:line: `
//! and a tab.
//!
//! Two pointer comparisons are load-bearing and are kept as pointer
//! comparisons, because the C's answers depend on the engine's token storage
//! order and not on token positions:
//!
//!   * `cur < stop` decides whether the walk has reached the body's end. Tokens
//!     are handed out from a growing heap, so later tokens have higher
//!     addresses; comparing addresses reproduces the C exactly, including the
//!     case where `stop` is null (the comparison is false and the walk ends).
//!   * a line's tokens are collected by scanning from `prim` and comparing the
//!     file name by pointer, so two files that share a name are not mixed.
//!
//! The line filter remembers only the line *number* (`static int last`), so
//! consecutive hits on the same number in different copies are printed once.

const std = @import("std");
const assert = std.debug.assert;
const token = @import("zibra_checkers").token;
const emit = @import("zibra_checkers").emit;
const c_stdio = @import("zibra_compat").stdio;

extern fn printf(format: [*c]const u8, ...) c_int;
extern fn fprintf(stream: ?*anyopaque, format: [*c]const u8, ...) c_int;
extern fn exit(status: c_int) noreturn;
extern var verbose: c_int;
/// `-f`: the function to print.
extern var cobra_target: [*c]u8;

/// The token one past the body's closing brace.
var stop: ?*token.Prim = null;
/// The C's `static int last` in `cobra_line`.
var last_line: c_int = 0;

/// `cobra_main`: one pass per definition of the `-f` function.
pub fn run() void {
    assert(@offsetOf(token.Prim, "jmp") == 112);
    assert(@sizeOf(token.Prim) == 120);
    if (cobra_target == null) {
        _ = fprintf(c_stdio.stderr(), "usage: ./lf -f fctname file.c\n");
        exit(1);
    }
    var more = true;
    while (more) {
        function_start();
        while (token.at()) |current| {
            if (!before_stop(current)) break;
            cobra_line(current);
            token.next();
        }
        more = token.at() != null;
    }
}

/// `cur < stop` on the tokens' addresses: true while the cursor is a token the
/// engine placed before the body's end.
fn before_stop(current: *const token.Prim) bool {
    assert(@intFromPtr(current) != 0);
    assert(@sizeOf(usize) == 8);
    const end = stop orelse return false;
    return @intFromPtr(current) < @intFromPtr(end);
}

/// `fct_start`: find the next `-f` definition and move the cursor to the start
/// of its statement. Sets `stop` one past the body's closing brace.
fn function_start() void {
    assert(@sizeOf(token.Prim) == 120);
    assert(token.at() != null);
    if (cobra_target == null) return;
    while (token.at()) |current| : (token.next()) {
        if (!token.of_type("ident")) continue;
        if (!token.eql(cobra_target, token.string(current.txt) orelse "")) continue;
        token.next();
        if (!token.matches("(")) continue;
        const open_paren = token.at().?;
        if (open_paren.jmp == null) continue;
        token.cur = open_paren.jmp;
        token.next();
        if (!token.matches("{")) continue;
        stop = if (token.at().?.jmp) |brace| brace.nxt else null;
        rewind_to_statement();
        return;
    }
}

/// `do { LAST; } while (!MATCH(";") && !MATCH("}") && !TYPE("cpp"))` and the
/// `NEXT` that follows it.
///
/// The walk stops at the first of those three. When the function is the file's
/// first token there is no such boundary: the C's `LAST` reaches the head,
/// tests it, steps off the front into a null cursor, and — since a null cursor
/// matches none of the three — spins there forever. Measured: `lf -f f` on
/// `int f(int a) { … }` as the whole file never terminates, while the same
/// function after `int pre;` prints three lines. Tiger Style forbids an
/// unbounded loop, so the port treats the head itself as the statement start
/// and prints from there; every input on which the C terminates is unaffected.
fn rewind_to_statement() void {
    assert(token.at() != null);
    assert(@offsetOf(token.Prim, "prv") == 56);
    while (true) {
        token.prev();
        const at = token.at() orelse {
            // Off the front: the C spins, the port starts at the head.
            token.rewind();
            return;
        };
        if (token.matches(";") or token.matches("}") or token.of_type("cpp")) break;
        if (at == token.prim) return;
    }
    token.next();
}

/// `cobra_line`: print one line of the function, once.
fn cobra_line(which: *const token.Prim) void {
    assert(@intFromPtr(which) != 0);
    assert(which.lnr >= 1);
    if (which.lnr == last_line) return;
    last_line = which.lnr;
    if (verbose != 0) {
        emit.tag(which);
        _ = printf("\t");
    }
    var scan = token.prim;
    while (scan) |current| : (scan = current.nxt) {
        if (current.lnr != which.lnr) continue;
        if (current.fnm != which.fnm) continue;
        _ = printf("%s ", token.string(current.txt));
    }
    _ = printf("\n");
}
