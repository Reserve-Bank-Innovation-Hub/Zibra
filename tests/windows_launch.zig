// SPDX-License-Identifier: Apache-2.0

//! Test-only launcher: identical argv[0], inherited streams and one permitted
//! Windows processor for both implementations. Production scheduling is intact.
const std = @import("std");
const w = std.os.windows;
const IO = std.Io;
const assert = std.debug.assert;

extern "kernel32" fn GetStdHandle(u32) callconv(.c) ?w.HANDLE;
extern "kernel32" fn GetProcessAffinityMask(w.HANDLE, *usize, *usize) callconv(.c) c_int;
extern "kernel32" fn SetProcessAffinityMask(w.HANDLE, usize) callconv(.c) c_int;
extern "kernel32" fn ResumeThread(w.HANDLE) callconv(.c) u32;
extern "kernel32" fn WaitForSingleObject(w.HANDLE, u32) callconv(.c) u32;
extern "kernel32" fn GetExitCodeProcess(w.HANDLE, *u32) callconv(.c) c_int;
extern "kernel32" fn TerminateProcess(w.HANDLE, u32) callconv(.c) c_int;
extern "kernel32" fn CloseHandle(w.HANDLE) callconv(.c) c_int;
extern "kernel32" fn ExitProcess(u32) callconv(.c) noreturn;
extern "kernel32" fn CreateFileW(
    [*:0]const u16,
    u32,
    u32,
    ?*w.SECURITY_ATTRIBUTES,
    u32,
    u32,
    ?w.HANDLE,
) callconv(.c) w.HANDLE;

/// Closes an optional handle, ignoring cleanup errors.
fn close_optional(handle: ?w.HANDLE) void {
    assert(handle == null or @intFromPtr(handle.?) != 0);
    if (handle) |file| _ = CloseHandle(file);
}

/// The stdin env var name, as a Windows wide string.
const stdin_var = std.unicode.utf8ToUtf16LeStringLiteral("ZIBRA_TEST_STDIN");

pub fn main(init: std.process.Init) !void {
    const allocator = init.arena.allocator();
    const args = try init.minimal.args.toSlice(allocator);
    if (args.len < 3) return error.UsageExecutableArgv0Arguments;
    assert(args[1].len > 0);

    const command = try build_command(allocator, args[2..]);
    const application = try std.unicode.utf8ToUtf16LeAllocZ(allocator, args[1]);
    const command_wide = try std.unicode.utf8ToUtf16LeAllocZ(allocator, command);

    var redirected: ?w.HANDLE = null;
    defer close_optional(redirected);
    var startup = try setup_startup(init, &redirected);

    const selected = try select_affinity();
    const status = try create_and_run(application, command_wide, &startup, selected);
    ExitProcess(status);
}

/// Quotes every argument into a single command line string.
fn build_command(allocator: std.mem.Allocator, args: []const []const u8) ![]const u8 {
    assert(args.len <= 64 * 1024 * 1024);
    var command: IO.Writer.Allocating = .init(allocator);
    for (args, 0..) |arg, index| {
        if (index > 0) try command.writer.writeByte(' ');
        try quote(&command.writer, arg);
    }
    return command.written();
}

/// Fills STARTUPINFOW with inherited std handles and optional stdin redirection.
fn setup_startup(init: std.process.Init, redirected: *?w.HANDLE) !w.STARTUPINFOW {
    assert(@intFromPtr(redirected) != 0);
    var startup = std.mem.zeroes(w.STARTUPINFOW);
    startup.cb = @sizeOf(w.STARTUPINFOW);
    startup.dwFlags = w.STARTF_USESTDHANDLES;
    startup.hStdInput = GetStdHandle(@bitCast(@as(i32, -10)));
    startup.hStdOutput = GetStdHandle(@bitCast(@as(i32, -11)));
    startup.hStdError = GetStdHandle(@bitCast(@as(i32, -12)));
    if (init.minimal.environ.getWindows(stdin_var)) |input| {
        var attributes: w.SECURITY_ATTRIBUTES = .{
            .nLength = @sizeOf(w.SECURITY_ATTRIBUTES),
            .lpSecurityDescriptor = null,
            .bInheritHandle = .TRUE,
        };
        const file = CreateFileW(input, 0x80000000, 1, &attributes, 3, 0x80, null);
        if (@intFromPtr(file) == std.math.maxInt(usize)) return error.OpenStdinFailed;
        redirected.* = file;
        startup.hStdInput = file;
    }
    return startup;
}

/// Selects the lowest permitted processor bit.
fn select_affinity() !usize {
    assert(@sizeOf(usize) >= 4);
    var available: usize = 0;
    var system: usize = 0;
    if (GetProcessAffinityMask(w.GetCurrentProcess(), &available, &system) == 0 or
        available == 0) return error.ReadAffinityFailed;
    return available & (0 -% available);
}

/// Creates the child suspended, pins it to one processor, resumes, and waits.
fn create_and_run(
    application: [*:0]const u16,
    command: [*:0]u16,
    startup: *w.STARTUPINFOW,
    selected: usize,
) !u32 {
    assert(application.len <= 64 * 1024 * 1024);
    assert(command.len <= 64 * 1024 * 1024);
    var process: w.PROCESS.INFORMATION = undefined;
    const created = w.kernel32.CreateProcessW(
        application,
        command,
        null,
        null,
        .TRUE,
        @bitCast(@as(u32, 4)),
        null,
        null,
        startup,
        &process,
    );
    if (created == .FALSE) return error.CreateProcessFailed;
    defer _ = CloseHandle(process.hProcess);
    defer _ = CloseHandle(process.hThread);
    errdefer _ = TerminateProcess(process.hProcess, 125);
    if (SetProcessAffinityMask(process.hProcess, selected) == 0) return error.SetAffinityFailed;
    var confirmed: usize = 0;
    var system: usize = 0;
    if (GetProcessAffinityMask(process.hProcess, &confirmed, &system) == 0 or
        confirmed != selected) return error.VerifyAffinityFailed;
    if (ResumeThread(process.hThread) == 0xffffffff) return error.ResumeFailed;
    if (WaitForSingleObject(process.hProcess, 20000) != 0) return error.ChildTimeout;
    var status: u32 = 0;
    if (GetExitCodeProcess(process.hProcess, &status) == 0) return error.ReadExitStatusFailed;
    return status;
}

fn quote(writer: *IO.Writer, argument: []const u8) !void {
    assert(argument.len <= 64 * 1024 * 1024);
    assert(argument.len <= 64 * 1024 * 1024);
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
    var writer: IO.Writer.Allocating = .init(std.testing.allocator);
    defer writer.deinit();
    try quote(&writer.writer, "");
    try quote(&writer.writer, "a b");
    try quote(&writer.writer, "x\\\"y\\");
    try std.testing.expectEqualStrings("\"\"\"a b\"\"x\\\\\\\"y\\\\\"", writer.written());
}
