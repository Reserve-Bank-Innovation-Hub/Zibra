// SPDX-License-Identifier: Apache-2.0

//! The graphviz dump of the construction graph (`-pde`): `show_fsm`,
//! `show_state` and `show_transition`.
//!
//! The C's `show_state` and `show_transition` call each other; this port
//! walks the graph with an explicit stack and keeps the C's visit order and
//! output.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");

/// The C's `show_transition`: one edge in the DOT dump.
pub fn show_transition(fd: [*c]abi.FILE, from: [*c]abi.NdStack, to: [*c]abi.NdStack) void {
    assert(fd != null);
    assert(from != null);
    var cur = to;
    while (cur != null) {
        if (cur.*.n != null and cur.*.n.*.tok != null and abi.strlen(cur.*.n.*.tok) == 0) {
            cur = cur.*.n.*.succ;
            continue;
        }
        _ = abi.fprintf(fd, "\tN%d -> N%d;\n", from.*.seq, cur.*.seq);
        show_state(fd, cur);
        return;
    }
    _ = abi.fprintf(fd, "\tN%d -> accept;\n", from.*.seq);
}

/// The C's `show_state`: the recursive DOT dump, with an explicit stack.
pub fn show_state(fd: [*c]abi.FILE, root: [*c]abi.NdStack) void {
    const ShowFrame = struct {
        kind: enum { state, transition },
        node: [*c]abi.NdStack,
        from: [*c]abi.NdStack,
    };
    var stack: [4096]ShowFrame = undefined;
    var depth: usize = 0;
    stack[depth] = .{ .kind = .state, .node = root, .from = null };
    depth += 1;
    while (depth > 0) {
        depth -= 1;
        const frame = stack[depth];
        if (frame.kind == .state) {
            const now = frame.node;
            if (now == null or (now.*.visited & 1) != 0) continue;
            now.*.visited |= 1;
            if (now.*.n != null) {
                assert(now.*.n.*.tok != null);
                _ = abi.fprintf(fd, "\tN%d [label=\"%s\" shape=box];\n", now.*.seq, now.*.n.*.tok);
                stack[depth] = .{ .kind = .transition, .node = now.*.n.*.succ, .from = now };
                depth += 1;
            } else {
                assert(now.*.lft != null);
                _ = abi.fprintf(
                    fd,
                    "\tN%d [label=\"choice (%d)\" shape=circle];\n",
                    now.*.seq,
                    now.*.seq,
                );
                stack[depth] = .{ .kind = .transition, .node = now.*.rgt, .from = now };
                depth += 1;
                stack[depth] = .{ .kind = .transition, .node = now.*.lft, .from = now };
                depth += 1;
            }
        } else {
            var cur = frame.node;
            while (cur != null) {
                if (cur.*.n != null and cur.*.n.*.tok != null and abi.strlen(cur.*.n.*.tok) == 0) {
                    cur = cur.*.n.*.succ;
                    continue;
                }
                _ = abi.fprintf(fd, "\tN%d -> N%d;\n", frame.from.*.seq, cur.*.seq);
                stack[depth] = .{ .kind = .state, .node = cur, .from = null };
                depth += 1;
                break;
            }
            if (cur == null) _ = abi.fprintf(fd, "\tN%d -> accept;\n", frame.from.*.seq);
        }
    }
}

/// The C's `show_fsm`: write the DOT file and run the viewer.
pub fn show_fsm() void {
    const fd = abi.fopen(&abi.CobraDot, "a");
    if (fd == null) {
        _ = abi.fprintf(abi.stderr(), "cannot create '%s'\n", &abi.CobraDot);
        return;
    }
    _ = abi.fprintf(fd, "digraph re {\n");
    _ = abi.fprintf(fd, "\tnode [margin=0 fontsize=8];\n");
    _ = abi.fprintf(fd, "\tstart [shape=plaintext];\n");
    _ = abi.fprintf(fd, "\taccept [shape=doublecircle label=\"accept (%d)\"];\n", abi.seq + 1);
    _ = abi.fprintf(fd, "\tstart -> N%d;\n", abi.nd_stack.*.seq);
    show_state(fd, abi.nd_stack);
    _ = abi.fprintf(fd, "}\n");
    _ = abi.fclose(fd);
    if (abi.preserve != 0 and abi.json_format == 0) {
        _ = abi.printf("wrote '%s'\n", &abi.CobraDot);
    }
    if (abi.system(&abi.ShowDot) < 0) abi.perror(&abi.ShowDot);
}
