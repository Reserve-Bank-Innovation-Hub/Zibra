// SPDX-License-Identifier: Apache-2.0
//! Control-flow link walker from `cobra_links.c`: `set_links`.
//!
//! The walker installs `bound` links on `if`/`else`/`switch`/`case`/`break`
//! and on `goto`/label pairs. The declaration table and the `symbols` command
//! live in `links_scope.zig`; both files replace the one C translation unit and
//! are exported through `analysis_entry.zig`.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("zibra_pattern").abi;
const scope = @import("links_scope.zig");

const Prim = abi.prim;

const Lnrs = extern struct {
    nv: ?*Prim,
    fnr: c_int,
    nxt: ?*Lnrs,
};

const TrackVar = extern struct {
    lst: ?*Lnrs,
    t: ?*Prim,
    cnt: c_int,
    nxt: ?*TrackVar,
};

const ThreadLocal_links = extern struct {
    n: c_int,
    bad_cnt: c_int,
    good_cnt: c_int,
    breakdest: ?*Prim,
    remem: [128]?*Prim,
};

extern var tokrange: [*c][*c]abi.tok_range;
extern var verbose: c_int;
extern var Ncore: c_int;
extern fn run_threads(f: ?*const fn (?*anyopaque) callconv(.c) ?*anyopaque) void;
extern fn hmalloc(size: usize, ix: c_int, caller: c_int) ?*anyopaque;
extern fn emalloc(size: usize, caller: c_int) ?*anyopaque;
extern fn do_lock(ix: c_int, caller: c_int) void;
extern fn do_unlock(ix: c_int, caller: c_int) void;
extern fn printf(format: [*c]const u8, ...) c_int;
extern fn strcmp(a: [*c]const u8, b: [*c]const u8) c_int;

var seen_goto_links: c_int = 0;
var seen_else_links: c_int = 0;
var seen_switch_links: c_int = 0;
var seen_break_links: c_int = 0;
var thr: ?[*]ThreadLocal_links = null;
var last_n: c_int = 0;

fn cstr(value: ?[*:0]u8) [*c]const u8 {
    return if (value) |bytes| @ptrCast(bytes) else null;
}

fn eq(left: [*c]const u8, right: []const u8) bool {
    assert(left != null);
    return strcmp(left, right.ptr) == 0;
}

fn mymatch(token: ?*Prim, literal: []const u8) bool {
    return token != null and eq(cstr(token.?.txt), literal);
}

fn mytype(token: ?*Prim, literal: []const u8) bool {
    return token != null and eq(cstr(token.?.typ), literal);
}

fn next(cur: *?*Prim) ?*Prim {
    cur.* = if (cur.*) |p| p.nxt else null;
    return cur.*;
}

fn skip_cond(start: ?*Prim) ?*Prim {
    var mycur = start;
    while (!mymatch(mycur, "(")) _ = next(&mycur);
    if (mycur.?.jmp == null) return null;
    mycur = mycur.?.jmp;
    _ = next(&mycur);
    while (mytype(mycur, "cmnt")) _ = next(&mycur);
    return mycur;
}

fn skip_stmnt(start: ?*Prim) ?*Prim {
    var mycur = start;
    while (true) {
        if (mymatch(mycur, "{")) {
            if (mycur.?.jmp == null) return null;
            mycur = mycur.?.jmp;
            _ = next(&mycur);
            if (mymatch(mycur, "else")) {
                _ = next(&mycur);
                continue;
            }
            return mycur;
        }
        if (mymatch(mycur, "if") or mymatch(mycur, "for") or
            mymatch(mycur, "switch") or mymatch(mycur, "while"))
        {
            mycur = skip_cond(mycur);
            if (mycur == null) return null;
            continue;
        }
        if (mymatch(mycur, "else")) {
            _ = next(&mycur);
            continue;
        }
        if (mymatch(mycur, "do")) {
            const q = mycur;
            var lev: c_int = 1;
            while (true) {
                const t = mycur.?.nxt;
                if (t == null or mycur.?.seq == t.?.seq) return null;
                _ = next(&mycur);
                if (mycur.?.curly == q.?.curly and mycur.?.round == q.?.round and
                    mycur.?.bracket == q.?.bracket)
                {
                    if (mymatch(mycur, "do")) lev += 1;
                    if (mymatch(mycur, "while")) {
                        lev -= 1;
                        if (lev == 0) break;
                    }
                }
            }
            mycur = skip_cond(mycur);
            if (mycur == null) return null;
        }
        while (!mymatch(mycur, ";")) _ = next(&mycur);
        _ = next(&mycur);
        while (mytype(mycur, "cmnt")) _ = next(&mycur);
        return mycur;
    }
}

