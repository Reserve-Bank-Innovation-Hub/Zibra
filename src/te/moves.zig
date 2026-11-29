// SPDX-License-Identifier: Apache-2.0

//! The per-state and per-transition moves of the Thompson-NFA search loop.
//!
//! The C's `pe_search` is one long function with `goto` targets. The port
//! splits the moves out: each returns what the caller should do next, and the
//! driver in `search.zig` turns that into the C's control flow. The helpers
//! share one `Ctx` record instead of re-reading the worker's thread-local
//! fields on every step.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const state = @import("state.zig");
const bindings = @import("bindings.zig");
const primitives = @import("primitives.zig");
const regex = @import("regex.zig");
const patterns = @import("patterns.zig");

/// What a transition or state walk asks the caller to do next.
pub const Action = enum {
    /// Continue with the next transition or state.
    next,
    /// Stop this state's transitions and move to the next active state.
    next_state,
    /// Stop the whole active-set walk (`goto L` in the C).
    stop,
};

/// A C pointer to a `Prim` from an optional field.
pub fn primp(value: ?*abi.Prim) [*c]abi.Prim {
    assert(@sizeOf(?*abi.Prim) == @sizeOf([*c]abi.Prim));
    return @ptrCast(value);
}

/// The text pointer of a token, as the C's `char *`.
pub fn txtp(value: ?[*:0]u8) [*c]u8 {
    assert(value == null or @intFromPtr(value) != 0);
    return @ptrCast(value);
}

/// Shared state for one `pe_search` call.
pub const Ctx = struct {
    ix: c_int,
    worker: *abi.ThreadLocal,
    anychange: c_int = 0,
    mustbreak: c_int = 0,
    rx: c_int = 0,
    tmx: c_int = 0,
    dummy: abi.Trans = undefined,
};

/// The C's `mark_prim` for the implicit open-brace move.
pub fn mark_open(ctx: *Ctx, seq: c_int) void {
    assert(@intFromPtr(ctx) != 0);
    assert(seq >= 0);
    primitives.mark_prim(seq, 1, ctx.ix);
}

/// The C's open-brace epsilon branch: mark the active state and accept it.
pub fn epsilon_open(ctx: *Ctx, seq: c_int) void {
    assert(@intFromPtr(ctx) != 0);
    assert(seq >= 0);
    if (abi.verbose != 0) {
        _ = abi.printf("\timplicit . match of %s\n", ctx.worker.*.q_now.*.txt);
    }
    mark_open(ctx, seq);
    if (abi.seq < 32) {
        ctx.worker.*.prim_stack.*.i_state |= @as(c_uint, 1) << @intCast(seq);
    } else {
        ctx.worker.*.prim_stack.*.i_state = @intCast(seq);
    }
}

/// The C's close-brace epsilon branch. Returns false when the C's `continue`
/// skips the move.
pub fn epsilon_close(ctx: *Ctx, seq: c_int) bool {
    assert(@intFromPtr(ctx) != 0);
    assert(seq >= 0);
    const q = ctx.worker.*.q_now;
    if (abi.verbose != 0) {
        _ = abi.printf("\timplicit . match of '%s' :: ", q.*.txt);
    }
    var mismatch: c_int = 0;
    if (abi.seq < 32) {
        mismatch = @intFromBool(
            (ctx.worker.*.prim_free.*.i_state & (@as(c_uint, 1) << @intCast(seq))) == 0,
        );
    } else {
        mismatch = @intFromBool(ctx.worker.*.prim_free.*.i_state != @as(c_uint, @intCast(seq)));
    }
    mismatch = primitives.check_match(seq, 1, mismatch, ctx.ix);
    if ((ctx.worker.*.prim_free.*.type & 1) == 0 or mismatch != 0) {
        if (abi.verbose != 0) {
            _ = abi.printf(
                "rejected [%d %d %d]\n",
                ctx.worker.*.prim_free.*.type,
                ctx.worker.*.prim_free.*.i_state,
                seq,
            );
        }
        return false;
    }
    if (abi.verbose != 0) {
        _ = abi.printf("accepted (%d)\n", ctx.worker.*.prim_free.*.type);
    }
    return true;
}

