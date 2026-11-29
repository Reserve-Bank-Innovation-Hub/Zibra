// SPDX-License-Identifier: Apache-2.0

//! `cwe_131.c`: incorrect calculation of buffer size, two common cases.
//!
//! Inside a function body (`mark_fcts` puts 1 on its name; the rule skips to
//! the `{` and remembers the end of the body as `limit`), every `malloc` call
//! at the outer block is checked:
//!
//!   * the argument list mentions neither `sizeof` nor `strlen`: mark 131
//!     ("missing sizeof in memory allocation");
//!   * it mentions `sizeof` and multiplies nothing (no operator other than
//!     `*`): the last identifier seen becomes `nmm`, and every later
//!     `name[index]` in the same function whose base name is the variable the
//!     allocation was assigned to is mark 1310 ("potential out of bound array
//!     indexing").
//!
//! `limit` is a loop variable in the C, not a per-function one: it keeps the
//! previous function's end until the next function name is met, which is the
//! only reason the C's scan of `q` can start inside one function and end in
//! another. The port keeps it across iterations for the same reason.
//!
//! Mark 1310 abuses two token fields: `bound` holds the allocated variable and
//! `jmp` the indexed name. Both are cleared by the report, and no rule that
//! runs later reads them.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const cursor = @import("cursor.zig");
const marks = @import("marks.zig");
const pool = @import("pool.zig");
const ranges = @import("ranges.zig");
const report = @import("report.zig");
const token = @import("zibra_checkers").token;

/// The C's `ThreadLocal131`; its `cacher` padding is not read by the rule.
const ThreadLocal = struct {
    w_cnt: c_int,
    b_cnt: c_int,
};

var thr: [pool.cores_max]ThreadLocal = @splat(.{ .w_cnt = 0, .b_cnt = 0 });
/// `first_e`: whether the program has printed no JSON record yet.
var first_e: c_int = 1;

/// `cwe131_0`: mark functions, scan every window, report.
pub fn cwe131_0() void {
    assert(abi.Ncore >= 1);
    assert(abi.Ncore <= pool.cores_max);
    marks.mark_fcts();
    pool.begin("cwe_131");
    @memset(thr[0..@intCast(abi.Ncore)], .{ .w_cnt = 0, .b_cnt = 0 });
    ranges.run_ranges(&cwe131_run);
    cwe131_report();
}

/// `cwe131_run`: one core's window.
fn cwe131_run(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    assert(arg != null);
    const index: *c_int = @ptrCast(@alignCast(arg.?));
    assert(index.* >= 0 and index.* < abi.Ncore);
    const window = ranges.window(index.*);
    cwe131_range(window.from, window.upto, index.*);
    return null;
}

/// The state one window's walk carries: the C's locals, minus the cursor.
const Scan = struct {
    /// The end of the function body last entered; the C never reset it.
    limit: ?*abi.Prim = null,
    /// The variable the allocation is assigned to, or the `malloc` token.
    bname: ?*abi.Prim = null,
    /// The last identifier inside the `malloc` argument list.
    nmm: ?*abi.Prim = null,
};

/// `cwe131_range`: every `malloc` at the outer block of every function.
fn cwe131_range(from: ?*abi.Prim, upto: ?*abi.Prim, cid: c_int) void {
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(cid >= 0 and cid < abi.Ncore);
    const end = ranges.limit_of(upto);
    thr[@intCast(cid)].w_cnt = 0;
    thr[@intCast(cid)].b_cnt = 0;
    var scan = Scan{};
    var here = from;
    while (here != null and here.?.seq < end.seq and cursor.step(&here)) {
        const at = here orelse return;
        if (at.mark == 1) enter_function(&here, &scan);
        if (at.curly == 0) continue;
        if (!cursor.matches(at, "malloc")) continue;
        check_malloc(&here, &scan, cid);
    }
}

/// `if (mycur->mark == 1) { skipto("{"); limit = mycur->jmp; }`.
fn enter_function(here: *?*abi.Prim, scan: *Scan) void {
    assert(here.* == null or @intFromPtr(here.*.?) != 0);
    assert(here.* != null);
    cursor.skip_to(here, "{");
    const body = here.* orelse token.die_like_c();
    scan.limit = body.jmp;
}

