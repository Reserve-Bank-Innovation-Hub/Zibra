// SPDX-License-Identifier: Apache-2.0

//! Focused tests for the hand-written inline-program parser.
//!
//! These tests run the parser without the translated evaluator or the pattern
//! engine. They are a smoke test, not a differential authority: the parser is
//! still not linked into the main binary (see `docs/stream4.md`).

const std = @import("std");
const assert = std.debug.assert;
const parse = @import("parse_entry.zig");
const c = parse.context;

// ---------------------------------------------------------------------------
// The small set of Cobra symbols the parser calls but does not own.
// ---------------------------------------------------------------------------

pub export var Ncore: c_int = 1;
pub export var verbose: c_int = 0;
pub export var no_match: c_int = 0;
pub export var p_debug: c_int = 0;

var yytext_buf: [4096]u8 = undefined;
pub export var yytext: [*c]u8 = @ptrCast(&yytext_buf);

pub export fn emalloc(size: usize, caller: c_int) ?*anyopaque {
    _ = caller;
    if (size == 0) return null;
    const slice = std.heap.c_allocator.alloc(u8, size) catch @panic("parse test: out of memory");
    return @ptrCast(slice.ptr);
}

pub export fn hmalloc(size: usize, ix: c_int, caller: c_int) ?*anyopaque {
    _ = ix;
    _ = caller;
    if (size == 0) return null;
    const slice = std.heap.c_allocator.alloc(u8, size) catch @panic("parse test: out of memory");
    return @ptrCast(slice.ptr);
}

pub export fn is_pset(name: [*c]const u8) c_int {
    _ = name;
    return 0;
}

pub export fn ini_arrays() void {}
pub export fn ini_lists() void {}
pub export fn prepopulate(k: c_int, ix: c_int) void {
    _ = k;
    _ = ix;
}

// ---------------------------------------------------------------------------
// Tests.
// ---------------------------------------------------------------------------

fn parse_text(text: []const u8) !void {
    var buffer: [256]u8 = undefined;
    assert(text.len <= buffer.len);
    @memcpy(buffer[0..text.len], text);
    const file = std.c.fmemopen(&buffer, text.len, "r") orelse return error.FmemopenFailed;
    defer _ = std.c.fclose(file);
    c.pfd = file;
    c.p_lnr = 1;
    c.p_tree = null;
    c.parse_failed = false;
    const rc = parse.xxparse();
    try std.testing.expectEqual(@as(c_int, 1), rc);
    try std.testing.expect(c.p_tree != null);
}

test "parser: print statement" {
    try parse_text("{ print 1; }");
    try std.testing.expectEqual(@as(c_int, c.PRINT), c.p_tree.*.typ);
    try std.testing.expect(c.p_tree.*.lft != null);
    try std.testing.expectEqual(@as(c_int, c.NR), c.p_tree.*.lft.*.typ);
    try std.testing.expectEqual(@as(c_int, 1), c.p_tree.*.lft.*.val);
}

test "parser: assignment statement" {
    try parse_text("{ x = 1; }");
    try std.testing.expectEqual(@as(c_int, '='), c.p_tree.*.typ);
    try std.testing.expect(c.p_tree.*.lft != null);
    try std.testing.expectEqual(@as(c_int, c.NAME), c.p_tree.*.lft.*.typ);
    try std.testing.expect(c.p_tree.*.rgt != null);
    try std.testing.expectEqual(@as(c_int, c.NR), c.p_tree.*.rgt.*.typ);
}
