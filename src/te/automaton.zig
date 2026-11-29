// SPDX-License-Identifier: Apache-2.0

//! The automaton half of Thompson's construction: the construction graph is
//! linked, cloned and expanded into the FSA's states and transitions.
//!
//! The C recurses in `clear_visit`, `loop_back`, `clone_nd_stack`,
//! `prep_transitions` and `prep_initial`; this port walks the same graphs with
//! explicit frame stacks, in the same visit order, because the sequence
//! numbers and the verbose output depend on that order.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const errors = @import("errors.zig");
const state = @import("state.zig");
const syntax = @import("syntax.zig");

/// The C's `CONCAT` operator code.
const op_concat = syntax.op_concat;

/// The C's `to_expand`: add a state to the expansion worklist.
pub fn to_expand(t: [*c]abi.NdStack) void {
    assert(t == null or @intFromPtr(t) != 0);
    if (t != null and (t.*.visited & 4) == 0) {
        t.*.pend = abi.expand_q;
        abi.expand_q = t;
    }
}

/// The C's `clear_visit`: clear the visited bit over the choice graph.
pub fn clear_visit(root: [*c]abi.NdStack) void {
    assert(root == null or @intFromPtr(root) != 0);
    var stack: [4096][*c]abi.NdStack = undefined;
    var depth: usize = 0;
    if (root != null) {
        stack[depth] = root;
        depth += 1;
    }
    while (depth > 0) {
        depth -= 1;
        const t = stack[depth];
        t.*.visited = 0;
        if (t.*.lft != null) {
            stack[depth] = t.*.lft;
            depth += 1;
        }
        if (t.*.rgt != null) {
            stack[depth] = t.*.rgt;
            depth += 1;
        }
    }
}

/// The C's `loop_back`: connect a graph's tail to a target state.
pub fn loop_back(a_in: [*c]abi.NdStack, t: [*c]abi.NdStack, caller: c_int) void {
    const Frame = struct {
        a: [*c]abi.NdStack,
        stage: u8,
    };
    var stack: [4096]Frame = undefined;
    var depth: usize = 0;
    stack[depth] = .{ .a = a_in, .stage = 0 };
    depth += 1;
    while (depth > 0) {
        const frame = &stack[depth - 1];
        const a = frame.a;
        if (frame.stage == 0) {
            if ((a.*.visited & 2) != 0) {
                depth -= 1;
                continue;
            }
            a.*.visited |= 2;
            if (a.*.n != null) {
                if (a.*.n.*.succ == null) {
                    a.*.n.*.succ = t;
                } else {
                    loop_back_tail(a, t, caller);
                }
                depth -= 1;
                continue;
            }
            assert(a.*.lft != null);
            frame.stage = 1;
            stack[depth] = .{ .a = a.*.lft, .stage = 0 };
            depth += 1;
        } else {
            if (a.*.rgt == null) {
                a.*.rgt = t;
            } else {
                frame.stage = 2;
                stack[depth] = .{ .a = a.*.rgt, .stage = 0 };
                depth += 1;
                continue;
            }
            depth -= 1;
        }
    }
}

fn loop_back_tail(a_in: [*c]abi.NdStack, t: [*c]abi.NdStack, caller: c_int) void {
    _ = caller;
    var a = a_in;
    var count: c_int = 0;
    while (a != null and (a.*.rgt != null or a.*.n != null) and count < 100) {
        count += 1;
        if (a.*.rgt != null) {
            a = a.*.rgt;
        } else if (a.*.n != null and a.*.n.*.succ != null) {
            a = a.*.n.*.succ;
        } else if (a.*.n != null) {
            if (a.*.seq != t.*.seq) a.*.n.*.succ = t;
            return;
        }
    }
    if (a == null or count >= 100) {
        _ = abi.fprintf(abi.stderr(), "error: loop_back tail\n");
    }
}

/// The C's `push_star`: build the `*` closure.
pub fn push_star(a: [*c]abi.NdStack) void {
    assert(a == null or @intFromPtr(a) != 0);
    clear_visit(a);
    const t = syntax.mk_el(null, "push_star");
    loop_back(a, t, 4);
    t.*.lft = a;
    t.*.rgt = null;
    syntax.push(t);
}

