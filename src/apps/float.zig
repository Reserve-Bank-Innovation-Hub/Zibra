// SPDX-License-Identifier: Apache-2.0

//! Module root for `zibra-float`: division by a float-valued variable.
//!
//! The C (`src_app/float.c`, 71 lines) first records every name declared in a
//! `float` or `double` declarator (skipping `*` and `[…]`, and stepping over
//! the initialiser of each declarator), then reports every `/` or `/=` whose
//! right-hand side names one of them.
//!
//! The C allocates one `malloc` block per new name and grows the list without
//! a bound. The port reserves one open-addressing table sized from the engine's
//! token count at the start of `run`; the number of distinct names cannot
//! exceed the number of tokens, and the table is twice that size, so it cannot
//! fill. Names are borrowed from the token list, which outlives `cobra_main`.
//!
//! The division scan reads `cur->round` in its loop condition, so a file whose
//! declaration does not end with `;` makes the C read through a null cursor;
//! `die_like_c` reproduces that termination.

const std = @import("std");
const assert = std.debug.assert;
const token = @import("zibra_checkers").token;
const emit = @import("zibra_checkers").emit;

extern fn printf(format: [*c]const u8, ...) c_int;
extern fn emalloc(size: usize, caller: c_int) ?*anyopaque;
/// The engine's token count: an upper bound on the distinct names.
extern var tnew: c_int;

/// One remembered name; a null name marks a free slot.
const Entry = extern struct {
    name: ?[*:0]const u8 = null,
};

/// The reserved name table for this run; capacity is a power of two.
var table: [*]Entry = undefined;
var table_mask: usize = 0;

/// `cobra_main`: collect the float declarations, then check the divisions.
pub fn run() void {
    assert(@sizeOf(Entry) == 8);
    reserve();
    while (token.at()) |current| : (token.next()) {
        if (token.matches("float") or token.matches("double")) declarations();
        if (!token.matches("/") and !token.matches("/=")) continue;
        division(current);
    }
    assert(token.at() == null);
}

/// Reserves the name table: one slot per token, doubled, rounded up.
fn reserve() void {
    assert(@sizeOf(Entry) == 8);
    assert(tnew >= 0);
    const tokens: usize = @intCast(tnew);
    var capacity: usize = 2;
    while (capacity < 2 * (tokens + 1)) capacity *= 2;
    const bytes = capacity * @sizeOf(Entry);
    const block = emalloc(bytes, 122) orelse @panic("float: no memory for names");
    const storage: [*]u8 = @ptrCast(block);
    @memset(storage[0..bytes], 0);
    table = @ptrCast(@alignCast(block));
    table_mask = capacity - 1;
}

/// The `float`/`double` declarator loop: record the identifier of every
/// declarator, skipping pointers, array suffixes and initialisers.
fn declarations() void {
    assert(token.at() != null);
    assert(@sizeOf(token.Prim) == 120);
    while (true) {
        token.next();
        while (token.matches("*")) token.next();
        while (token.matches("[")) {
            const bracket = token.at().?;
            token.cur = bracket.jmp;
            token.next();
        }
        if (token.of_type("ident")) remember(@ptrCast(token.text()));
        if (token.matches("=")) {
            token.next();
            while (token.at() != null and !token.matches(",") and !token.matches(";")) {
                token.next();
            }
        }
        if (!token.matches(",")) return;
    }
}

/// `remem(s)`: record `s` if it is not there yet.
fn remember(name: [*:0]const u8) void {
    assert(@intFromPtr(name) != 0);
    assert(table_mask + 1 >= 2);
    const bytes = std.mem.span(name);
    var slot = hash(bytes) & table_mask;
    var probes: usize = 0;
    while (probes <= table_mask) : (probes += 1) {
        const entry = &table[slot];
        const known = entry.name orelse {
            entry.name = name;
            return;
        };
        if (std.mem.eql(u8, std.mem.span(known), bytes)) return;
        slot = (slot + 1) & table_mask;
    }
    @panic("float: name table full");
}

/// `isfloat(s)`: whether `s` was declared `float` or `double`.
fn is_float(text: [*c]const u8) bool {
    assert(text != null);
    assert(table_mask + 1 >= 2);
    const bytes = std.mem.span(text);
    var slot = hash(bytes) & table_mask;
    var probes: usize = 0;
    while (probes <= table_mask) : (probes += 1) {
        const known = table[slot].name orelse return false;
        if (std.mem.eql(u8, std.mem.span(known), bytes)) return true;
        slot = (slot + 1) & table_mask;
    }
    return false;
}

/// One `/` or `/=`: report every float-valued name in the division's operand.
fn division(operator: *const token.Prim) void {
    assert(@intFromPtr(operator) != 0);
    assert(@offsetOf(token.Prim, "round") == 38);
    token.next();
    while (true) {
        if (token.of_type("ident") and is_float(token.text())) {
            emit.tag(operator);
            _ = printf("division by float in: '");
            emit.range(operator, token.at().?);
            _ = printf("'\n");
        }
        if (token.matches(";")) return;
        const current = token.at() orelse token.die_like_c();
        if (current.round < operator.round) return;
        token.next();
    }
}

/// FNV-1a over the name's bytes.
fn hash(bytes: []const u8) usize {
    assert(bytes.len < 64 * 1024);
    assert(@sizeOf(u32) == 4);
    var value: u32 = 2166136261;
    for (bytes) |byte| {
        value ^= byte;
        value *%= 16777619;
    }
    return value;
}
