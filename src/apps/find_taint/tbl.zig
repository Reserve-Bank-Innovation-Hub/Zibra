// SPDX-License-Identifier: Apache-2.0

//! `find_taint_tbl.c`: the two taint tables and their lookups.
//!
//! The C keeps, per core, two arrays of 128 bucket heads (`TPSZ`, a power of
//! two) indexed by the low seven bits of `t_hash(name)`. Each bucket is a
//! *sorted* chain: insertion walks to the first name that compares greater and
//! splices there, and a lookup stops at the first greater name. The shape is
//! observable and is kept: `param_is_tainted` stores several entries per name
//! (one per call site), and `is_param_tainted` scans the whole chain and picks
//! the entry whose source token is nearest `mycur`, not the first one.
//!
//! Two things the C spread over `hmalloc` are one reserved pool here. Every
//! node is one `(name, source token, position)` triple, and a position is an
//! argument slot of one call site, so the number of distinct entries cannot
//! exceed the number of tokens: `taint_init` reserves `tokens + 1` nodes once,
//! through the engine's global heap, and `new_node` panics by name on
//! exhaustion (a bound that cannot be reached by a well-formed token list).
//! A node's name is the token's own text, not a copy: the token list outlives
//! the tables, and the C's per-node `hmalloc` of the name bought nothing.
//!
//! The chains stay per core, exactly as the C's `thr[cid]`, because that is
//! what the workers write without a lock; `is_param_tainted` and
//! `is_return_tainted` read every core's table, starting with their own, also
//! as the C did.

const std = @import("std");
const assert = std.debug.assert;
const engine = @import("engine.zig");
const state = @import("state.zig");

const Prim = engine.Prim;
const token = engine.token;

/// `TPSZ`: bucket heads per core, per table; must be a power of two.
pub const buckets = 128;
const bucket_mask: c_uint = buckets - 1;

/// The heap caller id the node pool is reserved with. The C had no such
/// request; it is visible only in `-MaxMem` diagnostics.
const caller_nodes = 30;

/// `struct Tainted`: one name at one call site, for one argument position.
pub const Tainted = extern struct {
    /// The function name, borrowed from the token list (`char *fnm` in C).
    name: [*c]const u8,
    /// The token the alert originated at: the call site's function name.
    src: [*c]Prim,
    /// The parameter's name token.
    param: [*c]Prim,
    /// The argument position, counted from one.
    pos: c_int,
    /// Set by `is_param_tainted` once it has marked this entry's uses.
    handled: c_int,
    nxt: [*c]Tainted,
};

/// `struct ThreadLocal_taint`: one core's two tables.
const Cores = extern struct {
    params: [buckets][*c]Tainted,
    returns: [buckets][*c]Tainted,
};

/// The C's `static ThreadLocal_taint *thr`, one block for all cores.
var thr: [*c]Cores = null;
/// The C's `static int lastN`: how many cores `thr` holds.
var last_n: c_int = 0;

/// The reserved nodes, and how many are taken.
var nodes: []Tainted = &.{};
var node_used: usize = 0;
var node_max: usize = 0;

/// `t_hash(s)`: seven usable bits of a name hash.
///
/// The C's loop folds each following character into a 32-bit accumulator; `t`
/// keeps the first character (sign-extended, as `char` is signed on the target)
/// and is folded in at the end.
fn t_hash(text: [*c]const u8) c_uint {
    assert(text != null);
    assert(bucket_mask + 1 == buckets);
    var h: c_uint = 0x88888EEF;
    var cursor = text;
    const first: c_uint = byte_value(cursor[0]);
    cursor += 1;
    while (cursor[0] != 0) : (cursor += 1) {
        h ^= ((h << 8) ^ (h >> 24)) +% byte_value(cursor[0]);
    }
    return ((h << 7) ^ (h >> 25)) ^ first;
}

/// One text byte as the C's `int` arithmetic sees it: `char` is signed here.
fn byte_value(byte: u8) c_uint {
    assert(@sizeOf(u8) == 1);
    assert(@sizeOf(c_int) == 4);
    const signed: i8 = @bitCast(byte);
    return @bitCast(@as(c_int, signed));
}

