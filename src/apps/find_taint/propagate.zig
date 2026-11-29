// SPDX-License-Identifier: Apache-2.0

//! `find_taint.c`'s propagation through calls: the second and third sweeps.
//!
//! `prop_calls` records, for every marked name used as a call argument, the
//! call site (`param_is_tainted`); `prop_params` then walks every function the
//! file defines and asks `is_param_tainted` to mark the uses of a parameter
//! that a call site passed a marked name to (mark `PropViaFct`), and
//! `search_returns` to remember functions that return a marked value;
//! `prop_returns` marks assignments from a call to such a function. The three
//! run until nothing new is found — `prop_iterate` is one round.
//!
//! `handle_propagators` and `propagate_str_args` are the other half: when a
//! marked value reaches a `strcpy`-like call, the destination is marked too.
//! The format-string walk here looks at the byte after each `%`, which is the
//! conversion letter — `find_taint.c`'s own walk — so a `%s` argument is
//! marked. (`find_taint_cfg.c`'s `mark_str_args` advances two bytes instead;
//! `cfg.zig` keeps that one as it is.)
//!
//! Both `prop_returns` and `handle_propagators` read a token before the one
//! they were given; the C dereferences it without a null test when a call
//! begins the file, so the port dies on SIGSEGV there too.

const std = @import("std");
const assert = std.debug.assert;
const engine = @import("engine.zig");
const state = @import("state.zig");
const tbl = @import("tbl.zig");
const cfg = @import("cfg.zig");
const util = @import("util.zig");
const scope = @import("scope.zig");

const Prim = engine.Prim;
const token = engine.token;

/// `prop_calls_range(from, upto, cid)`: every marked name used as an argument.
pub fn prop_calls_range(from_in: [*c]Prim, upto_in: [*c]Prim, cid: c_int) void {
    assert(cid >= 0 and cid < engine.Ncore);
    assert(@offsetOf(engine.TokRange, "param") == 4);
    // The C's loop tests `mycur` first, so a null `upto` only matters once a
    // token exists; an empty list (`prim` is null) is a silent no-op.
    const upto = engine.ptr(upto_in);
    var mycur = engine.ptr(from_in);
    while (mycur) |at| : (mycur = at.nxt) {
        if (at.seq > (upto orelse token.die_like_c()).seq) break;
        if (at.mark != 0 and at.round > 0 and at.curly > 0) scope.search_calls(at, cid);
    }
}

/// `prop_calls_run(arg)`: one window's `prop_calls_range`.
pub fn prop_calls_run(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    assert(arg != null);
    assert(engine.Ncore >= 1);
    const worker: *c_int = @ptrCast(@alignCast(arg.?));
    const range: *engine.TokRange = engine.ptr_range(engine.tokrange[@intCast(worker.*)]) orelse
        token.die_like_c();
    prop_calls_range(range.from, range.upto, worker.*);
    return null;
}

/// `prop_calls()`: the whole list, one window per core.
pub fn prop_calls() void {
    assert(engine.Ncore >= 1);
    assert(engine.tokrange != null);
    _ = util.run_threads(prop_calls_run);
}

/// `prop_params_range(from, upto, cid)`: every function definition's body.
pub fn prop_params_range(from_in: [*c]Prim, upto_in: [*c]Prim, cid: c_int) void {
    assert(cid >= 0 and cid < engine.Ncore);
    assert(state.setlimit >= 0);
    const upto = engine.ptr(upto_in);
    var cnt: c_int = 0;
    var mycur = engine.ptr(from_in);
    while (mycur) |at| : (mycur = at.nxt) {
        if (at.seq > (upto orelse token.die_like_c()).seq) break;
        if (state.mset(at, 2) == 0) continue; // for each function
        cnt += tbl.is_param_tainted(at, state.setlimit, cid);
        tbl.search_returns(at, cid);
    }
    const range: *engine.TokRange = engine.ptr_range(engine.tokrange[@intCast(cid)]) orelse
        token.die_like_c();
    range.param = cnt;
}

/// `prop_params_run(arg)`: one window's `prop_params_range`.
pub fn prop_params_run(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    assert(arg != null);
    assert(engine.Ncore >= 1);
    const worker: *c_int = @ptrCast(@alignCast(arg.?));
    const range: *engine.TokRange = engine.ptr_range(engine.tokrange[@intCast(worker.*)]) orelse
        token.die_like_c();
    prop_params_range(range.from, range.upto, worker.*);
    return null;
}

