// SPDX-License-Identifier: Apache-2.0

//! The two token predicates and the one move the CWE rules are written with.
//!
//! `cwe.h` wraps every rule in three macros: `mycur_nxt()` moves a *local*
//! cursor and reports whether a token is there, `mymatch(s)` compares the
//! cursor's text, and `mytype(s)` compares its class. They are local macros,
//! not the engine's global-cursor `NEXT`/`MATCH`/`TYPE`: no CWE rule moves the
//! engine's `cur` while it scans, except `cwe_457`'s single-core report.
//!
//! The text and class comparisons treat a token without text or class as the
//! empty string. A lexer token always has both (`cobra_lex.c` fills them when
//! it builds the list), so the difference from `strcmp` on a null pointer is
//! unreachable; a rule that would have crashed there ends on SIGSEGV through
//! `token.die_like_c` wherever the C dereferenced a null *token*.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const token = @import("zibra_checkers").token;

/// `mycur_nxt()`: advance `at` one token and report whether one is there.
pub fn step(at: *?*abi.Prim) bool {
    assert(@sizeOf(?*abi.Prim) == 8);
    assert(@offsetOf(abi.Prim, "nxt") == 48);
    at.* = if (at.*) |here| here.nxt else null;
    return at.* != null;
}

/// `mymatch(s)`: the token's text is `s`.
pub fn matches(at: *abi.Prim, want: []const u8) bool {
    assert(@intFromPtr(at) != 0);
    assert(want.len > 0);
    return std.mem.eql(u8, token.text_of(at), want);
}

/// `mytype(s)`: the token's class is `s`.
pub fn of_type(at: *abi.Prim, want: []const u8) bool {
    assert(@intFromPtr(at) != 0);
    assert(want.len > 0);
    return std.mem.eql(u8, token.typ_of(at), want);
}

/// `strcmp(a->txt, b->txt) == 0` between two tokens.
pub fn same_text(left: *abi.Prim, right: *abi.Prim) bool {
    assert(@intFromPtr(left) != 0);
    assert(@intFromPtr(right) != 0);
    return std.mem.eql(u8, token.text_of(left), token.text_of(right));
}

/// `while (!mymatch(want)) { mycur_nxt(); }` — the C's `skipto`, unbounded:
/// it dies on SIGSEGV when the token list ends first, as the C did.
pub fn skip_to(at: *?*abi.Prim, want: []const u8) void {
    assert(want.len > 0);
    assert(at.* == null or @intFromPtr(at.*.?) != 0);
    while (true) {
        const here = at.* orelse token.die_like_c();
        if (matches(here, want)) return;
        _ = step(at);
    }
}

/// The same, skipping to a token `test` accepts.
pub fn skip_while(at: *?*abi.Prim, comptime accept: fn (*abi.Prim) bool) void {
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(at.* == null or @intFromPtr(at.*.?) != 0);
    while (true) {
        const here = at.* orelse token.die_like_c();
        if (accept(here)) return;
        _ = step(at);
    }
}
