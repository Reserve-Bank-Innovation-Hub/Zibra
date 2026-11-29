// SPDX-License-Identifier: Apache-2.0

//! `find_taint.c`'s first phase: where the external marks reach.
//!
//! Phase one has two steps that are repeated until nothing changes: `pre_scope`
//! propagates a mark backwards through `=` (an assignment whose right side is
//! tainted taints the left side), and `check_scope` finds the declaration of a
//! marked name and marks every later use of it inside that declaration's block.
//! Between them, `prop_iterate` (in `propagate.zig`) pushes marks through call
//! arguments and return values.
//!
//! Everything here works on the C's global cursor `cur` and on the `mset[0]`
//! bits that stop a name from being visited twice (`SeenVar`, `SeenDecl`,
//! `SeenParam`). Those bits are shared with the next round of the loop, so the
//! order they are set in is part of the result — which is why the windows of
//! `run_threads` are not independent and `docs/apps.md` records what was
//! measured for `-N`.
//!
//! The C dereferences its way backwards without checking for null in three
//! places (an assignment whose left side is the file's first token, a local
//! declaration whose block starts at the head, and the token before a call at
//! the head); the port dies on SIGSEGV there, as the C did.

const std = @import("std");
const assert = std.debug.assert;
const engine = @import("engine.zig");
const state = @import("state.zig");
const tbl = @import("tbl.zig");
const cfg = @import("cfg.zig");
const util = @import("util.zig");

const Prim = engine.Prim;
const token = engine.token;

/// `move_to(p, s)`: the first token from `p` whose text is `s`, or null.
pub fn move_to(p_in: [*c]Prim, s: [*c]const u8) [*c]Prim {
    assert(s != null);
    assert(@sizeOf([*c]Prim) == 8);
    var p = engine.ptr(p_in);
    while (p) |at| : (p = at.nxt) {
        if (state.eql(at.txt orelse token.die_like_c(), s)) return at;
    }
    return null;
}

/// `likely_decl(p)`: does the token before `p` (through `*`) type it?
pub fn likely_decl(p_in: [*c]const Prim) c_int {
    assert(@sizeOf([*c]const Prim) == 8);
    assert(@offsetOf(Prim, "prv") == 56);
    const p = engine.prim_of(p_in) orelse return 0;
    // The token before the name, skipping the `*` decorations of a pointer.
    var q = p.prv orelse return 0;
    while (state.is_text(q, "*")) q = q.prv orelse return 0;
    if (state.is_type(q, "type") or state.is_text(q, ",")) return 1;
    return 0;
}

/// `search_calls(inp, cid)`: a marked name used as a call argument stores the
/// call site's function name and argument number for `is_param_tainted`.
pub fn search_calls(inp: [*c]Prim, cid: c_int) void {
    assert(cid >= 0 and cid < engine.Ncore);
    const start = engine.ptr(inp) orelse token.die_like_c();
    assert(@intFromPtr(start) != 0);
    if (state.mset(start, 0) & state.seen_param != 0) return; // handled before
    state.mset_or(start, 0, state.seen_param);
    var cnt: c_int = 1; // parameter nr
    var r: ?*Prim = start;
    while (r) |at| {
        if (@as(c_int, at.round) < @as(c_int, start.round)) break;
        if (@as(c_int, at.round) == @as(c_int, start.round) and state.is_text(at, ",")) cnt += 1;
        r = at.prv;
    }
    const name = (r orelse return).prv orelse return; // should be the fct name
    if (!state.is_type(name, "ident") or state.is_text(name, "main")) return;
    if (cfg.cfg_ignore(name.txt orelse token.die_like_c()) != 0) return;
    tbl.param_is_tainted(name, cnt, start, cid);
}