/// `TaintedReturn(s, cid)`: remember that function `s` can return a tainted
/// result. One entry per name.
pub fn tainted_return(text: [*c]const u8, cid: c_int) void {
    assert(text != null);
    assert(cid >= 0 and cid < engine.Ncore);
    const table: *Cores = @ptrCast(&thr[@intCast(cid)]);
    const slot: usize = @intCast(t_hash(text) & bucket_mask);
    var previous: ?*Tainted = null;
    var cursor = table.returns[slot];
    while (cursor != null) : ({
        previous = cursor;
        cursor = cursor.*.nxt;
    }) {
        const order = engine.strcmp(cursor.*.name, text);
        if (order > 0) break;
        if (order == 0) return;
    }
    const node = new_node();
    node.* = .{
        .name = text,
        .src = null,
        .param = null,
        .pos = 0,
        .handled = 0,
        .nxt = null,
    };
    insert(&table.returns[slot], previous, node);
    if (engine.verbose != 0) {
        engine.do_lock(cid, 19);
        _ = engine.fprintf(engine.stderr(), "\tTaintedReturn %s\n", text);
        engine.do_unlock(cid, 19);
    }
}

/// `taint_init()`: the per-core tables, and the one node reservation.
pub fn taint_init() void {
    assert(buckets > 1);
    assert(node_used <= node_max);
    const cores: usize = @intCast(engine.Ncore);
    const bytes = cores * @sizeOf(Cores);
    if (last_n < engine.Ncore) {
        const block = engine.emalloc(bytes, 19) orelse
            @panic("find_taint: no memory for the taint tables");
        thr = @ptrCast(@alignCast(block));
        last_n = engine.Ncore;
    } else {
        const storage: [*]u8 = @ptrCast(thr);
        @memset(storage[0..bytes], 0);
    }
    reserve_nodes();
}

/// Reserves `tokens + 1` nodes once; nothing allocates after this.
fn reserve_nodes() void {
    assert(token.tnew >= 0);
    assert(node_max == 0 or nodes.len == node_max);
    if (node_max != 0) return;
    node_max = @as(usize, @intCast(token.tnew)) + 1;
    const bytes = node_max * @sizeOf(Tainted);
    const block = engine.emalloc(bytes, caller_nodes) orelse
        @panic("find_taint: no memory for the taint nodes");
    const many: [*]Tainted = @ptrCast(@alignCast(block));
    nodes = many[0..node_max];
    assert(nodes.len == node_max);
}

/// One node from the reserved pool; a full pool is a bug, not an input.
fn new_node() *Tainted {
    assert(node_max >= 1);
    assert(node_used <= node_max);
    const taken = @atomicRmw(usize, &node_used, .Add, 1, .monotonic);
    if (taken >= node_max) @panic("find_taint: taint node pool exhausted");
    return &nodes[taken];
}

/// The C's "insert after `previous`, or at the head" tail.
fn insert(head: *[*c]Tainted, previous: ?*Tainted, node: *Tainted) void {
    assert(@intFromPtr(node) != 0);
    assert(node.nxt == null);
    if (previous) |before| {
        node.nxt = before.nxt;
        before.nxt = node;
    } else {
        node.nxt = head.*;
        head.* = node;
    }
}

/// `param_is_tainted(p, pos, nm, cid)`: remember a call site's argument.
pub fn param_is_tainted(p_in: [*c]Prim, pos: c_int, nm_in: [*c]Prim, cid: c_int) void {
    assert(cid >= 0 and cid < engine.Ncore);
    assert(pos >= 0);
    const p = engine.ptr(p_in) orelse return;
    const nm = engine.ptr(nm_in) orelse token.die_like_c();
    const text: [*c]const u8 = @ptrCast(state.c_text(p));
    p.bound = if (nm.bound) |bound| bound else nm;
    const table: *Cores = @ptrCast(&thr[@intCast(cid)]);
    const slot: usize = @intCast(t_hash(text) & bucket_mask);
    var previous: ?*Tainted = null;
    var cursor = table.params[slot];
    while (cursor != null) : ({
        previous = cursor;
        cursor = cursor.*.nxt;
    }) {
        const order = engine.strcmp(cursor.*.name, text);
        if (order > 0) break;
        if (order == 0 and cursor.*.src == p and cursor.*.pos == pos) return;
    }
    const node = new_node();
    node.* = .{
        .name = text,
        .src = p,
        .param = nm,
        .pos = pos,
        .handled = 0,
        .nxt = null,
    };
    insert(&table.params[slot], previous, node);
    if (engine.verbose != 0) {
        engine.do_lock(cid, 20);
        _ = engine.fprintf(
            engine.stderr(),
            "%s:%d:\tparam_is_tainted %s( param %d = %s )\n",
            p.fnm,
            p.lnr,
            text,
            pos,
            nm.txt,
        );
        engine.do_unlock(cid, 20);
    }
}

