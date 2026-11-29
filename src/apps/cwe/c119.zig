// SPDX-License-Identifier: Apache-2.0

//! `cwe_119.c`: operations outside the bounds of a memory buffer (three checks).
//!
//! `119_1` walks every loop body (`for`, `while`, `do`) and remembers three
//! things about the identifiers in it: those used as array indices (`ixvar`),
//! those incremented or decremented (`modified`), and those compared in a
//! condition (`tested`). At the end of each loop an index that is modified more
//! than once and never tested becomes mark 1191, with the loop's start and end
//! in the message.
//!
//! `119_2` remembers the variables assigned from a function call (`x = f(…)`)
//! or taken by address (`&x`) at the outer block, and marks every later
//! `array[x]` in the same function (mark 1192, `bound` = the assignment) whose
//! value was never range-checked between the two.
//!
//! `119_3` marks parameter uses in array indices that have no `<`/`>`/`!`
//! comparison on the same parameter (mark 1193), remembering every line the
//! parameter was declared on; the report walks that list oldest first and warns
//! once per declaration.
//!
//! The lists are the C's `TrackVar` lists, so the tag arithmetic matters:
//! `tested` entries are OR-ed with 1 (greater), 2 (less) or 3 (equal) and
//! `is_stored(…, 3)` matches only an entry whose tag set is exactly `{1, 3}` or
//! `{2, 3}` — which is how the C decided that a parameter tested only with `<`,
//! or only with `>`, is still unguarded in the other direction.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const chain = @import("chain.zig");
const cursor = @import("cursor.zig");
const lists = @import("lists.zig");
const marks = @import("marks.zig");
const pool = @import("pool.zig");
const ranges = @import("ranges.zig");
const report = @import("report.zig");
const token = @import("zibra_checkers").token;

/// The C's `ThreadLocal119`: the two loop ends and five lists per core.
const ThreadLocal = struct {
    sol: ?*abi.Prim = null,
    eol: ?*abi.Prim = null,
    ixvar: ?*abi.TrackVar = null,
    tested: ?*abi.TrackVar = null,
    modified: ?*abi.TrackVar = null,
    suspect: ?*abi.TrackVar = null,
    params: ?*abi.TrackVar = null,
};

var thr: [pool.cores_max]ThreadLocal = @splat(.{});
/// `first_e`: whether the program has printed no JSON record yet.
var first_e: c_int = 1;

/// `cwe119_1`: loops that advance an array index more often than they test it.
pub fn cwe119_1() void {
    assert(abi.Ncore >= 1);
    assert(abi.Ncore <= pool.cores_max);
    begin("cwe_119_1");
    ranges.run_ranges(&cwe119_1_run);
    report_119_1();
}

/// `cwe119_2`: array indices assigned from unchecked call results.
pub fn cwe119_2() void {
    assert(abi.Ncore >= 1);
    begin("cwe_119_2");
    ranges.run_ranges(&cwe119_2_run);
    report_119_2();
}

/// `cwe119_3`: parameter values used as array indices without a bound check.
pub fn cwe119_3() void {
    assert(abi.Ncore >= 1);
    marks.mark_fcts();
    begin("cwe_119_3");
    ranges.run_ranges(&cwe119_3_run);
    report_119_3();
}

/// The C's `cwe119_init` plus this rule's arena epoch.
fn begin(rule: []const u8) void {
    assert(rule.len > 0);
    assert(abi.Ncore <= pool.cores_max);
    pool.begin(rule);
    @memset(thr[0..@intCast(abi.Ncore)], .{});
}

/// The core index the pool passed as `&tokrange[i]->seq`.
fn index_of(arg: ?*anyopaque) c_int {
    assert(@sizeOf(c_int) == 4);
    assert(abi.Ncore >= 1);
    const index: *c_int = @ptrCast(@alignCast(arg.?));
    assert(index.* >= 0 and index.* < abi.Ncore);
    return index.*;
}

/// `cwe119_1_run`: one core's window.
fn cwe119_1_run(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    assert(@sizeOf(c_int) == 4);
    assert(arg != null);
    const cid = index_of(arg);
    const window = ranges.window(cid);
    cwe119_1_range(window.from, window.upto, cid);
    return null;
}