/// One `malloc`: the assigned name, the argument list, then the index scan.
fn check_malloc(here: *?*abi.Prim, scan: *Scan, cid: c_int) void {
    assert(here.* != null);
    assert(cid >= 0);
    const call = here.* orelse token.die_like_c();
    scan.bname = call;
    here.* = call.prv orelse token.die_like_c();
    if (cursor.matches(here.*.?, "*")) {
        _ = cursor.step(here);
        return;
    }
    assigned_name(here, scan);
    _ = cursor.step(here); // undo the `.prv`
    _ = cursor.step(here); // "("
    const open = here.* orelse token.die_like_c();
    if (!cursor.matches(open, "(")) return;
    const close = open.jmp orelse return;
    const shape = inspect_arguments(here, close, scan);
    if (shape.two_args) return;
    if (!shape.sized) {
        if (abi.no_display != 0) {
            thr[@intCast(cid)].w_cnt += 1;
        } else {
            (here.* orelse token.die_like_c()).mark = 131;
        }
        return;
    }
    if (shape.not_simple) return;
    scan_indexes(here, scan, cid);
}

/// `x = (…) malloc`: `bname` is the identifier left of `=`.
fn assigned_name(here: *?*abi.Prim, scan: *Scan) void {
    assert(here.* == null or @intFromPtr(here.*.?) != 0);
    assert(here.* != null);
    var before = here.* orelse token.die_like_c();
    if (cursor.matches(before, ")")) {
        const open = before.jmp orelse token.die_like_c();
        before = open.prv orelse token.die_like_c();
    }
    if (!cursor.matches(before, "=")) return;
    const left = before.prv orelse token.die_like_c();
    if (cursor.of_type(left, "ident")) scan.bname = left;
}

/// What the `malloc` argument list contains.
const Shape = struct {
    sized: bool = false,
    not_simple: bool = false,
    two_args: bool = false,
};

/// Walk the argument list: `sizeof`/`strlen`, a second argument, an operator.
fn inspect_arguments(here: *?*abi.Prim, close: *abi.Prim, scan: *Scan) Shape {
    assert(here.* != null);
    assert(@intFromPtr(close) != 0);
    var shape = Shape{};
    while (true) {
        const at = here.* orelse token.die_like_c();
        if (at.seq >= close.seq) return shape;
        if (cursor.matches(at, "sizeof") or cursor.matches(at, "strlen")) {
            shape.sized = true;
            _ = cursor.step(here);
            const next = here.* orelse token.die_like_c();
            if (cursor.matches(next, "(")) here.* = next.jmp orelse token.die_like_c();
        }
        if (cursor.matches(here.* orelse token.die_like_c(), ",")) {
            shape.two_args = true;
            return shape;
        }
        const now = here.* orelse token.die_like_c();
        if (cursor.of_type(now, "ident")) scan.nmm = now;
        if (cursor.of_type(now, "oper") and !cursor.matches(now, "*")) shape.not_simple = true;
        _ = cursor.step(here);
    }
}

/// The index scan: every `base[name]` in the rest of the function body.
fn scan_indexes(here: *?*abi.Prim, scan: *Scan, cid: c_int) void {
    assert(here.* != null);
    assert(cid >= 0);
    var at = here.*.?.nxt;
    const limit = scan.limit orelse return;
    while (true) {
        const index = at orelse token.die_like_c();
        if (index.seq >= limit.seq) return;
        if (matches_name(index, scan.nmm)) consider_index(index, scan, cid);
        at = index.nxt;
    }
}

/// The C's four look-around tests on `name` in `base[name]`.
fn consider_index(index: *abi.Prim, scan: *Scan, cid: c_int) void {
    assert(@intFromPtr(index) != 0);
    assert(cid >= 0);
    const after = index.nxt orelse token.die_like_c();
    if (!cursor.matches(after, "]")) return;
    const open = index.prv orelse token.die_like_c();
    if (!cursor.matches(open, "[")) return;
    const base = scan.bname orelse token.die_like_c();
    if (!cursor.matches(base, "malloc")) {
        const left = open.prv orelse token.die_like_c();
        if (!cursor.same_text(left, base)) return;
    }
    if (abi.no_display != 0) {
        thr[@intCast(cid)].b_cnt += 1;
        return;
    }
    index.mark = 1310;
    index.bound = base;
    index.jmp = scan.nmm;
}

