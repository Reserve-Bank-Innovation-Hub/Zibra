// SPDX-License-Identifier: Apache-2.0

//! The taint tags and the family's own globals.
//!
//! `find_taint.h` gave every unit the same eleven mark bits, the four `mset`
//! slots and the globals `find_taint.c` defined (`ngets`, `warnings`, `Cfg`,
//! and the static counters). The bits are observable — they are printed by
//! `what_mark` through the C's own `marks[]` names — so they keep the C's
//! values exactly, and one file owns them so no module can invent a second set.
//!
//! `mset[]` is an array of C `short`s on the token: the C ANDs and ORs them as
//! `int` and stores back through the short, which truncates. The accessors here
//! do the same and say so, rather than letting each caller re-derive it.

const std = @import("std");
const assert = std.debug.assert;
const engine = @import("engine.zig");
const Prim = engine.Prim;
const token = engine.token;

/// `enum Tags`: the mark bits a token can carry.
pub const fct_name: c_int = 1;
pub const target: c_int = 2;
pub const alloca: c_int = 4;
pub const use_of_taint: c_int = 8;
pub const derived_from_taint: c_int = 16;
pub const prop_via_fct: c_int = 32;
pub const vulnerable_target: c_int = 64;
pub const corruptable_source: c_int = 128;
pub const external_source: c_int = 256;
pub const derived_from_external: c_int = 512;
pub const stop: c_int = 1024;

/// `enum Seen`: the `mset[0]` bits that stop a second visit.
pub const seen_var: c_int = 1;
pub const seen_param: c_int = 2;
pub const seen_decl: c_int = 4;

/// The C's names for the bits, printed by `what_mark` in this order.
pub const mark_names = [12][*:0]const u8{
    "None", "FctName", "Target", "Alloca", //
    "Taintable", "DerivedFromTaint", "PropViaFct", //
    "VulnerableTarget",    "CorruptableSource", "ExternalSource", //
    "DerivedFromExternal", "Stop",
};

/// The six bracket tokens `sanity_check` counts.
pub const link_names = [6][*:0]const u8{ "[", "]", "(", ")", "{", "}" };

// The globals `find_taint.c` defined. `ngets`, `warnings` and `Cfg` were the
// file's globals (`find_taint.h` declared them, and the other two units read
// them); the rest were `static`. The copy the app links no longer defines any
// of them, so this file is the one owner.

/// `setlimit`: `--limitN` in thousands of tokens; never changed after init.
pub var setlimit: c_int = 0;
/// The C's `Into`: which `mset` slot `save_set` fills.
var into: c_int = 0;
/// Set once the "potentially dangerous assignments" banner is printed.
pub var banner: c_int = 0;
/// `gets()` calls that write into a taintable object.
pub var ngets_bad: c_int = 0;
/// `fopen`-like calls with a tainted argument.
pub var nfopen: c_int = 0;
/// Whether the next JSON record opens the array.
pub var first_e: c_int = 1;
/// The number of `gets()` calls seen, and of warnings issued.
pub export var ngets: c_int = 0;
pub export var warnings: c_int = 0;
/// `--cfg=<file>`: the user's configuration file, or null. The name is the C's
/// symbol, kept so the symbol table is the reference's.
pub export var Cfg: [*c]u8 = null;

/// The slot `save_set` is filling.
pub fn into_slot() usize {
    assert(into >= 0);
    assert(into < 4);
    return @intCast(into);
}

/// `Into = slot`, as `save_set` does.
pub fn set_into_slot(slot: c_int) void {
    assert(slot >= 0);
    assert(slot < 4);
    into = slot;
}

/// `strcmp(a, b) == 0` for two C strings of the token list.
pub fn eql(left: [*c]const u8, right: [*c]const u8) bool {
    assert(left != null);
    assert(right != null);
    return engine.strcmp(left, right) == 0;
}

/// `strcmp(text->txt, want) == 0`; a missing text reads as the empty string,
/// as the C's `cobra_txt` does.
pub fn is_text(which: *const Prim, want: []const u8) bool {
    assert(@intFromPtr(which) != 0);
    assert(want.len > 0);
    return std.mem.eql(u8, text_of(which), want);
}

/// `strcmp(which->typ, want) == 0`.
pub fn is_type(which: *const Prim, want: []const u8) bool {
    assert(@intFromPtr(which) != 0);
    assert(want.len > 0);
    return std.mem.eql(u8, typ_of(which), want);
}

/// A token's text as a slice (borrowed from the token list).
pub fn text_of(which: *const Prim) []const u8 {
    assert(@intFromPtr(which) != 0);
    assert(@offsetOf(Prim, "txt") == 16);
    const bytes = which.txt orelse return "";
    return std.mem.span(bytes);
}

/// `p->txt` as the C's `char *`: a token always has text (the empty string
/// when it has no characters), so a missing field dies as the C's read did.
pub fn c_text(which: *const Prim) [*:0]u8 {
    assert(@intFromPtr(which) != 0);
    assert(@offsetOf(Prim, "txt") == 16);
    return which.txt orelse token.die_like_c();
}

/// `p->txt[0]`: the first byte of a token's text, `0` for an empty one.
pub fn first_byte(which: *const Prim) u8 {
    assert(@intFromPtr(which) != 0);
    assert(@offsetOf(Prim, "txt") == 16);
    return c_text(which)[0];
}

/// A token's class as a slice (borrowed from the token list).
pub fn typ_of(which: *const Prim) []const u8 {
    assert(@intFromPtr(which) != 0);
    assert(@offsetOf(Prim, "typ") == 8);
    const bytes = which.typ orelse return "";
    return std.mem.span(bytes);
}

/// `p->mark |= tag`.
pub fn mark_or(which: *Prim, tag: c_int) void {
    assert(@intFromPtr(which) != 0);
    assert(tag != 0);
    which.mark |= tag;
}

/// `p->mset[slot] & tag`, as an `int`.
pub fn mset(which: *const Prim, slot: usize) c_int {
    assert(@intFromPtr(which) != 0);
    assert(slot < 4);
    return which.mset[slot];
}

/// `p->mset[slot] |= tag`, stored back through the C `short`.
pub fn mset_or(which: *Prim, slot: usize, tag: c_int) void {
    assert(@intFromPtr(which) != 0);
    assert(slot < 4);
    which.mset[slot] = @truncate(@as(c_int, which.mset[slot]) | tag);
}

/// `p->mbnd[slot]`.
pub fn mbnd(which: *const Prim, slot: usize) ?*Prim {
    assert(@intFromPtr(which) != 0);
    assert(slot < 4);
    return which.mbnd[slot];
}

/// `p->mbnd[slot] = value`.
pub fn set_mbnd(which: *Prim, slot: usize, value: ?*Prim) void {
    assert(@intFromPtr(which) != 0);
    assert(slot < 4);
    which.mbnd[slot] = value;
}