/// `cwe119_2_run`: one core's window.
fn cwe119_2_run(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    assert(@sizeOf(c_int) == 4);
    assert(arg != null);
    const cid = index_of(arg);
    const window = ranges.window(cid);
    cwe119_2_range(window.from, window.upto, cid);
    return null;
}

/// `cwe119_3_run`: one core's window.
fn cwe119_3_run(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    assert(@sizeOf(c_int) == 4);
    assert(arg != null);
    const cid = index_of(arg);
    const window = ranges.window(cid);
    cwe119_3_range(window.from, window.upto, cid);
    return null;
}

/// `strcmp(a->fnm, b->fnm) == 0`, with the C's crash on a missing name.
fn same_file(left: *abi.Prim, right: *abi.Prim) bool {
    assert(@intFromPtr(left) != 0);
    assert(@intFromPtr(right) != 0);
    const l = left.fnm orelse token.die_like_c();
    const r = right.fnm orelse token.die_like_c();
    return abi.strcmp(@ptrCast(l), @ptrCast(r)) == 0;
}

/// `cwe119_1_range`: one loop body at a time.
fn cwe119_1_range(from: ?*abi.Prim, upto: ?*abi.Prim, cid: c_int) void {
    assert(from == null or @intFromPtr(from.?) != 0);
    assert(cid >= 0 and cid < abi.Ncore);
    const end = ranges.limit_of(upto);
    var here = from;
    while (cursor.step(&here)) {
        const at = here orelse return;
        if (at.seq > end.seq) return;
        if (!loop_start(&here, cid)) continue;
        if (!cursor.matches(here orelse token.die_like_c(), "{")) continue;
        thr[@intCast(cid)].eol = (here.?).jmp;
        _ = cursor.step(&here);
        const loop_end = thr[@intCast(cid)].eol orelse continue;
        scan_loop(&here, loop_end, cid);
        cwe119_check_1(cid);
    }
    clear_lists(cid);
}

/// The C's `for`/`while`/`do` prefix, up to the token before the body's `{`.
fn loop_start(here: *?*abi.Prim, cid: c_int) bool {
    assert(here.* != null);
    assert(cid >= 0);
    const at = here.* orelse token.die_like_c();
    if (!cursor.matches(at, "for") and !cursor.matches(at, "while")) {
        if (!cursor.matches(at, "do")) return false;
        thr[@intCast(cid)].sol = at;
        _ = cursor.step(here);
        return true;
    }
    thr[@intCast(cid)].sol = at;
    _ = cursor.step(here);
    if (!cursor.matches(here.* orelse token.die_like_c(), "(")) return false;
    here.* = here.*.?.jmp orelse token.die_like_c();
    if (!cursor.matches(here.*.?, ")")) return false;
    _ = cursor.step(here);
    return true;
}

/// The loop body: index uses, increments and tests.
fn scan_loop(here: *?*abi.Prim, loop_end: *abi.Prim, cid: c_int) void {
    assert(here.* != null);
    assert(@intFromPtr(loop_end) != 0);
    while (true) {
        const at = here.* orelse token.die_like_c();
        if (at.seq >= loop_end.seq) return;
        if (cursor.matches(at, "[")) {
            index_uses(here, cid);
        } else if (cursor.of_type(at, "ident")) {
            increment_use(at, cid);
        }
        _ = cursor.step(here);
    }
}

/// Inside `[...]`: every identifier is an index variable.
fn index_uses(here: *?*abi.Prim, cid: c_int) void {
    assert(here.* == null or @intFromPtr(here.*.?) != 0);
    assert(here.* != null);
    const open = here.* orelse token.die_like_c();
    const close = open.jmp orelse return;
    _ = cursor.step(here);
    while (true) {
        const at = here.* orelse token.die_like_c();
        if (at.seq >= close.seq) return;
        if (cursor.of_type(at, "ident")) _ = lists.store(&thr[@intCast(cid)].ixvar, at, 0, cid);
        _ = cursor.step(here);
    }
}

