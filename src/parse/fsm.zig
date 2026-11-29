// SPDX-License-Identifier: Apache-2.0

//! Control-flow linking: `mk_fsm` and `find_fct` from `cobra_prog.y`.
//!
//! After `fix_while` has rewritten every `while`, `prep_prog` walks the whole
//! statement tree once and sets, for every node, the `a`/`b` links the
//! evaluator jumps through: the leave node of an enclosing `while` for
//! `continue`, its enter node for `break`, the continuation for a return, the
//! body of a called function for a call. The result is the FSM `exec_prog`
//! executes; a missing or mis-ordered link is a different program.
//!
//! The C recurses: `mk_fsm` descends the tree and, at a call, `find_fct`
//! looks the function up and calls `mk_fsm` again on its body — mutual
//! recursion. This module keeps one explicit work stack instead (`stack.zig`),
//! with the C's frames expressed as phases, so the traversal and the block
//! stack (`blocks.zig`) change in exactly the C's order.
//!
//! The C source is `reference/upstream/src/cobra_prog.y` (`mk_fsm`,
//! `find_fct`).

const std = @import("std");
const assert = std.debug.assert;
const context = @import("context.zig");
const c = context;
const tree = @import("tree.zig");
const blocks = @import("blocks.zig");
const stack = @import("stack.zig");
const c_stdio = @import("zibra_compat").stdio;

pub const Lexptr = c.Lexptr;

extern var Ncore: c_int;
extern fn fprintf(stream: ?*anyopaque, format: [*c]const u8, ...) c_int;
extern fn printf(format: [*c]const u8, ...) c_int;
extern fn strcmp(a: [*c]const u8, b: [*c]const u8) c_int;
extern fn show_error(fd: ?*anyopaque, lnr: c_int) void;

/// One pending `mk_fsm` node. `phase` says whether the node is being entered
/// or resumed (a `;` resumes after its left child, a call after the body of the
/// function it calls); `prev` is the `in_fct_def` a call has to restore.
const Frame = struct { node: Lexptr, phase: u8, prev: Lexptr };

/// The pending frames of the walk. It is thread-local because `eval_prog`
/// calls `find_fct` at run time, and `find_fct` can start a walk when a call
/// node was not linked during preparation; workers then run this code
/// concurrently on their own trees. `prep_prog` itself runs on one thread.
threadlocal var work: stack.stack_type(Frame, stack.tree_depth_max) = .{};

const phase_enter: u8 = 0;
const phase_after_left: u8 = 1;
const phase_after_body: u8 = 2;

/// The `Block` on top of worker `ix`'s stack, or null.
fn current_block(ix: c_int) [*c]c.Block {
    assert(ix >= 0 and ix < Ncore);
    assert(c.block != null);
    return c.block[@intCast(ix)];
}

/// Look up the function named by `call`,
/// following the C's left-to-right chain from the newest definition.
fn lookup(name: [*c]const u8) [*c]c.Function {
    assert(name != null);
    var f: [*c]c.Function = c.functions;
    while (f != null) : (f = f.*.nxt) {
        if (strcmp(f.*.nm.*.s, name) == 0) return f;
    }
    return null;
}

/// The C `find_fct` body, split out so `mk_fsm` can call it without recursing:
/// link `call` to its function, and report an unknown name.
fn link_call(call: Lexptr) [*c]c.Function {
    assert(call != null);
    assert(call.*.lft != null);
    const f = lookup(call.*.lft.*.s);
    if (f == null) {
        _ = fprintf(c_stdio.stderr(), "line %d: error: no such function '%s'\n", call.*.lnr,
            call.*.lft.*.s);
        return null;
    }
    call.*.f = f;
    call.*.a = f.*.body;
    if (call.*.a.*.typ == c.IF2 and call.*.a.*.rgt.*.rgt == null) {
        call.*.a.*.rgt.*.rgt = tree.new_lex(c.RETURN, null, null);
    }
    return f;
}

/// Report a `break`/`continue` that has no enclosing `while`, exactly as the C
/// does, and hand back the `STOP` node that replaces the jump target.
fn outside_loop(node: Lexptr, ix: c_int, is_break: bool) Lexptr {
    assert(node != null);
    assert(ix >= 0 and ix < Ncore);
    if (is_break) {
        _ = fprintf(c_stdio.stderr(), "error:%d: break outside while-loop\n", node.*.lnr);
        var b = current_block(ix);
        while (b != null) : (b = b.*.nxt) {
            const enter_tag: c_int = if (b.*.enter != null) b.*.enter.*.tag else 0;
            const leave_tag: c_int = if (b.*.leave != null) b.*.leave.*.tag else 0;
            _ = printf("\t%d - %2d,%2d\n", b.*.btyp, enter_tag, leave_tag);
        }
    } else {
        _ = fprintf(c_stdio.stderr(), "error:%d: continue outside while-loop\n", node.*.lnr);
    }
    c.sep[@intCast(ix)].T_stop += 1;
    return tree.new_lex(c.STOP, null, null);
}

/// The innermost block of `kind` on worker `ix`'s stack, or null.
fn enclosing(ix: c_int, kind: c_int) [*c]c.Block {
    assert(ix >= 0 and ix < Ncore);
    var b = current_block(ix);
    while (b != null and b.*.btyp != kind) : (b = b.*.nxt) {}
    return b;
}

