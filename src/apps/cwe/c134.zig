// SPDX-License-Identifier: Apache-2.0

//! `cwe_134.c`: use of an externally controlled format string.
//!
//! For every function definition (`mark_fcts` has put 1 on its name) the rule
//! collects the pointer parameters of the parameter list in a `TrackVar` list,
//! then scans the body: a `printf`-family call whose format argument is one of
//! those parameters is reported, and the second argument of `memcpy` is
//! reported when it is one of them (mark 1340 — the C's own "memcpy with 2nd
//! arg unchecked param" note).
//!
//! Three marks, and they differ in what the report clears:
//!
//!   134   untrusted format string; cleared and reported.
//!   1340  untrusted `memcpy` source; cleared, reported, `bound` cleared.
//!   1344  put on the *parameter declaration* of a format string that is
//!         reported once, so a parameter used as a format twice is reported
//!         once per use but a declaration is only "used as a format" once.
//!
//! The C skipped to the next `,` with an unbounded loop; a call that does not
//! have one walks off the token list and dies on SIGSEGV, which this file
//! reproduces through the cursor helpers.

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

/// The C's `ThreadLocal134`: one parameter list per core.
const ThreadLocal = struct {
    params: ?*abi.TrackVar,
};

var thr: [pool.cores_max]ThreadLocal = @splat(.{ .params = null });
/// `first_e`: whether the program has printed no JSON record yet.
var first_e: c_int = 1;

/// `cwe134_0`: mark functions, reset the per-core lists, scan, report.
pub fn cwe134_0() void {
    assert(abi.Ncore >= 1);
    assert(abi.Ncore <= pool.cores_max);
    marks.mark_fcts();
    pool.begin("cwe_134");
    @memset(thr[0..@intCast(abi.Ncore)], .{ .params = null });
    ranges.run_ranges(&cwe134_run);
    cwe134_report();
}

/// `cwe134_run`: one core's window.
fn cwe134_run(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    assert(arg != null);
    const index: *c_int = @ptrCast(@alignCast(arg.?));
    assert(index.* >= 0 and index.* < abi.Ncore);
    const window = ranges.window(index.*);
    cwe134_range(window.from, window.upto, index.*);
    return null;
}

/// `cwe134_range`: one function definition's parameter list and body.
fn cwe134_range(from: ?*abi.Prim, upto: ?*abi.Prim, cid: c_int) void {
    assert(from == null or @intFromPtr(from.?) != 0);
    assert(cid >= 0 and cid < abi.Ncore);
    const limit = ranges.limit_of(upto);
    var here = from;
    while (here != null and here.?.seq < limit.seq and cursor.step(&here)) {
        const name = here orelse return;
        if (name.mark == 0) continue;
        // The function's parameter list, from `(` to its jump.
        if (!cursor.step(&here)) continue;
        const open = here orelse continue;
        if (!cursor.matches(open, "(")) continue;
        const close = open.jmp orelse token.die_like_c();
        thr[@intCast(cid)].params = null;
        // `collect_pointers` leaves the cursor where the C's `mycur_nxt()`
        // after the parameter loop left it: on the token after `)`.
        collect_pointers(&here, close, cid);
        cursor.skip_to(&here, "{");
        const body = here orelse return;
        const end = body.jmp orelse continue;
        scan_body(&here, end, cid);
    }
}

/// The parameter list: remember every parameter declared as a pointer.
fn collect_pointers(here: *?*abi.Prim, close: *abi.Prim, cid: c_int) void {
    assert(here.* != null);
    assert(@intFromPtr(close) != 0);
    while (true) {
        const at = here.* orelse token.die_like_c();
        if (at.seq >= close.seq) break;
        if (cursor.of_type(at, "ident")) {
            const before = at.prv orelse token.die_like_c();
            if (cursor.matches(before, "*")) {
                _ = lists.store(&thr[@intCast(cid)].params, at, 0, cid);
            }
        }
        _ = cursor.step(here);
    }
    _ = cursor.step(here);
}

