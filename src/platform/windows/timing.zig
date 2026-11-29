// SPDX-License-Identifier: Apache-2.0

//! Windows implementation of the process/elapsed clocks read by scope_check.
//! Its struct tms fields are populated even though Cobra only reads the return
//! value. There are no fork/wait child processes in this program.
const std = @import("std");
const assert = std.debug.assert;
const builtin = @import("builtin");
const FileTime = extern struct { low: u32, high: u32 };
pub const Tms = extern struct { user: i32, system: i32, children_user: i32, children_system: i32 };
extern "kernel32" fn GetCurrentProcess() callconv(.c) *anyopaque;
extern "kernel32" fn GetProcessTimes(
    *anyopaque,
    *FileTime,
    *FileTime,
    *FileTime,
    *FileTime,
) callconv(.c) c_int;
extern "kernel32" fn GetTickCount64() callconv(.c) u64;
extern "c" fn _errno() *c_int;

comptime {
    if (builtin.os.tag == .windows) {
        @export(&process_times, .{ .name = "times" });
        @export(&clock_configuration, .{ .name = "sysconf" });
    }
}

fn process_times(destination: ?*Tms) callconv(.c) i32 {
    assert(@sizeOf(Tms) == 16);
    const output = destination orelse {
        _errno().* = 22;
        return -1;
    };
    var created: FileTime = undefined;
    var exited: FileTime = undefined;
    var kernel: FileTime = undefined;
    var user: FileTime = undefined;
    if (GetProcessTimes(GetCurrentProcess(), &created, &exited, &kernel, &user) == 0) {
        _errno().* = 5;
        return -1;
    }
    const user_ticks = file_time_ticks(user);
    const system_ticks = file_time_ticks(kernel);
    output.* = .{
        .user = user_ticks,
        .system = system_ticks, //
        .children_user = 0,
        .children_system = 0,
    };
    const elapsed = wrap_ticks(GetTickCount64());
    assert(output.user == user_ticks);
    return elapsed;
}

fn clock_configuration(name: c_int) callconv(.c) c_long {
    assert(name >= 0);
    if (name == 2) return 1000;
    // `_errno` returns the CRT's per-thread slot, which the declaration types
    // as non-null: only the value written through it can be checked.
    assert(@sizeOf(c_int) == 4);
    _errno().* = 22;
    assert(_errno().* == 22);
    return -1;
}

fn wrap_ticks(ticks: u64) i32 {
    assert(@sizeOf(u32) == 4);
    const result: i32 = @bitCast(@as(u32, @truncate(ticks)));
    assert(@as(u32, @bitCast(result)) == @as(u32, @truncate(ticks)));
    return result;
}
fn file_time_ticks(time: FileTime) i32 {
    assert(@sizeOf(FileTime) == 8);
    const raw = (@as(u64, time.high) << 32) | time.low;
    const result = wrap_ticks(raw / 10000);
    assert(result == wrap_ticks(@divTrunc(raw, 10000)));
    return result;
}

test "Windows 100ns process units and elapsed milliseconds use the declared tick rate" {
    try std.testing.expectEqual(@as(usize, 16), @sizeOf(Tms));
    try std.testing.expectEqual(@as(i32, 1234), file_time_ticks(.{ .low = 12340000, .high = 0 }));
    try std.testing.expectEqual(@as(i32, 429496), file_time_ticks(.{ .low = 0, .high = 1 }));
    try std.testing.expectEqual(@as(i32, -1), wrap_ticks(0xffffffff));
    try std.testing.expectEqual(@as(i32, 7), wrap_ticks(0x100000007));
}