/// `save_set_range(from, upto, cid)`: move `mark`/`bound` into the `Into` slot.
pub fn save_set_range(from_in: [*c]Prim, upto_in: [*c]Prim, cid: c_int) void {
    assert(cid >= 0 and cid < engine.Ncore);
    const slot = state.into_slot();
    assert(slot < 4);
    const upto = engine.ptr(upto_in);
    var mycur = engine.ptr(from_in);
    while (mycur) |at| : (mycur = at.nxt) {
        if (at.seq > (upto orelse token.die_like_c()).seq) break;
        at.mset[slot] = @truncate(at.mark);
        state.set_mbnd(at, slot, at.bound);
        at.mark = 0;
        at.bound = null;
    }
}

/// `save_set_run(arg)`: one window's `save_set_range`.
pub fn save_set_run(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    assert(arg != null);
    assert(engine.Ncore >= 1);
    const worker: *c_int = @ptrCast(@alignCast(arg.?));
    const range: *engine.TokRange = engine.ptr_range(engine.tokrange[@intCast(worker.*)]) orelse
        token.die_like_c();
    save_set_range(range.from, range.upto, worker.*);
    return null;
}

/// `save_set(into)`: move the marks of the whole list into slot `into`.
pub fn save_set(into: c_int) void {
    assert(into >= 0 and into < 4);
    assert(engine.tokrange != null or engine.Ncore >= 1);
    state.set_into_slot(into);
    _ = util.run_threads(save_set_run);
}

/// `check_var(r, x, cid)`: mark the later uses of `r`'s name in `x`'s block.
pub fn check_var(r_in: [*c]Prim, x_in: ?*Prim, cid: c_int) void {
    assert(cid >= 0 and cid < engine.Ncore);
    const w = engine.ptr(r_in) orelse token.die_like_c();
    assert(@intFromPtr(w) != 0);
    const x = x_in;
    const level: c_int = if (x) |block| @as(c_int, block.curly) else 0;
    var r = if (x != null and w.seq < x.?.seq) x.? else (w.nxt orelse return);
    while (true) {
        if (@as(c_int, r.curly) < level) break;
        if (state.eql(r.txt orelse token.die_like_c(), w.txt orelse token.die_like_c())) {
            state.mark_or(r, state.derived_from_external);
            if (engine.verbose != 0) engine.show_bindings("check_var", r, w, cid);
            r.bound = w; // where an external source was tagged
            if (engine.verbose > 1) {
                engine.do_lock(cid, 13);
                _ = engine.fprintf(
                    engine.stderr(),
                    "%d: %s:%d: marked new occurrence of %s (+%d -> %d)\n",
                    cid,
                    r.fnm,
                    r.lnr,
                    r.txt,
                    state.derived_from_external,
                    r.mark,
                );
                engine.do_unlock(cid, 13);
            }
        }
        r = r.nxt orelse break;
    }
}

/// `find_sources()`: mark the configured external sources and importers.
pub fn find_sources() c_int {
    assert(token.prim != null or token.cur == null);
    assert(engine.count >= 0);
    var cnt: c_int = 0;
    token.rewind();
    while (token.at()) |current| : (token.next()) {
        cnt += cfg.handle_taintsources(current);
        cnt += cfg.handle_importers(current);
    }
    if (engine.verbose != 0 and cnt > 0) {
        _ = engine.fprintf(
            engine.stderr(),
            "marked %d vars as potential external taint source%s (+%d)\n",
            cnt,
            @as([*c]const u8, if (cnt > 1) "s" else ""),
            state.external_source,
        );
    }
    return cnt;
}

/// `pre_scope_range(from, upto, cid)`: propagate a mark through `=`.
pub fn pre_scope_range(from_in: [*c]Prim, upto_in: [*c]Prim, cid: c_int) void {
    assert(cid >= 0 and cid < engine.Ncore);
    assert(@offsetOf(engine.TokRange, "param") == 4);
    const upto = engine.ptr(upto_in);
    var cnt: c_int = 0;
    var mycur = engine.ptr(from_in);
    while (mycur) |at| : (mycur = at.nxt) {
        if (at.seq > (upto orelse token.die_like_c()).seq) break;
        if (at.mark == 0) continue;
        cnt += propagate_assignment(at, cid);
    }
    const range: *engine.TokRange = engine.ptr_range(engine.tokrange[@intCast(cid)]) orelse
        token.die_like_c();
    range.param = cnt;
    if (engine.verbose > 1) {
        engine.do_lock(cid, 15);
        _ = engine.fprintf(engine.stderr(), "%d: pre_scope returns %d\n", cid, cnt);
        engine.do_unlock(cid, 15);
    }
}