/// `x++`, `++x`, and an identifier tested inside parentheses.
fn increment_use(at: *abi.Prim, cid: c_int) void {
    assert(cid >= 0 and cid < abi.Ncore);
    assert(@intFromPtr(at) != 0);
    const state = &thr[@intCast(cid)];
    const before = at.prv orelse token.die_like_c();
    if (cursor.matches(before, "++") or cursor.matches(before, "--")) {
        _ = lists.store(&state.modified, at, 0, cid);
    }
    const after = at.nxt orelse token.die_like_c();
    if (cursor.matches(after, "++") or cursor.matches(after, "--")) {
        _ = lists.store(&state.modified, at, 0, cid);
    }
    if (at.round > 0 and at.bracket == 0) _ = lists.store(&state.tested, at, 0, cid);
}

/// `cwe119_check_1`: an index modified twice and never tested.
fn cwe119_check_1(cid: c_int) void {
    assert(cid >= 0 and cid < abi.Ncore);
    assert(cid >= 0);
    const state = &thr[@intCast(cid)];
    var index = state.ixvar;
    while (index) |entry| : (index = entry.nxt) {
        var modified = state.modified;
        while (modified) |change| : (modified = change.nxt) {
            const at = entry.t orelse continue;
            const other = change.t orelse continue;
            const order = std.mem.order(u8, token.text_of(at), token.text_of(other));
            if (order == .gt) break;
            if (order != .eq or !same_file(at, other)) continue;
            if (change.cnt <= 1) continue;
            if (!tested(state.tested, at)) {
                at.mark = 1191;
                at.bound = state.sol;
                at.jmp = state.eol;
            }
            break;
        }
    }
    clear_lists(cid);
}

/// The C's `tested` scan: a matching entry, stopping once the list passes it.
fn tested(list: ?*abi.TrackVar, at: *abi.Prim) bool {
    assert(list == null or @intFromPtr(list.?) != 0);
    assert(@intFromPtr(at) != 0);
    var here = list;
    while (here) |entry| : (here = entry.nxt) {
        const known = entry.t orelse continue;
        const order = std.mem.order(u8, token.text_of(at), token.text_of(known));
        if (order == .eq and same_file(known, at)) return true;
        if (order == .lt) return false;
    }
    return false;
}

/// Drop the three lists the check consumed.
fn clear_lists(cid: c_int) void {
    assert(abi.Ncore >= 1);
    assert(cid >= 0 and cid < abi.Ncore);
    assert(cid >= 0);
    const state = &thr[@intCast(cid)];
    state.ixvar = null;
    state.modified = null;
    state.tested = null;
}

/// `cwe119_2_range`: assignments or addresses at the outer block, then indices.
fn cwe119_2_range(from: ?*abi.Prim, upto: ?*abi.Prim, cid: c_int) void {
    assert(from == null or @intFromPtr(from.?) != 0);
    assert(cid >= 0 and cid < abi.Ncore);
    const end = ranges.limit_of(upto);
    var here = from;
    while (cursor.step(&here)) {
        const at = here orelse return;
        if (at.seq > end.seq) return;
        if (at.curly == 0) cwe119_check_2(cid);
        if (!cursor.of_type(at, "ident") or at.curly == 0) continue;
        examine(&here, cid, at);
    }
    cwe119_check_2(cid);
}

/// One identifier: the two "suspicious value" forms, then any index list.
fn examine(here: *?*abi.Prim, cid: c_int, v: *abi.Prim) void {
    assert(here.* != null);
    assert(@intFromPtr(v) != 0);
    if (!cursor.step(here)) return;
    const after = v.nxt orelse token.die_like_c();
    if (cursor.matches(after, "=")) return assignment_form(here, cid, v);
    const before = v.prv orelse token.die_like_c();
    if (cursor.matches(before, "&")) return address_form(here, cid, v);
    if (v.round > 0) oper_unescape(v, cid);
    here.* = index_list(after, cid);
}

/// `x = f(…)`: remember `x`; any other assignment forgets it.
fn assignment_form(here: *?*abi.Prim, cid: c_int, v: *abi.Prim) void {
    assert(@intFromPtr(v) != 0);
    assert(here.* != null);
    const state = &thr[@intCast(cid)];
    if (!cursor.step(here)) return;
    const value = here.* orelse token.die_like_c();
    const before = v.prv orelse token.die_like_c();
    if (cursor.of_type(value, "ident") and !cursor.matches(before, "*")) {
        if (!cursor.step(here)) return;
        const call = here.* orelse token.die_like_c();
        if (cursor.matches(call, "(")) {
            _ = lists.store(&state.suspect, v, 0, cid);
            here.* = v;
            return;
        }
    }
    lists.remove(&state.suspect, v);
    here.* = v;
}