/// The body: every `printf`-family and `memcpy` call, up to the closing brace.
fn scan_body(here: *?*abi.Prim, end: *abi.Prim, cid: c_int) void {
    assert(here.* != null);
    assert(@intFromPtr(end) != 0);
    while (true) {
        const at = here.* orelse token.die_like_c();
        if (at.seq >= end.seq) return;
        if (is_format_call(at)) check_format(here, cid);
        if (cursor.matches(here.* orelse token.die_like_c(), "memcpy")) {
            _ = cursor.step(here);
            cursor.skip_to(here, ",");
            _ = cursor.step(here);
            check_memcpy(here, cid);
        }
        _ = cursor.step(here);
    }
}

/// `strstr(mycur->txt, "printf") && !mytype("cmnt")`: a format-string call.
fn is_format_call(at: *abi.Prim) bool {
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(@intFromPtr(at) != 0);
    if (cursor.of_type(at, "cmnt")) return false;
    return std.mem.indexOf(u8, token.text_of(at), "printf") != null;
}

/// The C's inner branch: step to the format argument, then test it.
fn check_format(here: *?*abi.Prim, cid: c_int) void {
    assert(here.* != null);
    assert(cid >= 0);
    const call = here.*.?;
    if (cursor.matches(call, "fprintf") or cursor.matches(call, "sprintf")) {
        cursor.skip_to(here, ",");
        _ = cursor.step(here); // second argument
    } else if (cursor.matches(call, "snprintf")) {
        cursor.skip_to(here, ",");
        _ = cursor.step(here); // second argument
        cursor.skip_to(here, ",");
        _ = cursor.step(here); // third argument
    } else {
        _ = cursor.step(here); // "("
        _ = cursor.step(here); // first argument
    }
    const argument = here.* orelse token.die_like_c();
    if (!cursor.of_type(argument, "ident")) return;
    const uses = lists.lookup(thr[@intCast(cid)].params, argument, 0) orelse return;
    if (uses.nv) |declaration| {
        if (declaration.mark != 1344) declaration.mark = 1344;
    }
    argument.mark = 134;
}

/// `memcpy`'s second argument, if it is one of the pointer parameters.
fn check_memcpy(here: *?*abi.Prim, cid: c_int) void {
    assert(here.* != null);
    assert(cid >= 0);
    const argument = here.* orelse token.die_like_c();
    if (!cursor.of_type(argument, "ident")) return;
    if (lists.lookup(thr[@intCast(cid)].params, argument, 0) == null) return;
    argument.mark = 1340;
    argument.bound = argument;
}

/// `cwe134_report`: one line (or one record) per mark 134 and 1340.
fn cwe134_report() void {
    assert(abi.json_msg.len == 1024);
    assert(first_e == 0 or first_e == 1);
    var at = abi.prim;
    const opened = report.open_json(&at, marked);
    var count: c_int = 0;
    while (at) |here| : (at = here.nxt) {
        _ = abi.strcpy(report.message(), "");
        switch (here.mark) {
            134 => {
                if (abi.no_display != 0) {
                    count += 1;
                } else {
                    _ = abi.sprintf(report.message(), "untrusted format string '%s'", //
                        token.string(here.txt));
                }
                here.mark = 0;
            },
            1340 => {
                if (abi.no_display != 0) {
                    count += 1;
                } else {
                    // `mycur->bound?mycur->bound->txt:""`: a missing bound is
                    // an empty name, not a crash.
                    const shown: [*c]const u8 = if (here.bound) |source| //
                        @ptrCast(source.txt)
                    else
                        @ptrCast("");
                    _ = abi.sprintf(report.message(), //
                        "source of memcpy is untrusted parameter %s", shown);
                }
                here.mark = 0;
                here.bound = null;
            },
            1344 => here.mark = 0,
            else => {},
        }
        if (abi.strlen(report.message_const()) == 0) continue;
        if (abi.json_format != 0) {
            report.record("cwe_134", here, &first_e);
        } else {
            report.line("cwe_134: ", here);
        }
    }
    if (abi.no_display != 0 and count > 0) {
        _ = abi.fprintf(abi.stderr(), "cwe_134: %d warnings: ", count);
        _ = abi.fprintf(abi.stderr(), "untrusted pointer argument\n");
    }
    report.close_json(opened);
}

/// The JSON frame's predicate: the three marks the report clears.
fn marked(at: *abi.Prim) bool {
    assert(abi.Ncore >= 1);
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(@intFromPtr(at) != 0);
    return at.mark == 134 or at.mark == 1340 or at.mark == 1344;
}