/// One marked token: if an `=` follows it, mark what the `=` writes into.
fn propagate_assignment(at: *Prim, cid: c_int) c_int {
    assert(@intFromPtr(at) != 0);
    assert(at.mark != 0);
    const before = at.prv orelse return 0;
    const text = state.text_of(before);
    if (std.mem.indexOfScalar(u8, text, '=') == null) return 0;
    if (!is_plain_assignment(text)) return 0;
    // The assignment's left side, skipping a possible array index.
    var lhs = before.prv orelse token.die_like_c();
    if (state.is_text(lhs, "]")) {
        lhs = lhs.jmp orelse token.die_like_c();
        lhs = lhs.prv orelse token.die_like_c();
    }
    if (!state.is_type(lhs, "ident")) return 0;
    if (lhs.mark & state.derived_from_external != 0) return 0;
    state.mark_or(lhs, state.derived_from_external);
    if (engine.verbose > 1) {
        engine.do_lock(cid, 14);
        _ = engine.fprintf(
            engine.stderr(),
            "\t%s:%d: prescope propagated %s (+%d)\n",
            lhs.fnm,
            lhs.lnr,
            lhs.txt,
            state.derived_from_external,
        );
        engine.do_unlock(cid, 14);
    }
    return 1;
}

/// `q->txt[1] == '\0' || (q->txt[0] != '=' && ...)` for the `=` operator.
fn is_plain_assignment(text: []const u8) bool {
    assert(text.len > 0);
    assert(std.mem.indexOfScalar(u8, text, '=') != null);
    if (text.len == 1) return true;
    return text[0] != '=' and text[0] != '>' and text[0] != '<' and text[0] != '!';
}

/// `pre_scope()`: the sum over all windows.
pub fn pre_scope() c_int {
    assert(engine.Ncore >= 1);
    const cnt = util.run_threads(pre_scope_run);
    assert(cnt >= 0);
    if (engine.verbose > 1) {
        _ = engine.fprintf(engine.stderr(), "pre_scope returns %d\n", cnt);
    }
    return cnt;
}

/// `pre_scope_run(arg)`: one window's `pre_scope_range`.
pub fn pre_scope_run(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    assert(arg != null);
    assert(engine.Ncore >= 1);
    const worker: *c_int = @ptrCast(@alignCast(arg.?));
    const range: *engine.TokRange = engine.ptr_range(engine.tokrange[@intCast(worker.*)]) orelse
        token.die_like_c();
    pre_scope_range(range.from, range.upto, worker.*);
    return null;
}

/// `check_scope_range(from, upto, cid)`: mark the uses of each marked name in
/// the block where it is declared.
pub fn check_scope_range(from_in: [*c]Prim, upto_in: [*c]Prim, cid: c_int) void {
    assert(cid >= 0 and cid < engine.Ncore);
    assert(state.seen_var == 1);
    const upto = engine.ptr(upto_in);
    var mycur = engine.ptr(from_in);
    while (mycur) |at| : (mycur = at.nxt) {
        const last = upto orelse token.die_like_c();
        if (at.seq > last.seq) break;
        const marked = at.mark & (state.external_source | state.derived_from_external);
        if (marked == 0 or state.mset(at, 0) & state.seen_var != 0) continue;
        state.mset_or(at, 0, state.seen_var); // only once per marked variable
        mark_declaration_block(at, cid);
    }
}

