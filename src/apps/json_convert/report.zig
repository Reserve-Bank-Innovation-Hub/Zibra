// SPDX-License-Identifier: Apache-2.0

//! The record list `zibra-json_convert` builds from one JSON report file.
//!
//! The C keeps a list of named sets (`Reports`: a `"type"` value) and, per set,
//! a list of `Report` nodes (`file`, `line`, `message`) prepended as records are
//! completed. Both are heap nodes there; here they are two reserved arrays plus
//! a bump-allocated string area, sized by a pre-scan of the file, so nothing
//! allocates while parsing and a bound that is ever reached is a named panic.
//!
//! The upper bounds come from the file itself: every report is created by one
//! of the four field events (`"type"`, `"line"`, `"file"`, `"cobra"`), and every
//! copied string is shorter than the 512-byte field buffer.

const std = @import("std");
const c_stdio = @import("zibra_compat").stdio;
const assert = std.debug.assert;

/// A field buffer's capacity in the C (`char fnm[512]`, `Type[512]`,
/// `Msg[512]`); a copied value is at most 511 bytes.
pub const field_bytes: usize = 512;
/// `char buf[1024]`: the `fgets` line buffer.
pub const line_bytes: usize = 1024;

/// `Report`: one finding.
pub const Report = struct {
    fnm: [*:0]const u8,
    lnr: c_int,
    msg: [*:0]const u8,
    next: u32 = none,
};

/// `Reports`: one named set of findings.
pub const Set = struct {
    nm: [*:0]const u8,
    r: u32 = none,
    next: u32 = none,
};

/// The C's null pointer, as an index.
pub const none: u32 = 0;

/// The reserved arrays and the string area.
var reports: [*]Report = undefined;
var sets: [*]Set = undefined;
var report_used: u32 = none;
var set_used: u32 = none;
var report_max: u32 = 0;
var set_max: u32 = 0;

/// The string area: one bump pointer over the bytes reserved for copies.
var strings: [*]u8 = undefined;
var strings_used: usize = 0;
var strings_max: usize = 0;

/// The set list's head.
pub var list: u32 = none;

/// The C's `total_used`: bytes copied so far, for its out-of-memory message.
var total_used: usize = 0;

/// Reserves the arrays and the string area for the bounds a pre-scan found.
pub fn reserve(report_bound: usize, set_bound: usize) !void {
    assert(report_bound > 0);
    assert(set_bound > 0);
    const page = std.heap.page_allocator;
    const report_bytes = report_bound * @sizeOf(Report);
    const blocks = try page.alignedAlloc(u8, .of(Report), report_bytes);
    reports = @ptrCast(@alignCast(blocks.ptr));
    report_max = @intCast(report_bound);
    const set_bytes = set_bound * @sizeOf(Set);
    const set_block = try page.alignedAlloc(u8, .of(Set), set_bytes);
    sets = @ptrCast(@alignCast(set_block.ptr));
    set_max = @intCast(set_bound);
    // Each report copies a file name and a message, each at most one field
    // buffer; each set copies one name.
    strings_max = report_bound * 2 * field_bytes + set_bound * field_bytes;
    const string_block = try page.alloc(u8, strings_max);
    strings = string_block.ptr;
    strings_used = 0;
    report_used = none;
    set_used = none;
    list = none;
}

/// `new_named_set(s)`: a new set, warning when the name is already there.
pub fn new_named_set(name: [*:0]const u8) u32 {
    assert(@intFromPtr(name) != 0);
    assert(set_used <= set_max);
    var index = list;
    while (index != none) : (index = sets[index].next) {
        if (equal(sets[index].nm, name)) {
            _ = fprintf(c_stdio.stderr(), "warning: set name %s already exists\n", sets[index].nm);
            _ = fprintf(c_stdio.stderr(), "         this new copy hides the earlier one\n");
            break;
        }
    }
    const node = take_set();
    sets[node] = .{ .nm = copy(name), .next = list };
    list = node;
    return node;
}

/// `add_report(Type, msg, fnm, lnr)`: find or create the set, prepend a report.
pub fn add_report(kind: [*:0]const u8, msg: ?[*:0]const u8, file: [*:0]const u8, line: c_int) void {
    assert(@intFromPtr(kind) != 0);
    assert(@intFromPtr(file) != 0);
    var index = list;
    while (index != none) : (index = sets[index].next) {
        if (equal(sets[index].nm, kind)) break;
    }
    const set = if (index == none) new_named_set(kind) else index;
    const node = take_report();
    const copied_msg: [*:0]const u8 = if (msg) |text| copy(text) else "";
    reports[node] = .{
        .fnm = copy(file),
        .lnr = line,
        .msg = copied_msg,
        .next = sets[set].r,
    };
    sets[set].r = node;
}

/// The `Reports` list's head index.
pub fn head() u32 {
    assert(set_used <= set_max);
    assert(list <= set_used);
    return list;
}

/// One set by index.
pub fn set_at(index: u32) *const Set {
    assert(index != none);
    assert(index <= set_used);
    return &sets[index];
}

/// One report by index.
pub fn report_at(index: u32) *const Report {
    assert(index != none);
    assert(index <= report_used);
    return &reports[index];
}

/// `strcmp(left, right) == 0` over two C strings.
pub fn equal(left: [*:0]const u8, right: [*:0]const u8) bool {
    assert(@intFromPtr(left) != 0);
    assert(@intFromPtr(right) != 0);
    return std.mem.eql(u8, std.mem.span(left), std.mem.span(right));
}

fn take_set() u32 {
    assert(set_max > 0);
    assert(set_used <= set_max);
    if (set_used >= set_max) @panic("json_convert: more sets than the pre-scan counted");
    set_used += 1;
    return set_used;
}

fn take_report() u32 {
    assert(report_max > 0);
    assert(report_used <= report_max);
    if (report_used >= report_max) @panic("json_convert: more reports than the pre-scan counted");
    report_used += 1;
    return report_used;
}

/// `emalloc(strlen(s)+1, who)` followed by `strcpy`: one copy in the area.
fn copy(text: [*:0]const u8) [*:0]const u8 {
    assert(@intFromPtr(text) != 0);
    assert(strings_max > 0);
    const bytes = std.mem.span(text);
    const size = bytes.len + 1;
    if (strings_used + size > strings_max) @panic("json_convert: string area exhausted");
    const at = strings + strings_used;
    @memcpy(at[0..bytes.len], bytes);
    at[bytes.len] = 0;
    strings_used += size;
    total_used += size;
    return @ptrCast(at);
}

extern fn fprintf(stream: ?*anyopaque, format: [*c]const u8, ...) c_int;