fn empty_case_stmnt(start: ?*Prim) bool {
    var f = start;
    f = f.?.nxt;
    while (!eq(cstr(f.?.txt), ":")) f = f.?.nxt;
    f = f.?.nxt;
    while (mytype(f, "cmnt")) f = f.?.nxt;
    return eq(cstr(f.?.txt), "case") or eq(cstr(f.?.txt), "default") or
        eq(cstr(f.?.txt), "}");
}

fn connect_gotos(gotos: ?*TrackVar, labels: ?*TrackVar) void {
    var p = gotos;
    while (p) |gt| : (p = gt.nxt) {
        var q = labels;
        while (q) |lb| : (q = lb.nxt) {
            const cmp = strcmp(cstr(gt.t.?.txt), cstr(lb.t.?.txt));
            if (cmp > 0) continue;
            if (cmp < 0) break;
            var gnr = gt.lst;
            while (gnr) |g| : (gnr = g.nxt) {
                var lnr = lb.lst;
                while (lnr) |l| : (lnr = l.nxt) {
                    if (l.fnr == g.fnr) {
                        g.nv.?.prv.?.bound = l.nv;
                        break;
                    }
                }
            }
        }
    }
}

fn store_var(list: *?*TrackVar, v: ?*Prim, tag: c_int, cid: c_int) ?*Lnrs {
    assert(v != null);
    var prv: ?*TrackVar = null;
    var p = list.*;
    do_lock(cid, 10);
    while (p) |node| : (p = node.nxt) {
        if (node.t == null or node.t.?.txt == null) {
            prv = node;
            continue;
        }
        const c = strcmp(cstr(v.?.txt), cstr(node.t.?.txt));
        if (c == 0 and eq(cstr(node.t.?.fnm), std.mem.span(cstr(v.?.fnm)))) {
            if (tag != 0) node.cnt |= tag else node.cnt += 1;
            var q: ?*Lnrs = null;
            if (v.?.lnr != node.t.?.lnr) {
                const raw = hmalloc(@sizeOf(Lnrs), cid, 119) orelse
                    @panic("links: hmalloc returned null");
                const item: *Lnrs = @ptrCast(@alignCast(raw));
                item.nxt = node.lst;
                item.nv = v;
                item.fnr = 0;
                node.lst = item;
                q = item;
            }
            do_unlock(cid, 10);
            return q;
        }
        if (c < 0) break;
        prv = node;
    }
    const raw = hmalloc(@sizeOf(TrackVar), cid, 120) orelse
        @panic("links: hmalloc returned null");
    const n: *TrackVar = @ptrCast(@alignCast(raw));
    n.t = v;
    n.lst = @ptrCast(@alignCast(hmalloc(@sizeOf(Lnrs), cid, 120) orelse
        @panic("links: hmalloc returned null")));
    n.lst.?.nv = v;
    n.lst.?.fnr = 0;
    n.lst.?.nxt = null;
    n.cnt = if (tag != 0) tag else 1;
    if (prv) |previous| {
        n.nxt = previous.nxt;
        previous.nxt = n;
    } else {
        n.nxt = list.*;
        list.* = n;
    }
    do_unlock(cid, 10);
    return n.lst;
}

/// Pops a break destination when a `}` closes the block it pointed past.
fn pop_break_destination(ptr: *ThreadLocal_links, brace: ?*Prim, from: ?*Prim) void {
    assert(ptr.n >= 0);
    assert(brace != null);
    assert(from != null);
    if (brace.?.nxt == ptr.breakdest) {
        if (ptr.n > 0) {
            ptr.n -= 1;
            ptr.breakdest = ptr.remem[@intCast(ptr.n)];
        } else {
            ptr.breakdest = from;
        }
    }
    if (brace.?.curly == 0) {
        ptr.n = 0;
        ptr.breakdest = from;
        ptr.remem[0] = ptr.breakdest;
    }
}

/// Whether a `while` keyword is the tail of a `do ... while (...)` statement.
fn is_do_while_tail(start: ?*Prim) bool {
    assert(start != null);
    assert(start.?.txt != null);
    var b = start.?.nxt;
    while (!mymatch(b, "(")) b = b.?.nxt;
    b = b.?.jmp;
    return b != null and mymatch(b.?.nxt, ";");
}