/// `&x`: remember `x` unless it is a struct field or a call's callee.
fn address_form(here: *?*abi.Prim, cid: c_int, v: *abi.Prim) void {
    assert(@intFromPtr(v) != 0);
    assert(here.* != null);
    const state = &thr[@intCast(cid)];
    const before = v.prv orelse token.die_like_c();
    const outer = before.prv orelse token.die_like_c();
    const after = v.nxt orelse token.die_like_c();
    const field = cursor.matches(after, "->") or cursor.matches(after, ".");
    if (!cursor.of_type(outer, "ident") and !field) {
        _ = lists.store(&state.suspect, v, 0, cid);
    }
    here.* = after;
}

/// An operator next to an identifier means its value was computed, not passed.
fn oper_unescape(v: *abi.Prim, cid: c_int) void {
    assert(cid >= 0 and cid < abi.Ncore);
    assert(@intFromPtr(v) != 0);
    const state = &thr[@intCast(cid)];
    const before = v.prv orelse token.die_like_c();
    if (cursor.of_type(before, "oper")) lists.remove(&state.suspect, v);
    const after = v.nxt orelse token.die_like_c();
    if (cursor.of_type(after, "oper")) lists.remove(&state.suspect, v);
}

/// `v[...]`: identifiers inside the index list that hold a suspect value.
fn index_list(open: *abi.Prim, cid: c_int) ?*abi.Prim {
    assert(@intFromPtr(open) != 0);
    assert(cid >= 0);
    if (!cursor.matches(open, "[")) return open;
    const close = open.jmp orelse return open;
    const state = &thr[@intCast(cid)];
    var at = open;
    while (true) {
        if (at.seq >= close.seq) return at;
        at = at.nxt orelse token.die_like_c();
        if (!cursor.of_type(at, "ident")) continue;
        if (field_reference(at)) continue;
        var uses = lists.lookup(state.suspect, at, 0);
        while (uses) |use| : (uses = use.nxt) {
            const where = use.nv orelse continue;
            if (where.lnr > at.lnr) continue;
            _ = lists.store(&state.ixvar, at, 0, cid);
            break;
        }
    }
}

/// `nt`/`pt` are `->`, `.` or `&`: a field, not an index value.
fn field_reference(at: *abi.Prim) bool {
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(@intFromPtr(at) != 0);
    const after = at.nxt orelse token.die_like_c();
    const before = at.prv orelse token.die_like_c();
    if (cursor.matches(after, "->") or cursor.matches(after, ".")) return true;
    if (cursor.matches(after, "&")) return true;
    if (cursor.matches(before, "->") or cursor.matches(before, ".")) return true;
    return cursor.matches(before, "&");
}

/// `cwe119_check_2`: an index whose value was never checked, in this function.
fn cwe119_check_2(cid: c_int) void {
    assert(cid >= 0 and cid < abi.Ncore);
    assert(cid >= 0);
    const state = &thr[@intCast(cid)];
    var suspect = state.suspect;
    while (suspect) |entry| : (suspect = entry.nxt) {
        var index = state.ixvar;
        while (index) |use| : (index = use.nxt) {
            const at = entry.t orelse continue;
            const other = use.t orelse continue;
            const order = std.mem.order(u8, token.text_of(at), token.text_of(other));
            if (order == .gt) continue;
            if (order == .lt) break;
            pair_uses(entry, use);
        }
    }
    state.ixvar = null;
    state.suspect = null;
}

/// The two lists of uses for one name: an assignment before an index use.
fn pair_uses(assigned: *abi.TrackVar, index: *abi.TrackVar) void {
    assert(@intFromPtr(assigned) != 0);
    assert(@intFromPtr(index) != 0);
    var first = assigned.lst;
    while (first) |where| : (first = where.nxt) {
        const from = where.nv orelse continue;
        var second = index.lst;
        while (second) |use| : (second = use.nxt) {
            const at = use.nv orelse continue;
            if (from.lnr > at.lnr) continue;
            if (!same_function(from, at)) continue;
            at.mark = 1192;
            at.bound = from;
        }
    }
}

