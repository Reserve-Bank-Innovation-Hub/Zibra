// SPDX-License-Identifier: Apache-2.0

//! `cwe_468.c`: incorrect pointer scaling (`zibra-cwe --cwe468`).
//!
//! The rule looks for a constant added to a pointer inside a cast that is
//! itself multiplied: `(int *)(base + 4)`. The C recognises it backwards from
//! the constant, which is why the walk starts at a `const_int` inside
//! parentheses and steps `+`, `(`, `)`, `*` to the left. There is no attempt to
//! tell a correct scale from a wrong one — every such cast is reported, and the
//! message says "risky".
//!
//! The worker walks one core's window and stops *before* the window's last
//! token (`mycur->seq < upto->seq`), the C's own boundary; neighbouring windows
//! overlap by one token in several rules because of it, and this file keeps the
//! comparison the C used rather than a tidier one.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const cursor = @import("cursor.zig");
const pool = @import("pool.zig");
const ranges = @import("ranges.zig");
const report = @import("report.zig");
const token = @import("zibra_checkers").token;

/// `first_e`: whether the program has printed no JSON record yet.
var first_e: c_int = 1;

/// `cwe468_0`: one pooled scan of every window, then the report.
pub fn cwe468_0() void {
    assert(abi.Ncore >= 1);
    assert(abi.count >= 0);
    pool.begin("cwe_468");
    ranges.run_ranges(&cwe468_run);
    cwe468_report();
}

/// `cwe468_run`: the worker's window, as the C read it from `tokrange`.
fn cwe468_run(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    assert(arg != null);
    const index: *c_int = @ptrCast(@alignCast(arg.?));
    assert(index.* >= 0 and index.* < abi.Ncore);
    const window = ranges.window(index.*);
    cwe468_range(window.from, window.upto, index.*);
    return null;
}

/// `cwe468_range`: mark every `( … * ) ( … + const_int … )` cast.
fn cwe468_range(from: ?*abi.Prim, upto: ?*abi.Prim, cid: c_int) void {
    assert(cid >= 0);
    assert(from == null or @intFromPtr(from.?) != 0);
    const limit = ranges.limit_of(upto);
    var here = from;
    while (here != null and here.?.seq < limit.seq and cursor.step(&here)) {
        const at = here orelse return;
        if (at.round == 0 or !cursor.of_type(at, "const_int")) continue;
        if (!cast_scale(at)) continue;
        at.mark = 468;
    }
}

/// The C's four look-back steps: `+`, `(`, `)`, `*` before the constant.
fn cast_scale(constant: *abi.Prim) bool {
    assert(@intFromPtr(constant) != 0);
    assert(constant.round > 0);
    var at = constant.prv orelse token.die_like_c();
    if (!cursor.matches(at, "+")) return false;
    // The C walked to the nearest `(` without a bound and died on a null
    // `prv`; here that is the explicit SIGSEGV.
    while (!cursor.matches(at, "(")) at = at.prv orelse token.die_like_c();
    at = at.prv orelse token.die_like_c();
    if (!cursor.matches(at, ")")) return false;
    at = at.prv orelse token.die_like_c();
    return cursor.matches(at, "*");
}

/// `cwe468_report`: one line per mark 468, in token order.
fn cwe468_report() void {
    assert(abi.json_msg.len == 1024);
    assert(first_e == 0 or first_e == 1);
    var at = abi.prim;
    const opened = report.open_json(&at, marked);
    var count: c_int = 0;
    while (at) |here| : (at = here.nxt) {
        if (here.mark != 468) continue;
        here.mark = 0;
        if (abi.no_display != 0) {
            count += 1;
            continue;
        }
        _ = abi.sprintf(report.message(), "'%s': risky cast using pointer arithmetic", //
            token.string(here.txt));
        emit(here);
    }
    if (abi.no_display != 0 and count > 0) {
        _ = abi.fprintf(abi.stderr(), "cwe_468: %d warnings: ", count);
        _ = abi.fprintf(abi.stderr(), "risky cast using pointer arithmetic\n");
    }
    report.close_json(opened);
}

/// One record or one text line.
fn emit(at: *abi.Prim) void {
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(@intFromPtr(at) != 0);
    if (abi.json_format != 0) {
        report.record("cwe_468", at, &first_e);
    } else {
        report.line("cwe_468: ", at);
    }
}

/// The JSON frame's predicate: `mycur->mark == 468`.
fn marked(at: *abi.Prim) bool {
    assert(abi.Ncore >= 1);
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(@intFromPtr(at) != 0);
    return at.mark == 468;
}