/// `prop_params()`: the sum over all windows.
pub fn prop_params() c_int {
    assert(engine.Ncore >= 1);
    const cnt = util.run_threads(prop_params_run);
    assert(cnt >= 0);
    return cnt;
}

/// `prop_returns_range(from, upto, cid)`: assignments from tainted returns.
pub fn prop_returns_range(from_in: [*c]Prim, upto_in: [*c]Prim, cid: c_int) void {
    assert(cid >= 0 and cid < engine.Ncore);
    assert(engine.Ncore >= 1);
    const upto = engine.ptr(upto_in);
    var cnt: c_int = 0;
    var mycur = engine.ptr(from_in);
    while (mycur) |at| : (mycur = at.nxt) {
        if (at.seq > (upto orelse token.die_like_c()).seq) break;
        if (mark_return_target(at, cid)) cnt += 1;
    }
    const range: *engine.TokRange = engine.ptr_range(engine.tokrange[@intCast(cid)]) orelse
        token.die_like_c();
    range.param = cnt;
}

/// One `(` of a call to a function known to return a tainted value: mark what
/// the call is assigned to. Returns the number of new marks (0 or 1).
fn mark_return_target(at: *Prim, cid: c_int) bool {
    assert(@intFromPtr(at) != 0);
    assert(cid >= 0);
    if (!state.is_text(at, "(") or at.curly <= 0) return false;
    const callee = at.prv orelse return false;
    if (!state.is_type(callee, "ident")) return false;
    if (tbl.is_return_tainted(callee.txt orelse token.die_like_c(), cid) == 0) return false;
    // Possible fct call returning a tainted result: the token before it.
    const before = callee.prv orelse token.die_like_c();
    if (std.mem.indexOfScalar(u8, state.text_of(before), '=') == null) return false;
    var r = before.prv orelse token.die_like_c();
    if (state.is_text(r, "]")) {
        const open = r.jmp orelse token.die_like_c();
        r = open.prv orelse token.die_like_c();
    }
    if (!state.is_type(r, "ident") or r.mark != 0) return false;
    state.mark_or(r, state.prop_via_fct);
    if (engine.verbose != 0) engine.show_bindings("iterate", r, callee, cid);
    if (r.bound == null) r.bound = callee; // origin, fct nm
    return true;
}

/// `prop_returns_run(arg)`: one window's `prop_returns_range`.
pub fn prop_returns_run(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    assert(arg != null);
    assert(engine.Ncore >= 1);
    const worker: *c_int = @ptrCast(@alignCast(arg.?));
    const range: *engine.TokRange = engine.ptr_range(engine.tokrange[@intCast(worker.*)]) orelse
        token.die_like_c();
    prop_returns_range(range.from, range.upto, worker.*);
    return null;
}

/// `prop_returns()`: the sum over all windows.
pub fn prop_returns() c_int {
    assert(engine.Ncore >= 1);
    const cnt = util.run_threads(prop_returns_run);
    assert(cnt >= 0);
    return cnt;
}

/// `prop_iterate()`: one round of call, parameter and return propagation.
pub fn prop_iterate() c_int {
    assert(engine.Ncore >= 1);
    assert(state.prop_via_fct == 32);
    prop_calls();
    var cnt = prop_params();
    cnt += prop_returns();
    if (engine.verbose != 0) {
        _ = engine.fprintf(
            engine.stderr(),
            "prop_iterate (%d) returns %d\n",
            state.prop_via_fct,
            cnt,
        );
    }
    return cnt;
}

/// `find_format_str(q, r)`: the call's format string, if it holds a `%s`.
pub fn find_format_str(q_in: [*c]Prim, r_in: [*c]Prim) [*c]Prim {
    assert(r_in != null);
    assert(@sizeOf([*c]Prim) == 8);
    const r = engine.ptr(r_in) orelse token.die_like_c();
    var q = engine.ptr(q_in);
    while (q != null and q.?.seq < r.seq and !state.is_type(q.?, "str")) q = q.?.nxt;
    const format = q orelse return null;
    if (!state.is_type(format, "str")) return null;
    if (engine.strstr(format.txt, "%s") == null) return null;
    return format;
}

