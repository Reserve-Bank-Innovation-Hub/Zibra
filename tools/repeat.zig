// SPDX-License-Identifier: Apache-2.0

//! Controlled repeated comparisons; Zig 0.17.1 development tool.
const std = @import("std");
const assert = std.debug.assert;

const output_bytes_max = 16 * 1024 * 1024;
/// Room for one rendered child termination status.
const term_text_max = 64;

/// Command-line roles: label, launcher, reference, candidate, count, single CPU.
const Options = struct {
    label: []const u8,
    launcher: []const u8,
    reference: []const u8,
    candidate: []const u8,
    count: usize,
    single_cpu: []const u8,
};

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const allocator = init.arena.allocator();
    const args = try init.minimal.args.toSlice(allocator);
    assert(args.len > 0);
    if (args.len != 7) return error.UsageRepeatLabelLauncherReferenceCandidateCountSingleCpu;
    const options = Options{
        .label = args[1],
        .launcher = args[2],
        .reference = args[3],
        .candidate = args[4],
        .count = try std.fmt.parseInt(usize, args[5], 10),
        .single_cpu = args[6],
    };
    if (std.mem.eql(u8, options.single_cpu, "1")) try pin_single_cpu();
    var report: std.ArrayList(u8) = .empty;
    var mismatches: usize = 0;
    // The count is the caller's explicit bound on the number of comparisons.
    for (0..options.count) |iteration| {
        const same = try compare_once(io, allocator, options, iteration, &report);
        if (!same) mismatches += 1;
    }
    assert(mismatches <= options.count);
    try report.print(allocator, "cases={d} mismatches={d} single_cpu={s}\n", .{
        options.count, mismatches, options.single_cpu,
    });
    const path = try std.fmt.allocPrint(allocator, "docs/evidence/repeat-{s}.tsv", .{options.label});
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = path, .data = report.items });
    std.debug.print("{s}: {d}/{d} mismatches\n", .{ options.label, mismatches, options.count });
}

/// Restricts this process (and the children it starts) to its first permitted CPU.
fn pin_single_cpu() !void {
    var available: std.os.linux.cpu_set_t = undefined;
    const result = std.os.linux.sched_getaffinity(0, @sizeOf(@TypeOf(available)), &available);
    if (std.os.linux.errno(result) != .SUCCESS) return error.AffinityReadFailed;
    var chosen: std.os.linux.cpu_set_t = @splat(0);
    for (available, 0..) |word, i| {
        if (word == 0) continue;
        chosen[i] = @as(usize, 1) << @intCast(@ctz(word));
        break;
    }
    var chosen_count: usize = 0;
    for (chosen, available) |word, permitted| {
        assert(word & ~permitted == 0);
        chosen_count += @popCount(word);
    }
    assert(chosen_count <= 1);
    try std.os.linux.sched_setaffinity(0, &chosen);
}

/// Renders a child termination status in the wording the report has always used.
fn format_term(buffer: []u8, term: std.process.Child.Term) ![]const u8 {
    const prefix = "process.Child.Term{{ .";
    return switch (term) {
        .exited => |code| std.fmt.bufPrint(buffer, prefix ++ "Exited = {d} }}", .{code}),
        .signal => |sig| std.fmt.bufPrint(buffer, prefix ++ "Signal = {d} }}", .{
            @backingInt(sig),
        }),
        .stopped => |sig| std.fmt.bufPrint(buffer, prefix ++ "Stopped = {d} }}", .{
            @backingInt(sig),
        }),
        .unknown => |code| std.fmt.bufPrint(buffer, prefix ++ "Unknown = {d} }}", .{code}),
    };
}

/// Runs the reference and the candidate once each, saves their output, and
/// appends one report row. Returns whether status and output were identical.
fn compare_once(
    io: std.Io,
    allocator: std.mem.Allocator,
    options: Options,
    iteration: usize,
    report: *std.ArrayList(u8),
) !bool {
    assert(iteration < options.count);
    const report_len_before = report.items.len;
    var results: [2]std.process.RunResult = undefined;
    for ([_][]const u8{ options.reference, options.candidate }, 0..) |exe, side| {
        const argv = [_][]const u8{
            options.launcher,
            exe,
            "cobra",
            "-n",
            "-N2",
            "-c",
            "m return; p",
            "reference/upstream/src/cobra_sym.c",
            "reference/upstream/src/cobra_stub.c",
        };
        results[side] = try std.process.run(allocator, io, .{
            .argv = &argv,
            .stdout_limit = .limited(output_bytes_max),
            .stderr_limit = .limited(output_bytes_max),
        });
        const kind = if (side == 0) "original" else "candidate";
        const stem = try std.fmt.allocPrint(allocator, "docs/evidence/repeat-{s}-{d}.{s}", .{
            options.label, iteration, kind,
        });
        try write_output(io, allocator, stem, ".stdout", results[side].stdout);
        try write_output(io, allocator, stem, ".stderr", results[side].stderr);
    }
    const same = std.meta.eql(results[0].term, results[1].term) and
        std.mem.eql(u8, results[0].stdout, results[1].stdout) and
        std.mem.eql(u8, results[0].stderr, results[1].stderr);
    var original_buffer: [term_text_max]u8 = undefined;
    var candidate_buffer: [term_text_max]u8 = undefined;
    const original = try format_term(&original_buffer, results[0].term);
    const candidate = try format_term(&candidate_buffer, results[1].term);
    try report.print(allocator, "{d}\t{}\t{s}\t{s}\t{d}\t{d}\n", .{
        iteration,
        same,
        original,
        candidate,
        results[0].stdout.len,
        results[1].stdout.len,
    });
    assert(report.items.len > report_len_before);
    return same;
}

fn write_output(
    io: std.Io,
    allocator: std.mem.Allocator,
    stem: []const u8,
    extension: []const u8,
    data: []const u8,
) !void {
    assert(std.mem.startsWith(u8, stem, "docs/evidence/repeat-"));
    const path = try std.mem.concat(allocator, u8, &.{ stem, extension });
    assert(std.mem.endsWith(u8, path, extension));
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = path, .data = data });
}
