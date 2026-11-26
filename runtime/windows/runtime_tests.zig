// SPDX-License-Identifier: Apache-2.0

//! These tests must execute on Windows. A successful cross-link is not a pass.
const std = @import("std");
const Sem = ?*?*anyopaque;
const H = *anyopaque;
const Termios = extern struct { input: u32, local: u32, mode: u32 };
const Tms = extern struct { user: i32, system: i32, children_user: i32, children_system: i32 };
const Regex = extern struct {
    groups: usize = 0,
    data: ?*anyopaque = null,
    padding: [4]?*anyopaque = @splat(null),
    groups2: usize = 0,
    padding2: u8 = 0,
};
const Match = extern struct { start: isize = -99, end: isize = -99 };
extern fn regcomp(*Regex, [*:0]const u8, c_int) c_int;
extern fn regexec(*const Regex, [*:0]const u8, usize, [*]Match, c_int) c_int;
extern fn regfree(*Regex) void;
extern fn regerror(c_int, *const Regex, [*]u8, usize) usize;
extern fn __zibra_sem_open([*:0]const u8, c_int, u16, c_uint) Sem;
extern fn __zibra_sem_wait(Sem) c_int;
extern fn __zibra_sem_trywait(Sem) c_int;
extern fn __zibra_sem_post(Sem) c_int;
extern fn __zibra_sem_close(Sem) c_int;
extern fn __zibra_sem_unlink([*:0]const u8) c_int;
extern fn __zibra_sem_getvalue(Sem, *c_int) c_int;
extern fn times(*Tms) i32;
extern fn sysconf(c_int) c_long;
extern fn tcgetattr(c_int, *Termios) c_int;
extern fn tcsetattr(c_int, c_int, *const Termios) c_int;
extern "c" fn snprintf([*]u8, usize, [*:0]const u8, ...) c_int;
extern "c" fn _errno() *c_int;
extern "c" fn _open_osfhandle(isize, c_int) c_int;
extern "c" fn _close(c_int) c_int;
extern "kernel32" fn GetCurrentProcessId() callconv(.c) u32;
extern "kernel32" fn Sleep(u32) callconv(.c) void;
extern "kernel32" fn WaitForSingleObject(H, u32) callconv(.c) u32;
extern "kernel32" fn CloseHandle(H) callconv(.c) c_int;
extern "kernel32" fn CreatePipe(*H, *H, ?*anyopaque, u32) callconv(.c) c_int;
extern "kernel32" fn CreateThread(
    ?*anyopaque,
    usize,
    *const fn (?*anyopaque) callconv(.c) u32,
    ?*anyopaque,
    u32,
    ?*u32,
) callconv(.c) ?H;
extern "kernel32" fn GetExitCodeThread(H, *u32) callconv(.c) c_int;
extern "kernel32" fn GetExitCodeProcess(H, *u32) callconv(.c) c_int;
extern "kernel32" fn GetModuleFileNameW(?H, [*]u16, u32) callconv(.c) u32;
const StartupInfo = extern struct {
    size: u32 = @sizeOf(StartupInfo),
    reserved: ?[*:0]u16 = null,
    desktop: ?[*:0]u16 = null,
    title: ?[*:0]u16 = null,
    x: u32 = 0,
    y: u32 = 0,
    x_size: u32 = 0,
    y_size: u32 = 0,
    x_count: u32 = 0,
    y_count: u32 = 0,
    fill: u32 = 0,
    flags: u32 = 0,
    show: u16 = 0,
    reserved_count: u16 = 0,
    reserved_bytes: ?[*]u8 = null,
    stdin: ?H = null,
    stdout: ?H = null,
    stderr: ?H = null,
};
const ProcessInfo = extern struct { process: H, thread: H, process_id: u32, thread_id: u32 };
extern "kernel32" fn CreateProcessW(
    ?[*:0]const u16,
    [*:0]u16,
    ?*anyopaque,
    ?*anyopaque,
    c_int,
    u32,
    ?*anyopaque,
    ?[*:0]const u16,
    *StartupInfo,
    *ProcessInfo,
) callconv(.c) c_int;

