// SPDX-License-Identifier: Apache-2.0

//! The evaluator's diagnostic printers: `tok2txt`, `draw_ast`, `draw_fsm` and
//! `dump_graph`.
//!
//! Three of them write a Graphviz file (`-preserve`, `-debug 3`, `-debug 4`
//! and `showprog`); `tok2txt` is also part of every error message the
//! evaluator prints, and it is shared with the parser. Its single owner is
//! `src/parse/tree.zig`, which reproduces the C's keyword/operator tables from
//! the same rows; the wrapper here keeps that owner explicit so no second copy
//! can drift.
//!
//! The C walks are recursive. Each is an explicit bounded stack here, because
//! a program's statement tree is as deep as its longest chain of `;` nodes.
//! The walk order is part of the output: `draw_ast` prints a child's subtree
//! before the edge that names it, `draw_fsm` follows `a` then `b` (and `c` for
//! a call), and `dump_graph` prints an edge before descending. The stacks are
//! sized `2 * tree_depth_max` frames, which is more than the interleaving of
//! visits and edges can produce for a tree that depth, and exhaustion is a
//! named panic.

const std = @import("std");
const assert = std.debug.assert;
const context = @import("zibra_parse").context;
const walk = @import("walk.zig");
const externs = @import("externs.zig");

const Lextok = context.Lexptr;
const FILE = context.File;

/// C `tok2txt`: render a token for diagnostics. The printer is the parser's.
pub export fn tok2txt(t: Lextok, x: ?*FILE) void {
    assert(x != null);
    assert(@intFromPtr(t) != 0 or t == null);
    @import("zibra_parse").tree.tok2txt(t, @ptrCast(x));
}

/// One pending action of a printer walk: a subtree to number and print, or an
/// edge to print once the subtree it points at has been visited.
const Step = struct {
    /// The subtree to visit, or the child an edge points at.
    node: Lextok = null,
    /// Tag of the node an edge starts at (`draw_ast`, `draw_fsm`).
    from_tag: c_int = 0,
    /// Node an edge starts at (`dump_graph`, which prints addresses).
    parent: Lextok = null,
    /// Edge label kind; 0 marks a visit.
    label: u8 = 0,
};

const Steps = walk.stack(Step);

/// C `draw_ast`: number every node in first-visit order and write the AST.
pub export fn draw_ast(t_in: Lextok, x: ?*FILE) void {
    assert(x != null);
    assert(@intFromPtr(x) != 0);
    var work = Steps.begin();
    defer work.finish();
    work.push(.{ .node = t_in });
    while (work.pop()) |step| {
        if (step.label != 0) {
            _ = externs.fprintf(
                x,
                "n%d -> n%d [label=%c];\n",
                step.from_tag,
                step.node.*.tag,
                step.label,
            );
            continue;
        }
        const node = step.node;
        if (node == null or node.*.tag != 0) continue;
        node.*.tag = @truncate(@as(c_uint, @bitCast(context.p_seq)));
        context.p_seq += 1;
        _ = externs.fprintf(x, "n%d [label=\"", node.*.tag);
        tok2txt(node, x);
        _ = externs.fprintf(x, "\"];\n");
        if (node.*.rgt != null) {
            work.push(.{ .node = node.*.rgt, .from_tag = node.*.tag, .label = 'R' });
            work.push(.{ .node = node.*.rgt });
        }
        if (node.*.lft != null) {
            work.push(.{ .node = node.*.lft, .from_tag = node.*.tag, .label = 'L' });
            work.push(.{ .node = node.*.lft });
        }
    }
}

/// C `draw_fsm`: write the control-flow graph linked by `mk_fsm`.
pub export fn draw_fsm(t_in: Lextok, x: ?*FILE) void {
    assert(x != null);
    assert(@intFromPtr(x) != 0);
    var work = Steps.begin();
    defer work.finish();
    work.push(.{ .node = t_in });
    while (work.pop()) |step| {
        if (step.label != 0) {
            const kind: [*:0]const u8 = if (step.label == 'n') "nxt" else "else";
            _ = externs.fprintf(
                x,
                "n%d -> n%d [label=%s];\n",
                step.from_tag,
                step.node.*.tag,
                kind,
            );
            continue;
        }
        const node = step.node;
        if (node == null or (node.*.visit & 4) != 0) continue;
        node.*.visit |= 4;
        if (node.*.tag == 0) {
            node.*.tag = @truncate(@as(c_uint, @bitCast(context.p_seq)));
            context.p_seq += 1;
        }
        _ = externs.fprintf(x, "n%d [label=\"", node.*.tag);
        tok2txt(node, x);
        _ = externs.fprintf(x, "\"];\n");
        if (node.*.typ == context.NEXT_T or node.*.typ == context.STOP) continue;
        if (node.*.typ == context.CALL) {
            if (node.*.c != null) {
                work.push(.{ .node = node.*.c, .from_tag = node.*.tag, .label = 'n' });
                work.push(.{ .node = node.*.c });
            }
            continue;
        }
        if (node.*.b != null) {
            work.push(.{ .node = node.*.b, .from_tag = node.*.tag, .label = 'e' });
            work.push(.{ .node = node.*.b });
        }
        if (node.*.a != null) {
            work.push(.{ .node = node.*.a, .from_tag = node.*.tag, .label = 'n' });
            work.push(.{ .node = node.*.a });
        }
    }
}

