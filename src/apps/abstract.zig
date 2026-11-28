// SPDX-License-Identifier: Apache-2.0

//! Module root for `zibra-abstract`: identifiers numbered in order of first
//! appearance.
//!
//! The C (`src_app/abstract.c`, 49 lines) keeps a linked list of the names it
//! has seen, each with the number it was given (1, 2, 3, … in first-seen
//! order), and prints `n_<number> ` for an identifier in `-v` mode and
//! `ident ` without it. The rest of the token stream is printed as text, with
//! a newline after `EOL`, `;`, `}` and every preprocessor line.
//!
//! The C allocates two `malloc` blocks per new name and grows the list without
//! a bound. The port reserves one open-addressing table instead, sized from the
//! token count the engine reports (`tnew`) at the start of `run`: the number of
//! distinct names can never exceed the number of tokens, and the table is twice
//! that size, so it cannot fill. Capacity exhaustion would be a caller bug and
//! panics with a message rather than corrupting the numbering. The names are
//! borrowed from the token list — the C copied them, but the list outlives
//! `cobra_main` and nothing writes to a token's text, so the copy has no
//! observable effect and is not made.

const std = @import("std");
const assert = std.debug.assert;
const token = @import("zibra_checkers").token;

extern fn printf(format: [*c]const u8, ...) c_int;
extern fn emalloc(size: usize, caller: c_int) ?*anyopaque;

/// The engine's token count: an upper bound on the distinct names.
extern var tnew: c_int;
/// `-v`: print `n_<number>` instead of the word `ident`.
extern var verbose: c_int;

/// One name and the number it was given.
const Entry = extern struct {
    /// Borrowed from a token; null marks a free slot.
    name: ?[*:0]const u8 = null,
    number: c_int = 0,
};

/// The reserved table for this run; capacity is a power of two.
var table: [*]Entry = undefined;
var table_mask: usize = 0;
/// The C's `static int cnt = 1` in `newname`.
var next_number: c_int = 1;

/// `cobra_main`: print the stream with identifiers numbered.
pub fn run() void {
    assert(@sizeOf(Entry) == 16);
    reserve();
    while (token.at()) |current| : (token.next()) {
        if (token.of_type("ident")) {
            if (verbose != 0) {
                _ = printf("n_%d ", newname(token.string(current.txt) orelse ""));
            } else {
                _ = printf("ident ");
            }
        } else if (token.matches("EOL")) {
            _ = printf("\n");
        } else {
            _ = printf("%s ", token.string(current.txt));
        }
        if (token.matches(";") or token.matches("}") or token.of_type("cpp")) {
            _ = printf("\n");
        }
    }
    assert(token.at() == null);
    assert(next_number >= 1);
}

/// Reserves the table for this run: one slot per name, doubled, rounded up.
///
/// Allocation happens here and nowhere else, through the engine heap the C's
/// `malloc` also grew, so `-MaxMem` accounting still sees one request per file.
fn reserve() void {
    assert(@sizeOf(Entry) == 16);
    assert(tnew >= 0);
    const tokens: usize = @intCast(tnew);
    var capacity: usize = 2;
    while (capacity < 2 * (tokens + 1)) capacity *= 2;
    assert(capacity >= tokens + 1);
    const bytes = capacity * @sizeOf(Entry);
    const block = emalloc(bytes, 121) orelse @panic("abstract: no memory for names");
    const storage: [*]u8 = @ptrCast(block);
    @memset(storage[0..bytes], 0);
    table = @ptrCast(@alignCast(block));
    table_mask = capacity - 1;
    next_number = 1;
}

/// `newname(s)`: the number `s` was given, assigning the next one if it is new.
fn newname(text: [*:0]const u8) c_int {
    assert(@intFromPtr(text) != 0);
    assert(table_mask + 1 >= 2);
    const bytes = std.mem.span(text);
    var slot = hash(bytes) & table_mask;
    // Linear probing. The table is twice the number of possible names, so an
    // empty slot is always reached before `probes` runs out.
    var probes: usize = 0;
    while (probes <= table_mask) : (probes += 1) {
        const entry = &table[slot];
        if (entry.name == null) return insert(entry, text);
        if (std.mem.eql(u8, std.mem.span(entry.name.?), bytes)) return entry.number;
        slot = (slot + 1) & table_mask;
    }
    @panic("abstract: name table full");
}

/// Records a new name in `entry` with the next number.
fn insert(entry: *Entry, text: [*:0]const u8) c_int {
    assert(entry.name == null);
    assert(next_number > 0);
    entry.name = text;
    entry.number = next_number;
    next_number += 1;
    return entry.number;
}

/// FNV-1a over the name's bytes; any mixing function works, this one is cheap.
fn hash(bytes: []const u8) usize {
    assert(bytes.len < 64 * 1024);
    assert(@sizeOf(usize) == 8);
    var value: u32 = 2166136261;
    for (bytes) |byte| {
        value ^= byte;
        value *%= 16777619;
    }
    return value;
}