/// `propagate_mark(into, from)`: copy the marks of `from` that matter.
pub fn propagate_mark(into_in: ?*Prim, from_in: ?*Prim) c_int {
    assert(@sizeOf(?*Prim) == 8);
    assert(@sizeOf(c_int) == 4);
    const into = into_in orelse return 0;
    const from = from_in orelse return 0;
    if (from.mark == 0) return 0;
    var m: c_int = 0;
    if (from.mark & (state.external_source | state.derived_from_external) != 0) {
        m |= state.derived_from_external;
    }
    if (from.mark & (state.use_of_taint | state.derived_from_taint) != 0) {
        m |= state.derived_from_taint;
    }
    if (from.mark & state.prop_via_fct != 0) m |= state.prop_via_fct;
    if (from.mark & state.corruptable_source != 0) m |= state.corruptable_source;
    if (m == 0) {
        _ = engine.fprintf(
            engine.stderr(),
            "%s:%d: propagate: '%s' unhandled case (%d)\n",
            from.fnm,
            from.lnr,
            from.txt,
            from.mark,
        );
        return 0;
    }
    state.mark_or(into, m);
    if (engine.verbose > 1) {
        _ = engine.fprintf(
            engine.stderr(),
            "%s:%d: marked propagator arg '%s' (+%d)\n",
            into.fnm,
            into.lnr,
            into.txt,
            m,
        );
    }
    return 1;
}

/// `propagate_str_args(q, r, t, rev)`: copy between the `%s` arguments and `t`.
pub fn propagate_str_args(q_in: [*c]Prim, r_in: [*c]Prim, t_in: [*c]Prim, rev: c_int) c_int {
    assert(q_in != null and r_in != null);
    assert(rev == 0 or rev == 1);
    const r = engine.ptr(r_in) orelse token.die_like_c();
    const target = engine.ptr(t_in);
    var q: ?*Prim = engine.ptr(q_in);
    const first = q orelse token.die_like_c();
    var text: [*c]u8 = @ptrCast(state.c_text(first));
    var cnt: c_int = 0;
    while (true) {
        q = q.?.nxt;
        if (q == null or state.is_type(q.?, "ident") or q.?.seq >= r.seq) break;
    }
    while (q != null and q.?.seq < r.seq) {
        text = engine.strchr(text, '%') orelse break;
        text += 1; // the conversion letter
        switch (text[0]) {
            '%' => text += 1,
            's' => {
                cnt += if (rev != 0)
                    propagate_mark(q.?, target)
                else
                    propagate_mark(target, q.?);
                q = cfg.next_arg(q.?, r);
            },
            else => q = cfg.next_arg(q.?, r),
        }
    }
    return cnt;
}

/// `handle_propagators(p)`: the copier call the cursor's name belongs to.
pub fn handle_propagators(p_in: [*c]Prim) c_int {
    assert(engine.Ncore >= 1);
    assert(cfg.propagators == 2);
    const p = engine.ptr(p_in) orelse return 0;
    var cnt: c_int = 0;
    var entry = cfg.entries(cfg.propagators);
    while (entry != null) : (entry = entry.*.nxt) {
        if (engine.strcmp(p.txt, entry.*.nm) != 0) continue;
        const opener = cfg.start_args(p) orelse token.die_like_c();
        const open = engine.ptr(opener) orelse token.die_like_c();
        const close = open.jmp orelse token.die_like_c();
        cnt += propagate_one(p, entry.*, open, close);
    }
    return cnt;
}

/// One configured copier: the C's `sscanf`/`sprintf`/`snprintf` special cases,
/// and `from`/`into` for everything else.
fn propagate_one(p: *Prim, entry: cfg.ConfigDefs, open: *Prim, close: *Prim) c_int {
    assert(@intFromPtr(p) != 0);
    assert(@intFromPtr(open) != 0);
    // sscanf: from 1 into 3+ (src, fmt, dst_args); sprintf/snprintf: from 3+
    // into 1 (dst, fmt, src_args).
    if (state.is_text(p, "sscanf")) {
        const from = cfg.pick_arg(open, close, 1); // ignore x->from
        const format = find_format_str(open, close) orelse return 0;
        return propagate_str_args(format, close, from, 1); // from is src
    }
    if (state.is_text(p, "sprintf") or state.is_text(p, "snprintf")) {
        const into = cfg.pick_arg(open, close, 1); // ignore x->into
        const format = find_format_str(open, close) orelse return 0;
        return propagate_str_args(format, close, into, 0); // into is dst
    }
    const from = cfg.pick_arg(open, close, entry.from);
    const into = cfg.pick_arg(open, close, entry.into);
    return propagate_mark(engine.ptr(into), engine.ptr(from));
}
