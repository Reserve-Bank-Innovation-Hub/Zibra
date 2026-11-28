// SPDX-License-Identifier: Apache-2.0

//! Focused tests for the hand-written driver's pure parts.
//!
//! `src/driver/` is compiled into the engine, where every option has to reach
//! the C globals; that makes the engine the only place to check the *end to
//! end* behaviour, and `zig build test` does that against the pinned C. These
//! tests cover the parts whose answer is a string or a table and can be checked
//! without the engine: the help-screen rows (which must be complete and
//! NUL-terminated for the variadic `fprintf`), the `^`-negation rewrite, the
//! token-pattern rewrite with its unbalanced-parenthesis diagnostic, and the
//! `-F` line splitter.
//!
//! The engine globals are defined here as a test fixture, not exported from the
//! driver: `emalloc` is a bump allocator over one static block that zeroes like
//! Cobra's `e_malloc`, so a unit that reads uninitialised text fails loudly.
//! The static block is 64 KiB and exhaustion is a test failure, not growth.

const std = @import("std");
const assert = std.debug.assert;

const usage = @import("driver/usage.zig");
const patterns = @import("driver/patterns.zig");
const cpp = @import("driver/cpp.zig");

/// Bytes the fixture allocator hands out in total.
const arena_bytes: usize = 64 * 1024;
/// Slots the fixture `Preproc` table has; the driver grows it only on `-N`.
const preproc_slots: usize = 8;

var arena: [arena_bytes]u8 align(16) = @splat(0);
/// The first block starts after a 16-byte prefix so the `*(p-1)` read the C
/// performs before its own buffer stays inside the fixture, as it is inside
/// Cobra's heap (where every block has a header in front of it).
var arena_used: usize = 16;

/// The engine's heap stand-in: bump allocation, zeroed, no free.
pub export fn emalloc(size: usize, caller: c_int) ?*anyopaque {
    assert(caller > 0);
    assert(size <= arena_bytes);
    const start = std.mem.alignForward(usize, arena_used, 16);
    if (start + size > arena_bytes) return null;
    @memset(arena[start .. start + size], 0);
    arena_used = start + size;
    assert(arena_used <= arena_bytes);
    return @ptrCast(&arena[start]);
}

/// The engine globals the tested modules read.
pub export var Preproc: [*c][*c]u8 = null;
pub export var N_max: c_int = preproc_slots;
pub export var verbose: c_int = 0;
pub export var no_cpp: c_int = 0;
pub export var progname: [*c]u8 = @constCast("cobra");

/// One table of `preproc_slots` empty strings, as `entry.prologue` builds it.
fn reset_preproc() void {
    for (0..preproc_slots) |index| preproc_table[index] = @constCast("");
    Preproc = &preproc_table;
    N_max = preproc_slots;
    assert(Preproc[0][0] == 0);
}

var preproc_table: [preproc_slots][*c]u8 = @splat(null);

test "driver: every help row ends in a newline and none carries a percent" {
    try std.testing.expectEqual(@as(usize, 74), usage.rows.len);
    var printed: usize = 0;
    for (usage.rows) |row| {
        switch (row) {
            .text => |line| {
                try std.testing.expect(line.len > 0);
                try std.testing.expectEqual(@as(u8, '\n'), line[line.len - 1]);
                try std.testing.expect(std.mem.findScalar(u8, line, '%') == null);
                printed += 1;
            },
            else => {},
        }
    }
    try std.testing.expectEqual(@as(usize, 70), printed);
}

test "driver: check_negations escapes a caret before a meta-symbol" {
    reset_preproc();
    var a = "a^(b".*;
    const rewritten = patterns.check_negations(@ptrCast(&a));
    // The caret stays in the expression; the meta-symbol after it is escaped.
    try std.testing.expectEqualStrings("a^\\(b", std.mem.span(rewritten));

    var b = "x^y".*;
    const kept = patterns.check_negations(@ptrCast(&b));
    try std.testing.expectEqualStrings("x^y", std.mem.span(kept));
}

test "driver: unquoted strips one matching quote pair then negates" {
    reset_preproc();
    var text = "'a^(b'".*;
    const value = patterns.unquoted(@ptrCast(&text));
    try std.testing.expectEqualStrings("a^\\(b", std.mem.span(value));
}

test "driver: pattern spaces the metas and rejects unbalanced parentheses" {
    reset_preproc();
    var input = "a(b".*;
    const rewritten = patterns.pattern(@ptrCast(&input));
    try std.testing.expect(rewritten != null);
    try std.testing.expectEqualStrings("a \\( b", std.mem.span(rewritten.?));

    // A `\(` loses its escape, so the bare `(` that reaches the rewritten
    // expression has no partner and the C's final scan reports it.
    var open = "\\(a".*;
    try std.testing.expect(patterns.pattern(@ptrCast(&open)) == null);
}

test "driver: strip_directives keeps only -D/-I/-U words, in place" {
    reset_preproc();
    verbose = 0;
    var line = "-DFOO=1 /tmp/a.c".*;
    const name = cpp.strip_directives(@ptrCast(&line), 0);
    try std.testing.expectEqualStrings("/tmp/a.c", std.mem.span(name));
    try std.testing.expectEqualStrings("-DFOO=1", std.mem.span(Preproc[0]));

    // A line without a `-` is not a directive line: the C restores the space,
    // keeps the whole line as the name, and stores no words.
    reset_preproc();
    var plain = "x /tmp/b.c".*;
    const file = cpp.strip_directives(@ptrCast(&plain), 0);
    try std.testing.expectEqualStrings("x /tmp/b.c", std.mem.span(file));
    try std.testing.expectEqual(@as(usize, 0), std.mem.span(Preproc[0]).len);
}

test "driver: add_preproc joins words and preproc_setdefault copies slot 0" {
    reset_preproc();
    no_cpp = 1;
    cpp.add_preproc("-DFOO");
    try std.testing.expectEqual(@as(c_int, 0), no_cpp);
    cpp.add_preproc("-I/tmp");
    try std.testing.expectEqualStrings("-DFOO -I/tmp", std.mem.span(Preproc[0]));
    cpp.preproc_setdefault();
    for (1..preproc_slots) |index| {
        try std.testing.expectEqualStrings("-DFOO -I/tmp", std.mem.span(Preproc[index]));
    }
    // Every slot is a copy of slot 0; `set_preproc` replaces one of them.
    try std.testing.expectEqualStrings("-DFOO -I/tmp", std.mem.span(cpp.get_preproc(3)));
    cpp.set_preproc(@constCast("-UX"), 3);
    try std.testing.expectEqualStrings("-UX", std.mem.span(cpp.get_preproc(3)));
}
