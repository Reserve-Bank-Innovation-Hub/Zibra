// SPDX-License-Identifier: Apache-2.0

//! `cwe_120.c`: buffer overrun through unchecked string calls (three checks).
//!
//! `120_1` counts `gets`, `strcpy`, `strcat` and `sprintf` calls: a `strcpy` or
//! `strcat` whose source is neither a string literal nor a variable already
//! tested in a condition (a `strlen`/`sizeof` guard above it counts as tested),
//! a `gets`, or any `sprintf`, is remembered per core as one `store_simple`
//! entry whose line chain is the report.
//!
//! `120_2` looks for `snprintf`/`scanf` format strings that contain `%s`
//! without a width limit.
//!
//! `120_3` remembers `char name[constant]` declarations, then reports every
//! `strcpy(dst, src)` whose destination buffer is smaller than the source
//! buffer, both sizes being the declared constants.
//!
//! The JSON frame is the C's: `cwe120_start` prints `[` whenever the format is
//! JSON, before anything is known about the records, and `cwe120_stop` closes
//! it. A sub-check with no findings therefore prints an empty array and a blank
//! line, which the port reproduces: the frame is not a per-record decision.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const cursor = @import("cursor.zig");
const lists = @import("lists.zig");
const pool = @import("pool.zig");
const ranges = @import("ranges.zig");
const report = @import("report.zig");
const token = @import("zibra_checkers").token;

/// The C's `Results120`: one `strcpy` whose buffers have known sizes.
pub const Results120 = struct {
    mycur: ?*abi.Prim,
    fc: ?*abi.Prim,
    src: ?*abi.Prim,
    dst: ?*abi.Prim,
    ssc: c_int,
    dsc: c_int,
    nxt: ?*Results120,
};

/// The C's `ThreadLocal120`: seven lists per core.
const ThreadLocal = struct {
    strcpy: ?*abi.TrackVar = null,
    strcat: ?*abi.TrackVar = null,
    gets: ?*abi.TrackVar = null,
    sprintf: ?*abi.TrackVar = null,
    snprintf: ?*abi.TrackVar = null,
    scanf: ?*abi.TrackVar = null,
    var_scope: ?*abi.TrackVar = null,
    results: ?*Results120 = null,
};

var thr: [pool.cores_max]ThreadLocal = @splat(.{});
/// `at_least_one`: the C's file-static JSON frame flag.
var at_least_one: c_int = 0;
/// `first_e`: whether the program has printed no JSON record yet.
var first_e: c_int = 1;

/// `cwe120_1`: `gets`/`strcpy`/`strcat`/`sprintf`.
pub fn cwe120_1() void {
    assert(abi.Ncore >= 1);
    cwe120_start();
    begin("cwe_120_1");
    ranges.run_ranges(&cwe120_1_run);
    cwe120_check_gen(.gets, "gets", "fgets");
    cwe120_check_gen(.strcpy, "strcpy", "strncpy");
    cwe120_check_gen(.strcat, "strcat", "strncat");
    cwe120_check_gen(.sprintf, "sprintf", "snprintf");
    cwe120_stop();
}

/// `cwe120_2`: `snprintf`/`scanf` format strings without a width.
pub fn cwe120_2() void {
    assert(abi.Ncore >= 1);
    cwe120_start();
    begin("cwe_120_2");
    ranges.run_ranges(&cwe120_2_run);
    check_formats(.snprintf, "cwe_120_2: snprintf  :: missing width limit on %%s");
    check_formats(.scanf, "cwe_120_2: scanf  :: missing width limit on %%s");
    cwe120_stop();
}

/// `cwe120_3`: `strcpy` between buffers of known size.
pub fn cwe120_3() void {
    assert(abi.Ncore >= 1);
    cwe120_start();
    begin("cwe_120_3");
    ranges.run_ranges(&cwe120_3_run);
    report_120_3();
    cwe120_stop();
}