/// The C's epsilon move. Returns false when the C's `break` leaves the walk.
pub fn epsilon_move(ctx: *Ctx, s: [*c]abi.State, t: [*c]abi.Trans) bool {
    assert(@intFromPtr(ctx) != 0);
    assert(s != null);
    assert(t != null);
    if (t.*.match == 0) {
        if (ctx.worker.*.q_now.*.prv == null) {
            _ = abi.fprintf(
                abi.stderr(),
                "%s:%d: re error for . (s%d->s%d) <%p>\n",
                ctx.worker.*.tcur.*.fnm,
                ctx.worker.*.tcur.*.lnr,
                s.*.seq,
                t.*.dest,
                t.*.nxt,
            );
            return false;
        }
        ctx.worker.*.q_now = primp(ctx.worker.*.q_now.*.prv);
        return true;
    }
    const q = ctx.worker.*.q_now;
    const c0 = txtp(q.*.txt)[0];
    if (c0 == '{' or c0 == '(' or c0 == '[') {
        epsilon_open(ctx, s.*.seq);
    } else if (ctx.rx != 0) {
        if (!epsilon_close(ctx, s.*.seq)) return false;
    }
    return true;
}

/// The C's recall move. Returns false when the C's `continue` skips the move.
pub fn recall_move(ctx: *Ctx, c: [*c]abi.List, t: [*c]abi.Trans) bool {
    assert(@intFromPtr(ctx) != 0);
    assert(c != null);
    assert(t != null);
    const s = c.*.s;
    const q = ctx.worker.*.q_now;
    if (!bindings.recall(s, t, txtp(q.*.txt), ctx.ix)) return false;
    if (t.*.match == 0) {
        const c0 = txtp(q.*.txt)[0];
        if (c0 == '{' or c0 == '(' or c0 == '[') {
            if (abi.verbose != 0) {
                _ = abi.printf("\timplicit ^ match of %s\n", q.*.txt);
            }
            mark_open(ctx, s.*.seq);
            if (abi.seq < 32) {
                ctx.worker.*.prim_stack.*.i_state |= @as(c_uint, 1) << @intCast(s.*.seq);
            } else {
                ctx.worker.*.prim_stack.*.i_state = @intCast(s.*.seq);
            }
        }
    }
    if (t.*.match == 0 and ctx.rx != 0) {
        if (abi.verbose != 0) {
            _ = abi.printf("\timplicit ^ MATCH of '%s' :: ", q.*.txt);
        }
        var mismatch: c_int = 0;
        if (abi.seq < 32) {
            mismatch = @intFromBool(
                (ctx.worker.*.prim_free.*.i_state & (@as(c_uint, 1) << @intCast(s.*.seq))) == 0,
            );
        } else {
            mismatch = @intFromBool(
                ctx.worker.*.prim_free.*.i_state != @as(c_uint, @intCast(s.*.seq)),
            );
        }
        mismatch = primitives.check_match(s.*.seq, 1, mismatch, ctx.ix);
        if ((ctx.worker.*.prim_free.*.type & 1) == 0 or mismatch != 0) {
            if (abi.verbose != 0) _ = abi.printf("rejected.\n");
            return false;
        }
        if (abi.verbose != 0) _ = abi.printf("accepted (%d)\n", ctx.worker.*.prim_free.*.type);
    }
    return true;
}

