// SPDX-License-Identifier: Apache-2.0

//! Diagnostic-only wrappers. Never linked into production executables.
const std = @import("std");
const c_stdio = @import("zibra_compat").stdio;
const assert = std.debug.assert;
const Start = ?*const fn (?*anyopaque) callconv(.c) ?*anyopaque;
extern fn pthread_create(*?*anyopaque, ?*const anyopaque, Start, ?*anyopaque) c_int;
extern fn pthread_join(?*anyopaque, ?*?*anyopaque) c_int;
extern fn malloc(usize) ?*anyopaque;
extern fn free(?*anyopaque) void;
extern fn fprintf(?*anyopaque, [*:0]const u8, ...) c_int;
extern fn get_file(c_int) ?[*:0]u8;
extern fn add_file([*:0]u8, c_int, c_int) c_int;
extern fn getenv([*:0]const u8) ?[*:0]const u8;
extern fn sched_yield() c_int;
const Context = struct { start: Start, arg: ?*anyopaque, id: usize, cid: c_int };
var sequence: usize = 0;
var assigned: u8 = 0;
var finished: u8 = 0;

fn mode() u8 {
    return if (getenv("ZIBRA_SCHEDULE")) |value| value[0] else 0;
}
fn quiet() bool {
    return getenv("ZIBRA_TRACE_QUIET") != null;
}
fn wait_for(flag: *u8, bit: u8) void {
    assert(bit != 0);
    assert(@intFromPtr(flag) != 0);
    while ((@atomicLoad(u8, flag, .acquire) & bit) == 0) _ = sched_yield();
}

/// Marks one worker finished in the trace bitmask.
fn mark_finished(cid: c_int) void {
    assert(cid >= 0 and cid < 8);
    assert(@alignOf(u8) == 1);
    _ = @atomicRmw(u8, &finished, .Or, @as(u8, 1) << @intCast(cid), .release);
}

/// Marks one worker's file assignment in the trace bitmask.
fn mark_assigned(cid: c_int) void {
    assert(cid >= 0 and cid < 8);
    assert(@alignOf(u8) == 1);
    _ = @atomicRmw(u8, &assigned, .Or, @as(u8, 1) << @intCast(cid), .release);
}

pub export fn zibra_trace_pthread_create(
    thread: *?*anyopaque,
    attr: ?*const anyopaque,
    start: Start,
    arg: ?*anyopaque,
) c_int {
    const memory = malloc(@sizeOf(Context)) orelse return 12;
    const context: *Context = @ptrCast(@alignCast(memory));
    const id = sequence;
    sequence += 1;
    const cid: c_int = if (arg) |p| @as(*const c_int, @ptrCast(@alignCast(p))).* else -1;
    context.* = .{ .start = start, .arg = arg, .id = id, .cid = cid };
    const result = pthread_create(thread, attr, traced_start, context);
    if (!quiet()) {
        _ = fprintf(c_stdio.stderr(), "TRACE create id=%zu cid=%d rc=%d\n", id, cid, result);
    }
    if (result != 0) free(context);
    return result;
}

fn traced_start(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    assert(arg != null);
    const context: *Context = @ptrCast(@alignCast(arg.?));
    const saved = context.*;
    free(context);
    if (saved.id < 2) switch (mode()) {
        '0' => if (saved.cid == 1) {
            wait_for(&finished, 1);
        },
        '1' => if (saved.cid == 0) {
            wait_for(&finished, 2);
        },
        '2' => if (saved.cid == 0) {
            wait_for(&assigned, 2);
        },
        '3' => if (saved.cid == 1) {
            wait_for(&assigned, 1);
        },
        else => {},
    };
    if (!quiet()) _ = fprintf(c_stdio.stderr(), "TRACE start id=%zu cid=%d\n", saved.id, saved.cid);
    const result = saved.start.?(saved.arg);
    if (saved.id < 2) mark_finished(saved.cid);
    if (!quiet()) _ = fprintf(c_stdio.stderr(), "TRACE end id=%zu cid=%d\n", saved.id, saved.cid);
    return result;
}

pub export fn zibra_trace_pthread_join(thread: ?*anyopaque, result: ?*?*anyopaque) c_int {
    const status = pthread_join(thread, result);
    if (!quiet()) _ = fprintf(c_stdio.stderr(), "TRACE join rc=%d\n", status);
    return status;
}

pub export fn zibra_trace_get_file(cid: c_int) ?[*:0]u8 {
    const path = get_file(cid);
    if (path != null) mark_assigned(cid);
    if (!quiet()) {
        _ = fprintf(c_stdio.stderr(), "TRACE file cid=%d path=%s\n", cid, path orelse "<none>");
    }
    return path;
}

pub export fn zibra_trace_add_file(path: [*:0]u8, cid: c_int, line: c_int) c_int {
    if (mode() == '2' and cid == 1) wait_for(&assigned, 1);
    if (mode() == '3' and cid == 0) wait_for(&assigned, 2);
    return add_file(path, cid, line);
}