/// The C's `cwe120_init` plus the rule's arena epoch.
fn begin(rule: []const u8) void {
    assert(rule.len > 0);
    assert(abi.Ncore <= pool.cores_max);
    pool.begin(rule);
    @memset(thr[0..@intCast(abi.Ncore)], .{});
}

/// `cwe120_start`: open the record list before anything is found.
fn cwe120_start() void {
    assert(abi.Ncore >= 1);
    if (abi.json_format == 0 or abi.no_display != 0 or at_least_one != 0) return;
    at_least_one = 1;
    _ = abi.printf("[\n");
}

/// `cwe120_stop`: close the record list this sub-check opened.
fn cwe120_stop() void {
    assert(abi.Ncore >= 1);
    if (at_least_one == 0) return;
    _ = abi.printf("\n]\n");
    at_least_one = 0;
}

/// The four lists `cwe120_check_gen` walks, by name.
const Which = enum { gets, strcpy, strcat, sprintf, snprintf, scanf };

/// The list this rule keeps for `which` in one core's state.
fn list_of(state: *ThreadLocal, which: Which) *?*abi.TrackVar {
    assert(@backingInt(which) <= @backingInt(Which.scanf));
    assert(@intFromPtr(state) != 0);
    return switch (which) {
        .gets => &state.gets,
        .strcpy => &state.strcpy,
        .strcat => &state.strcat,
        .sprintf => &state.sprintf,
        .snprintf => &state.snprintf,
        .scanf => &state.scanf,
    };
}

/// `size_fct`: the entries' counts, summed.
fn size_fct(list: ?*abi.TrackVar) c_int {
    assert(@sizeOf(abi.TrackVar) == 32);
    assert(list == null or @intFromPtr(list.?) != 0);
    var total: c_int = 0;
    var here = list;
    while (here) |entry| : (here = entry.nxt) total += entry.cnt;
    return total;
}

/// `cwe120_1_run`: one core's window.
fn cwe120_1_run(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    assert(@sizeOf(c_int) == 4);
    assert(arg != null);
    const cid = index_of(arg);
    const window = ranges.window(cid);
    cwe120_1_range(window.from, window.upto, cid);
    return null;
}

/// `cwe120_2_run`: one core's window.
fn cwe120_2_run(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    assert(@sizeOf(c_int) == 4);
    assert(arg != null);
    const cid = index_of(arg);
    const window = ranges.window(cid);
    cwe120_2_range(window.from, window.upto, cid);
    return null;
}

/// `cwe120_3_run`: one core's window.
fn cwe120_3_run(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    assert(@sizeOf(c_int) == 4);
    assert(arg != null);
    const cid = index_of(arg);
    const window = ranges.window(cid);
    cwe120_3_range(window.from, window.upto, cid);
    return null;
}

/// The core index the pool passed as `&tokrange[i]->seq`.
fn index_of(arg: ?*anyopaque) c_int {
    assert(abi.Ncore >= 1);
    const index: *c_int = @ptrCast(@alignCast(arg.?));
    assert(index.* >= 0 and index.* < abi.Ncore);
    return index.*;
}

/// `cwe120_1_range`: every unchecked call in the window.
fn cwe120_1_range(from: ?*abi.Prim, upto: ?*abi.Prim, cid: c_int) void {
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(cid >= 0 and cid < abi.Ncore);
    const end = ranges.limit_of(upto);
    var here = from;
    while (cursor.step(&here)) {
        const at = here orelse return;
        if (at.seq > end.seq) return;
        if (cursor.matches(at, "strcpy") or cursor.matches(at, "strcat")) {
            store_if_not_checked(at, cid);
            continue;
        }
        if (cursor.matches(at, "gets")) {
            const after = at.nxt orelse token.die_like_c();
            if (!cursor.matches(after, "(")) continue;
            lists.simple(list_of(&thr[@intCast(cid)], .gets), at, 0);
            continue;
        }
        if (!cursor.matches(at, "sprintf")) continue;
        lists.simple(list_of(&thr[@intCast(cid)], .sprintf), at, 0);
    }
}

