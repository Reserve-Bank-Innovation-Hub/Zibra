// SPDX-License-Identifier: Apache-2.0

//! Test-only scheduling hooks preserve each original worker body unchanged.
const std = @import("std");
const paths = @import("paths");
const assert = std.debug.assert;

const schedules = [_][]const u8{ "0", "1", "2", "3" };
const iterations = 5;

/// Runs one program with the fixed forced-schedule arguments.
fn execute(
    a: std.mem.Allocator,
    io: std.Io,
    exe: []const u8,
    env: *const std.process.Environ.Map,
) !std.process.RunResult {
    assert(exe.len <= 64 * 1024 * 1024);
    assert(exe.len <= 64 * 1024 * 1024);
    const argv = [_][]const u8{
        paths.launcher,
        exe,
        "cobra",
        "-n",
        "-N2",
        "-c",
        "m return; p",
        "upstream/src/cobra_sym.c",
        "upstream/src/cobra_stub.c",
    };
    return std.process.run(a, io, .{
        .argv = &argv,
        .environ_map = env,
        .stdout_limit = .limited(1024 * 1024),
        .stderr_limit = .limited(1024 * 1024),
        .timeout = .{ .duration = .{ .raw = .fromSeconds(20), .clock = .awake } },
    });
}

/// Byte-for-byte equality of termination, stdout and stderr.
fn equal_observations(left: std.process.RunResult, right: std.process.RunResult) bool {
    return std.meta.eql(left.term, right.term) and
        std.mem.eql(u8, left.stdout, right.stdout) and
        std.mem.eql(u8, left.stderr, right.stderr);
}

/// Writes the original/candidate captures and the status record for one case.
fn write_records(
    a: std.mem.Allocator,
    io: std.Io,
    stem: []const u8,
    original: std.process.RunResult,
    translated: std.process.RunResult,
    equal: bool,
) !void {
    assert(stem.len <= 64 * 1024 * 1024);
    assert(stem.len <= 64 * 1024 * 1024);
    const status = try std.fmt.allocPrint(
        a,
        "original={f}\ntranslated={f}\nmatch={}\n",
        .{ original.term, translated.term, equal },
    );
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
}

/// Checks the exact expected outcome for one forced schedule.
fn check_outcome(schedule: []const u8, original: std.process.RunResult) !void {
    assert(schedule.len <= 64 * 1024 * 1024);
    try std.testing.expectEqual(std.process.Child.Term{ .exited = 0 }, original.term);
    if (std.mem.eql(u8, schedule, "1")) {
        // Worker 0 receives no files: the upstream token-list merge loses all
        // tokens. This is a deliberately preserved upstream defect.
        try std.testing.expectEqualStrings("", original.stdout);
        try std.testing.expectEqualStrings(
            "error: no tokens\nerror: no tokens\n",
            original.stderr,
        );
        return;
    }
    const first = std.mem.indexOf(u8, original.stdout, "12  return 0") orelse
        return error.MissingFirstOrder;
    const second = std.mem.indexOf(u8, original.stdout, "112  return NULL") orelse
        return error.MissingSecondOrder;
    try std.testing.expect(if (std.mem.eql(u8, schedule, "2")) second < first else first < second);
}

test "forced worker assignments preserve both output orders and empty-worker data loss" {
    const a = std.testing.allocator;
    const io = std.testing.io;
    var environment = try std.testing.environ.createMap(a);
    defer environment.deinit();
    try environment.put("ZIBRA_TRACE_QUIET", "1");
    for (schedules) |schedule| {
        try environment.put("ZIBRA_SCHEDULE", schedule);
        for (0..iterations) |iteration| {
            const original = try execute(a, io, paths.reference, &environment);
            defer a.free(original.stdout);
            defer a.free(original.stderr);
            const translated = try execute(a, io, paths.candidate, &environment);
            defer a.free(translated.stdout);
            defer a.free(translated.stderr);
            const equal = equal_observations(original, translated);
            const stem = try std.fmt.allocPrint(
                a,
                "evidence/schedule-{s}-{d}",
                .{ schedule, iteration },
            );
            defer a.free(stem);
            try write_records(a, io, stem, original, translated, equal);
            try std.testing.expect(equal);
            try check_outcome(schedule, original);
        }
    }
    assert(schedules.len == 4);
}
