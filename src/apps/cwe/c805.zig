// SPDX-License-Identifier: Apache-2.0

//! `cwe_805.c`: buffer access with an incorrect length value.
//!
//! One window at a time, one *file* at a time (`file_extent`), two passes:
//!
//!   1. every function definition whose body contains `return 0` or `return -`
//!      has the token before its closing parenthesis remembered (the C's
//!      `Names` list, one per core);
//!   2. every `strncpy`/`strncat`/`memcpy` call is checked twice: a `sizeof` of
//!      something that is not the destination marks the destination (805), and
//!      a call to a remembered name marks that name (8050).
//!
//! The C's `Names` store is what its code does, not what its comment says: the
//! remembered token is the one before the parameter list's `)`, i.e. the last
//! parameter, and the second pass looks a *called function's* name up in that
//! list. The port keeps that, because changing it would change which names are
//! marked.
//!
//! `file_extent` compares `from->fnm` with every following token's name, so a
//! window that starts in the middle of a file is cut at the same place the C
//! cut it. The `<=` comparisons are the C's: this rule's windows overlap the
//! next one by one token.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const cursor = @import("cursor.zig");
const lists = @import("lists.zig");
const marks = @import("marks.zig");
const pool = @import("pool.zig");
const ranges = @import("ranges.zig");
const report = @import("report.zig");
const token = @import("zibra_checkers").token;

/// The C's `ThreadLocal805`; its `cacher` padding is not read by the rule.
const ThreadLocal = struct {
    w_cnt: c_int,
    b_cnt: c_int,
    names: ?*abi.TrackVar,
};

var thr: [pool.cores_max]ThreadLocal = @splat(.{ .w_cnt = 0, .b_cnt = 0, .names = null });
/// `first_e`: whether the program has printed no JSON record yet.
var first_e: c_int = 1;

/// `cwe805_0`: mark functions, scan every window, then report or count.
pub fn cwe805_0() void {
    assert(abi.Ncore >= 1);
    assert(abi.Ncore <= pool.cores_max);
    pool.begin("cwe_805");
    @memset(thr[0..@intCast(abi.Ncore)], .{ .w_cnt = 0, .b_cnt = 0, .names = null });
    marks.mark_fcts();
    ranges.run_ranges(&cwe805_run);
    if (abi.no_display != 0) countable() else cwe805_report();
}

/// The `-terse` summary: both counters, summed over the cores.
fn countable() void {
    assert(abi.Ncore <= pool.cores_max);
    assert(abi.no_display != 0);
    var first: c_int = 0;
    var second: c_int = 0;
    var index: usize = 0;
    while (index < @as(usize, @intCast(abi.Ncore))) : (index += 1) {
        first += thr[index].w_cnt;
        second += thr[index].b_cnt;
    }
    if (first > 0) {
        _ = abi.fprintf(abi.stderr(), "cwe_805: %d warnings: suspicious ", first);
        _ = abi.fprintf(abi.stderr(), "sizeof in strncpy, strncat, or memcpy\n");
    }
    if (second > 0) {
        _ = abi.fprintf(abi.stderr(), "cwe_805: %d warnings: fct may return zero ", second);
        _ = abi.fprintf(abi.stderr(), "or negative value (used in array index)\n");
    }
}

/// `cwe805_run`: one core's window.
fn cwe805_run(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    assert(arg != null);
    const index: *c_int = @ptrCast(@alignCast(arg.?));
    assert(index.* >= 0 and index.* < abi.Ncore);
    const window = ranges.window(index.*);
    cwe805_range(window.from, window.upto, index.*);
    return null;
}

/// `cwe805_range`: one file at a time, both passes, until the window ends.
fn cwe805_range(from: ?*abi.Prim, upto: ?*abi.Prim, cid: c_int) void {
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(cid >= 0 and cid < abi.Ncore);
    const limit = ranges.limit_of(upto);
    var at = from orelse return;
    while (true) {
        const last = file_extent(at);
        part_one(at, last, cid);
        part_two(at, last, cid);
        thr[@intCast(cid)].names = null;
        at = last.nxt orelse return;
        if (at.seq >= limit.seq) return;
    }
}

/// `file_extent`: the last token of `from`'s file, or the list's last token.
fn file_extent(from: *abi.Prim) *abi.Prim {
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(@intFromPtr(from) != 0);
    const name = from.fnm orelse token.die_like_c();
    var at: ?*abi.Prim = from;
    while (at) |here| {
        const other = here.fnm orelse token.die_like_c();
        if (abi.strcmp(@ptrCast(name), @ptrCast(other)) != 0) break;
        at = here.nxt;
    }
    const last = at orelse return abi.plst orelse token.die_like_c();
    return last.prv orelse token.die_like_c();
}

/// `contains_pair(here, s, t, u)`: `s` followed by `t` or `u`, before `jmp`.
fn contains_pair(here: *abi.Prim, s: []const u8, t: []const u8, u: []const u8) bool {
    assert(@intFromPtr(here) != 0);
    assert(s.len > 0 and t.len > 0 and u.len > 0);
    const end = here.jmp orelse token.die_like_c();
    var at: ?*abi.Prim = here;
    while (true) {
        const piece = at orelse token.die_like_c();
        if (piece == end) return false;
        if (cursor.matches(piece, s)) {
            const after = piece.nxt orelse token.die_like_c();
            if (cursor.matches(after, t) or cursor.matches(after, u)) return true;
        }
        at = piece.nxt;
    }
}