/// `store_ifnot_checked`: remember the call unless its source was guarded.
///
/// The C moved a *local* cursor here and left the caller's on the call token;
/// the port takes a copy for the same reason.
fn store_if_not_checked(call: *abi.Prim, cid: c_int) void {
    assert(@intFromPtr(call) != 0);
    assert(cid >= 0);
    var here: ?*abi.Prim = call;
    while (true) {
        const at = here orelse return;
        if (cursor.matches(at, ",")) break;
        _ = cursor.step(&here);
    }
    if (!cursor.step(&here)) return;
    var source = here orelse return;
    if (cursor.matches(source, "&") or cursor.matches(source, "*")) {
        if (!cursor.step(&here)) return;
        source = here orelse return;
    }
    if (cursor.of_type(source, "str")) return;
    if (guarded(call, source)) return;
    const which: Which = if (cursor.matches(call, "strcpy")) .strcpy else .strcat;
    lists.simple(list_of(&thr[@intCast(cid)], which), call, 0);
}

/// The C's backward scan: is `source` mentioned in a `strlen`/`sizeof` test?
fn guarded(from: ?*abi.Prim, source: *abi.Prim) bool {
    assert(from != null);
    assert(@intFromPtr(source) != 0);
    var at = from;
    while (true) {
        const here = at orelse token.die_like_c();
        if (here.curly <= 0) return false;
        at = here.prv;
        const before = at orelse token.die_like_c();
        if (before.round <= 0) continue;
        if (!cursor.same_text(before, source)) continue;
        var open = before;
        while (!cursor.matches(open, "(")) open = open.prv orelse token.die_like_c();
        const name = open.prv orelse token.die_like_c();
        if (cursor.matches(name, "strlen") or cursor.matches(name, "sizeof")) return true;
    }
}

/// `cwe120_check_gen`: one row of the `-terse` summary or the record list.
fn cwe120_check_gen(which: Which, verb: []const u8, better: []const u8) void {
    assert(verb.len > 0);
    assert(better.len > 0);
    var count: c_int = 0;
    var index: usize = 0;
    while (index < @as(usize, @intCast(abi.Ncore))) : (index += 1) {
        count += size_fct(list_of(&thr[index], which).*);
    }
    if (count == 0) return;
    if (abi.no_display != 0) {
        _ = abi.fprintf(abi.stderr(), "cwe_120_1: %d warnings: ", count);
        _ = abi.fprintf(abi.stderr(), "%s performs no bounds checking, (use %s)\n", //
            verb.ptr, better.ptr);
        return;
    }
    var message: [256]u8 = undefined;
    _ = abi.sprintf(@ptrCast(&message), "cwe_120_1: %s performs no bounds checking, (use %s)", //
        verb.ptr, better.ptr);
    index = 0;
    while (index < @as(usize, @intCast(abi.Ncore))) : (index += 1) {
        check_list(list_of(&thr[index], which).*, @ptrCast(&message));
    }
}

/// `cwe120_check_list`: every remembered line, newest first.
fn check_list(list: ?*abi.TrackVar, message: [*c]const u8) void {
    assert(list == null or @intFromPtr(list.?) != 0);
    assert(message != null);
    var here = list;
    while (here) |entry| : (here = entry.nxt) {
        var uses = entry.lst;
        while (uses) |use| : (uses = use.nxt) {
            const at = use.nv orelse continue;
            emit(at, message);
        }
    }
}

/// One record or one text line for a remembered call.
fn emit(at: *abi.Prim, message: [*c]const u8) void {
    assert(@intFromPtr(at) != 0);
    assert(message != null);
    if (abi.json_format != 0) {
        abi.json_match("", "cwe_120", message, at, null, first_e);
        first_e = 0;
        return;
    }
    _ = abi.printf("%s:%d: %s\n", at.fnm, at.lnr, message);
}

