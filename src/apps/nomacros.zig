// SPDX-License-Identifier: Apache-2.0

//! Module root for `zibra-nomacros`: macro hygiene rules JPL_21/22/31.
//!
//! The C (`src_app/nomacros.c`, 42 lines) refuses to run without `-n` (it needs
//! the preprocessor's lines, not a preprocessed token stream), then flags three
//! things on `cpp` tokens: a `#define` inside a function body (`curly > 0`), any
//! `#undef`, and an `#include` after the first `;` of the file. The directive
//! word is found by skipping leading spaces, tabs and `#` characters, which is
//! how the C wrote it; `#  define` and `##define` both reach the same word.
//!
//! `cobra_main` ends with `exit(0)` in the C. Returning from `run` reaches the
//! same exit path with the same flush, so the exit call is not reproduced — the
//! report is identical because stdout is flushed by the C library at exit in
//! both cases.

const std = @import("std");
const assert = std.debug.assert;
const token = @import("zibra_checkers").token;
const c_stdio = @import("zibra_compat").stdio;

extern fn printf(format: [*c]const u8, ...) c_int;

/// `no_cpp`, set by `-n`: the flag says "read the unprocessed source".
extern var no_cpp: c_int;
/// The three directive words, each compared as a prefix of the skipped text.
extern fn exit(status: c_int) noreturn;

/// `cobra_main`: the three macro checks and the `;` bookkeeping.
pub fn run() void {
    assert(@offsetOf(token.Prim, "curly") == 36);
    if (no_cpp == 0) {
        // The C writes the usage to stderr and exits 1.
        usage();
        exit(1);
    }
    var code_seen = false;
    while (token.at()) |current| : (token.next()) {
        if (token.of_type("cpp")) directive(current, code_seen);
        if (token.matches(";")) code_seen = true;
    }
    assert(token.at() == null);
}

/// One `cpp` token: skip to the directive word and apply the three rules.
fn directive(current: *const token.Prim, code_seen: bool) void {
    assert(@intFromPtr(current) != 0);
    assert(token.at() == current);
    const word = skippable(token.string(current.txt) orelse @ptrCast(""));
    if (starts_with(word, "define") and current.curly > 0) {
        report("macro definition inside function", current);
    }
    if (starts_with(word, "undef")) report("use of undef", current);
    if (starts_with(word, "include") and code_seen) report("saw code before include", current);
}

/// `while (isblank(*ptr) || *ptr == '#') ptr++;` — the unchanged tail.
///
/// Bounded by the directive's own length: the loop stops at the first byte that
/// is neither a blank nor a `#`, and every `cpp` token text is NUL-terminated by
/// the lexer.
fn skippable(text: [*c]const u8) [*c]const u8 {
    assert(text != null);
    assert(@offsetOf(token.Prim, "txt") == 16);
    const bytes = std.mem.span(text);
    var index: usize = 0;
    while (index < bytes.len) : (index += 1) {
        const byte = bytes[index];
        if (byte != ' ' and byte != '\t' and byte != '#') break;
    }
    return text + index;
}

/// `strncmp(word, prefix, strlen(prefix)) == 0`, spelled out.
fn starts_with(word: [*c]const u8, prefix: []const u8) bool {
    assert(word != null);
    assert(prefix.len > 0);
    const bytes = std.mem.span(word);
    return std.mem.startsWith(u8, bytes, prefix);
}

/// `printf("%s:%d: %s: %s\n", cobra_bfnm(), cobra_lnr(), what, cobra_txt())`.
fn report(what: [*:0]const u8, current: *const token.Prim) void {
    assert(std.mem.len(what) > 0);
    assert(@intFromPtr(current) != 0);
    _ = printf("%s:%d: %s: %s\n", token.base_name_of(current), //
        @as(c_int, token.line_of(current)), what, token.string(current.txt));
}

extern fn fprintf(stream: ?*anyopaque, format: [*c]const u8, ...) c_int;

/// `fprintf(stderr, "usage: ./nomacros -n file.c\n")`.
fn usage() void {
    assert(c_stdio.stderr() != null);
    assert(@sizeOf(?*anyopaque) == 8);
    _ = fprintf(c_stdio.stderr(), "usage: ./nomacros -n file.c\n");
}
