// SPDX-License-Identifier: Apache-2.0

//! The statement-tree passes that run between parsing and evaluation.
//!
//! `prep_prog` calls these four walks in order: `fix_while` turns every `while`
//! into the `IF2` form the evaluator links, `mk_fsm` (in `fsm.zig`) links
//! control flow, `opt_fsm` strips the `SKIP` and empty `;` nodes that linking
//! produced, and `dup_tree` copies the finished tree once per worker so each
//! core has its own marks. `clr_marks` resets the `visit` bits the copies use.
//!
//! The C implements all four with recursion. Tiger Style replaces recursion
//! with explicit, bounded state, so each walk keeps its pending nodes in a
//! fixed-capacity stack (`stack.zig`). The traversal order, the `visit` bit
//! each walk owns, and the node the C returned are preserved exactly: the
//! evaluator reads the resulting `a`/`b` links, so a different order would be
//! a different program.
//!
//! The C source is `reference/upstream/src/cobra_prog.y` (`fix_while`,
//! `opt_fsm`, `dup_tree`, `clr_marks`).

const std = @import("std");
const assert = std.debug.assert;
const context = @import("context.zig");
const c = context;
const tree = @import("tree.zig");
const stack = @import("stack.zig");

pub const Lexptr = c.Lexptr;

extern fn emalloc(size: usize, caller: c_int) ?*anyopaque;
extern fn hmalloc(size: usize, ix: c_int, caller: c_int) ?*anyopaque;
extern fn strlen(s: [*c]const u8) usize;
extern fn strcpy(dst: [*c]u8, src: [*c]const u8) [*c]u8;

/// One pending `fix_while` frame: the node and how far its children are done.
const FixFrame = struct { node: Lexptr, phase: u8 };
var fix_stack: stack.stack_type(FixFrame, stack.tree_depth_max) = .{};

/// Copy one node for `dup_tree`, including its text.
fn duplicate(node: Lexptr, ix: c_int) Lexptr {
    assert(node != null);
    assert(ix >= 0);
    const raw = hmalloc(@sizeOf(c.Lextok), ix, 88) orelse @panic("parse: out of memory");
    const copy: Lexptr = @ptrCast(@alignCast(raw));
    copy.* = node.*;
    if (node.*.s != null) {
        const n = strlen(node.*.s) + 1;
        const text_raw = hmalloc(n, ix, 89) orelse @panic("parse: out of memory");
        const text: [*c]u8 = @ptrCast(@alignCast(text_raw));
        _ = strcpy(text, node.*.s);
        copy.*.s = text;
    }
    assert(copy.*.typ == node.*.typ);
    return copy;
}

/// The `n`th child of a node in `dup_tree`'s order: `a`, `b`, `c`, `core`,
/// `lft`, `rgt`. The C visits them in exactly that sequence.
fn nth_child(node: Lexptr, index: u8) Lexptr {
    assert(node != null);
    assert(index < 6);
    return switch (index) {
        0 => node.*.a,
        1 => node.*.b,
        2 => node.*.c,
        3 => node.*.core,
        4 => node.*.lft,
        else => node.*.rgt,
    };
}

/// Store the duplicated `n`th child on `copy`.
fn set_nth_child(copy: Lexptr, index: u8, value: Lexptr) void {
    assert(copy != null);
    assert(index < 6);
    switch (index) {
        0 => copy.*.a = value,
        1 => copy.*.b = value,
        2 => copy.*.c = value,
        3 => copy.*.core = value,
        4 => copy.*.lft = value,
        else => copy.*.rgt = value,
    }
}

/// Pending nodes for `clr_marks` and `opt_fsm`. Module globals keep the walk
/// stacks out of the C stack frame; the walks are not reentrant, which each
/// entry asserts by clearing the length.
var mark_stack: stack.stack_type(Lexptr, stack.tree_depth_max) = .{};
var opt_stack: stack.stack_type(Lexptr, stack.tree_depth_max) = .{};
const CopyFrame = struct { node: Lexptr, copy: Lexptr, next: u8 };
var copy_stack: stack.stack_type(CopyFrame, stack.tree_depth_max) = .{};

/// C `clr_marks`: clear every `visit` bit reachable from `p`.
pub export fn clr_marks(p: Lexptr) void {
    if (p == null) return;
    mark_stack.len = 0;
    const pending = &mark_stack;
    pending.push(p);
    while (pending.pop()) |node| {
        if (node == null or node.*.visit == 0) continue;
        node.*.visit = 0;
        pending.push(node.*.a);
        pending.push(node.*.b);
        pending.push(node.*.c);
        pending.push(node.*.core);
        pending.push(node.*.lft);
        pending.push(node.*.rgt);
    }
}

/// C `opt_fsm`: drop `SKIP` and empty `;` nodes from the `a`/`b` links.
pub export fn opt_fsm(t: Lexptr) void {
    if (t == null) return;
    opt_stack.len = 0;
    const pending = &opt_stack;
    pending.push(t);
    while (pending.pop()) |node| {
        if (node == null or (node.*.visit & 8) != 0) continue;
        node.*.visit |= 8;
        while (node.*.a != null and node.*.a.*.typ == c.SKIP) {
            node.*.a = node.*.a.*.a;
        }
        while (node.*.b != null and node.*.b.*.typ == c.SKIP) {
            node.*.b = node.*.b.*.a;
        }
        while (node.*.a != null and node.*.a.*.typ == ';' and node.*.a.*.b == null) {
            node.*.a = node.*.a.*.a;
        }
        pending.push(node.*.b);
        pending.push(node.*.a);
    }
}