/// C `dump_graph`: the simpler `showprog` dump, marking nodes with `visit & 16`.
pub export fn dump_graph(fd: ?*FILE, t_in: Lextok, tag: [*c]u8) void {
    assert(fd != null);
    assert(tag != null);
    var work = Steps.begin();
    defer work.finish();
    work.push(.{ .node = t_in });
    while (work.pop()) |step| {
        if (step.label != 0) {
            _ = externs.fprintf(fd, "N%p -> N%p;\n", address(step.parent), address(step.node));
            continue;
        }
        const node = step.node;
        if (node == null or (node.*.visit & 16) != 0) {
            _ = externs.fprintf(fd, "N%p;\n", address(node));
            continue;
        }
        node.*.visit |= 16;
        dump_graph_label(fd, node, tag);
        if (node.*.rgt != null) {
            work.push(.{ .node = node.*.rgt, .parent = node, .label = 'R' });
            work.push(.{ .node = node.*.rgt });
        }
        if (node.*.lft != null) {
            work.push(.{ .node = node.*.lft, .parent = node, .label = 'L' });
            work.push(.{ .node = node.*.lft });
        }
    }
}

/// The C's node label: its own text, its token spelling and a one-word type.
fn dump_graph_label(fd: ?*FILE, node: Lextok, tag: [*c]u8) void {
    assert(fd != null);
    assert(node != null);
    if (node.*.s != null and externs.strchr(node.*.s, '\n') != null) {
        if (node.*.s[0] != '\n') {
            _ = externs.fprintf(
                fd,
                "N%p [label=\"%s %d %c..<nl> ",
                address(node),
                tag,
                node.*.typ,
                node.*.s[0],
            );
        } else {
            _ = externs.fprintf(
                fd,
                "N%p [label=\"%s %d %s ",
                address(node),
                tag,
                node.*.typ,
                "...<nl>",
            );
        }
    } else {
        const text: [*c]const u8 = if (node.*.s != null) node.*.s else "";
        _ = externs.fprintf(fd, "N%p [label=\"%s %d %s ", address(node), tag, node.*.typ, text);
    }
    const tables = externs.token_tables;
    var index: usize = 0;
    while (index < tables.keywords.len) : (index += 1) {
        if (node.*.typ == tables.keywords[index].t) {
            _ = externs.fprintf(fd, "%s", tables.keywords[index].s);
            break;
        }
    }
    switch (node.*.typ) {
        context.NR => _ = externs.fprintf(fd, "NR %d", node.*.val),
        context.EQ => _ = externs.fprintf(fd, "EQ"),
        context.LE => _ = externs.fprintf(fd, "<="),
        context.GE => _ = externs.fprintf(fd, ">="),
        context.LT => _ = externs.fprintf(fd, "<"),
        context.GT => _ = externs.fprintf(fd, ">"),
        '.' => _ = externs.fprintf(fd, "."),
        ';' => _ = externs.fprintf(fd, ";"),
        '=' => _ = externs.fprintf(fd, "="),
        context.ARG => _ = externs.fprintf(fd, "arg"),
        context.STRING => _ = externs.fprintf(fd, "str"),
        context.SKIP => _ = externs.fprintf(fd, "skip"),
        context.IF2 => _ = externs.fprintf(fd, "if2"),
        context.IF => _ = externs.fprintf(fd, "if"),
        context.GOTO => _ = externs.fprintf(fd, "goto"),
        else => {},
    }
    _ = externs.fprintf(fd, "\" shape=box];\n");
}

/// The `%p` argument for a node, kept in one place so the casts stay honest.
fn address(node: Lextok) ?*anyopaque {
    assert(@intFromPtr(node) != 0 or node == null);
    return @ptrCast(node);
}