/// `nmm && strcmp(q->txt, nmm->txt) == 0`.
fn matches_name(at: *abi.Prim, nmm: ?*abi.Prim) bool {
    assert(nmm == null or @intFromPtr(nmm.?) != 0);
    assert(@intFromPtr(at) != 0);
    const name = nmm orelse return false;
    return cursor.same_text(at, name);
}

/// `cwe131_report`: the `-terse` counters, or one line per mark.
fn cwe131_report() void {
    assert(abi.json_msg.len == 1024);
    assert(first_e == 0 or first_e == 1);
    if (abi.no_display != 0) return cwe131_count();
    var at = abi.prim;
    const opened = report.open_json(&at, marked);
    while (at) |here| : (at = here.nxt) {
        if (here.mark == 131) {
            _ = abi.sprintf(report.message(), "missing sizeof() in memory allocation?");
            emit(here, "cwe_131: ");
            continue;
        }
        if (here.mark != 1310) continue;
        report_index(here);
        here.mark = 0;
        here.bound = null;
        here.jmp = null;
    }
    report.close_json(opened);
}

/// The `-terse` summary: both counters, summed over the cores.
fn cwe131_count() void {
    assert(abi.no_display != 0);
    var first: c_int = 0;
    var second: c_int = 0;
    var index: usize = 0;
    while (index < @as(usize, @intCast(abi.Ncore))) : (index += 1) {
        first += thr[index].w_cnt;
        second += thr[index].b_cnt;
    }
    if (first > 0) {
        _ = abi.fprintf(abi.stderr(), "cwe_131: %d warnings: ", first);
        _ = abi.fprintf(abi.stderr(), "missing sizeof() in memory allocation?\n");
    }
    if (second > 0) {
        _ = abi.fprintf(abi.stderr(), "cwe_131: %d warnings: ", second);
        _ = abi.fprintf(abi.stderr(), "potential out of bound array indexing\n");
    }
}

/// Mark 1310: the index line, and the allocation's line when it is known.
fn report_index(here: *abi.Prim) void {
    assert(@intFromPtr(here) != 0);
    assert(here.mark == 1310);
    var ample: [512]u8 = undefined;
    var more: [2048]u8 = undefined;
    const nmm = here.jmp orelse token.die_like_c();
    _ = abi.sprintf(@ptrCast(&ample), "out of bound array indexing error on %s?", //
        token.string(nmm.txt));
    const base = here.bound;
    if (abi.json_format != 0) {
        const known = base != null and !cursor.matches(base.?, "malloc");
        if (abi.json_plus != 0 and known) {
            _ = abi.strncpy(report.message(), @ptrCast(&ample), abi.json_msg.len);
            abi.json_msg[abi.json_msg.len - 1] = 0;
            const origin = base orelse token.die_like_c();
            _ = abi.sprintf(@ptrCast(&more), "%s<nl>array %s was allocated at %s:%d", //
                report.message_const(), token.string(origin.txt), origin.fnm, origin.lnr);
        } else {
            _ = abi.strcpy(@ptrCast(&more), @ptrCast(&ample));
        }
        abi.json_match("", "cwe_131", @ptrCast(&more), here, null, first_e);
        first_e = 0;
        return;
    }
    _ = abi.printf("%s:%d:  cwe_131: %s\n", here.fnm, here.lnr, @as([*c]const u8, &ample));
    const origin = base orelse return;
    if (cursor.matches(origin, "malloc")) return;
    _ = abi.printf("%s:%d:  cwe_131: array %s was allocated at %s:%d\n", //
        here.fnm, here.lnr, token.string(origin.txt), origin.fnm, origin.lnr);
}

/// One record or one text line for a mark this rule clears.
fn emit(at: *abi.Prim, prefix: []const u8) void {
    assert(@intFromPtr(at) != 0);
    assert(prefix.len > 0);
    at.mark = 0;
    if (abi.json_format != 0) {
        report.record("cwe_131", at, &first_e);
    } else {
        report.line(prefix, at);
    }
}

/// The JSON frame's predicate: either mark this rule writes.
fn marked(at: *abi.Prim) bool {
    assert(abi.Ncore >= 1);
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(@intFromPtr(at) != 0);
    return at.mark == 131 or at.mark == 1310;
}
