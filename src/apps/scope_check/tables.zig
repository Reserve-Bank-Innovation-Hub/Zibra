// SPDX-License-Identifier: Apache-2.0

//! The three tables `zibra-scope_check` keeps: functions, identifiers, types.
//!
//! The C allocates a `Fcts` node per function definition, an `Ident` node per
//! distinct identifier and a `Typenm` node per `struct`/`typedef` name, and
//! hashes identifiers into `htab[4096]` by `hash_s(name) & 4095`. The port
//! reserves one array per kind at start-up (one node per token is an upper
//! bound: every node comes from a token) and keeps the C's chains as indices,
//! so nothing allocates during the walk and a full table is a named panic.
//!
//! `hash_s` is the C's own mixer, including the `unsigned int` wrap, because
//! the bucket of a name decides the order in which `checkit` marks tokens and
//! therefore the order of the report.

const std = @import("std");
const assert = std.debug.assert;
const token = @import("zibra_checkers").token;

/// `hash_s`'s bucket count: `htab[4096]`.
pub const buckets: usize = 4096;
/// The C's null pointer, as an index.
pub const none: u32 = 0;

/// `Fcts`: one function definition.
pub const Fcts = struct {
    seq: c_int = 0,
    /// The name token.
    p: ?*token.Prim = null,
    /// The body's closing brace.
    extent: ?*token.Prim = null,
    next: u32 = none,
};

/// `Ident`: one identifier and what was seen of it.
pub const Ident = struct {
    p: ?*token.Prim = null,
    scope: u32 = none,
    fnm: ?[*:0]u8 = null,
    global: c_int = 0,
    tagged: c_int = 0,
    nrscopes: c_int = 0,
    nrfiles: c_int = 0,
    next: u32 = none,
};

/// `Typenm`: a `struct` or `typedef` name.
pub const Typenm = struct {
    h: c_int = 0,
    s: ?[*:0]const u8 = null,
    next: u32 = none,
};

/// The reserved arrays and their capacities, all one node per token.
pub var functions: [*]Fcts = undefined;
pub var idents: [*]Ident = undefined;
pub var typenms: [*]Typenm = undefined;
pub var function_max: u32 = 0;
pub var ident_max: u32 = 0;
pub var typenm_max: u32 = 0;
pub var function_used: u32 = none;
pub var ident_used: u32 = none;
pub var typenm_used: u32 = none;

/// The C's list heads and bucket array.
pub var fct_head: u32 = none;
pub var fct_tail: u32 = none;
pub var htab: [buckets]u32 = @splat(none);
pub var type_head: u32 = none;

/// Reserves the three arrays, one node per token, zeroed.
pub fn reserve() bool {
    assert(buckets == 4096);
    assert(token.tnew >= 0);
    const capacity: usize = @intCast(token.tnew);
    const function_bytes = (capacity + 1) * @sizeOf(Fcts);
    const ident_bytes = (capacity + 1) * @sizeOf(Ident);
    const type_bytes = (capacity + 1) * @sizeOf(Typenm);
    const fcts = allocate(function_bytes) orelse return false;
    const ident_nodes = allocate(ident_bytes) orelse return false;
    const type_nodes = allocate(type_bytes) orelse return false;
    functions = @ptrCast(@alignCast(fcts));
    idents = @ptrCast(@alignCast(ident_nodes));
    typenms = @ptrCast(@alignCast(type_nodes));
    function_max = @intCast(capacity + 1);
    ident_max = @intCast(capacity + 1);
    typenm_max = @intCast(capacity + 1);
    for (&htab) |*head| head.* = none;
    return true;
}

/// `emalloc`, zeroed, with the caller id the C's `emalloc` calls used.
fn allocate(size: usize) ?[*]u8 {
    assert(size > 0);
    assert(size % @sizeOf(usize) <= @sizeOf(usize));
    const block = emalloc(size, 17) orelse return null;
    const bytes: [*]u8 = @ptrCast(block);
    @memset(bytes[0..size], 0);
    return bytes;
}

extern fn emalloc(size: usize, caller: c_int) ?*anyopaque;

/// A new `Fcts` index, panicking by name when the array is full.
pub fn new_function() u32 {
    assert(function_max > 0);
    assert(function_used < function_max);
    function_used += 1;
    return function_used;
}

/// A new `Ident` index.
pub fn new_ident_node() u32 {
    assert(ident_max > 0);
    assert(ident_used < ident_max);
    ident_used += 1;
    return ident_used;
}

/// A new `Typenm` index.
pub fn new_type_node() u32 {
    assert(typenm_max > 0);
    assert(typenm_used < typenm_max);
    typenm_used += 1;
    return typenm_used;
}

/// `hash_s(v)`: the C's mixer over `unsigned int`.
pub fn hash_s(text: []const u8) c_int {
    assert(text.len < 64 * 1024);
    assert(@sizeOf(u32) == 4);
    var h: u32 = 0x88888EEF;
    for (text) |byte| {
        const shifted = (h << 4) ^ (h >> 28);
        h ^= shifted +% byte;
    }
    const mixed = h ^ (h >> 12);
    return @bitCast(mixed);
}
