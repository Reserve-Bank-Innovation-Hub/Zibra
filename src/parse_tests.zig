// SPDX-License-Identifier: Apache-2.0

//! Focused tests for the hand-written inline-program parser.
//!
//! These tests run the parser and the tree walks it owns (`fix_while`,
//! `mk_fsm`, `opt_fsm`, `dup_tree`, `clr_marks`, `ini_vars`, `ini_blocks`)
//! without the translated evaluator or the pattern engine. They are a unit
//! test, not a differential authority: byte-identical behaviour against the
//! pinned C build is proven by `docs/evidence/parse-link-corpus.txt` and the
//! repository's differential suite (see `docs/stream4.md` §7).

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

/// The engine's `emalloc` zeroes every block it hands out; the stub must too,
/// or the tables it backs would start from garbage.
pub export fn emalloc(size: usize, caller: c_int) ?*anyopaque {
    _ = caller;
    if (size == 0) return null;
    const slice = std.heap.c_allocator.alloc(u8, size) catch @panic("parse test: out of memory");
    @memset(slice, 0);
    return @ptrCast(slice.ptr);
}

pub export fn hmalloc(size: usize, ix: c_int, caller: c_int) ?*anyopaque {
    _ = ix;
    _ = caller;
    if (size == 0) return null;
    const slice = std.heap.c_allocator.alloc(u8, size) catch @panic("parse test: out of memory");
    @memset(slice, 0);
    return @ptrCast(slice.ptr);
}

pub export fn is_pset(name: [*c]const u8) c_int {
    _ = name;
    return 0;
}

pub export fn show_error(fd: ?*anyopaque, lnr: c_int) void {
    _ = fd;
    _ = lnr;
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

fn reset_tables() void {
    parse.vars.ini_vars();
    parse.context.n_blocks = 0;
    parse.vars.ini_blocks();
}

fn free_count(ix: c_int) usize {
    var count: usize = 0;
    var b: [*c]c.Block = c.b_free[@intCast(ix)];
    while (b != null) : (b = b.*.nxt) count += 1;
    return count;
}

test "tree walk: fix_while rewrites a while into the if2 form" {
    try parse_text("{ while (1) { print 2; } }");
    reset_tables();
    const fixed = parse.passes.fix_while(c.p_tree);
    try std.testing.expect(fixed != null);
    // d1 ';' with the body behind it: d->lft = the IF2, d->rgt = the SKIP.
    try std.testing.expectEqual(@as(c_int, ';'), fixed.*.typ);
    try std.testing.expectEqual(@as(c_int, c.IF2), fixed.*.lft.*.typ);
    try std.testing.expectEqual(@as(c_int, c.SKIP), fixed.*.rgt.*.typ);
    // t->a is the ';' that loops back, g->lft is the body, g->rgt is t.
    const loop = fixed.*.lft;
    try std.testing.expect(loop.*.a != null);
    try std.testing.expect(loop.*.a.*.lft != null);
    try std.testing.expectEqual(@as(c_int, c.PRINT), loop.*.a.*.lft.*.typ);
    try std.testing.expect(loop.*.a.*.rgt == loop);
}

test "tree walk: mk_fsm links a statement chain through a" {
    try parse_text("{ print 1; print 2; }");
    reset_tables();
    // The root ';' needs a block table; `n_blocks` sets how many blocks
    // `ini_blocks` pre-fills.
    const root = c.p_tree;
    try std.testing.expectEqual(@as(c_int, ';'), root.*.typ);
    c.n_blocks = 2;
    parse.vars.ini_blocks();
    parse.fsm.mk_fsm(root, 0);
    // ';' runs its left child, and that child resumes at the ';' right side.
    try std.testing.expectEqual(@as(c_int, c.PRINT), root.*.a.*.typ);
    try std.testing.expect(root.*.a.*.a == root.*.rgt);
    // The last statement has no enclosing context, so its continuation is the
    // end of the path, exactly as `mk_fsm`'s default case leaves it.
    try std.testing.expectEqual(@as(c_int, c.PRINT), root.*.rgt.*.typ);
    try std.testing.expect(root.*.rgt.*.a == null);
}

test "tree walk: opt_fsm skips the empty statement and dup_tree copies once" {
    try parse_text("{ print 1; print 2; }");
    reset_tables();
    c.n_blocks = 2;
    parse.vars.ini_blocks();
    const root = c.p_tree;
    parse.fsm.mk_fsm(root, 0);
    parse.passes.opt_fsm(root);
    // The first print now jumps straight to the second statement's print,
    // because the ';' it pointed at has no `b`.
    try std.testing.expectEqual(@as(c_int, c.PRINT), root.*.a.*.a.*.typ);
    const copy = parse.passes.dup_tree(root, 0);
    try std.testing.expect(copy != null and copy != root);
    try std.testing.expectEqual(root.*.typ, copy.*.typ);
    // The original is marked, and a second visit inside the same walk returns
    // the original rather than a third copy.
    try std.testing.expect((root.*.visit & 32) != 0);
    const again = parse.passes.dup_tree(root, 0);
    try std.testing.expect(again == root);
    // clr_marks resets the bit so the next worker gets a fresh copy.
    parse.passes.clr_marks(root);
    try std.testing.expectEqual(@as(c_ushort, 0), root.*.visit);
}

test "tables: ini_blocks pre-fills n_blocks plus two blocks per worker" {
    parse.vars.ini_vars();
    c.block = null;
    c.b_free = null;
    c.n_blocks = 3;
    parse.vars.ini_blocks();
    try std.testing.expectEqual(@as(usize, 5), free_count(0));
    // A second call with the same width must not allocate more.
    parse.vars.ini_blocks();
    try std.testing.expectEqual(@as(usize, 5), free_count(0));
}

test "tables: mk_var and check_var agree on depth and rm_var removes" {
    parse.vars.ini_vars();
    c.Cdepth[0] = 0;
    var name_buf = [_:0]u8{ 'q', 'q' };
    const name: [*c]const u8 = @ptrCast(&name_buf);
    const created = parse.vars.mk_var(name, c.VAL, 0);
    try std.testing.expect(created != null);
    try std.testing.expect(created.*.cdepth == 0);
    try std.testing.expect(parse.vars.check_var(name, 0) == created);
    parse.vars.rm_var(name, 1, 0);
    const after = parse.vars.check_var(name, 0);
    // Gone from the table: the C returns its static dummy with no name.
    try std.testing.expect(after != created);
}