test "native named semaphores persist share counts and unlink independently from open handles" {
    var buffer: [128:0]u8 = @splat(0);
    const name = test_name(&buffer, "lifetime");
    _ = __zibra_sem_unlink(name);
    defer _ = __zibra_sem_unlink(name);
    const first = __zibra_sem_open(name, 0x100 | 0x400, 0o666, 2) orelse return error.SemOpenFailed;
    try std.testing.expectEqual(@as(c_int, 0), __zibra_sem_close(first));
    const old = __zibra_sem_open(name, 0, 0o666, 0) orelse return error.ReopenFailed;
    defer _ = __zibra_sem_close(old);
    var value: c_int = -1;
    try std.testing.expectEqual(@as(c_int, 0), __zibra_sem_getvalue(old, &value));
    try std.testing.expectEqual(@as(c_int, 2), value);
    try std.testing.expect(__zibra_sem_open(name, 0x100 | 0x400, 0o666, 0) == null);
    try std.testing.expectEqual(@as(c_int, 17), _errno().*);
    try std.testing.expectEqual(@as(c_int, 0), __zibra_sem_unlink(name));
    const flags = 0x100 | 0x400;
    const fresh = __zibra_sem_open(name, flags, 0o666, 7) orelse
        return error.RecreateFailed;
    defer _ = __zibra_sem_close(fresh);
    try std.testing.expectEqual(@as(c_int, 0), __zibra_sem_wait(old));
    try std.testing.expectEqual(@as(c_int, 0), __zibra_sem_getvalue(old, &value));
    try std.testing.expectEqual(@as(c_int, 1), value);
    try std.testing.expectEqual(@as(c_int, 0), __zibra_sem_getvalue(fresh, &value));
    try std.testing.expectEqual(@as(c_int, 7), value);
    try std.testing.expectEqual(@as(c_int, 0), __zibra_sem_wait(old));
    try std.testing.expectEqual(@as(c_int, -1), __zibra_sem_trywait(old));
    try std.testing.expectEqual(@as(c_int, 11), _errno().*);
    try std.testing.expectEqual(@as(c_int, 0), __zibra_sem_post(old));
    try std.testing.expectEqual(@as(c_int, 0), __zibra_sem_trywait(old));
    try std.testing.expectEqual(@as(c_int, 0), __zibra_sem_unlink(name));
    try std.testing.expect(__zibra_sem_open(name, 0, 0o666, 0) == null);
    try std.testing.expectEqual(@as(c_int, 2), _errno().*);
}

const Worker = struct { sem: Sem, value: *volatile u64 };
fn work(raw: ?*anyopaque) callconv(.c) u32 {
    assert(raw != null);
    assert(@intFromPtr(raw.?) != 0);
    const context: *Worker = @ptrCast(@alignCast(raw.?));
    for (0..1000) |_| {
        if (__zibra_sem_wait(context.sem) != 0) return 1;
        context.value.* = context.value.* + 1;
        if (__zibra_sem_post(context.sem) != 0) return 2;
    }
    return 0;
}
test "native named semaphore excludes four concurrent Windows threads" {
    var buffer: [128:0]u8 = @splat(0);
    const name = test_name(&buffer, "threads");
    _ = __zibra_sem_unlink(name);
    defer _ = __zibra_sem_unlink(name);
    const sem = __zibra_sem_open(name, 0x100 | 0x400, 0o666, 1) orelse return error.SemOpenFailed;
    defer _ = __zibra_sem_close(sem);
    var count: u64 = 0;
    var context: Worker = .{ .sem = sem, .value = &count };
    var threads: [4]H = undefined;
    for (&threads) |*thread|
        thread.* = CreateThread(null, 0, &work, &context, 0, null) orelse std.process.exit(98);
    for (threads) |thread| {
        if (WaitForSingleObject(thread, 30000) != 0) std.process.exit(97);
        var status: u32 = 999;
        try std.testing.expect(GetExitCodeThread(thread, &status) != 0);
        try std.testing.expectEqual(@as(u32, 0), status);
        try std.testing.expect(CloseHandle(thread) != 0);
    }
    try std.testing.expectEqual(@as(u64, 4000), count);
}

