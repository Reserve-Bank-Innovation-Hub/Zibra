// SPDX-License-Identifier: Apache-2.0

//! Optional external-corpus comparison; no repository-specific dependencies.
//! Compares the original and translated binaries on pattern queries and writes
//! a TSV report. Behavior is intentionally identical to the prior version.
const std = @import("std");
const IO = std.Io;
const assert = std.debug.assert;

const max_stdout = 4 * 1024 * 1024;
const max_stderr = 1024 * 1024;

/// Patterns matched against every discovered `.zig` source file.
const patterns = [_][]const u8{
    "goto",             "setjmp",            "longjmp",         "while",
    "page_allocator",   "c_allocator",       "malloc (",        "realloc (",
    "free (",           "fn (",              "assert ( true )", "assert ( false )",
    "require ( true )", "require ( false )",
};

pub fn main(init: std.process.Init) !void {
    const arena = init.arena.allocator();
    const args = try init.minimal.args.toSlice(arena);
    if (args.len != 5) return error.UsageCompareOriginalTranslatedSourceDirectoryReport;
    const original = args[1];
    const translated = args[2];
    const directory = args[3];
    const report_path = args[4];

    const files = try collect_files(arena, init.io, directory);
    defer arena.free(files);

    var report = try IO.Dir.cwd().createFile(init.io, report_path, .{});
    defer report.close(init.io);
    var buffer: [4096]u8 = undefined;
    var output = report.writer(init.io, &buffer);
    try output.interface.writeAll("file\tpattern\tmatch\tstdout_sha256\n");

    var mismatches: usize = 0;
    for (files) |path| {
        for (patterns) |pattern| {
            const result = try compare_one(init, original, translated, path, pattern);
            try output.interface.print("{s}\t{s}\t{}\t{x}\n", .{
                path, pattern, result.same, &result.hash,
            });
            if (!result.same) mismatches += 1;
        }
    }
    try output.interface.print(
        "# files={d} cases={d} mismatches={d}\n",
        .{ files.len, files.len * patterns.len, mismatches },
    );
    try output.interface.flush();
    if (mismatches != 0) return error.DifferentialMismatch;
    std.debug.print("{d} files, {d} exact comparisons passed.\n", .{
        files.len, files.len * patterns.len,
    });
}

/// Collects all `.zig` files under `directory`, excluding `tests.zig`, sorted.
fn collect_files(arena: std.mem.Allocator, io: IO, directory: []const u8) ![][]const u8 {
    assert(directory.len <= 64 * 1024 * 1024);
    assert(directory.len > 0);
    var dir = try IO.Dir.cwd().openDir(io, directory, .{ .iterate = true });
    defer dir.close(io);
    var walk = try dir.walk(arena);
    defer walk.deinit();
    var files: std.ArrayList([]const u8) = .empty;
    while (try walk.next(io)) |entry| {
        if (entry.kind != .file) continue;
        if (!std.mem.endsWith(u8, entry.path, ".zig")) continue;
        if (std.mem.endsWith(u8, entry.path, "tests.zig")) continue;
        const full = try std.fmt.allocPrint(arena, "{s}/{s}", .{ directory, entry.path });
        try files.append(arena, full);
    }
    std.mem.sort([]const u8, files.items, {}, less);
    return files.toOwnedSlice(arena);
}

/// One comparison: byte equality plus the SHA-256 of the original stdout.
const Comparison = struct { same: bool, hash: [32]u8 };

/// Runs one pattern query against both binaries and reports byte equality.
fn compare_one(
    init: std.process.Init,
    original: []const u8,
    translated: []const u8,
    path: []const u8,
    pattern: []const u8,
) !Comparison {
    assert(original.len <= 64 * 1024 * 1024);
    assert(path.len > 0 and pattern.len > 0);
    const left = try run_query(init, original, pattern, path);
    defer init.gpa.free(left.stdout);
    defer init.gpa.free(left.stderr);
    const right = try run_query(init, translated, pattern, path);
    defer init.gpa.free(right.stdout);
    defer init.gpa.free(right.stderr);
    var hash: [32]u8 = undefined;
    std.crypto.hash.sha2.Sha256.hash(left.stdout, &hash, .{});
    return .{
        .same = std.meta.eql(left.term, right.term) and
            std.mem.eql(u8, left.stdout, right.stdout) and
            std.mem.eql(u8, left.stderr, right.stderr),
        .hash = hash,
    };
}

/// Runs one binary with the fixed pattern-query arguments used by the report.
fn run_query(
    init: std.process.Init,
    executable: []const u8,
    pattern: []const u8,
    path: []const u8,
) !std.process.RunResult {
    assert(executable.len <= 64 * 1024 * 1024);
    assert(executable.len <= 64 * 1024 * 1024);
    const argv = [_][]const u8{ executable, "-json", "-pe", pattern, path };
    return std.process.run(init.gpa, init.io, .{
        .argv = &argv,
        .stdout_limit = .limited(max_stdout),
        .stderr_limit = .limited(max_stderr),
    });
}

fn less(_: void, left: []const u8, right: []const u8) bool {
    assert(left.len <= 64 * 1024 * 1024);
    assert(left.len <= 64 * 1024 * 1024);
    return std.mem.lessThan(u8, left, right);
}