/// `for (e = from; e->seq < at->seq; e = e->nxt) if (e->curly == 0) break;`
fn same_function(from: *abi.Prim, at: *abi.Prim) bool {
    assert(@intFromPtr(from) != 0);
    assert(@intFromPtr(at) != 0);
    var here: ?*abi.Prim = from;
    while (true) {
        const piece = here orelse token.die_like_c();
        if (piece.seq >= at.seq) return at.curly != 0;
        if (piece.curly == 0) return false;
        here = piece.nxt;
    }
}

/// `cwe119_3_range`: one function definition at a time.
fn cwe119_3_range(from: ?*abi.Prim, upto: ?*abi.Prim, cid: c_int) void {
    assert(from == null or @intFromPtr(from.?) != 0);
    assert(cid >= 0 and cid < abi.Ncore);
    const end = ranges.limit_of(upto);
    var here = from;
    while (cursor.step(&here)) {
        const at = here orelse return;
        if (at.seq > end.seq) return;
        if (at.mark == 0) continue;
        if (!parameter_list(&here, cid)) continue;
        // `collect_params` stops on the `)` and leaves the cursor after it,
        // which is already the body's `{`: the C did not step before looking.
        cursor.skip_to(&here, "{");
        const body = here orelse token.die_like_c();
        const limit = body.jmp orelse continue;
        scan_body(&here, limit, cid);
    }
    thr[@intCast(cid)].params = null;
    thr[@intCast(cid)].tested = null;
}

/// The parameter list of a function definition: every plain identifier.
fn parameter_list(here: *?*abi.Prim, cid: c_int) bool {
    assert(here.* != null);
    assert(cid >= 0);
    thr[@intCast(cid)].params = null;
    thr[@intCast(cid)].tested = null;
    _ = cursor.step(here);
    if (!cursor.matches(here.* orelse token.die_like_c(), "(")) return false;
    // `if (!eop || strcmp(eop->txt, ")") != 0 || eop->seq == 0) continue;`
    const close = here.*.?.jmp orelse return false;
    if (!cursor.matches(close, ")") or close.seq == 0) return false;
    collect_params(here, close, cid);
    return true;
}

/// Every identifier of the parameter list that is not a pointer or a `struct`.
fn collect_params(here: *?*abi.Prim, close: *abi.Prim, cid: c_int) void {
    assert(here.* != null);
    assert(@intFromPtr(close) != 0);
    while (true) {
        const at = here.* orelse token.die_like_c();
        if (at.seq > close.seq) return;
        if (cursor.of_type(at, "ident")) {
            const before = at.prv orelse token.die_like_c();
            const plain = !cursor.matches(before, "*") and !cursor.matches(before, "struct");
            const yacc = std.mem.startsWith(u8, token.text_of(at), "yy");
            if (plain and !yacc) _ = lists.store(&thr[@intCast(cid)].params, at, 0, cid);
        }
        _ = cursor.step(here);
    }
}

/// The body: comparisons on parameters, then array indices that use them.
fn scan_body(here: *?*abi.Prim, limit: *abi.Prim, cid: c_int) void {
    assert(here.* != null);
    assert(@intFromPtr(limit) != 0);
    while (true) {
        const at = here.* orelse token.die_like_c();
        if (at.seq >= limit.seq) return;
        if (at.round > 0 and cursor.of_type(at, "ident")) record_test(at, cid);
        if (cursor.matches(at, "[")) index_parameters(here, cid);
        _ = cursor.step(here);
    }
}