/// Compares one range pattern against the current token text. Returns true on
/// a match. The C's `tmx` is kept in the context for the verbose branch.
pub fn range_hit(ctx: *Ctx, r: [*c]abi.Range, p: [*c]u8, m: [*c]u8, ix: c_int) bool {
    assert(@intFromPtr(ctx) != 0);
    assert(r != null);
    assert(ix >= 0);
    if (p[0] == '/') {
        const z = regex.start(p + 1, ix);
        ctx.tmx = if (z != null) abi.regexec(z, m, 0, null, 0) else 0;
    } else if (p[0] == '\\') {
        ctx.tmx = abi.strcmp(m, p + 1);
    } else if (r.*.pat[0] == '@' and abi.streq(p, abi.cstr("const"))) {
        ctx.tmx = abi.strncmp(m, abi.cstr("const"), 5);
    } else {
        ctx.tmx = abi.strcmp(m, p);
    }
    if (ctx.tmx == 0) return true;
    if (p[0] == ':' and p[1] != 0) {
        ctx.dummy.recall = p + 1;
        if (bindings.recall(
            ctx.worker.*.curstates[@intCast(ctx.worker.*.current)].*.s,
            &ctx.dummy,
            m,
            ctx.ix,
        )) {
            return true;
        }
    }
    return false;
}

/// The C's normal `or` branch. Returns true when the C would `goto is_match`.
pub fn or_normal(ctx: *Ctx, t: [*c]abi.Trans) bool {
    assert(@intFromPtr(ctx) != 0);
    assert(t != null);
    var r = t.*.or_;
    while (r != null) : (r = r.*.or_) {
        var m: [*c]u8 = undefined;
        var p: [*c]u8 = undefined;
        if (r.*.pat[0] == '@') {
            m = txtp(ctx.worker.*.q_now.*.typ);
            p = r.*.pat + 1;
        } else {
            m = txtp(ctx.worker.*.q_now.*.txt);
            p = r.*.pat;
            if (abi.streq(p, abi.cstr("."))) return true;
        }
        if (range_hit(ctx, r, p, m, ctx.ix)) return true;
    }
    return false;
}

/// The C's negated `or` branch. Returns true when the C would `goto is_match`.
pub fn or_negated(ctx: *Ctx, t: [*c]abi.Trans) bool {
    assert(@intFromPtr(ctx) != 0);
    assert(t != null);
    var r = t.*.or_;
    while (r != null) : (r = r.*.or_) {
        var m: [*c]u8 = undefined;
        var p: [*c]u8 = undefined;
        if (r.*.pat[0] == '@') {
            m = txtp(ctx.worker.*.q_now.*.typ);
            p = r.*.pat + 1;
            if (abi.streq(m, p)) return false;
            if (abi.streq(p, abi.cstr("const")) and abi.strncmp(m, abi.cstr("const"), 5) == 0) {
                return false;
            }
        } else {
            m = txtp(ctx.worker.*.q_now.*.txt);
            p = r.*.pat;
            if (range_hit(ctx, r, p, m, ctx.ix)) return false;
        }
    }
    return true;
}

/// The C's `or` branch dispatch.
pub fn or_move(ctx: *Ctx, t: [*c]abi.Trans) bool {
    assert(@intFromPtr(ctx) != 0);
    assert(t != null);
    if (t.*.match != 0) return or_normal(ctx, t);
    return or_negated(ctx, t);
}

