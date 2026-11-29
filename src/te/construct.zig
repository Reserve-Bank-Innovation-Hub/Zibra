// SPDX-License-Identifier: Apache-2.0

//! The construction pass: reset the automaton, print it, attach position
//! constraints, and hand the graph to `automaton.zig`.
//!
//! `cobra_te.c` parses the pattern with a shunting-yard over a reverse-polish
//! `Node` list (`syntax.zig`), then links and expands the nodes into the NFA
//! (`automaton.zig`). This file owns the reset, the verbose/dot printers and
//! the constraint merge that runs before expansion.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const errors = @import("errors.zig");
const syntax = @import("syntax.zig");
const automaton = @import("automaton.zig");
const state = @import("state.zig");

/// The C's `MAX_CONSTRAINT`.
const max_constraint = syntax.max_constraint;

/// The C's `CONCAT` operator code.
const op_concat = syntax.op_concat;

/// The C's `reinit_te`: reset the construction state between runs.
pub fn reinit_te() void {
    var ix: c_int = 0;
    while (ix < abi.Ncore) : (ix += 1) {
        var which: c_int = 0;
        while (which < 3) : (which += 1) {
            state.free_list(which, ix);
        }
        abi.thrl[@intCast(ix)].current = 0;
    }
    abi.nd_stack = null;
    abi.expand_q = null;
    abi.tokens = null;
    abi.rev_pol = null;
    abi.rev_end = null;
    abi.op_stack = null;
    var i: c_int = 0;
    while (i < abi.Ncore) : (i += 1) {
        abi.thrl[@intCast(i)].q_now = null;
    }
    abi.states = null;
    abi.nr_states = 0;
    abi.nrtok = 1;
    abi.seq = 1;
    @import("match_list.zig").clr_matches(1);
    abi.old_matches = abi.matches;
    abi.matches = null;
    var j: c_int = 0;
    while (j < abi.Ncore) : (j += 1) {
        abi.thrl[@intCast(j)].tcur = abi.prim;
    }
}

/// Attaches one `<n>` position constraint. Returns 0 when the C's error
/// return fires (an undefined constraint with a successor), 1 otherwise.
fn merge_position(from: [*c]abi.NdStack, to: [*c]abi.NdStack, n: [*c]abi.Node) c_int {
    assert(from != null);
    assert(n != null and n.*.tok != null);
    from.*.cond = abi.atoi(n.*.tok + 1);
    if (abi.verbose != 0) {
        _ = abi.printf(
            "S%d -> S%d (-> S%d) :: %s -- attach constraint <%d>\n",
            from.*.seq,
            to.*.seq,
            if (n.*.succ != null) n.*.succ.*.seq else -1,
            n.*.tok,
            from.*.cond,
        );
    }
    if (from.*.cond < 0 or from.*.cond > max_constraint or
        !constraint_set(from.*.cond) or n.*.succ == null)
    {
        // A missing successor is the C's dead `if (0)` branch: recoverable.
        if (n.*.succ != null) {
            _ = abi.fprintf(
                abi.stderr(),
                "error: undefined constraint %d %s %s\n",
                from.*.cond,
                abi.cstr(""),
                if (from.*.n != null) abi.cstr("") else abi.cstr("(.*)"),
            );
            from.*.cond = 0;
            return 0;
        }
    }
    if (abi.verbose != 2) {
        if (from.*.n != null) {
            from.*.n.*.succ = n.*.succ;
        } else if (from.*.rgt != null and from.*.rgt.*.seq == to.*.seq) {
            from.*.rgt = n.*.succ;
            if (from.*.lft != null) from.*.lft.*.cond = from.*.cond;
        } else {
            _ = abi.fprintf(
                abi.stderr(),
                "warning: state %d has no node associated with it\n",
                from.*.seq,
            );
            _ = abi.fprintf(
                abi.stderr(),
                "lft: %d, rgt: %d -- to: %d\n",
                if (from.*.lft != null) from.*.lft.*.seq else -1,
                if (from.*.rgt != null) from.*.rgt.*.seq else -1,
                to.*.seq,
            );
        }
    }
    return 1;
}

/// One saved `check_constraints` frame: which child of `now` is next.
const MergeFrame = struct { now: [*c]abi.NdStack, stage: u8 };