/// The leaf cases: everything that does not descend.
fn enter_leaf(node: Lexptr, ix: c_int) void {
    assert(node != null);
    assert(ix >= 0 and ix < Ncore);
    switch (node.*.typ) {
        c.CONTINUE => {
            const b = enclosing(ix, c.IF2);
            if (b == null) {
                node.*.a = outside_loop(node, ix, false);
            } else {
                node.*.a = b.*.enter;
                node.*.b = null;
            }
        },
        c.BREAK => {
            const b = enclosing(ix, c.IF2);
            if (b == null) {
                node.*.a = outside_loop(node, ix, true);
            } else {
                node.*.a = b.*.leave;
                node.*.b = null;
            }
        },
        c.GOTO => {
            node.*.a = tree.find_label(node.*.lft.*.s);
            if (node.*.a == null) {
                node.*.a = tree.new_lex(c.STOP, null, null);
                c.sep[@intCast(ix)].T_stop += 1;
                show_error(c_stdio.stderr(), node.*.lnr);
            }
            node.*.b = null;
        },
        c.FUNCTION => node.*.a = node.*.c,
        c.RETURN => {
            const b = enclosing(ix, c.CALL);
            node.*.a = if (b != null) b.*.leave else null;
            node.*.b = null;
        },
        else => {
            const b = current_block(ix);
            if (b == null) {
                node.*.a = null;
                node.*.b = null;
            } else if (b.*.btyp == c.WHILE) {
                node.*.a = b.*.enter;
            } else {
                node.*.a = b.*.leave;
            }
        },
    }
}

/// Enter `node`: push the frame it resumes in (when it has work after its
/// children) and then the children the C would have recursed into, in reverse
/// so the first child is processed first. A leaf pushes nothing.
fn enter(node: Lexptr, frame: Frame, ix: c_int) void {
    assert(node != null);
    assert(ix >= 0 and ix < Ncore);
    switch (node.*.typ) {
        c.CALL => enter_call(node, frame, ix),
        ';' => {
            node.*.a = node.*.lft;
            blocks.push_context(node.*.lft, node.*.rgt, ix, 0);
            work.push(.{ .node = node, .phase = phase_after_left, .prev = null });
            work.push(.{ .node = node.*.lft, .phase = phase_enter, .prev = null });
        },
        c.IF, c.IF2 => {
            node.*.a = node.*.rgt.*.lft;
            node.*.b = node.*.rgt.*.rgt;
            const b = current_block(ix);
            if (node.*.b == null and b != null) node.*.b = b.*.leave;
            work.push(.{ .node = node.*.rgt.*.rgt, .phase = phase_enter, .prev = null });
            work.push(.{ .node = node.*.rgt.*.lft, .phase = phase_enter, .prev = null });
        },
        c.ELSE => {
            node.*.a = node.*.rgt;
            work.push(.{ .node = node.*.rgt, .phase = phase_enter, .prev = null });
        },
        c.WHILE => work.push(.{ .node = node.*.rgt, .phase = phase_enter, .prev = null }),
        else => enter_leaf(node, ix),
    }
}

/// Enter a `CALL`: push its context, link it to the function, and queue the
/// function body when this is the first call seen (`has_fsm`).
fn enter_call(node: Lexptr, frame: Frame, ix: c_int) void {
    assert(node != null);
    assert(ix >= 0 and ix < Ncore);
    // A call has no work of its own before its body; `frame` is only carried
    // so the phase and the saved `in_fct_def` travel together.
    _ = frame;
    if (node.*.c == null) {
        const b = current_block(ix);
        if (b != null) node.*.c = b.*.leave;
    }
    blocks.push_context(null, node.*.c, ix, 0);
    current_block(ix).*.btyp = c.CALL;
    const f = link_call(node);
    if (f == null or f.*.has_fsm != 0) {
        _ = blocks.pop_context(ix, 0);
        return;
    }
    f.*.has_fsm += 1;
    work.push(.{ .node = node, .phase = phase_after_body, .prev = c.in_fct_def });
    c.in_fct_def = node.*.lft;
    work.push(.{ .node = f.*.body, .phase = phase_enter, .prev = null });
}

/// C `find_fct`: kept as its own symbol because the translated half names it.
pub export fn find_fct(t: Lexptr, ix: c_int) void {
    assert(t != null);
    assert(ix >= 0 and ix < Ncore);
    const f = link_call(t);
    if (f == null) return;
    if (f.*.has_fsm != 0) return;
    f.*.has_fsm += 1;
    const prev = c.in_fct_def;
    c.in_fct_def = t.*.lft;
    mk_fsm(f.*.body, ix);
    c.in_fct_def = prev;
    c.in_fct_def = null;
}

/// C `mk_fsm`: link every node of `t` for worker `ix`.
pub export fn mk_fsm(t: Lexptr, ix: c_int) void {
    assert(ix >= 0 and ix < Ncore);
    if (t == null) return;
    work.len = 0;
    work.push(.{ .node = t, .phase = phase_enter, .prev = null });
    while (work.pop()) |popped| {
        const done = popped;
        const node = done.node;
        if (node == null) continue;
        if (done.phase == phase_enter) {
            // A resumed frame carries the node it already marked, so the
            // visited test belongs to the enter phase only.
            if ((node.*.visit & 2) != 0) continue;
            node.*.visit |= 2;
            enter(node, done, ix);
            continue;
        }
        if (done.phase == phase_after_left) {
            _ = blocks.pop_context(ix, 0);
            work.push(.{ .node = node.*.rgt, .phase = phase_enter, .prev = null });
            continue;
        }
        assert(done.phase == phase_after_body);
        c.in_fct_def = done.prev;
        c.in_fct_def = null;
        _ = blocks.pop_context(ix, 0);
    }
}
