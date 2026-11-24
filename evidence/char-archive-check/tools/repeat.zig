//! Controlled repeated comparisons; Zig 0.14.1 development tool.
const std = @import("std");
pub fn main() !void {
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    const a = arena.allocator();
    const args = try std.process.argsAlloc(a);
    if (args.len != 7) return error.UsageRepeatLabelLauncherReferenceCandidateCountSingleCpu;
    const count = try std.fmt.parseInt(usize, args[5], 10);
    if (std.mem.eql(u8, args[6], "1")) {
        var available: std.os.linux.cpu_set_t = undefined;
        const result = std.os.linux.sched_getaffinity(0, @sizeOf(@TypeOf(available)), &available);
        if (std.os.linux.E.init(result) != .SUCCESS) return error.AffinityReadFailed;
        var chosen: std.os.linux.cpu_set_t = @splat(0);
        for (available, 0..) |word, i| {
            if (word == 0) continue;
            chosen[i] = @as(usize, 1) << @intCast(@ctz(word));
            break;
        }
        try std.os.linux.sched_setaffinity(0, &chosen);
    }
    var report = std.ArrayList(u8).init(a);
    var mismatches: usize = 0;
    for (0..count) |iteration| {
        var results: [2]std.process.Child.RunResult = undefined;
        for ([_][]const u8{ args[3], args[4] }, 0..) |exe, side| {
            results[side] = try std.process.Child.run(.{ .allocator = a, .argv = &.{
                args[2],                    exe,                         "cobra", "-n", "-N2", "-c", "m return; p",
                "upstream/src/cobra_sym.c", "upstream/src/cobra_stub.c",
            }, .max_output_bytes = 16 * 1024 * 1024 });
            const kind = if (side == 0) "original" else "candidate";
            const stem = try std.fmt.allocPrint(a, "evidence/repeat-{s}-{d}.{s}", .{ args[1], iteration, kind });
            try std.fs.cwd().writeFile(.{ .sub_path = try std.mem.concat(a, u8, &.{ stem, ".stdout" }), .data = results[side].stdout });
            try std.fs.cwd().writeFile(.{ .sub_path = try std.mem.concat(a, u8, &.{ stem, ".stderr" }), .data = results[side].stderr });
        }
        const same = std.meta.eql(results[0].term, results[1].term) and
            std.mem.eql(u8, results[0].stdout, results[1].stdout) and
            std.mem.eql(u8, results[0].stderr, results[1].stderr);
        try report.writer().print("{d}\t{}\t{any}\t{any}\t{d}\t{d}\n", .{
            iteration, same, results[0].term, results[1].term, results[0].stdout.len, results[1].stdout.len,
        });
        if (!same) mismatches += 1;
    }
    try report.writer().print("cases={d} mismatches={d} single_cpu={s}\n", .{ count, mismatches, args[6] });
    const path = try std.fmt.allocPrint(a, "evidence/repeat-{s}.tsv", .{args[1]});
    try std.fs.cwd().writeFile(.{ .sub_path = path, .data = report.items });
    std.debug.print("{s}: {d}/{d} mismatches\n", .{ args[1], mismatches, count });
}