/// The post-order rewrite of one `fix_while` node: the C's action after both
/// children are fixed. Returns the node that replaces `t`.
fn fix_finish(t: Lexptr) Lexptr {
    assert(t != null);
    if (t.*.typ == c.WHILE) {
        const d = fresh_node(';', t.*.lnr, 79);
        const e = fresh_node(c.SKIP, t.*.lnr, 79);
        const f = fresh_node(0, t.*.lnr, 79);
        const g = fresh_node(';', t.*.lnr, 79);
        d.*.visit |= 1;
        e.*.visit |= 1;
        g.*.visit |= 1;
        d.*.lft = t;
        d.*.rgt = e;
        t.*.typ = c.IF2;
        t.*.a = g;
        g.*.lft = t.*.rgt;
        g.*.rgt = t;
        t.*.rgt = f;
        f.*.lft = g;
        f.*.visit |= 1;
        return d;
    }
    if (t.*.typ == c.IF) {
        assert(t.*.rgt != null);
        t.*.a = t.*.rgt.*.lft;
        t.*.b = t.*.rgt.*.rgt;
    }
    return t;
}

/// One node of the `while` expansion: `tag`, `lnr` and `typ` are all the C sets
/// before it links the node into the tree; `emalloc` zeroes the rest.
fn fresh_node(tp: c_int, lnr: c_int, caller: c_int) Lexptr {
    assert(tp >= 0);
    assert(caller >= 0);
    const raw = emalloc(@sizeOf(c.Lextok), caller) orelse @panic("parse: out of memory");
    const node: Lexptr = @ptrCast(@alignCast(raw));
    node.* = std.mem.zeroes(c.Lextok);
    node.*.tag = @truncate(@as(c_uint, @bitCast(c.p_seq)));
    node.*.lnr = lnr;
    node.*.typ = tp;
    c.p_seq += 1;
    return node;
}

/// C `fix_while`: convert every `WHILE` into the `IF2`/`SKIP`/`;` form.
pub export fn fix_while(t: Lexptr) Lexptr {
    if (t == null) return null;
    fix_stack.len = 0;
    fix_stack.push(.{ .node = t, .phase = 0 });
    var value: Lexptr = null;
    var have_value = false;
    while (true) {
        if (have_value) {
            if (fix_stack.empty()) return value;
            const parent = fix_stack.top();
            if (parent.phase == 1) {
                parent.node.*.lft = value;
                parent.phase = 2;
                have_value = false;
                fix_stack.push(.{ .node = parent.node.*.rgt, .phase = 0 });
                continue;
            }
            assert(parent.phase == 2);
            parent.node.*.rgt = value;
            value = fix_finish(parent.node);
            _ = fix_stack.pop();
            continue;
        }
        const frame = fix_stack.top();
        assert(frame.phase == 0);
        const node = frame.node;
        if (node == null or (node.*.visit & 1) != 0) {
            value = node;
            have_value = true;
            _ = fix_stack.pop();
            continue;
        }
        node.*.visit |= 1;
        // A node with no children needs no frame: `fix_finish` only rewrites
        // WHILE and IF, and both always have children. Leaf tokens are the
        // majority of a program tree, so this keeps them off the stack.
        if (node.*.lft == null and node.*.rgt == null and
            node.*.typ != c.WHILE and node.*.typ != c.IF)
        {
            value = node;
            have_value = true;
            _ = fix_stack.pop();
            continue;
        }
        frame.phase = 1;
        fix_stack.push(.{ .node = node.*.lft, .phase = 0 });
    }
}

/// C `dup_tree`: copy `p` for worker `ix`, sharing nodes already copied by this
/// call (`visit & 32`) and leaving `f` pointing at the original function.
pub export fn dup_tree(p: Lexptr, ix: c_int) Lexptr {
    assert(ix >= 0);
    if (p == null) return null;
    copy_stack.len = 0;
    const pending = &copy_stack;
    pending.push(.{ .node = p, .copy = null, .next = 0 });
    var value: Lexptr = null;
    var have_value = false;
    while (true) {
        if (have_value) {
            if (pending.empty()) return value;
            const parent = pending.top();
            assert(parent.next > 0);
            set_nth_child(parent.copy, parent.next - 1, value);
            have_value = false;
            continue;
        }
        const frame = pending.top();
        if (frame.copy == null) {
            const node = frame.node;
            assert(node != null);
            if ((node.*.visit & 32) != 0) {
                value = node;
                have_value = true;
                _ = pending.pop();
                continue;
            }
            node.*.visit |= 32;
            frame.copy = duplicate(node, ix);
        }
        if (frame.next < 6) {
            const child = nth_child(frame.node, frame.next);
            frame.next += 1;
            if (child == null) {
                value = null;
                have_value = true;
                continue;
            }
            pending.push(.{ .node = child, .copy = null, .next = 0 });
            continue;
        }
        value = frame.copy;
        have_value = true;
        _ = pending.pop();
    }
}
