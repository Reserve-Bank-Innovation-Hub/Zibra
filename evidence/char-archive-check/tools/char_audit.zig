//! Inventory plain-char numeric promotions in the pinned preprocessed C units.
//! Run with Zig 0.14.1; clang is used only to inspect the original C AST.
const std = @import("std");

pub fn main() !void {
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    const a = arena.allocator();
    const args = try std.process.argsAlloc(a);
    if (args.len != 2) return error.UsageCharAuditClang;
    var report = std.ArrayList(u8).init(a);
    try report.appendSlice("unit\tfunction\tcast\tdestination\tsource-expression\tparent-expression\n");
    var dir = try std.fs.cwd().openDir("upstream", .{ .iterate = true });
    defer dir.close();
    var paths = std.ArrayList([]const u8).init(a);
    var walk = try dir.walk(a);
    defer walk.deinit();
    while (try walk.next()) |entry| {
        if (entry.kind == .file and std.mem.endsWith(u8, entry.path, ".c")) try paths.append(try a.dupe(u8, entry.path));
    }
    std.mem.sort([]const u8, paths.items, {}, struct {
        fn less(_: void, left: []const u8, right: []const u8) bool {
            return std.mem.lessThan(u8, left, right);
        }
    }.less);
    for (paths.items) |path| {
        var unit = std.heap.ArenaAllocator.init(std.heap.page_allocator);
        defer unit.deinit();
        const u = unit.allocator();
        const prepared = try std.fmt.allocPrint(u, "intermediate/{s}", .{path});
        const source = try std.fs.cwd().readFileAlloc(u, prepared, 16 * 1024 * 1024);
        const command = try std.process.Child.run(.{ .allocator = u, .argv = &.{ args[1], "-target", "x86_64-linux-musl", "-std=c99", "-ffreestanding", "-Wno-everything", "-fsyntax-only", "-Xclang", "-ast-dump=json", prepared }, .max_output_bytes = 128 * 1024 * 1024 });
        if (command.term != .Exited or command.term.Exited != 0) return error.CParseFailed;
        const parsed = try std.json.parseFromSlice(std.json.Value, u, command.stdout, .{});
        try inspect(parsed.value, source, path, "", "", &report);
    }
    try std.fs.cwd().writeFile(.{ .sub_path = "evidence/plain-char-promotions.tsv", .data = report.items });
    std.debug.print("{d} units, {d} plain-char numeric promotions\n", .{ paths.items.len, std.mem.count(u8, report.items, "\n") - 1 });
}

fn inspect(node: std.json.Value, source: []const u8, path: []const u8, owner: []const u8, parent: []const u8, report: *std.ArrayList(u8)) !void {
    if (node != .object) return;
    const kind = node.object.get("kind") orelse return;
    const function = if (std.mem.eql(u8, kind.string, "FunctionDecl")) (node.object.get("name") orelse return).string else owner;
    const children = node.object.get("inner") orelse return;
    if (function.len > 0 and children.array.items.len == 1 and
        (std.mem.eql(u8, kind.string, "ImplicitCastExpr") or std.mem.eql(u8, kind.string, "CStyleCastExpr")))
    {
        const child = children.array.items[0];
        if (node.object.get("castKind")) |cast| {
            if (std.mem.eql(u8, cast.string, "IntegralCast") or std.mem.eql(u8, cast.string, "IntegralToFloating")) {
                if (child.object.get("type")) |typ| {
                    const qt = typ.object.get("desugaredQualType") orelse typ.object.get("qualType").?;
                    if (std.mem.eql(u8, qt.string, "char")) {
                        const range = child.object.get("range").?.object;
                        const begin = range.get("begin").?.object;
                        const end = range.get("end").?.object;
                        const first: usize = @intCast(begin.get("offset").?.integer);
                        const last: usize = @intCast(end.get("offset").?.integer + end.get("tokLen").?.integer);
                        const destination = node.object.get("type").?.object.get("qualType").?.string;
                        try report.writer().print("{s}\t{s}\t{s}\t{s}\t", .{ path, function, cast.string, destination });
                        for (source[first..last]) |byte| try report.append(if (std.ascii.isWhitespace(byte)) ' ' else byte);
                        try report.append('\t');
                        for (parent) |byte| try report.append(if (std.ascii.isWhitespace(byte)) ' ' else byte);
                        try report.append('\n');
                    }
                }
            }
        }
    }
    var context: []const u8 = kind.string;
    if (node.object.get("range")) |range| {
        const begin = range.object.get("begin").?.object;
        const end = range.object.get("end").?.object;
        if (begin.get("offset")) |first| {
            if (end.get("offset")) |last| {
                const start: usize = @intCast(first.integer);
                const finish: usize = @intCast(last.integer + end.get("tokLen").?.integer);
                if (finish >= start and finish - start <= 256) context = source[start..finish];
            }
        }
    }
    for (children.array.items) |child| try inspect(child, source, path, function, context, report);
}