/// The C's single-pattern branch. Returns true when the C would `goto is_match`.
pub fn single_move(ctx: *Ctx, c: [*c]abi.List, t: [*c]abi.Trans) bool {
    assert(@intFromPtr(ctx) != 0);
    assert(c != null);
    assert(t != null);
    const q = ctx.worker.*.q_now;
    var m: [*c]u8 = undefined;
    var p: [*c]u8 = undefined;
    if (t.*.pat[0] == '@') {
        m = txtp(q.*.typ);
        p = t.*.pat + 1;
    } else {
        m = txtp(q.*.txt);
        p = t.*.pat;
        if (p[1] == '@' and abi.isdigit(p[2]) != 0) {
            const nr = abi.atoi(p + 2);
            if (p[0] == '{' and q.*.curly == nr) p = abi.cstr("{");
            if (p[0] == '(' and q.*.round == nr) p = abi.cstr("(");
            if (p[0] == '[' and q.*.bracket == nr) p = abi.cstr("[");
        }
    }
    if (p[0] == '/') {
        ctx.tmx = abi.regexec(t.*.t, m, 0, null, 0);
    } else if (p[0] == '\\') {
        ctx.tmx = abi.strcmp(m, p + 1);
    } else if (t.*.pat[0] == '@' and abi.streq(p, abi.cstr("const"))) {
        ctx.tmx = abi.strncmp(m, abi.cstr("const"), 5);
    } else {
        ctx.tmx = abi.strcmp(m, p);
    }
    const hit = (t.*.match != 0) != (ctx.tmx != 0);
    if (!hit) return false;
    if (m[1] == 0 and t.*.match != 0) {
        if (m[0] == '{' or m[0] == '(' or m[0] == '[') {
            primitives.mark_prim(c.*.s.*.seq, 2, ctx.ix);
        }
        if (ctx.rx != 0) {
            if ((ctx.worker.*.prim_free.*.type & 2) == 0) return false;
            if (ctx.rx == 2) {
                ctx.mustbreak = 1;
                state.leave_state(c.*.s.*.seq, 1 - ctx.worker.*.current, ctx.ix);
            }
        }
    }
    return true;
}

/// The C's epsilon/recall `mk_active` plus the accepting check.
pub fn finish_plain(ctx: *Ctx, c: [*c]abi.List, t: [*c]abi.Trans) Action {
    assert(@intFromPtr(ctx) != 0);
    assert(c != null);
    assert(t != null);
    const s = c.*.s;
    state.mk_active(
        s.*.bindings[@intCast(ctx.ix)],
        null,
        s.*.seq,
        t.*.dest,
        1 - ctx.worker.*.current,
        ctx.ix,
    );
    ctx.anychange = 1;
    if (state.is_accepting(s.*.bindings[@intCast(ctx.ix)], t.*.dest, ctx.ix)) {
        return .stop;
    }
    return .next;
}

/// The C's `is_match` label: save the binding and activate the destination.
pub fn finish_match(ctx: *Ctx, c: [*c]abi.List, t: [*c]abi.Trans) Action {
    assert(@intFromPtr(ctx) != 0);
    assert(c != null);
    assert(t != null);
    const s = c.*.s;
    if (t.*.saveas != null) {
        const b = bindings.saveas(s, t.*.saveas, txtp(ctx.worker.*.q_now.*.txt), ctx.ix);
        if (abi.verbose != 0) {
            _ = abi.printf(
                "==%s:%d: New Binding: %s -> %s (%p)\n",
                ctx.worker.*.q_now.*.fnm,
                ctx.worker.*.q_now.*.lnr,
                t.*.saveas,
                ctx.worker.*.q_now.*.txt,
                b,
            );
        }
        state.mk_active(
            s.*.bindings[@intCast(ctx.ix)],
            b,
            s.*.seq,
            t.*.dest,
            1 - ctx.worker.*.current,
            ctx.ix,
        );
    } else {
        state.mk_active(
            s.*.bindings[@intCast(ctx.ix)],
            null,
            s.*.seq,
            t.*.dest,
            1 - ctx.worker.*.current,
            ctx.ix,
        );
    }
    ctx.anychange = 1;
    if (state.is_accepting(s.*.bindings[@intCast(ctx.ix)], t.*.dest, ctx.ix)) {
        if (abi.verbose != 0) {
            _ = abi.printf("\t\tgoto L (%d -> %d)\n", s.*.seq, t.*.dest);
        }
        return .stop;
    }
    if (ctx.mustbreak != 0) {
        ctx.mustbreak = 0;
        return .next_state;
    }
    return .next;
}
