// SPDX-License-Identifier: Apache-2.0

//! Source and artifact inventory. Run with Zig 0.17.1 from the project root.
const std = @import("std");
const assert = std.debug.assert;

/// Totals reported after the manifest is written.
const Totals = struct { bytes: u64 = 0, c_files: usize = 0, zig_files: usize = 0 };

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const allocator = init.arena.allocator();
    const args = try init.minimal.args.toSlice(allocator);
    assert(args.len > 0);
    if (args.len < 3) return error.UsageInventoryManifestRootPaths;
    const manifest_path = args[1];
    const files = try collect_files(io, allocator, args[2..]);
    std.mem.sort([]const u8, files, {}, less);
    var manifest: std.ArrayList(u8) = .empty;
    var listing: std.ArrayList(u8) = .empty;
    var totals = Totals{};
    var previous: ?[]const u8 = null;
    for (files) |path| {
        if (previous) |last| if (std.mem.eql(u8, path, last)) return error.DuplicateInput;
        if (previous) |last| assert(less({}, last, path));
        previous = path;
        if (std.mem.findAny(u8, path, "\r\n") != null) return error.UnsafeManifestPath;
        const bytes_before = totals.bytes;
        const digest = try hash_file(io, path, &totals.bytes);
        assert(totals.bytes >= bytes_before);
        const hex = std.fmt.bytesToHex(digest, .lower);
        try manifest.print(allocator, "{s}  {s}\n", .{ hex, path });
        try listing.print(allocator, "{s}\n", .{path});
        if (std.mem.endsWith(u8, path, ".c")) totals.c_files += 1;
        if (std.mem.endsWith(u8, path, ".zig")) totals.zig_files += 1;
    }
    assert(totals.c_files + totals.zig_files <= files.len);
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = manifest_path, .data = manifest.items });
    const paths_path = try std.fmt.allocPrint(allocator, "{s}.paths", .{manifest_path});
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = paths_path, .data = listing.items });
    std.debug.print("{s}: {d} files, {d} bytes, {d} C files, {d} Zig files\n", .{
        manifest_path, files.len, totals.bytes, totals.c_files, totals.zig_files,
    });
}

/// Expands each root into itself (a file) or every regular file below it
/// (a directory), skipping repository and build metadata.
fn collect_files(
    io: std.Io,
    allocator: std.mem.Allocator,
    roots: []const []const u8,
) ![][]const u8 {
    assert(roots.len > 0);
    var files: std.ArrayList([]const u8) = .empty;
    for (roots) |root| {
        const stat = try std.Io.Dir.cwd().statFile(io, root, .{});
        if (stat.kind == .file) {
            try files.append(allocator, root);
            continue;
        }
        var dir = try std.Io.Dir.cwd().openDir(io, root, .{ .iterate = true });
        defer dir.close(io);
        var walk = try dir.walk(allocator);
        defer walk.deinit();
        while (try walk.next(io)) |entry| {
            if (ignored(entry.path)) continue;
            if (entry.kind == .sym_link) return error.SourceSymlinkNeedsExplicitHandling;
            if (entry.kind != .file) continue;
            const path = try std.fmt.allocPrint(allocator, "{s}/{s}", .{ root, entry.path });
            assert(std.mem.startsWith(u8, path, root));
            try files.append(allocator, path);
        }
    }
    return files.items;
}

/// Returns the SHA-256 of the file at `path` and adds its length to `byte_count`.
fn hash_file(io: std.Io, path: []const u8, byte_count: *u64) ![32]u8 {
    assert(path.len > 0);
    var file = try std.Io.Dir.cwd().openFile(io, path, .{});
    defer file.close(io);
    var hash = std.crypto.hash.sha2.Sha256.init(.{});
    var buffer: [65536]u8 = undefined;
    var file_reader = file.reader(io, &.{});
    const reader = &file_reader.interface;
    // Each read before end of file consumes at least one byte, so the loop runs
    // at most (file length + 1) times; a file grown during the read extends it.
    while (true) {
        const length = reader.readSliceShort(&buffer) catch return file_reader.err.?;
        assert(length <= buffer.len);
        if (length == 0) break;
        byte_count.* += length;
        hash.update(buffer[0..length]);
    }
    return hash.finalResult();
}

fn less(_: void, left: []const u8, right: []const u8) bool {
    assert(left.len <= 64 * 1024 * 1024);
    return std.mem.lessThan(u8, left, right);
}

fn ignored(path: []const u8) bool {
    assert(path.len <= 64 * 1024 * 1024);
    var parts = std.mem.splitScalar(u8, path, '/');
    while (parts.next()) |part| {
        if (std.mem.eql(u8, part, ".git") or std.mem.eql(u8, part, ".zig-cache") or
            std.mem.eql(u8, part, "zig-out")) return true;
    }
    return false;
}