/// `cwe120_2_range`: `snprintf`/`scanf` format strings with `%s`.
fn cwe120_2_range(from: ?*abi.Prim, upto: ?*abi.Prim, cid: c_int) void {
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(cid >= 0 and cid < abi.Ncore);
    const end = ranges.limit_of(upto);
    var here = from;
    while (cursor.step(&here)) {
        const at = here orelse return;
        if (at.seq > end.seq) return;
        if (cursor.matches(at, "snprintf")) {
            format_of(&here, cid, .snprintf);
            continue;
        }
        if (!contains(token.text_of(at), "scanf")) continue;
        format_of(&here, cid, .scanf);
    }
}

/// The call's format argument, remembered when it contains `%s`.
fn format_of(here: *?*abi.Prim, cid: c_int, which: Which) void {
    assert(here.* != null);
    assert(cid >= 0);
    _ = cursor.step(here);
    const open = here.* orelse token.die_like_c();
    if (!cursor.matches(open, "(")) return;
    _ = cursor.step(here);
    const format = here.* orelse token.die_like_c();
    if (!contains(token.text_of(format), "%s")) return;
    lists.simple(list_of(&thr[@intCast(cid)], which), format, 0);
}

/// `strstr(text, needle) != NULL`.
fn contains(text: []const u8, needle: []const u8) bool {
    assert(needle.len > 0);
    assert(needle.len < 64);
    return std.mem.indexOf(u8, text, needle) != null;
}

/// `report_120_2`: the two format-string summaries.
fn check_formats(which: Which, message: []const u8) void {
    assert(message.len > 0);
    assert(@backingInt(which) <= @backingInt(Which.scanf));
    var count: c_int = 0;
    var index: usize = 0;
    while (index < @as(usize, @intCast(abi.Ncore))) : (index += 1) {
        count += size_fct(list_of(&thr[index], which).*);
    }
    if (count == 0) return;
    if (abi.no_display != 0) {
        _ = abi.fprintf(abi.stderr(), "cwe_120_2: %d warnings: %s\n", count, message.ptr);
        return;
    }
    index = 0;
    while (index < @as(usize, @intCast(abi.Ncore))) : (index += 1) {
        check_list(list_of(&thr[index], which).*, message.ptr);
    }
}

/// `cwe120_3_range`: declarations first, then the `strcpy` calls.
fn cwe120_3_range(from: ?*abi.Prim, upto: ?*abi.Prim, cid: c_int) void {
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(cid >= 0 and cid < abi.Ncore);
    const end = ranges.limit_of(upto);
    declare_buffers(from, end, cid);
    var here = from;
    while (cursor.step(&here)) {
        const at = here orelse return;
        if (at.seq > end.seq) return;
        if (!cursor.matches(at, "strcpy")) continue;
        compare_buffers(&here, cid);
    }
}

/// Pass 1: every `char name[constant]` of the window.
fn declare_buffers(from: ?*abi.Prim, end: *abi.Prim, cid: c_int) void {
    assert(@intFromPtr(end) != 0);
    assert(cid >= 0);
    var here = from;
    while (cursor.step(&here)) {
        const at = here orelse return;
        if (at.seq > end.seq) return;
        if (!cursor.matches(at, "char")) continue;
        _ = cursor.step(&here);
        const name = here orelse token.die_like_c();
        if (!cursor.of_type(name, "ident")) continue;
        _ = cursor.step(&here);
        const open = here orelse token.die_like_c();
        if (!cursor.matches(open, "[")) continue;
        _ = cursor.step(&here);
        const size = here orelse token.die_like_c();
        if (!cursor.of_type(size, "const_int")) continue;
        _ = lists.store(&thr[@intCast(cid)].var_scope, name, 0, cid);
    }
}