test "native named semaphore synchronizes a separate executable process" {
    var start_buffer: [128:0]u8 = @splat(0);
    var done_buffer: [128:0]u8 = @splat(0);
    const start_name = test_name(&start_buffer, "process-start");
    const done_name = test_name(&done_buffer, "process-done");
    _ = __zibra_sem_unlink(start_name);
    _ = __zibra_sem_unlink(done_name);
    defer _ = __zibra_sem_unlink(start_name);
    defer _ = __zibra_sem_unlink(done_name);
    const sem_flags = 0x100 | 0x400;
    const start = __zibra_sem_open(start_name, sem_flags, 0o666, 0) orelse
        return error.SemOpenFailed;
    defer _ = __zibra_sem_close(start);
    const done = __zibra_sem_open(done_name, sem_flags, 0o666, 0) orelse
        return error.SemOpenFailed;
    defer _ = __zibra_sem_close(done);
    var executable: [4096:0]u16 = @splat(0);
    const length = GetModuleFileNameW(null, &executable, executable.len);
    try std.testing.expect(length > 0 and length < executable.len);
    const slash = std.mem.lastIndexOfScalar(u16, executable[0..length], '\\') orelse
        return error.MissingExecutableDirectory;
    const child = "zibra-semaphore-child.exe";
    for (child, 0..) |byte, i| executable[slash + 1 + i] = byte;
    executable[slash + 1 + child.len] = 0;
    var command: [8192:0]u16 = @splat(0);
    var cursor: usize = 0;
    command[cursor] = '"';
    cursor += 1;
    for (std.mem.span(@as([*:0]const u16, &executable))) |unit| {
        command[cursor] = unit;
        cursor += 1;
    }
    command[cursor] = '"';
    cursor += 1;
    for ([_][*:0]const u8{ start_name, done_name }) |argument| {
        command[cursor] = ' ';
        cursor += 1;
        for (std.mem.span(argument)) |byte| {
            command[cursor] = byte;
            cursor += 1;
        }
    }
    var startup: StartupInfo = .{};
    var process: ProcessInfo = undefined;
    const created = CreateProcessW(
        &executable,
        &command,
        null,
        null,
        0,
        0,
        null,
        null,
        &startup,
        &process,
    );
    try std.testing.expect(created != 0);
    defer _ = CloseHandle(process.process);
    defer _ = CloseHandle(process.thread);
    try std.testing.expectEqual(@as(c_int, 0), __zibra_sem_post(start));
    if (WaitForSingleObject(process.process, 30000) != 0) std.process.exit(96);
    var status: u32 = 999;
    try std.testing.expect(GetExitCodeProcess(process.process, &status) != 0);
    try std.testing.expectEqual(@as(u32, 0), status);
    try std.testing.expectEqual(@as(c_int, 0), __zibra_sem_trywait(done));
}

test "native clocks advance and pipe descriptors are rejected as terminals" {
    try std.testing.expectEqual(@as(c_long, 1000), sysconf(2));
    var first: Tms = undefined;
    var last: Tms = undefined;
    const start = times(&first);
    try std.testing.expect(start != -1);
    Sleep(30);
    const finish = times(&last);
    try std.testing.expect(finish != -1 and finish -% start > 0);
    try std.testing.expect(last.user >= first.user and last.system >= first.system);
    try std.testing.expectEqual(@as(c_long, -1), sysconf(99999));
    try std.testing.expectEqual(@as(c_int, 22), _errno().*);
    var reader: H = undefined;
    var writer: H = undefined;
    try std.testing.expect(CreatePipe(&reader, &writer, null, 0) != 0);
    defer _ = CloseHandle(writer);
    const fd = _open_osfhandle(@bitCast(@intFromPtr(reader)), 0);
    try std.testing.expect(fd >= 0);
    defer _ = _close(fd);
    var attributes: Termios = undefined;
    try std.testing.expectEqual(@as(c_int, -1), tcgetattr(fd, &attributes));
    try std.testing.expectEqual(@as(c_int, 25), _errno().*);
}

test "native semaphore errors and maximum count preserve state" {
    try std.testing.expect(__zibra_sem_open("/bad/name", 0x100, 0o666, 1) == null);
    try std.testing.expectEqual(@as(c_int, 22), _errno().*);
    var buffer: [128:0]u8 = @splat(0);
    const name = test_name(&buffer, "overflow");
    _ = __zibra_sem_unlink(name);
    defer _ = __zibra_sem_unlink(name);
    try std.testing.expect(__zibra_sem_open(name, 0x100, 0o666, 0xffffffff) == null);
    try std.testing.expectEqual(@as(c_int, 22), _errno().*);
    const sem = __zibra_sem_open(name, 0x100 | 0x400, 0o666, 0x7fffffff) orelse
        return error.SemOpenFailed;
    defer _ = __zibra_sem_close(sem);
    try std.testing.expectEqual(@as(c_int, -1), __zibra_sem_post(sem));
    try std.testing.expectEqual(@as(c_int, 132), _errno().*);
    var value: c_int = -1;
    try std.testing.expectEqual(@as(c_int, 0), __zibra_sem_getvalue(sem, &value));
    try std.testing.expectEqual(@as(c_int, 0x7fffffff), value);
    try std.testing.expectEqual(@as(c_int, 0), __zibra_sem_trywait(sem));
    try std.testing.expectEqual(@as(c_int, 0), __zibra_sem_post(sem));
}

