// SPDX-License-Identifier: Apache-2.0

//! Module root for `zibra-misra2004`: the MISRA-C:2004 checks the C shipped.
//!
//! The C (`src_app/misra2004.c`, 90 lines) is a single token walk with eleven
//! independent rules. Several of them scan inside a token's text rather than
//! across tokens: comment style, escape sequences, octal constants, header
//! names and trigraphs. The port keeps the same order of tests, so a token that
//! breaks two rules reports both, in the C's order.
//!
//! `no_cpp` defaults to 1 (`cobra_prep.c`), so the program runs unless `-cpp`
//! asks for preprocessing; then it prints the usage line and exits 1.
//!
//! The `strchr`/`strstr` scans are index loops over the token's text, bounded
//! by its length. The C reads `s[1]..s[3]` after seeing `s[0] == '\\'`; those
//! bytes exist whenever the first two are digits, and the port states that as a
//! slice bound instead of reading past the terminator.

const std = @import("std");
const assert = std.debug.assert;
const token = @import("zibra_checkers").token;
const c_stdio = @import("zibra_compat").stdio;

extern fn printf(format: [*c]const u8, ...) c_int;
extern fn fprintf(stream: ?*anyopaque, format: [*c]const u8, ...) c_int;
extern fn exit(status: c_int) noreturn;
/// `-n`/`-nocpp`: the flag the tool needs.
extern var no_cpp: c_int;

/// The characters `s_match` accepts after a backslash and in a header name.
const escape_chars = "\\'\"?abfnrtvxX0-9";
/// The characters that turn `??` into a trigraph.
const trigraph_chars = "=()/'<>!-";

/// `done_cpp`: set once an identifier has been seen, so a later `#include` is
/// reported for R19.1.
var code_seen: c_int = 0;

/// `cobra_main`: every rule over one walk of the token list.
pub fn run() void {
    assert(escape_chars.len == 16);
    if (no_cpp == 0) {
        _ = fprintf(c_stdio.stderr(), "usage: ./misra file.c*\n");
        exit(1);
    }
    while (token.at()) |current| : (token.next()) {
        const text = token.text_of(current);
        if (token.is_type(current, "cmnt")) comments(text, current);
        if (token.is_type(current, "str") or token.is_type(current, "chr")) {
            literals(text, current);
        }
        if (token.is_type(current, "ident")) {
            code_seen = 1;
            if (text.len > 30) bad("R5.1: long identifier", current);
        }
        keywords(text, current);
        if (token.is_type(current, "cpp") and std.mem.indexOf(u8, text, "include") != null) {
            directives(text, current);
        }
        trigraphs(text, current);
    }
    assert(token.at() == null);
}

/// R2.2 and R2.3: comment style and nested `/*`.
fn comments(text: []const u8, current: *const token.Prim) void {
    assert(@intFromPtr(current) != 0);
    assert(text.len < 64 * 1024);
    if (std.mem.startsWith(u8, text, "//")) bad("R2.2: C++ style comment", current);
    if (!std.mem.startsWith(u8, text, "/*")) return;
    if (text.len < 3) return;
    if (std.mem.indexOf(u8, text[2..], "/*") != null) {
        bad("R2.3: nested /* comment", current);
    }
}

/// R7.1 (octal escape) and R4.1 (undefined escape), over one literal.
fn literals(text: []const u8, current: *const token.Prim) void {
    assert(@intFromPtr(current) != 0);
    assert(text.len < 64 * 1024);
    if (octal_escape(text)) bad("R7.1: octal escape", current);
    var from: usize = 0;
    while (std.mem.indexOfScalarPos(u8, text, from, '\\')) |at| {
        const rest = text[at + 1 ..];
        if (!contains_any(rest, escape_chars)) bad("R4.1: undefined escape sequence", current);
        from = at + 1;
    }
}

/// `s[0] == '\\' && isdigit(s[1]) && isdigit(s[2]) && isdigit(s[3])`.
fn octal_escape(text: []const u8) bool {
    assert(text.len < 64 * 1024);
    assert(escape_chars.len == 16);
    if (text.len < 4) return false;
    if (text[0] != '\\') return false;
    return std.ascii.isDigit(text[1]) and std.ascii.isDigit(text[2]) and
        std.ascii.isDigit(text[3]);
}

/// The four keyword rules: `goto`, `continue`, `...`, `union`, and R7.1's
/// octal constant.
fn keywords(text: []const u8, current: *const token.Prim) void {
    assert(@intFromPtr(current) != 0);
    assert(@offsetOf(token.Prim, "txt") == 16);
    if (std.mem.eql(u8, text, "goto")) bad("R14.4: uses goto", current);
    if (std.mem.eql(u8, text, "continue")) bad("R14.5: uses continue", current);
    if (std.mem.eql(u8, text, "...")) bad("R16.1: uses elipsis", current);
    if (std.mem.eql(u8, text, "union")) bad("R18.4: uses union", current);
    if (!std.mem.eql(u8, text, "const_int")) return;
    // `s[0] == '0' && isdigit(s[1])`: a zero-prefixed constant.
    if (text.len < 2) return;
    if (text[0] == '0' and std.ascii.isDigit(text[1])) {
        bad("R7.1: octal constant", current);
    }
}

/// R19.1 and R19.2: an `#include` after code, and a non-standard header name.
fn directives(text: []const u8, current: *const token.Prim) void {
    assert(@intFromPtr(current) != 0);
    assert(@offsetOf(token.Prim, "lnr") == 24);
    if (code_seen != 0) bad("R19.1: #include preceded by code", current);
    if (contains_any(text, "'\\")) bad("R19.2: non-standard character in header name", current);
}

/// R4.2: every `??` followed by a trigraph character.
///
/// The C reports each occurrence separately, so a token with two trigraphs
/// prints two diagnostics.
fn trigraphs(text: []const u8, current: *const token.Prim) void {
    assert(trigraph_chars.len == 9);
    assert(@intFromPtr(current) != 0);
    var from: usize = 0;
    while (std.mem.indexOfPos(u8, text, from, "??")) |at| {
        const after = text[at + 2 ..];
        if (contains_any(after, trigraph_chars)) bad("R4.2: using trigraph", current);
        from = at + 2;
    }
}

/// `s_match(t, s)`: at least one character of `s` appears in `t`.
fn contains_any(text: []const u8, set: []const u8) bool {
    assert(set.len > 0);
    assert(set.len < 64 * 1024);
    for (set) |candidate| {
        if (std.mem.indexOfScalar(u8, text, candidate) != null) return true;
    }
    return false;
}

/// `bad(s)`: `file:line:  s` — the C prints two spaces after the colon.
fn bad(what: [*:0]const u8, current: *const token.Prim) void {
    assert(std.mem.len(what) > 0);
    assert(@offsetOf(token.Prim, "lnr") == 24);
    _ = printf("%s:%d:  %s\n", token.base_name_of(current), //
        @as(c_int, token.line_of(current)), what);
}