/// `part1`: remember the last parameter of every function returning 0 or `-…`.
fn part_one(from: *abi.Prim, upto: *abi.Prim, cid: c_int) void {
    assert(@intFromPtr(from) != 0);
    assert(cid >= 0);
    var here: ?*abi.Prim = from;
    while (cursor.step(&here)) {
        const at = here orelse return;
        if (at.seq > upto.seq) return;
        if (at.mark != 1) continue;
        cursor.skip_to(&here, "{");
        const body = here orelse token.die_like_c();
        if (body.jmp == null) continue;
        if (!contains_pair(body, "return", "0", "-")) continue;
        while (true) {
            const before = here orelse token.die_like_c();
            if (cursor.matches(before, "(")) break;
            here = before.prv orelse token.die_like_c();
        }
        const open = here orelse token.die_like_c();
        if (open.jmp == null) {
            here = at;
            continue;
        }
        const close = open.jmp orelse token.die_like_c();
        const last_param = close.prv orelse token.die_like_c();
        _ = lists.store(&thr[@intCast(cid)].names, last_param, 0, cid);
    }
}

/// `part2`: the `sizeof` and call-name checks for the calls in this file.
fn part_two(from: *abi.Prim, upto: *abi.Prim, cid: c_int) void {
    assert(@intFromPtr(from) != 0);
    assert(cid >= 0);
    var here: ?*abi.Prim = from;
    while (cursor.step(&here)) {
        const at = here orelse return;
        if (at.seq > upto.seq) return;
        if (!is_copy_call(at)) continue;
        _ = cursor.step(&here);
        const open = here orelse token.die_like_c();
        if (!cursor.matches(open, "(")) continue;
        const limit = open.jmp orelse continue;
        _ = cursor.step(&here);
        const dest = here orelse token.die_like_c();
        if (!cursor.of_type(dest, "ident")) continue;
        _ = cursor.step(&here);
        const comma = here orelse token.die_like_c();
        if (!cursor.matches(comma, ",")) continue;
        _ = cursor.step(&here);
        // The second comma, at the first one's parenthesis depth.
        while (true) {
            const piece = here orelse token.die_like_c();
            if (cursor.matches(piece, ",") and piece.round == comma.round) break;
            _ = cursor.step(&here);
        }
        _ = cursor.step(&here);
        check_arguments(&here, limit, dest, cid);
    }
}

/// `strncpy`, `strncat` or `memcpy`.
fn is_copy_call(at: *abi.Prim) bool {
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(@intFromPtr(at) != 0);
    return cursor.matches(at, "strncpy") or cursor.matches(at, "strncat") or //
        cursor.matches(at, "memcpy");
}

/// The size argument of a copy call: a foreign `sizeof`, or a remembered call.
fn check_arguments(here: *?*abi.Prim, limit: *abi.Prim, dest: *abi.Prim, cid: c_int) void {
    assert(here.* != null);
    assert(@intFromPtr(limit) != 0);
    assert(@intFromPtr(dest) != 0);
    while (true) {
        const at = here.* orelse token.die_like_c();
        if (at.seq >= limit.seq) return;
        if (cursor.matches(at, "sizeof")) {
            _ = cursor.step(here); // "("
            _ = cursor.step(here); // the type or variable
            const inner = here.* orelse token.die_like_c();
            foreign_sizeof(inner, dest, cid);
            continue;
        }
        const after = at.nxt orelse token.die_like_c();
        if (!cursor.matches(after, "(")) {
            _ = cursor.step(here);
            continue;
        }
        mark_returns(&thr[@intCast(cid)], at);
        _ = cursor.step(here);
    }
}

/// `sizeof(x)` where `x` is not the destination: mark the destination.
fn foreign_sizeof(inner: *abi.Prim, dest: *abi.Prim, cid: c_int) void {
    assert(@intFromPtr(inner) != 0);
    assert(@intFromPtr(dest) != 0);
    if (!cursor.of_type(inner, "ident")) return;
    if (cursor.same_text(inner, dest)) return;
    if (abi.no_display != 0) {
        thr[@intCast(cid)].w_cnt += 1;
        return;
    }
    dest.mark = 805;
}

/// Every remembered use of `name`, marked 8050 (or counted under `-terse`).
fn mark_returns(state: *ThreadLocal, name: *abi.Prim) void {
    assert(@intFromPtr(state) != 0);
    assert(@intFromPtr(name) != 0);
    var uses = lists.lookup(state.names, name, 0);
    while (uses) |use| : (uses = use.nxt) {
        if (abi.no_display != 0) {
            state.b_cnt += 1;
            continue;
        }
        const at = use.nv orelse continue;
        at.mark = 8050;
    }
}

/// `cwe805_report`: one line (or record) per mark 805 and 8050.
fn cwe805_report() void {
    assert(abi.json_msg.len == 1024);
    assert(first_e == 0 or first_e == 1);
    var at = abi.prim;
    const opened = report.open_json(&at, marked);
    while (at) |here| : (at = here.nxt) {
        if (here.mark == 805) {
            _ = abi.sprintf(report.message(), //
                "suspicious sizeof in strncpy, strncat, or memcpy for other var than %s", //
                token.string(here.txt));
            emit(here);
        } else if (here.mark == 8050) {
            _ = abi.sprintf(report.message(), "fct '%s' may return a zero or negative value", //
                token.string(here.txt));
            emit(here);
        }
    }
    report.close_json(opened);
}

/// One record or one text line for a mark this rule clears.
fn emit(at: *abi.Prim) void {
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(@intFromPtr(at) != 0);
    at.mark = 0;
    if (abi.json_format != 0) {
        report.record("cwe_805", at, &first_e);
    } else {
        report.line("cwe_805: ", at);
    }
}

/// The JSON frame's predicate: either mark this rule writes.
fn marked(at: *abi.Prim) bool {
    assert(abi.Ncore >= 1);
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(@intFromPtr(at) != 0);
    return at.mark == 805 or at.mark == 8050;
}
