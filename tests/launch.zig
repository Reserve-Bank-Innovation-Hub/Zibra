// SPDX-License-Identifier: Apache-2.0

//! Execute a candidate/reference with exactly the same argv[0]. Cobra uses it
//! for backend dispatch and includes its allocated length in memory statistics.
const std = @import("std");
const IO = std.Io;
const linux = std.os.linux;
const assert = std.debug.assert;

/// Path of the environment record written for every launched comparison.
const record_path = "evidence/launcher-environment.txt";

/// Format of the stable environment record (split for line width).
const record_format = "cpu={d}\nargv0={s}\nworking_directory=project_root\n" ++
    "environment=inherited_identically\n";

pub fn main(init: std.process.Init) !void {
    const allocator = init.arena.allocator();
    const args = try init.minimal.args.toSlice(allocator);
    if (args.len < 3) return error.UsageLauncherExecutableArgv0Arguments;
    assert(args[1].len > 0 and args[2].len > 0);

    const cpu = try select_cpu();
    try record_environment(allocator, init.io, cpu, args[2]);
    try redirect_streams(init);
    const argv = try build_argv(allocator, args[2..]);
    const path = try allocator.dupeSentinel(u8, args[1], 0);
    const rc = linux.execve(path, argv.ptr, init.minimal.environ.block.slice.ptr);
    std.debug.print("execve failed: {d}\n", .{rc});
    std.process.exit(125);
}

/// Selects one permitted CPU, applies it, verifies it, and returns its index.
fn select_cpu() !usize {
    var available: linux.cpu_set_t = undefined;
    const result = linux.sched_getaffinity(0, @sizeOf(@TypeOf(available)), &available);
    if (linux.errno(result) != .SUCCESS) return error.AffinityReadFailed;
    var chosen: linux.cpu_set_t = @splat(0);
    var selected: ?usize = null;
    for (available, 0..) |word, index| {
        if (word == 0) continue;
        const bit = @ctz(word);
        chosen[index] = @as(usize, 1) << @intCast(bit);
        selected = index * @bitSizeOf(usize) + bit;
        break;
    }
    const cpu = selected orelse return error.NoPermittedCpu;
    try std.os.linux.sched_setaffinity(0, &chosen);
    var confirmed: linux.cpu_set_t = undefined;
    const checked = linux.sched_getaffinity(0, @sizeOf(@TypeOf(confirmed)), &confirmed);
    if (linux.errno(checked) != .SUCCESS or !std.mem.eql(usize, &chosen, &confirmed))
        return error.AffinityVerificationFailed;
    return cpu;
}

/// Writes the stable environment record used by the differential harness.
fn record_environment(
    allocator: std.mem.Allocator,
    io: IO,
    cpu: usize,
    argv0: []const u8,
) !void {
    assert(argv0.len <= 64 * 1024 * 1024);
    assert(argv0.len <= 64 * 1024 * 1024);
    const record = try std.fmt.allocPrint(allocator, record_format, .{ cpu, argv0 });
    try IO.Dir.cwd().writeFile(io, .{ .sub_path = record_path, .data = record });
}

/// Optionally redirects stdin from a file and stdout to `/dev/full` for the
/// failure-path tests. Both are test-only controls.
fn redirect_streams(init: std.process.Init) !void {
    if (init.minimal.environ.getPosix("ZIBRA_TEST_STDIN")) |input| {
        const file = try IO.Dir.cwd().openFile(init.io, input, .{});
        defer file.close(init.io);
        if (linux.errno(linux.dup2(file.handle, 0)) != .SUCCESS)
            return error.StdinRedirectionFailed;
    }
    if (init.minimal.environ.getPosix("ZIBRA_TEST_STDOUT_FULL") != null) {
        const full = try IO.Dir.cwd().openFile(init.io, "/dev/full", .{ .mode = .write_only });
        defer full.close(init.io);
        if (linux.errno(linux.dup2(full.handle, 1)) != .SUCCESS)
            return error.StdoutRedirectionFailed;
    }
}

/// Builds a sentinel-terminated argv from the arguments after the executable.
fn build_argv(allocator: std.mem.Allocator, args: []const []const u8) ![:null]?[*:0]const u8 {
    assert(args.len <= 64 * 1024 * 1024);
    assert(args.len > 0);
    const argv = try allocator.allocSentinel(?[*:0]const u8, args.len, null);
    for (args, argv) |arg, *slot| slot.* = (try allocator.dupeSentinel(u8, arg, 0)).ptr;
    return argv;
}