/// Finds the block a control statement opens, following the C's `L` and `M`
/// labels, and records it as the current break destination.
fn push_break_destination(ptr: *ThreadLocal_links, cur: *?*Prim) void {
    assert(ptr.n >= 0);
    assert(cur.* != null);
    var at_do = mymatch(cur.*, "do");
    while (true) {
        if (at_do) {
            _ = next(cur);
            while (mytype(cur.*, "cmnt")) _ = next(cur);
        } else {
            _ = next(cur);
            while (!mymatch(cur.*, "(")) _ = next(cur);
            cur.* = cur.*.?.jmp;
            _ = next(cur);
            while (mytype(cur.*, "cmnt")) _ = next(cur);
        }
        if (mymatch(cur.*, "{") and cur.*.?.jmp != null) {
            assert(ptr.n < @as(c_int, @intCast(ptr.remem.len)));
            ptr.remem[@intCast(ptr.n)] = ptr.breakdest;
            ptr.breakdest = cur.*.?.jmp.?.nxt;
            ptr.n += 1;
            break;
        }
        if (mymatch(cur.*, "for") or mymatch(cur.*, "while") or
            mymatch(cur.*, "switch") or mymatch(cur.*, "if"))
        {
            at_do = false;
            continue;
        }
        if (mymatch(cur.*, "do")) {
            at_do = true;
            continue;
        }
        break;
    }
}

/// Binds one `break` to the enclosing break destination, counting agreement
/// with an earlier binding the way the C self-test does.
fn mark_break(ptr: *ThreadLocal_links, keyword: ?*Prim, from: ?*Prim) void {
    assert(keyword != null);
    assert(from != null);
    if (ptr.breakdest.?.seq != from.?.seq) {
        if (keyword.?.bound != null) {
            if (keyword.?.bound != ptr.breakdest) {
                ptr.bad_cnt += 1;
            } else {
                ptr.good_cnt += 1;
            }
        }
        keyword.?.bound = ptr.breakdest;
    } else if (verbose != 0) {
        _ = printf("%s:%d: invalid break statement?\n", cstr(keyword.?.fnm), keyword.?.lnr);
    }
}

/// Reports the C's nesting and self-test counters for one range walk.
fn report_break_counts(ptr: *ThreadLocal_links) void {
    assert(ptr.n >= 0);
    assert(ptr.bad_cnt >= 0);
    if (ptr.n != 0) _ = printf("cobra: internal error, nesting: n=%d\n", ptr.n);
    if (verbose != 0 and ptr.bad_cnt != 0) {
        _ = printf("bad cnt: %d, good cnt %d\n", ptr.bad_cnt, ptr.good_cnt);
    }
}

fn break_links_range(from: ?*Prim, upto: ?*Prim, cid: c_int) void {
    assert(from != null);
    assert(upto != null);
    assert(cid >= 0);
    const ptr = &thr.?[@intCast(cid)];
    ptr.breakdest = from;
    ptr.remem[0] = from;
    ptr.bad_cnt = 0;
    ptr.good_cnt = 0;
    var mycur = from;
    while (next(&mycur) != null and mycur.?.seq <= upto.?.seq) {
        if (mymatch(mycur, "}")) {
            pop_break_destination(ptr, mycur, from);
            continue;
        }
        if (!mytype(mycur, "key")) continue;
        if (mymatch(mycur, "while") and is_do_while_tail(mycur)) continue;
        if (mymatch(mycur, "for") or mymatch(mycur, "while") or
            mymatch(mycur, "switch") or mymatch(mycur, "do"))
        {
            push_break_destination(ptr, &mycur);
            continue;
        }
        if (mymatch(mycur, "break")) {
            mark_break(ptr, mycur, from);
            continue;
        }
    }
    report_break_counts(ptr);
}

fn goto_links_range(from: ?*Prim, upto: ?*Prim, cid: c_int) void {
    var gotos: ?*TrackVar = null;
    var labels: ?*TrackVar = null;
    var ofnm: [*c]const u8 = cstr(from.?.fnm);
    var fnr: c_int = 0;
    var mycur = from;
    while (next(&mycur) != null and mycur.?.seq <= upto.?.seq) {
        if (mycur.?.fnm != null and !eq(cstr(mycur.?.fnm), std.mem.span(ofnm))) {
            connect_gotos(gotos, labels);
            labels = null;
            gotos = null;
            ofnm = cstr(mycur.?.fnm);
            fnr = 0;
        }
        if (mycur.?.curly == 0 and mymatch(mycur, "{")) fnr += 1;
        if (mymatch(mycur, "goto")) {
            _ = next(&mycur);
            const ln = store_var(&gotos, mycur, 0, cid);
            if (ln) |item| item.fnr = fnr;
        }
        if (mymatch(mycur, ":")) {
            var q = mycur.?.prv;
            if (q == null or !eq(cstr(q.?.typ), "ident")) continue;
            const qq = q;
            while (true) {
                q = q.?.prv;
                if (q == null or !eq(cstr(q.?.typ), "cmnt")) break;
            }
            const first = cstr(q.?.txt);
            if (first != null and first[1] == 0) {
                switch (first[0]) {
                    ';', ':', '}', '{', ')' => {
                        const ln = store_var(&labels, qq, 0, cid);
                        if (ln) |item| item.fnr = fnr;
                    },
                    else => {},
                }
            }
        }
    }
    connect_gotos(gotos, labels);
}

