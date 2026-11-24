// SPDX-License-Identifier: Apache-2.0

//! Optional external-corpus comparison; no repository-specific dependencies.
const std = @import("std");
pub fn main(init: std.process.Init) !void {
    const a = init.arena.allocator();
    const args = try init.minimal.args.toSlice(a);
    if (args.len != 5) return error.UsageCompareOriginalTranslatedSourceDirectoryReport;
    var dir = try std.Io.Dir.cwd().openDir(init.io, args[3], .{ .iterate = true });
    defer dir.close(init.io);
    var walk = try dir.walk(a);
    defer walk.deinit();
    var files: std.ArrayList([]const u8) = .empty;
    while (try walk.next(init.io)) |entry| {
        if (entry.kind != .file or !std.mem.endsWith(u8, entry.path, ".zig") or
            std.mem.endsWith(u8, entry.path, "tests.zig")) continue;
        try files.append(a, try std.fmt.allocPrint(a, "{s}/{s}", .{ args[3], entry.path }));
    }
    std.mem.sort([]const u8, files.items, {}, less);
    var report = try std.Io.Dir.cwd().createFile(init.io, args[4], .{});
    defer report.close(init.io);
    var buffer: [4096]u8 = undefined;
    var output = report.writer(init.io, &buffer);
    try output.interface.writeAll("file\tpattern\tmatch\tstdout_sha256\n");
    var failures: usize = 0;
    var cases: usize = 0;
    for (files.items) |path| for (patterns) |pattern| {
        const original = try std.process.run(init.gpa, init.io, .{
            .argv = &.{ args[1], "-json", "-pe", pattern, path },
            .stdout_limit = .limited(4 * 1024 * 1024),
            .stderr_limit = .limited(1024 * 1024),
        });
        defer init.gpa.free(original.stdout);
        defer init.gpa.free(original.stderr);
        const translated = try std.process.run(init.gpa, init.io, .{
            .argv = &.{ args[2], "-json", "-pe", pattern, path },
            .stdout_limit = .limited(4 * 1024 * 1024),
            .stderr_limit = .limited(1024 * 1024),
        });
        defer init.gpa.free(translated.stdout);
        defer init.gpa.free(translated.stderr);
        const same = std.meta.eql(original.term, translated.term) and
            std.mem.eql(u8, original.stdout, translated.stdout) and
            std.mem.eql(u8, original.stderr, translated.stderr);
        var hash: [32]u8 = undefined;
        std.crypto.hash.sha2.Sha256.hash(original.stdout, &hash, .{});
        try output.interface.print("{s}\t{s}\t{}\t{x}\n", .{ path, pattern, same, &hash });
        cases += 1;
        if (!same) failures += 1;
    };
    try output.interface.print("# files={d} cases={d} mismatches={d}\n", .{ files.items.len, cases, failures });
    try output.interface.flush();
    if (failures != 0) return error.DifferentialMismatch;
    std.debug.print("{d} files, {d} exact comparisons passed.\n", .{ files.items.len, cases });
}

fn less(_: void, left: []const u8, right: []const u8) bool {
    return std.mem.lessThan(u8, left, right);
}
const patterns = [_][]const u8{
    "goto",   "setjmp", "longjmp",         "while",            "page_allocator",   "c_allocator",       "malloc (", "realloc (",
    "free (", "fn (",   "assert ( true )", "assert ( false )", "require ( true )", "require ( false )",
};