/// The C's `prep_transitions`: emit the transitions from one state.
pub fn prep_transitions(root: [*c]abi.NdStack, src: c_int, special_in: c_int) void {
    assert(root != null);
    assert(src >= 0);
    const Frame = struct {
        t: [*c]abi.NdStack,
        src: c_int,
        special: c_int,
        match: c_int,
        stage: u8,
    };
    var stack: [4096]Frame = undefined;
    var depth: usize = 0;
    stack[depth] = .{ .t = root, .src = src, .special = special_in, .match = 1, .stage = 0 };
    depth += 1;
    while (depth > 0) {
        const frame = &stack[depth - 1];
        const t = frame.t;
        if (frame.stage == 0) {
            if (t.*.n != null) {
                var s = t.*.n.*.tok;
                if (s == null) {
                    _ = abi.fprintf(abi.stderr(), "cobra: bad expression\n");
                    abi.memusage();
                    abi.noreturn();
                }
                if (s[0] == '^') {
                    s += 1;
                    if (s[0] == '.') errors.te_error("cannot negate '.'") else frame.match = 0;
                }
                if (s[0] == '\\' and s[1] != '"') s += 1;
                var dst: c_int = if (t.*.n.*.succ != null) t.*.n.*.succ.*.seq else abi.seq + 1;
                if (frame.special != 0) dst = frame.special;
                if (abi.strcmp(s, ".") == 0) {
                    state.mk_trans(src, 1, null, dst, t.*.cond);
                } else {
                    state.mk_trans(src, frame.match, s, dst, t.*.cond);
                }
                to_expand(t.*.n.*.succ);
                depth -= 1;
            } else {
                if (t.*.lft != null and t.*.lft.*.lft != null) {
                    if (abi.verbose > 1) _ = abi.printf("Cnode Pair %d\n", t.*.seq);
                    frame.special = src;
                }
                frame.stage = 1;
                stack[depth] = .{
                    .t = t.*.lft,
                    .src = src,
                    .special = frame.special,
                    .match = 1,
                    .stage = 0,
                };
                depth += 1;
            }
        } else {
            if (t.*.rgt != null) {
                frame.t = t.*.rgt;
                frame.special = 0;
                frame.match = 1;
                frame.stage = 0;
            } else {
                state.mk_trans(src, 0, null, abi.seq + 1, t.*.cond);
                depth -= 1;
            }
        }
    }
}

/// The C's `prep_state`: prepare one state's transitions once.
pub fn prep_state(t: [*c]abi.NdStack) void {
    assert(t != null);
    if ((t.*.visited & 4) != 0) return;
    t.*.visited |= 4;
    prep_transitions(t, t.*.seq, 0);
}

/// The C's `prep_initial`: prepare the initial active set.
pub fn prep_initial(root: [*c]abi.NdStack, into: c_int, ix: c_int) void {
    const Frame = struct {
        t: [*c]abi.NdStack,
        into: c_int,
        ix: c_int,
        idone: c_int,
        stage: u8,
    };
    var stack: [4096]Frame = undefined;
    var depth: usize = 0;
    stack[depth] = .{ .t = root, .into = into, .ix = ix, .idone = 0, .stage = 0 };
    depth += 1;
    while (depth > 0) {
        const frame = &stack[depth - 1];
        const t = frame.t;
        if (frame.stage == 0) {
            assert(t.*.n == null);
            if (t.*.lft.*.n != null) {
                state.mk_active(null, null, t.*.seq, t.*.seq, into, ix);
                frame.idone += 1;
                frame.stage = 1;
            } else {
                frame.stage = 1;
                stack[depth] = .{ .t = t.*.lft, .into = into, .ix = ix, .idone = 0, .stage = 0 };
                depth += 1;
            }
        } else {
            if (t.*.rgt != null) {
                if (t.*.rgt.*.n != null) {
                    if (frame.idone == 0) state.mk_active(null, null, t.*.seq, t.*.seq, into, ix);
                    depth -= 1;
                } else {
                    frame.stage = 2;
                    stack[depth] = .{
                        .t = t.*.rgt,
                        .into = into,
                        .ix = ix,
                        .idone = 0,
                        .stage = 0,
                    };
                    depth += 1;
                }
            } else {
                state.mk_active(null, null, abi.seq + 1, abi.seq + 1, into, ix);
                depth -= 1;
            }
        }
    }
}