/// `is_param_tainted(mycur, setlimit, cid)`: mark the uses of a tainted
/// formal parameter in the body of the function `mycur` names.
pub fn is_param_tainted(mycur_in: [*c]Prim, setlimit: c_int, cid: c_int) c_int {
    assert(cid >= 0 and cid < engine.Ncore);
    assert(setlimit >= 0);
    const ocur: *Prim = engine.ptr(mycur_in) orelse token.die_like_c();
    const name = state.c_text(ocur);
    if (state.is_text(ocur, "main")) return 0;
    if (engine.verbose > 1) {
        engine.do_lock(cid, 21);
        _ = engine.fprintf(
            engine.stderr(),
            "%d: %s:%d: check fct body of %s() for possibly bad params\n",
            cid,
            ocur.fnm,
            ocur.lnr,
            name,
        );
        engine.do_unlock(cid, 21);
    }
    const found = best_entry(ocur, name, cid);
    if (found.distance <= 0) return 0;
    if (setlimit != 0 and found.distance > setlimit) return 0;
    const entry = found.entry orelse token.die_like_c();
    entry.handled = 1;
    if (engine.verbose != 0) {
        engine.do_lock(cid, 23);
        _ = engine.fprintf(
            engine.stderr(),
            "%d: %s:%d:\tchecking fct %s()==%s() for use of tainted param nr %d -- %s\n",
            cid,
            ocur.fnm,
            ocur.lnr,
            name,
            entry.name,
            entry.pos,
            ocur.txt,
        );
        engine.do_unlock(cid, 23);
    }
    const cnt = mark_param_uses(ocur, entry, cid);
    if (engine.verbose != 0 and cnt > 0) {
        engine.do_lock(cid, 26);
        _ = engine.fprintf(
            engine.stderr(),
            "%d: found %d uses of marked params (adding mark %d)\n",
            cid,
            cnt,
            state.prop_via_fct,
        );
        engine.do_unlock(cid, 26);
    }
    return cnt;
}

/// The nearest unhandled entry for `name` across all cores, starting with
/// `cid`: the C's two nested loops and its `bestmatch` rule.
const Found = struct { entry: ?*Tainted, distance: c_int };

fn best_entry(ocur: *Prim, name: [*c]const u8, cid: c_int) Found {
    assert(cid >= 0 and cid < engine.Ncore);
    assert(engine.Ncore > 0);
    const slot: usize = @intCast(t_hash(name) & bucket_mask);
    var best: ?*Tainted = null;
    var bestmatch: c_int = -1;
    var step: c_int = 0;
    while (step < engine.Ncore and best == null) : (step += 1) {
        const worker = @mod(cid + step, engine.Ncore);
        const table: *Cores = @ptrCast(&thr[@intCast(worker)]);
        var cursor = table.params[slot];
        while (cursor != null) : (cursor = cursor.*.nxt) {
            const order = engine.strcmp(cursor.*.name, name);
            if (order > 0) break;
            if (order != 0 or cursor.*.handled != 0) continue;
            if (!visible(cursor.*.src, ocur)) continue;
            const distance = engine.abs(cursor.*.src.*.seq - ocur.seq);
            if (bestmatch < 0 or distance < bestmatch) {
                bestmatch = distance;
                best = cursor;
            }
        }
    }
    assert(bestmatch >= -1);
    return .{ .entry = best, .distance = bestmatch };
}

/// A `static` function of another file is not visible to this call site.
fn visible(src: [*c]Prim, ocur: *Prim) bool {
    assert(src != null);
    assert(@intFromPtr(ocur) != 0);
    if (engine.strcmp(src.*.fnm, ocur.fnm) == 0) return true;
    // Skip over typenames and `*` decorations to the word before the name.
    var scan = ocur.prv;
    while (scan) |at| {
        if (at.curly != 0) break;
        const skip = state.is_type(at, "type") or state.is_text(at, "*") or
            state.is_type(at, "modifier") or std.mem.startsWith(u8, state.text_of(at), "__");
        if (!skip) break;
        scan = at.prv;
    }
    const before = scan orelse return true;
    return !state.is_text(before, "static");
}

/// The `pos`-th parameter of `ocur`'s own parameter list, then the marking
/// walk over the function body. Returns the number of uses marked.
fn mark_param_uses(ocur: *Prim, entry: *const Tainted, cid: c_int) c_int {
    assert(@intFromPtr(ocur) != 0);
    assert(entry.pos >= 1);
    var mycur: *Prim = ocur;
    const level: c_int = 1 + @as(c_int, mycur.round);
    var pos: c_int = 1;
    var cnt: c_int = 0;
    while (true) {
        while (@as(c_int, mycur.round) > level or
            (!state.is_text(mycur, ")") and !state.is_text(mycur, ",")))
        {
            mycur = mycur.nxt orelse token.die_like_c();
        }
        if (pos == entry.pos) {
            mycur = mycur.prv orelse token.die_like_c();
            if (state.is_type(mycur, "ident")) cnt = mark_body_uses(mycur, entry, cid);
            return cnt;
        }
        if (state.is_text(mycur, ")")) return 0;
        mycur = mycur.nxt orelse token.die_like_c();
        pos += 1;
        if (pos > entry.pos) return 0;
    }
}

