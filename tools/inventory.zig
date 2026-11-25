// SPDX-License-Identifier: Apache-2.0

//! Source and artifact inventory. Run with Zig 0.14.1 from the project root.
const std = @import("std");
const assert = std.debug.assert;

/// Totals reported after the manifest is written.
const Totals = struct { bytes: u64 = 0, c_files: usize = 0, zig_files: usize = 0 };

pub fn main() !void {
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    const allocator = arena.allocator();
    const args = try std.process.argsAlloc(allocator);
    assert(args.len > 0);
    if (args.len < 3) return error.UsageInventoryManifestRootPaths;
    const manifest_path = args[1];
    const files = try collect_files(allocator, args[2..]);
    std.mem.sort([]const u8, files, {}, less);
    var manifest = std.ArrayList(u8).init(allocator);
    var listing = std.ArrayList(u8).init(allocator);
    var totals = Totals{};
    var previous: ?[]const u8 = null;
    for (files) |path| {
        if (previous) |last| if (std.mem.eql(u8, path, last)) return error.DuplicateInput;
        if (previous) |last| assert(less({}, last, path));
        previous = path;
        if (std.mem.indexOfAny(u8, path, "\r\n") != null) return error.UnsafeManifestPath;
        const bytes_before = totals.bytes;
        const digest = try hash_file(path, &totals.bytes);
        assert(totals.bytes >= bytes_before);
        try manifest.writer().print("{s}  {s}\n", .{ std.fmt.fmtSliceHexLower(&digest), path });
        try listing.writer().print("{s}\n", .{path});
        if (std.mem.endsWith(u8, path, ".c")) totals.c_files += 1;
        if (std.mem.endsWith(u8, path, ".zig")) totals.zig_files += 1;
    }
    assert(totals.c_files + totals.zig_files <= files.len);
    try std.fs.cwd().writeFile(.{ .sub_path = manifest_path, .data = manifest.items });
    try std.fs.cwd().writeFile(.{
        .sub_path = try std.fmt.allocPrint(allocator, "{s}.paths", .{manifest_path}),
        .data = listing.items,
    });
    std.debug.print("{s}: {d} files, {d} bytes, {d} C files, {d} Zig files\n", .{
        manifest_path, files.len, totals.bytes, totals.c_files, totals.zig_files,
    });
}

/// Expands each root into itself (a file) or every regular file below it
/// (a directory), skipping repository and build metadata.
fn collect_files(allocator: std.mem.Allocator, roots: []const []const u8) ![][]const u8 {
    assert(roots.len > 0);
    var files = std.ArrayList([]const u8).init(allocator);
    for (roots) |root| {
        const stat = try std.fs.cwd().statFile(root);
        if (stat.kind == .file) {
            try files.append(root);
            continue;
        }
        var dir = try std.fs.cwd().openDir(root, .{ .iterate = true });
        defer dir.close();
        var walk = try dir.walk(allocator);
        defer walk.deinit();
        while (try walk.next()) |entry| {
            if (ignored(entry.path)) continue;
            if (entry.kind == .sym_link) return error.SourceSymlinkNeedsExplicitHandling;
            if (entry.kind != .file) continue;
            const path = try std.fmt.allocPrint(allocator, "{s}/{s}", .{ root, entry.path });
            assert(std.mem.startsWith(u8, path, root));
            try files.append(path);
        }
    }
    return files.items;
}

/// Returns the SHA-256 of the file at `path` and adds its length to `byte_count`.
fn hash_file(path: []const u8, byte_count: *u64) ![32]u8 {
    assert(path.len > 0);
    var file = try std.fs.cwd().openFile(path, .{});
    defer file.close();
    var hash = std.crypto.hash.sha2.Sha256.init(.{});
    var buffer: [65536]u8 = undefined;
    // Each read before end of file consumes at least one byte, so the loop runs
    // at most (file length + 1) times; a file grown during the read extends it.
    while (true) {
        const length = try file.read(&buffer);
        assert(length <= buffer.len);
        if (length == 0) break;
        byte_count.* += length;
        hash.update(buffer[0..length]);
    }
    return hash.finalResult();
}

fn less(_: void, left: []const u8, right: []const u8) bool {
    assert(left.len <= 64 * 1024 * 1024);
    assert(left.len <= 64 * 1024 * 1024);
    return std.mem.lessThan(u8, left, right);
}

fn ignored(path: []const u8) bool {
    assert(path.len <= 64 * 1024 * 1024);
    assert(path.len <= 64 * 1024 * 1024);
    var parts = std.mem.splitScalar(u8, path, '/');
    while (parts.next()) |part| {
        if (std.mem.eql(u8, part, ".git") or std.mem.eql(u8, part, ".zig-cache") or
            std.mem.eql(u8, part, "zig-out")) return true;
    }
    return false;
}