/// The C's `clone_node`: clone a leaf node and its successor graph.
pub fn clone_node(t: [*c]abi.Node) [*c]abi.Node {
    assert(t == null or @intFromPtr(t) != 0);
    if (t == null) return null;
    const n = abi.emalloc_obj(abi.Node, 74);
    n.type = t.*.type;
    n.tok = t.*.tok;
    n.succ = clone_nd_stack(t.*.succ);
    return n;
}

/// One saved clone frame. `kind` is the node whose children are being cloned:
/// a construction element (`.nd`) or a leaf `Node` (`.node`).
const CloneFrame = struct {
    kind: enum { nd, node },
    t: [*c]abi.NdStack = null,
    node: [*c]abi.Node = null,
    clone: [*c]abi.NdStack = null,
    node_clone: [*c]abi.Node = null,
    stage: u8 = 0,
};

/// The explicit-stack clone walk. `result_nd` and `result_node` are the two
/// result registers the C's recursion returns through.
const CloneMachine = struct {
    const max_frames = 4096;
    frames: [max_frames]CloneFrame = undefined,
    depth: usize = 0,
    result_nd: [*c]abi.NdStack = null,
    result_node: [*c]abi.Node = null,

    fn push(m: *CloneMachine, frame: CloneFrame) void {
        assert(@intFromPtr(m) != 0);
        assert(m.depth < m.frames.len);
        m.frames[m.depth] = frame;
        m.depth += 1;
    }

    fn step_nd(m: *CloneMachine) void {
        assert(@intFromPtr(m) != 0);
        const frame = &m.frames[m.depth - 1];
        switch (frame.stage) {
            0 => {
                if (frame.t == null) {
                    m.result_nd = null;
                    m.depth -= 1;
                    return;
                }
                if (abi.verbose != 0) _ = abi.printf("---clone stack %d\n", abi.seq);
                if (frame.t.*.cloned != 0) {
                    m.result_nd = frame.t;
                    m.depth -= 1;
                    return;
                }
                frame.t.*.cloned += 1;
                const n = abi.emalloc_obj(abi.NdStack, 75);
                n.seq = abi.seq;
                abi.seq += 1;
                frame.clone = n;
                frame.stage = 1;
                m.push(.{ .kind = .node, .node = frame.t.*.n });
            },
            1 => {
                frame.clone.*.n = m.result_node;
                frame.stage = 2;
                m.push(.{ .kind = .nd, .t = frame.t.*.lft });
            },
            2 => {
                frame.clone.*.lft = m.result_nd;
                frame.stage = 3;
                m.push(.{ .kind = .nd, .t = frame.t.*.rgt });
            },
            else => {
                frame.clone.*.rgt = m.result_nd;
                m.result_nd = frame.clone;
                m.depth -= 1;
            },
        }
    }

    fn step_node(m: *CloneMachine) void {
        assert(@intFromPtr(m) != 0);
        const frame = &m.frames[m.depth - 1];
        if (frame.stage == 0) {
            if (frame.node == null) {
                m.result_node = null;
                m.depth -= 1;
                return;
            }
            const n = abi.emalloc_obj(abi.Node, 76);
            n.type = frame.node.*.type;
            n.tok = frame.node.*.tok;
            frame.node_clone = n;
            frame.stage = 1;
            m.push(.{ .kind = .nd, .t = frame.node.*.succ });
        } else {
            frame.node_clone.*.succ = m.result_nd;
            m.result_node = frame.node_clone;
            m.depth -= 1;
        }
    }
};

/// The C's `clone_nd_stack`: clone a construction graph. A construction
/// element's `n` field is a `Node`, and a `Node`'s `succ` is a construction
/// element, so the walk needs two result slots.
pub fn clone_nd_stack(root: [*c]abi.NdStack) [*c]abi.NdStack {
    assert(root == null or @intFromPtr(root) != 0);
    var m = CloneMachine{};
    m.push(.{ .kind = .nd, .t = root });
    while (m.depth > 0) {
        if (m.frames[m.depth - 1].kind == .nd) m.step_nd() else m.step_node();
    }
    return m.result_nd;
}