/// The C's inner search: from the parameter's name token to the function body,
/// marking every unmarked use of that name `PropViaFct`.
fn mark_body_uses(param: *Prim, entry: *const Tainted, cid: c_int) c_int {
    assert(entry.pos >= 1);
    assert(param.curly == 0);
    if (engine.verbose > 1) {
        engine.do_lock(cid, 24);
        _ = engine.fprintf(
            engine.stderr(),
            "%d: cnt %d :: param check: %s (param pos %d = %s)\n",
            cid,
            entry.pos,
            entry.name,
            entry.pos,
            param.txt,
        );
        engine.do_unlock(cid, 24);
    }
    var cursor = param.nxt orelse token.die_like_c();
    while (!state.is_text(cursor, "{")) cursor = cursor.nxt orelse token.die_like_c();
    cursor = cursor.nxt orelse token.die_like_c();
    var cnt: c_int = 0;
    while (cursor.curly >= 1) {
        if (state.is_text(cursor, "sizeof")) {
            cursor = cursor.nxt orelse token.die_like_c();
            if (cursor.jmp) |close| cursor = close;
        }
        if (state.is_text(cursor, state.text_of(param)) and
            cursor.mark == 0)
        {
            state.mark_or(cursor, state.prop_via_fct);
            if (engine.verbose != 0) {
                engine.show_bindings("is_param_tainted", cursor, entry.param, cid);
            }
            if (cursor.bound == null) cursor.bound = entry.param;
            cnt += 1;
            if (engine.verbose > 1) {
                engine.do_lock(cid, 25);
                _ = engine.fprintf(
                    engine.stderr(),
                    "%d: %s:%d: use of marked param %s -> +%d\n",
                    cid,
                    cursor.fnm,
                    cursor.lnr,
                    param.txt,
                    state.prop_via_fct,
                );
                engine.do_unlock(cid, 25);
            }
        }
        cursor = cursor.nxt orelse token.die_like_c();
    }
    return cnt;
}

/// `search_returns(mycur, cid)`: a `return` of a marked token makes the
/// function a tainted returner.
pub fn search_returns(mycur_in: [*c]Prim, cid: c_int) void {
    assert(cid >= 0 and cid < engine.Ncore);
    assert(engine.Ncore >= 1);
    const mycur = engine.ptr(mycur_in) orelse token.die_like_c();
    const name: [*c]const u8 = @ptrCast(state.c_text(mycur));
    var cnt: c_int = 0;
    var scan = mycur.nxt;
    while (scan) |at| : (scan = at.nxt) {
        if (at.curly != 0) break;
    }
    while (scan) |at| : (scan = at.nxt) {
        if (at.curly <= 0) break;
        if (!state.is_text(at, "return")) continue;
        var value = at.nxt;
        while (value) |item| : (value = item.nxt) {
            if (state.is_text(item, ";")) break;
            if (item.mark != 0) {
                tainted_return(name, cid);
                cnt += 1;
                break;
            }
        }
    }
    if (engine.verbose != 0 and cnt > 0) {
        engine.do_lock(cid, 27);
        _ = engine.fprintf(engine.stderr(), "search returns of %s\n", name);
        engine.do_unlock(cid, 27);
    }
}

/// `is_return_tainted(s, cid)`: whether any core's return table holds `s`.
pub fn is_return_tainted(text: [*c]const u8, cid: c_int) c_int {
    assert(text != null);
    assert(cid >= 0 and cid < engine.Ncore);
    const slot: usize = @intCast(t_hash(text) & bucket_mask);
    var step: c_int = 0;
    while (step < engine.Ncore) : (step += 1) {
        const worker = @mod(cid + step, engine.Ncore);
        const table: *Cores = @ptrCast(&thr[@intCast(worker)]);
        var cursor = table.returns[slot];
        while (cursor != null) : (cursor = cursor.*.nxt) {
            const order = engine.strcmp(cursor.*.name, text);
            if (order > 0) break;
            if (order == 0) return 1;
        }
    }
    return 0;
}

/// `reset_tables()`: empty every core's tables and return the nodes.
pub fn reset_tables() void {
    assert(buckets > 1);
    assert(node_used <= node_max);
    const cores: usize = @intCast(engine.Ncore);
    const bytes = cores * @sizeOf(Cores);
    const storage: [*]u8 = @ptrCast(thr);
    @memset(storage[0..bytes], 0);
    // The pool is one counter for all cores, so it is emptied atomically: a
    // worker of another core can still be allocating while this runs.
    _ = @atomicRmw(usize, &node_used, .Xchg, 0, .monotonic);
    assert(node_used == 0);
}