/// Which comparisons a parameter's use is part of, as the C's tag bits.
fn record_test(at: *abi.Prim, cid: c_int) void {
    assert(cid >= 0 and cid < abi.Ncore);
    assert(@intFromPtr(at) != 0);
    const state = &thr[@intCast(cid)];
    if (lists.lookup(state.params, at, 0) == null) return;
    const before = at.prv orelse token.die_like_c();
    if (cursor.matches(before, "<") or cursor.matches(before, "<=")) {
        _ = lists.store(&state.tested, at, 2, cid);
    }
    if (cursor.matches(before, ">") or cursor.matches(before, ">=")) {
        _ = lists.store(&state.tested, at, 1, cid);
    }
    if (cursor.matches(before, "!")) _ = lists.store(&state.tested, at, 3, cid);
    const after = at.nxt orelse token.die_like_c();
    if (cursor.matches(after, "<") or cursor.matches(after, "<=")) {
        _ = lists.store(&state.tested, at, 1, cid);
    }
    if (cursor.matches(after, ">") or cursor.matches(after, ">=")) {
        _ = lists.store(&state.tested, at, 2, cid);
    }
    if (cursor.matches(after, "==")) _ = lists.store(&state.tested, at, 3, cid);
}

/// `[...]`: every untested parameter use becomes mark 1193 and its line chain.
fn index_parameters(here: *?*abi.Prim, cid: c_int) void {
    assert(here.* == null or @intFromPtr(here.*.?) != 0);
    assert(here.* != null);
    const open = here.* orelse token.die_like_c();
    const close = open.jmp orelse return;
    _ = cursor.step(here);
    while (true) {
        const at = here.* orelse token.die_like_c();
        if (at.seq > close.seq) break;
        if (cursor.of_type(at, "ident")) mark_parameter(at, cid);
        _ = cursor.step(here);
    }
    here.* = here.*.?.prv orelse token.die_like_c();
}

/// One identifier inside `[...]`: a parameter without a comparison on both sides.
fn mark_parameter(at: *abi.Prim, cid: c_int) void {
    assert(cid >= 0 and cid < abi.Ncore);
    assert(@intFromPtr(at) != 0);
    const state = &thr[@intCast(cid)];
    const declarations = lists.lookup(state.params, at, 0) orelse return;
    if (lists.lookup(state.tested, at, 3) != null) return;
    at.mark = 1193;
    // One `Prim` copy per declared line, each prepended — onto whatever
    // `bound` already holds, as the C did; see `chain.zig` for why that is
    // observable.
    var head: ?*abi.Prim = at.bound;
    var uses: ?*abi.Lnrs = declarations;
    while (uses) |use| : (uses = use.nxt) {
        const where = use.nv orelse break;
        head = chain.push(where.lnr, where, head);
    }
    at.bound = head;
}

/// `report_119_1`: one line per mark 1191.
fn report_119_1() void {
    assert(abi.json_msg.len == 1024);
    assert(first_e == 0 or first_e == 1);
    var at = abi.prim;
    var opened = false;
    var count: c_int = 0;
    while (at) |here| : (at = here.nxt) {
        if (here.mark != 1191) continue;
        if (!opened) opened = report.open_json(&at, marked_1);
        if (abi.no_display != 0) {
            count += 1;
        } else if (here.bound != null and here.jmp != null) {
            const start = here.bound orelse token.die_like_c();
            const end = here.jmp orelse token.die_like_c();
            _ = abi.sprintf(report.message(), //
                "array-index variable '%s' modified multiple times in loop ln %d-%d", //
                token.string(here.txt), start.lnr, end.lnr);
            if (abi.json_format != 0) {
                report.record("cwe_119_1", here, &first_e);
            } else {
                report.line("cwe_119_1: ", here);
            }
        }
        here.bound = null;
        here.jmp = null;
        here.mark = 0;
    }
    if (abi.no_display != 0 and count > 0) {
        _ = abi.fprintf(abi.stderr(), "cwe_119_1: %d warnings: array-index variable ", count);
        _ = abi.fprintf(abi.stderr(), "modified multiple times in loop\n");
    }
    report.close_json(opened);
}