/// One `strcpy(dst, src)` with both sizes known.
fn compare_buffers(here: *?*abi.Prim, cid: c_int) void {
    assert(here.* != null);
    assert(cid >= 0);
    const call = here.*;
    _ = cursor.step(here); // "("
    _ = cursor.step(here); // dst
    const dst = here.* orelse token.die_like_c();
    if (!cursor.of_type(dst, "ident")) return;
    _ = cursor.step(here); // ","
    const comma = here.* orelse token.die_like_c();
    if (!cursor.matches(comma, ",")) return;
    _ = cursor.step(here);
    const src = here.* orelse token.die_like_c();
    if (!cursor.of_type(src, "ident")) return;
    const scope = thr[@intCast(cid)].var_scope;
    var found = false;
    var uses = lists.lookup(scope, dst, 0);
    while (uses) |use| : (uses = use.nxt) {
        if (found) break;
        const size = declared_size(use) orelse continue;
        var others = lists.lookup(scope, src, 0);
        while (others) |other| : (others = other.nxt) {
            const source_size = declared_size(other) orelse continue;
            if (size <= 0 or size >= source_size) continue;
            const name = call orelse token.die_like_c();
            add_result(name, src, dst, source_size, size, cid);
            found = true;
            break;
        }
    }
}

/// `x->nv->nxt->nxt` as a number, when its first byte is a digit.
fn declared_size(use: *abi.Lnrs) ?c_int {
    assert(@intFromPtr(use) != 0);
    assert(abi.Ncore >= 1);
    const name = use.nv orelse return null;
    const open = name.nxt orelse token.die_like_c();
    const value = open.nxt orelse token.die_like_c();
    const text = token.text_of(value);
    if (text.len == 0) return null;
    if (!std.ascii.isDigit(text[0])) return null;
    return abi.atoi(token.string(value.txt) orelse token.die_like_c());
}

/// `cwe120_3_add`: one result on the core's list.
fn add_result(
    call: *abi.Prim,
    src: *abi.Prim,
    dst: *abi.Prim,
    ssc: c_int,
    dsc: c_int,
    cid: c_int,
) void {
    assert(@intFromPtr(call) != 0);
    assert(cid >= 0);
    const state = &thr[@intCast(cid)];
    const node = pool.new(Results120);
    node.* = .{
        .mycur = call,
        .fc = call,
        .src = src,
        .dst = dst,
        .ssc = ssc,
        .dsc = dsc,
        .nxt = state.results,
    };
    state.results = node;
}

/// `report_120_3`: one line per result, cores in order.
fn report_120_3() void {
    assert(first_e == 0 or first_e == 1);
    assert(abi.Ncore >= 1 and abi.Ncore <= pool.cores_max);
    var count: c_int = 0;
    var index: usize = 0;
    while (index < @as(usize, @intCast(abi.Ncore))) : (index += 1) {
        var result = thr[index].results;
        while (result) |node| : (result = node.nxt) {
            if (abi.no_display != 0) {
                count += 1;
                continue;
            }
            print_result(node);
        }
        thr[index].results = null;
    }
    if (abi.no_display != 0 and count > 0) {
        _ = abi.fprintf(abi.stderr(), "cwe_120_3: %d warnings: ", count);
        _ = abi.fprintf(abi.stderr(), "potential buffer overrun\n");
    }
}

/// One `strcpy` result, as a record or a line.
fn print_result(node: *Results120) void {
    assert(@intFromPtr(node) != 0);
    assert(node.mycur != null and node.src != null and node.dst != null);
    const call = node.mycur orelse token.die_like_c();
    const src = node.src orelse token.die_like_c();
    const dst = node.dst orelse token.die_like_c();
    const call_name = node.fc orelse token.die_like_c();
    _ = abi.sprintf(report.message(), //
        "%s :: buffer overrun, %s is size %d but %s is size %d", //
        token.string(call_name.txt), token.string(dst.txt), node.dsc, //
        token.string(src.txt), node.ssc);
    if (abi.json_format != 0) {
        report.record("cwe_120_3", call, &first_e);
        return;
    }
    _ = abi.printf("%s:%d: cwe_120_3 %s\n", call.fnm, call.lnr, report.message_const());
}
