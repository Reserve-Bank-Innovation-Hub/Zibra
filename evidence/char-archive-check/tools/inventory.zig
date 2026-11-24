//! Source and artifact inventory. Run with Zig 0.14.1 from the project root.
const std = @import("std");

pub fn main() !void {
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    const a = arena.allocator();
    const args = try std.process.argsAlloc(a);
    if (args.len < 3) return error.UsageInventoryManifestRootPaths;
    var files = std.ArrayList([]const u8).init(a);
    for (args[2..]) |root| {
        const stat = try std.fs.cwd().statFile(root);
        if (stat.kind == .file) {
            try files.append(root);
            continue;
        }
        var dir = try std.fs.cwd().openDir(root, .{ .iterate = true });
        defer dir.close();
        var walk = try dir.walk(a);
        defer walk.deinit();
        while (try walk.next()) |entry| {
            if (ignored(entry.path)) continue;
            if (entry.kind == .sym_link) return error.SourceSymlinkNeedsExplicitHandling;
            if (entry.kind != .file) continue;
            try files.append(try std.fmt.allocPrint(a, "{s}/{s}", .{ root, entry.path }));
        }
    }
    std.mem.sort([]const u8, files.items, {}, less);
    var manifest = std.ArrayList(u8).init(a);
    var listing = std.ArrayList(u8).init(a);
    var byte_count: u64 = 0;
    var c_count: usize = 0;
    var zig_count: usize = 0;
    var previous: ?[]const u8 = null;
    for (files.items) |path| {
        if (previous) |last| if (std.mem.eql(u8, path, last)) return error.DuplicateInput;
        previous = path;
        if (std.mem.indexOfAny(u8, path, "\r\n") != null) return error.UnsafeManifestPath;
        var file = try std.fs.cwd().openFile(path, .{});
        defer file.close();
        var hash = std.crypto.hash.sha2.Sha256.init(.{});
        var buffer: [65536]u8 = undefined;
        while (true) {
            const length = try file.read(&buffer);
            if (length == 0) break;
            byte_count += length;
            hash.update(buffer[0..length]);
        }
        const digest = hash.finalResult();
        try manifest.writer().print("{s}  {s}\n", .{ std.fmt.fmtSliceHexLower(&digest), path });
        try listing.writer().print("{s}\n", .{path});
        if (std.mem.endsWith(u8, path, ".c")) c_count += 1;
        if (std.mem.endsWith(u8, path, ".zig")) zig_count += 1;
    }
    try std.fs.cwd().writeFile(.{ .sub_path = args[1], .data = manifest.items });
    try std.fs.cwd().writeFile(.{
        .sub_path = try std.fmt.allocPrint(a, "{s}.paths", .{args[1]}),
        .data = listing.items,
    });
    std.debug.print("{s}: {d} files, {d} bytes, {d} C files, {d} Zig files\n", .{
        args[1], files.items.len, byte_count, c_count, zig_count,
    });
}

fn less(_: void, left: []const u8, right: []const u8) bool {
    return std.mem.lessThan(u8, left, right);
}

fn ignored(path: []const u8) bool {
    var parts = std.mem.splitScalar(u8, path, '/');
    while (parts.next()) |part| {
        if (std.mem.eql(u8, part, ".git") or std.mem.eql(u8, part, ".zig-cache") or
            std.mem.eql(u8, part, "zig-out")) return true;
    }
    return false;
}
