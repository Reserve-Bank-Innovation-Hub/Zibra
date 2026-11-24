// SPDX-License-Identifier: Apache-2.0

//! Test-only launcher: identical argv[0], inherited streams and one permitted
//! Windows processor for both implementations. Production scheduling is intact.
const std = @import("std");
const w = std.os.windows;
extern "kernel32" fn GetStdHandle(u32) callconv(.c) ?w.HANDLE;
extern "kernel32" fn GetProcessAffinityMask(w.HANDLE, *usize, *usize) callconv(.c) c_int;
extern "kernel32" fn SetProcessAffinityMask(w.HANDLE, usize) callconv(.c) c_int;
extern "kernel32" fn ResumeThread(w.HANDLE) callconv(.c) u32;
extern "kernel32" fn WaitForSingleObject(w.HANDLE, u32) callconv(.c) u32;
extern "kernel32" fn GetExitCodeProcess(w.HANDLE, *u32) callconv(.c) c_int;
extern "kernel32" fn TerminateProcess(w.HANDLE, u32) callconv(.c) c_int;
extern "kernel32" fn CloseHandle(w.HANDLE) callconv(.c) c_int;
extern "kernel32" fn ExitProcess(u32) callconv(.c) noreturn;
extern "kernel32" fn CreateFileW([*:0]const u16, u32, u32, ?*w.SECURITY_ATTRIBUTES, u32, u32, ?w.HANDLE) callconv(.c) w.HANDLE;

pub fn main(init: std.process.Init) !void {
    const a = init.arena.allocator();
    const args = try init.minimal.args.toSlice(a);
    if (args.len < 3) return error.UsageExecutableArgv0Arguments;
    var command: std.Io.Writer.Allocating = .init(a);
    for (args[2..], 0..) |arg, i| {
        if (i > 0) try command.writer.writeByte(' ');
        try quote(&command.writer, arg);
    }
    const application = try std.unicode.utf8ToUtf16LeAllocZ(a, args[1]);
    const command_wide = try std.unicode.utf8ToUtf16LeAllocZ(a, command.written());
    var startup = std.mem.zeroes(w.STARTUPINFOW);
    startup.cb = @sizeOf(w.STARTUPINFOW);
    startup.dwFlags = w.STARTF_USESTDHANDLES;
    startup.hStdInput = GetStdHandle(@bitCast(@as(i32, -10)));
    startup.hStdOutput = GetStdHandle(@bitCast(@as(i32, -11)));
    startup.hStdError = GetStdHandle(@bitCast(@as(i32, -12)));
    var redirected: ?w.HANDLE = null;
    defer if (redirected) |file| {
        _ = CloseHandle(file);
    };
    if (init.minimal.environ.getWindows(std.unicode.utf8ToUtf16LeStringLiteral("ZIBRA_TEST_STDIN"))) |input| {
        var attributes: w.SECURITY_ATTRIBUTES = .{ .nLength = @sizeOf(w.SECURITY_ATTRIBUTES), .lpSecurityDescriptor = null, .bInheritHandle = .TRUE };
        const file = CreateFileW(input, 0x80000000, 1, &attributes, 3, 0x80, null);
        if (@intFromPtr(file) == std.math.maxInt(usize)) return error.OpenStdinFailed;
        redirected = file;
        startup.hStdInput = file;
    }
    var available: usize = 0;
    var system: usize = 0;
    if (GetProcessAffinityMask(w.GetCurrentProcess(), &available, &system) == 0 or available == 0)
        return error.ReadAffinityFailed;
    const selected = available & (0 -% available);
    var process: w.PROCESS.INFORMATION = undefined;
    if (w.kernel32.CreateProcessW(application, command_wide, null, null, .TRUE, @bitCast(@as(u32, 4)), null, null, &startup, &process) == .FALSE)
        return error.CreateProcessFailed;
    defer _ = CloseHandle(process.hProcess);
    defer _ = CloseHandle(process.hThread);
    errdefer _ = TerminateProcess(process.hProcess, 125);
    if (SetProcessAffinityMask(process.hProcess, selected) == 0) return error.SetAffinityFailed;
    var confirmed: usize = 0;
    if (GetProcessAffinityMask(process.hProcess, &confirmed, &system) == 0 or confirmed != selected)
        return error.VerifyAffinityFailed;
    if (ResumeThread(process.hThread) == 0xffffffff) return error.ResumeFailed;
    if (WaitForSingleObject(process.hProcess, 20000) != 0) return error.ChildTimeout;
    var status: u32 = 0;
    if (GetExitCodeProcess(process.hProcess, &status) == 0) return error.ReadExitStatusFailed;
    ExitProcess(status);
}

fn quote(writer: *std.Io.Writer, argument: []const u8) !void {
    try writer.writeByte('"');
    var slashes: usize = 0;
    for (argument) |byte| {
        if (byte == '\\') {
            slashes += 1;
            continue;
        }
        const count = if (byte == '"') 2 * slashes + 1 else slashes;
        for (0..count) |_| try writer.writeByte('\\');
        try writer.writeByte(byte);
        slashes = 0;
    }
    for (0..2 * slashes) |_| try writer.writeByte('\\');
    try writer.writeByte('"');
}

test "Windows command arguments preserve empty values quotes spaces and final backslashes" {
    var writer: std.Io.Writer.Allocating = .init(std.testing.allocator);
    defer writer.deinit();
    try quote(&writer.writer, "");
    try quote(&writer.writer, "a b");
    try quote(&writer.writer, "x\\\"y\\");
    try std.testing.expectEqualStrings("\"\"\"a b\"\"x\\\\\\\"y\\\\\"", writer.written());
}
