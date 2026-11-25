// SPDX-License-Identifier: Apache-2.0

//! Windows implementation of the process/elapsed clocks read by scope_check.
//! Its struct tms fields are populated even though Cobra only reads the return
//! value. There are no fork/wait child processes in this program.
const std = @import("std");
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
    return wrap_ticks(GetTickCount64());
}

fn clock_configuration(name: c_int) callconv(.c) c_long {
    if (name == 2) return 1000;
    _errno().* = 22;
    return -1;
}

fn wrap_ticks(ticks: u64) i32 {
    return @bitCast(@as(u32, @truncate(ticks)));
}
fn file_time_ticks(time: FileTime) i32 {
    return wrap_ticks(((@as(u64, time.high) << 32) | time.low) / 10000);
}

test "Windows 100ns process units and elapsed milliseconds use the declared tick rate" {
    try std.testing.expectEqual(@as(usize, 16), @sizeOf(Tms));
    try std.testing.expectEqual(@as(i32, 1234), file_time_ticks(.{ .low = 12340000, .high = 0 }));
    try std.testing.expectEqual(@as(i32, 429496), file_time_ticks(.{ .low = 0, .high = 1 }));
    try std.testing.expectEqual(@as(i32, -1), wrap_ticks(0xffffffff));
    try std.testing.expectEqual(@as(i32, 7), wrap_ticks(0x100000007));
}