/// The C's backward search for a marked name's declaration, then `check_var`.
fn mark_declaration_block(mycur: *Prim, cid: c_int) void {
    assert(@intFromPtr(mycur) != 0);
    assert(cid >= 0);
    const name = state.text_of(mycur);
    const found = find_declaration(mycur, name) orelse return;
    if (engine.verbose > 1) {
        engine.do_lock(cid, 16);
        _ = engine.fprintf(
            engine.stderr(),
            "%d: %s:%d: %s likely declared here (level %d::%d)\n",
            cid,
            found.fnm,
            found.lnr,
            mycur.txt,
            found.curly,
            found.round,
        );
        engine.do_unlock(cid, 16);
    }
    if (state.mset(found, 0) & state.seen_decl != 0) return; // checked before
    state.mset_or(found, 0, state.seen_decl);
    // A declaration outside any block must be a formal parameter, whose scope
    // is the whole function body; otherwise the scope starts where the
    // declaration's block level begins.
    const block: ?*Prim = if (found.curly == 0)
        formal_block(found, mycur, cid)
    else
        local_block(found);
    // `check_var(mycur, q->nxt, cid)`: the block starts after its brace.
    const opened = block orelse return;
    check_var(mycur, opened.nxt, cid);
}

/// The C's two nested backward loops: the nearest local declaration of `name`.
fn find_declaration(mycur: *Prim, name: []const u8) ?*Prim {
    assert(@intFromPtr(mycur) != 0);
    assert(name.len > 0);
    var q: ?*Prim = mycur;
    while (q != null and likely_decl(q.?) == 0) {
        q = q.?.prv;
        while (q != null and (q.?.curly > 0 or q.?.round > 0) and
            !std.mem.eql(u8, state.text_of(q.?), name))
        {
            q = q.?.prv;
        }
        // Probably not local: a match at global scope is not a declaration.
        if (q != null and q.?.curly <= 0 and q.?.round <= 0) q = null;
    }
    return q;
}

/// A declaration at `curly == 0` must be a formal parameter; its block is the
/// function body. `null` means the C would have given up on this name.
fn formal_block(q: *Prim, mycur: *Prim, cid: c_int) ?*Prim {
    assert(@intFromPtr(q) != 0);
    assert(q.curly == 0);
    if (q.round != 1) { // nope, means we dont know
        if (engine.verbose > 1) {
            engine.do_lock(cid, 17);
            _ = engine.fprintf(
                engine.stderr(),
                "%d: %s:%d: '%s' untracked global (declared at %s:%d)\n",
                cid,
                mycur.fnm,
                mycur.lnr,
                mycur.txt,
                q.fnm,
                q.lnr,
            );
            engine.do_unlock(cid, 17);
        }
        return null; // likely global, give up
    }
    return engine.ptr(move_to(q, "{"));
}

/// A local declaration: the token before the `{` of its block. The walk dies
/// like the C when the block starts at the head of the list.
fn local_block(q_in: *Prim) ?*Prim {
    assert(q_in.curly > 0);
    assert(@offsetOf(Prim, "curly") == 36);
    const level = q_in.curly;
    var q: ?*Prim = q_in;
    while (q) |at| : (q = at.prv) {
        if (at.curly != level) return at;
    }
    token.die_like_c();
}

/// `check_scope()`: the whole list, one window per core.
pub fn check_scope() void {
    assert(engine.Ncore >= 1);
    assert(engine.tokrange != null);
    _ = util.run_threads(check_scope_run);
}

/// `check_scope_run(arg)`: one window's `check_scope_range`.
pub fn check_scope_run(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    assert(arg != null);
    assert(engine.Ncore >= 1);
    const worker: *c_int = @ptrCast(@alignCast(arg.?));
    const range: *engine.TokRange = engine.ptr_range(engine.tokrange[@intCast(worker.*)]) orelse
        token.die_like_c();
    check_scope_range(range.from, range.upto, worker.*);
    return null;
}
