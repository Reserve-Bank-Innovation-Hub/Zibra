// SPDX-License-Identifier: Apache-2.0

//! Execute a candidate/reference with exactly the same argv[0]. Cobra uses it
//! for backend dispatch and includes its allocated length in memory statistics.
const std = @import("std");
pub fn main(init: std.process.Init) !void {
    const a = init.arena.allocator();
    const args = try init.minimal.args.toSlice(a);
    if (args.len < 3) return error.UsageLauncherExecutableArgv0Arguments;
    var available: std.os.linux.cpu_set_t = undefined;
    const result = std.os.linux.sched_getaffinity(0, @sizeOf(@TypeOf(available)), &available);
    if (std.os.linux.errno(result) != .SUCCESS) return error.AffinityReadFailed;
    var chosen: std.os.linux.cpu_set_t = @splat(0);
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
    var confirmed: std.os.linux.cpu_set_t = undefined;
    const checked = std.os.linux.sched_getaffinity(0, @sizeOf(@TypeOf(confirmed)), &confirmed);
    if (std.os.linux.errno(checked) != .SUCCESS or !std.mem.eql(usize, &chosen, &confirmed))
        return error.AffinityVerificationFailed;
    const record = try std.fmt.allocPrint(a, "cpu={d}\nargv0={s}\nworking_directory=project_root\nenvironment=inherited_identically\n", .{ cpu, args[2] });
    try std.Io.Dir.cwd().writeFile(init.io, .{ .sub_path = "evidence/launcher-environment.txt", .data = record });
    if (init.minimal.environ.getPosix("ZIBRA_TEST_STDIN")) |input| {
        const file = try std.Io.Dir.cwd().openFile(init.io, input, .{});
        defer file.close(init.io);
        if (std.os.linux.errno(std.os.linux.dup2(file.handle, 0)) != .SUCCESS)
            return error.StdinRedirectionFailed;
    }
    if (init.minimal.environ.getPosix("ZIBRA_TEST_STDOUT_FULL") != null) {
        const full = try std.Io.Dir.cwd().openFile(init.io, "/dev/full", .{ .mode = .write_only });
        defer full.close(init.io);
        if (std.os.linux.errno(std.os.linux.dup2(full.handle, 1)) != .SUCCESS)
            return error.StdoutRedirectionFailed;
    }
    const path = try a.dupeSentinel(u8, args[1], 0);
    const argv = try a.allocSentinel(?[*:0]const u8, args.len - 2, null);
    for (args[2..], argv) |arg, *slot| slot.* = (try a.dupeSentinel(u8, arg, 0)).ptr;
    const rc = std.os.linux.execve(path, argv.ptr, init.minimal.environ.block.slice.ptr);
    std.debug.print("execve failed: {d}\n", .{rc});
    std.process.exit(125);
}