/// The C's `merge_constraint` walk, one step at a time.
const MergeMachine = struct {
    const max_frames = 8192;
    const Step = enum { merge, check, deliver, done };

    frames: [max_frames]MergeFrame = undefined,
    depth: usize = 0,
    from: [*c]abi.NdStack,
    to: [*c]abi.NdStack,
    result: c_int = 1,
    step: Step = .merge,

    /// One call of the C's `merge_constraint` body.
    fn merge(m: *MergeMachine) void {
        assert(@intFromPtr(m) != 0);
        if (m.to == null) {
            m.result = 1;
            m.step = .deliver;
            return;
        }
        const n = m.to.*.n;
        if (n == null or n.*.tok == null) {
            m.step = .check;
            return;
        }
        if (abi.strlen(n.*.tok) == 0) {
            m.to = n.*.succ;
            return;
        }
        if (n.*.tok[0] == '<' and abi.isdigit(n.*.tok[1]) != 0) {
            if (merge_position(m.from, m.to, n) == 0) {
                m.result = 0;
                m.step = .deliver;
                return;
            }
            m.to = n.*.succ;
            return;
        }
        m.step = .check;
    }

    /// One call of the C's `check_constraints` (entry).
    fn check(m: *MergeMachine) void {
        assert(@intFromPtr(m) != 0);
        const now = m.to;
        if (now == null or (now.*.visited & 8) != 0) {
            m.result = 1;
            m.step = .deliver;
            return;
        }
        now.*.visited |= 8;
        assert(m.depth < m.frames.len);
        m.from = now;
        if (now.*.n != null) {
            m.frames[m.depth] = .{ .now = now, .stage = 0 };
            m.to = now.*.n.*.succ;
        } else {
            m.frames[m.depth] = .{ .now = now, .stage = 1 };
            m.to = now.*.lft;
        }
        m.depth += 1;
        m.step = .merge;
    }

    /// Returns one result to the saved checks and resumes the next merge.
    fn deliver(m: *MergeMachine) void {
        assert(@intFromPtr(m) != 0);
        while (m.depth > 0) {
            const top = &m.frames[m.depth - 1];
            if (top.stage == 1 and m.result != 0) {
                top.stage = 2;
                m.from = top.now;
                m.to = top.now.*.rgt;
                m.step = .merge;
                return;
            }
            m.depth -= 1;
        }
        m.step = .done;
    }
};

/// Drives the machine to completion.
fn run_merge(m: *MergeMachine) c_int {
    assert(@intFromPtr(m) != 0);
    while (m.step != .done) {
        switch (m.step) {
            .merge => m.merge(),
            .check => m.check(),
            .deliver => m.deliver(),
            .done => {},
        }
    }
    return m.result;
}

/// The C's `merge_constraint`: attach a position constraint to a state.
pub fn merge_constraint(from_in: [*c]abi.NdStack, to_in: [*c]abi.NdStack) c_int {
    assert(from_in == null or @intFromPtr(from_in) != 0);
    assert(to_in == null or @intFromPtr(to_in) != 0);
    var m = MergeMachine{ .from = from_in, .to = to_in };
    return run_merge(&m);
}

fn constraint_set(index: c_int) bool {
    const base: [*c][*c]abi.Lextok = @ptrCast(&abi.constraints);
    return base[@intCast(index)] != null;
}

/// The C's `check_constraints`: merge constraints into the first state.
pub fn check_constraints(root: [*c]abi.NdStack) c_int {
    assert(root == null or @intFromPtr(root) != 0);
    var m = MergeMachine{ .from = root, .to = root, .step = .check };
    return run_merge(&m);
}

/// The C's `thompson`: build the NFA from the reverse-polish list.
pub fn thompson(text: [*c]u8) void {
    assert(text != null);
    syntax.reverse_polish(text);
    if (abi.verbose > 2) {
        syntax.show_re();
        return;
    }
    var node = abi.rev_pol;
    while (node != null) {
        const next = node.*.nxt;
        node.*.nxt = null;
        switch (node.*.type) {
            '|' => {
                const a = syntax.pop();
                const b = syntax.pop();
                if (a != null and b != null) syntax.push_or(a, b);
            },
            '*' => {
                const a = syntax.pop();
                if (a != null) automaton.push_star(a);
            },
            '+' => {
                const a = syntax.pop();
                if (a != null) {
                    const b = automaton.clone_nd_stack(a);
                    if (b != null) automaton.push_star(b);
                    automaton.clear_visit(a);
                    automaton.loop_back(a, b, 5);
                    syntax.push(a);
                }
            },
            '?' => {
                const a = syntax.pop();
                if (a != null) syntax.push_or(a, syntax.epsilon());
            },
            op_concat => {
                const a = syntax.pop();
                const b = syntax.pop();
                if (a != null and b != null) {
                    automaton.clear_visit(b);
                    automaton.loop_back(b, a, 6);
                    syntax.push(b);
                }
            },
            else => {
                syntax.strip_backslash(node);
                syntax.push(syntax.mk_el(node, "push_node"));
            },
        }
        node = next;
    }
}

/// The C's `mk_fsa`: expand the construction graph into the FSA.
pub fn mk_fsa() void {
    state.mk_states(abi.seq + 1);
    automaton.to_expand(abi.nd_stack);
    var cnt: c_int = 0;
    while (abi.expand_q != null) {
        const p = abi.expand_q;
        if (p.*.pend != null and p.*.seq == p.*.pend.*.seq and p.*.pend.*.visited == 4) {
            abi.expand_q = null;
            if (abi.verbose != 0) _ = abi.printf("===>glitch in the matrix %d\n", p.*.seq);
            p.*.pend.*.visited &= ~@as(c_int, 4);
            automaton.prep_state(p.*.pend);
            break;
        }
        abi.expand_q = p.*.pend;
        automaton.prep_state(p);
        cnt += 1;
        assert(cnt < 10000);
    }
    if (abi.nd_stack.*.n != null) {
        var ix: c_int = 0;
        while (ix < abi.Ncore) : (ix += 1) {
            state.mk_active(null, null, 1, 1, 0, ix);
        }
    } else {
        var ix: c_int = 0;
        while (ix < abi.Ncore) : (ix += 1) {
            automaton.prep_initial(abi.nd_stack, 0, ix);
        }
    }
}