test "native attached console switches mode and restores every saved bit" {
    var original: Termios = undefined;
    if (tcgetattr(0, &original) != 0) {
        if (_errno().* == 25) return error.SkipZigTest;
        return error.ReadConsoleModeFailed;
    }
    var raw = original;
    raw.local = (raw.local & ~@as(u32, 2 | 8)) | 1;
    raw.input = 0;
    try std.testing.expectEqual(@as(c_int, 0), tcsetattr(0, 0, &raw));
    defer _ = tcsetattr(0, 0, &original);
    var observed: Termios = undefined;
    try std.testing.expectEqual(@as(c_int, 0), tcgetattr(0, &observed));
    try std.testing.expectEqual(@as(u32, 1), observed.local & (1 | 2 | 8));
    try std.testing.expectEqual(@as(c_int, 0), tcsetattr(0, 0, &original));
    try std.testing.expectEqual(@as(c_int, 0), tcgetattr(0, &observed));
    try std.testing.expectEqual(original.mode, observed.mode);
}

fn test_name(buffer: *[128:0]u8, suffix: [*:0]const u8) [*:0]const u8 {
    assert(suffix[0] != 0);
    assert(buffer.len > 0);
    const pattern = "/ZibraTest_%lu_%s";
    const pid = @as(c_ulong, GetCurrentProcessId());
    const size = snprintf(buffer, buffer.len, pattern, pid, suffix);
    if (size <= 0 or size >= buffer.len) std.process.exit(95);
    return buffer;
}

test "native regex captures longest matches backreferences and rejects malformed patterns" {
    try std.testing.expectEqual(@as(usize, 64), @sizeOf(Regex));
    try std.testing.expectEqual(@as(usize, 16), @sizeOf(Match));
    const Case = struct {
        pattern: [:0]const u8,
        input: [:0]const u8,
        flags: c_int = 1,
        execution_flags: c_int = 0,
        compiled: c_int = 0,
        matched: c_int = 0,
        spans: []const Match = &.{},
    };
    const cases = [_]Case{
        .{
            .pattern = "^([a-z]+)([0-9]+)$",
            .input = "abc123", //
            .spans = &.{
                .{ .start = 0, .end = 6 }, //
                .{ .start = 0, .end = 3 },
                .{ .start = 3, .end = 6 },
            },
        },
        .{ .pattern = "a|ab", .input = "abc", .spans = &.{.{ .start = 0, .end = 2 }} },
        .{
            .pattern = "[[:alpha:]_][[:alnum:]_]*",
            .input = "_item27", //
            .spans = &.{.{ .start = 0, .end = 7 }},
        },
        .{ .pattern = "^abc$", .input = "ABC", .flags = 3, .spans = &.{.{ .start = 0, .end = 3 }} },
        .{
            .pattern = "^abc$",
            .input = "x\nabc\ny",
            .flags = 5, //
            .spans = &.{.{ .start = 2, .end = 5 }},
        },
        .{ .pattern = "a.b", .input = "a\nb", .flags = 5, .matched = 1 },
        .{ .pattern = "^abc$", .input = "abc", .execution_flags = 1, .matched = 1 },
        .{
            .pattern = "\\(ab\\)\\1",
            .input = "abab",
            .flags = 0, //
            .spans = &.{ .{ .start = 0, .end = 4 }, .{ .start = 0, .end = 2 } },
        },
        .{ .pattern = "[", .input = "", .compiled = 7 },
        .{ .pattern = "(", .input = "", .compiled = 8 },
        .{ .pattern = "\\", .input = "", .compiled = 5 },
        .{ .pattern = "[z-a]", .input = "", .compiled = 11 },
        .{ .pattern = "[[:unknown:]]", .input = "", .compiled = 4 },
        .{ .pattern = "a{256}", .input = "", .compiled = 10 },
        .{ .pattern = "\\1", .input = "", .flags = 0, .compiled = 6 },
    };
    for (cases) |case| {
        var regex: Regex = .{};
        const compiled = regcomp(&regex, case.pattern.ptr, case.flags);
        try std.testing.expectEqual(case.compiled, compiled);
        var message: [128]u8 = @splat(0);
        const length = regerror(compiled, &regex, &message, message.len);
        try std.testing.expect(length > 1 and length < message.len);
        try std.testing.expectEqual(@as(u8, 0), message[length - 1]);
        if (compiled == 7)
            try std.testing.expectEqualStrings("Missing ']'", message[0 .. length - 1]);
        if (compiled != 0) continue;
        defer regfree(&regex);
        var matches: [8]Match = @splat(.{});
        const matched = regexec(
            &regex,
            case.input.ptr,
            matches.len,
            &matches,
            case.execution_flags,
        );
        try std.testing.expectEqual(case.matched, matched);
        for (case.spans, 0..) |span, i| try std.testing.expectEqualDeep(span, matches[i]);
    }
}