fn else_links_range(from: ?*Prim, upto: ?*Prim) void {
    var mycur = from;
    while (next(&mycur) != null and mycur.?.seq <= upto.?.seq) {
        if (mymatch(mycur, "if")) {
            const q = mycur;
            mycur = skip_cond(q);
            if (mycur == null) break;
            while (mytype(mycur, "cmnt")) _ = next(&mycur);
            if (mymatch(mycur, "{")) {
                mycur = mycur.?.jmp;
                _ = next(&mycur);
            } else {
                mycur = skip_stmnt(mycur);
            }
            if (mycur == null) break;
            if (mymatch(mycur, "else")) {
                q.?.bound = mycur.?.nxt;
            } else {
                q.?.bound = mycur;
            }
            mycur = q;
        } else if (mymatch(mycur, "else")) {
            const q = mycur;
            _ = next(&mycur);
            mycur = skip_stmnt(mycur);
            if (mycur == null) break;
            q.?.bound = mycur;
            mycur = q;
        }
    }
}

fn switch_links_range(from: ?*Prim, upto: ?*Prim) void {
    var mycur = from;
    while (next(&mycur) != null and mycur.?.seq <= upto.?.seq) {
        if (!mymatch(mycur, "switch")) continue;
        const q = mycur;
        mycur = skip_cond(q);
        if (mycur == null or !mymatch(mycur, "{")) continue;
        const e = mycur.?.jmp;
        if (e == null) continue;
        var lastcase: ?*Prim = null;
        var sawdefault = false;
        while (mycur.?.seq < e.?.seq) {
            if (mycur.?.curly == e.?.curly + 1) {
                if (mymatch(mycur, "case") or mymatch(mycur, "default")) {
                    if (mymatch(mycur, "default")) sawdefault = true;
                    if (empty_case_stmnt(mycur)) {
                        _ = next(&mycur);
                        continue;
                    }
                    if (lastcase) |last| last.bound = mycur;
                    lastcase = mycur;
                }
                if (mymatch(mycur, "break")) mycur.?.bound = e.?.nxt;
            }
            _ = next(&mycur);
        }
        _ = next(&mycur);
        while (mytype(mycur, "cmnt")) _ = next(&mycur);
        if (lastcase) |last| last.bound = mycur;
        if (!sawdefault) q.?.bound = mycur;
        mycur = q;
    }
}

fn goto_links_run(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    const i: *c_int = @ptrCast(@alignCast(arg.?));
    const range = tokrange[@intCast(i.*)].*;
    goto_links_range(range.from, range.upto, i.*);
    return null;
}

fn else_links_run(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    const i: *c_int = @ptrCast(@alignCast(arg.?));
    const range = tokrange[@intCast(i.*)].*;
    else_links_range(range.from, range.upto);
    return null;
}

fn break_links_run(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    const i: *c_int = @ptrCast(@alignCast(arg.?));
    const range = tokrange[@intCast(i.*)].*;
    break_links_range(range.from, range.upto, i.*);
    return null;
}

fn switch_links_run(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    const i: *c_int = @ptrCast(@alignCast(arg.?));
    const range = tokrange[@intCast(i.*)].*;
    switch_links_range(range.from, range.upto);
    return null;
}

fn goto_links() void {
    if (seen_goto_links != 0) return;
    seen_goto_links = 1;
    run_threads(goto_links_run);
}

fn else_links() void {
    if (seen_else_links != 0) return;
    seen_else_links = 1;
    run_threads(else_links_run);
}

fn switch_links() void {
    if (seen_switch_links != 0) return;
    seen_switch_links = 1;
    run_threads(switch_links_run);
}

fn break_links() void {
    if (seen_break_links != 0) return;
    seen_break_links = 1;
    if (last_n < Ncore or thr == null) {
        const raw = emalloc(@sizeOf(ThreadLocal_links) * @as(usize, @intCast(Ncore)), 68) orelse
            @panic("links: emalloc returned null");
        thr = @ptrCast(@alignCast(raw));
        last_n = Ncore;
    } else {
        @memset(thr.?[0..@intCast(Ncore)], std.mem.zeroes(ThreadLocal_links));
    }
    run_threads(break_links_run);
}

/// Reset the seen flags and the declaration counters, as the C's `clear_seen`.
pub export fn clear_seen() void {
    seen_goto_links = 0;
    seen_else_links = 0;
    seen_switch_links = 0;
    seen_break_links = 0;
    scope.clear_scope();
}

/// Install all four families of links, as the C's `set_links`.
pub export fn set_links() void {
    goto_links();
    else_links();
    switch_links();
    break_links();
}