/// `report_119_2`: one line per mark 1192, at most one per assignment line.
fn report_119_2() void {
    assert(abi.json_msg.len == 1024);
    assert(first_e == 0 or first_e == 1);
    var at = abi.prim;
    const opened = report.open_json(&at, marked_2);
    var count: c_int = 0;
    var last: c_int = 0;
    while (at) |here| : (at = here.nxt) {
        if (here.mark != 1192) continue;
        if (abi.no_display != 0) {
            const line = if (here.bound) |bound| bound.lnr else -1;
            if (line != last) count += 1;
            if (here.bound != null) last = line;
        } else if (here.bound != null) {
            const bound = here.bound orelse token.die_like_c();
            if (bound.lnr == last) continue;
            _ = abi.sprintf(report.message(), //
                "array-index variable '%s' has unchecked min/max value (cf lnr %d)", //
                token.string(here.txt), bound.lnr);
            if (abi.json_format != 0) {
                report.record("cwe_119_2", here, &first_e);
            } else {
                report.line("cwe_119_2: ", here);
            }
            last = bound.lnr;
            here.bound = null;
        }
        here.mark = 0;
    }
    if (abi.no_display != 0 and count > 0) {
        _ = abi.fprintf(abi.stderr(), "cwe_119_2: %d warnings: ", count);
        _ = abi.fprintf(abi.stderr(), "array-index variable has unchecked min/max value\n");
    }
    report.close_json(opened);
}

/// `report_119_3`: one line per untested parameter use and declared line.
fn report_119_3() void {
    assert(abi.json_msg.len == 1024);
    assert(first_e == 0 or first_e == 1);
    var at = abi.prim;
    const opened = report.open_json(&at, marked_3);
    var count: c_int = 0;
    while (at) |here| : (at = here.nxt) {
        if (here.mark != 1193) continue;
        count += 1;
        if (here.bound == null) {
            count += plain_parameter(here);
        } else {
            count += chained_parameter(here);
        }
        here.mark = 0;
        here.bound = null;
    }
    at = abi.prim;
    while (at) |here| : (at = here.nxt) {
        if (here.mark == 11930) here.mark = 0;
    }
    if (abi.no_display != 0 and count > 0) {
        _ = abi.fprintf(abi.stderr(), "cwe_119_3: %d warnings: ", count);
        _ = abi.fprintf(abi.stderr(), "unchecked parameter value used in array-index\n");
    }
    report.close_json(opened);
}

/// A parameter with no declaration line recorded: one warning, no `cf`.
fn plain_parameter(here: *abi.Prim) c_int {
    assert(@intFromPtr(here) != 0);
    assert(here.mark == 1193);
    if (abi.no_display != 0) return 0;
    _ = abi.sprintf(report.message(), //
        "min/max unchecked parameter value '%s' used in array index", //
        token.string(here.txt));
    if (abi.json_format != 0) {
        report.record("cwe_119_3", here, &first_e);
    } else {
        report.line("cwe_119_3: ", here);
    }
    return 0;
}

/// A parameter with recorded lines: one warning per declaration, and the
/// count drops by one for every further line of a declaration already warned.
fn chained_parameter(here: *abi.Prim) c_int {
    assert(@intFromPtr(here) != 0);
    assert(here.mark == 1193);
    var drop: c_int = 0;
    var link = here.bound;
    while (link) |entry| : (link = entry.nxt) {
        if (entry.jmp) |declaration| {
            if (declaration.mark == 11930) {
                drop += 1;
                continue;
            }
            declaration.mark = 11930;
        }
        if (abi.no_display != 0) continue;
        _ = abi.sprintf(report.message(), //
            "min/max unchecked parameter value '%s' used in array index (cf lnr %d)", //
            token.string(here.txt), entry.lnr);
        if (abi.json_format != 0) {
            report.record("cwe_119_3", here, &first_e);
        } else {
            report.line("cwe_119_3: ", here);
        }
    }
    return -drop;
}

/// `report_119_1`'s frame: a loop mark that carries both loop ends.
fn marked_1(at: *abi.Prim) bool {
    assert(abi.Ncore >= 1);
    assert(@intFromPtr(at) != 0);
    return at.mark == 1191 and at.bound != null and at.jmp != null;
}

/// `report_119_2`'s frame: any mark 1192.
fn marked_2(at: *abi.Prim) bool {
    assert(abi.Ncore >= 1);
    assert(@intFromPtr(at) != 0);
    return at.mark == 1192;
}

/// `report_119_3`'s frame: any mark 1193.
fn marked_3(at: *abi.Prim) bool {
    assert(abi.Ncore >= 1);
    assert(@intFromPtr(at) != 0);
    return at.mark == 1193;
}
