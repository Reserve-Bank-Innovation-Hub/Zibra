// SPDX-License-Identifier: Apache-2.0

//! Test-only scheduling hooks preserve each original worker body unchanged.
const std = @import("std");
const paths = @import("paths");
test "forced worker assignments preserve both output orders and empty-worker data loss" {
    const a = std.testing.allocator;
    const io = std.testing.io;
    var environment = try std.testing.environ.createMap(a);
    defer environment.deinit();
    try environment.put("ZIBRA_TRACE_QUIET", "1");
    for ([_][]const u8{ "0", "1", "2", "3" }) |schedule| {
        try environment.put("ZIBRA_SCHEDULE", schedule);
        for (0..5) |iteration| {
            const original = try execute(a, io, paths.reference, &environment);
            defer a.free(original.stdout);
            defer a.free(original.stderr);
            const translated = try execute(a, io, paths.candidate, &environment);
            defer a.free(translated.stdout);
            defer a.free(translated.stderr);
            const equal = std.meta.eql(original.term, translated.term) and
                std.mem.eql(u8, original.stdout, translated.stdout) and
                std.mem.eql(u8, original.stderr, translated.stderr);
            const stem = try std.fmt.allocPrint(a, "evidence/schedule-{s}-{d}", .{ schedule, iteration });
            defer a.free(stem);
            const status = try std.fmt.allocPrint(a, "original={f}\ntranslated={f}\nmatch={}\n", .{ original.term, translated.term, equal });
            defer a.free(status);
            const records = [_]struct { suffix: []const u8, bytes: []const u8 }{
                .{ .suffix = "original.stdout", .bytes = original.stdout },
                .{ .suffix = "original.stderr", .bytes = original.stderr },
                .{ .suffix = "candidate.stdout", .bytes = translated.stdout },
                .{ .suffix = "candidate.stderr", .bytes = translated.stderr },
                .{ .suffix = "status", .bytes = status },
            };
            for (records) |record| {
                const path = try std.fmt.allocPrint(a, "{s}.{s}", .{ stem, record.suffix });
                defer a.free(path);
                try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = path, .data = record.bytes });
            }
            try std.testing.expect(equal);
            try std.testing.expectEqual(std.process.Child.Term{ .exited = 0 }, original.term);
            if (std.mem.eql(u8, schedule, "1")) {
                try std.testing.expectEqualStrings("", original.stdout);
                try std.testing.expectEqualStrings("error: no tokens\nerror: no tokens\n", original.stderr);
            } else {
                const first = std.mem.indexOf(u8, original.stdout, "12  return 0").?;
                const second = std.mem.indexOf(u8, original.stdout, "112  return NULL").?;
                try std.testing.expect(if (std.mem.eql(u8, schedule, "2")) second < first else first < second);
            }
        }
    }
}

fn execute(a: std.mem.Allocator, io: std.Io, exe: []const u8, env: *const std.process.Environ.Map) !std.process.RunResult {
    return std.process.run(a, io, .{
        .argv = &.{ paths.launcher, exe, "cobra", "-n", "-N2", "-c", "m return; p", "upstream/src/cobra_sym.c", "upstream/src/cobra_stub.c" },
        .environ_map = env,
        .stdout_limit = .limited(1024 * 1024),
        .stderr_limit = .limited(1024 * 1024),
        .timeout = .{ .duration = .{ .raw = .fromSeconds(20), .clock = .awake } },
    });
}
