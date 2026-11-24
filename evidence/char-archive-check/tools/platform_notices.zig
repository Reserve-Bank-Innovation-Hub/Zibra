//! Retain exact copyright/license comments from the toolchain headers used by
//! the Darwin translations. Run with Zig 0.14.1: <zig17> <zig17-lib>.
const std = @import("std");

pub fn main() !void {
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    const a = arena.allocator();
    const args = try std.process.argsAlloc(a);
    if (args.len != 3 and args.len != 4) return error.UsageZigAndLibraryOptionalWindows;
    const windows = args.len == 4 and std.mem.eql(u8, args[3], "windows");
    if (args.len == 4 and !windows) return error.UnknownNoticeTarget;
    const prefix = try std.fmt.allocPrint(a, "{s}/", .{args[2]});
    var paths = std.StringHashMap(void).init(a);
    var dir = try std.fs.cwd().openDir("upstream", .{ .iterate = true });
    defer dir.close();
    var walker = try dir.walk(a);
    defer walker.deinit();
    var units: usize = 0;
    var sources = std.ArrayList([]const u8).init(a);
    while (try walker.next()) |entry| {
        if (entry.kind != .file or !std.mem.endsWith(u8, entry.path, ".c")) continue;
        try sources.append(try std.fmt.allocPrint(a, "upstream/{s}", .{entry.path}));
    }
    if (sources.items.len != 56) return error.SourceUnitSetChanged;
    if (windows) for ([_][]const u8{ "regcomp", "regexec", "regerror", "tre-mem" }) |name| {
        try sources.append(try std.fmt.allocPrint(a, "runtime/windows/reference/regex/{s}.c", .{name}));
    };
    const targets: []const []const u8 = if (windows) &.{"x86_64-windows-gnu"} else &.{ "x86_64-macos", "aarch64-macos" };
    for (sources.items) |source| {
        units += 1;
        for (targets) |target| {
            const command = try std.process.Child.run(.{ .allocator = a, .argv = if (windows) &.{ args[1], "cc", "-target", target, "-std=c99", "-O2", "-UNDEBUG", "-DYY_NO_INPUT", "-DNO_SBRK", "-Iruntime/windows/include", "-include", if (std.mem.startsWith(u8, source, "runtime/")) "runtime/windows/include/regex_compat.h" else "runtime/windows/include/cobra_compat.h", "-Iupstream/src", "-Iupstream/src_app", "-M", "-MTunit", source } else &.{ args[1], "cc", "-target", target, "-std=c99", "-O2", "-UNDEBUG", "-DYY_NO_INPUT", "-Iupstream/src", "-Iupstream/src_app", "-M", "-MTunit", source }, .max_output_bytes = 4 * 1024 * 1024 });
            if (command.term != .Exited or command.term.Exited != 0) {
                std.debug.print("{s}\n", .{command.stderr});
                return error.DependencyScanFailed;
            }
            const deps = try std.mem.replaceOwned(u8, a, command.stdout, "\\\n", " ");
            var words = std.mem.tokenizeAny(u8, deps, " \t\r\n");
            if (!std.mem.eql(u8, words.next() orelse return error.EmptyDependencyScan, "unit:")) return error.InvalidDependencyTarget;
            while (words.next()) |path| {
                if (std.mem.indexOfScalar(u8, path, '\\') != null) return error.EscapedDependencyPathUnsupported;
                if (std.mem.startsWith(u8, path, prefix)) try paths.put(path, {});
            }
        }
    }
    if (units != @as(usize, if (windows) 60 else 56)) return error.SourceUnitSetChanged;
    var names = std.ArrayList([]const u8).init(a);
    var iter = paths.keyIterator();
    while (iter.next()) |name| try names.append(name.*);
    std.mem.sort([]const u8, names.items, {}, less);
    var notices = std.ArrayList(u8).init(a);
    var manifest = std.ArrayList(u8).init(a);
    try notices.appendSlice(if (windows)
        "Windows translation header notices\n\nExact copyright/license comments from headers used by the pinned Zig 0.17\ncompiler for x86_64-windows-gnu: all 56 Cobra and four musl/TRE units.\nMinGW-w64-COPYING accompanies this file. Header paths are relative to the\ncompiler library directory; exact hashes are in windows-headers.sha256.\n\n"
    else
        "Darwin translation header notices\n\nExact copyright/license comments from headers used by the pinned Zig 0.17\ncompiler for both Darwin targets and all 56 Cobra translation units.\nThe full Apple Public Source License 2.0 accompanies this file.\nHeader paths are relative to the compiler library directory; exact hashes\nare recorded in evidence/platforms/darwin-headers.sha256.\n\n");
    var unique = std.StringHashMap(void).init(a);
    for (names.items) |path| {
        const bytes = try std.fs.cwd().readFileAlloc(a, path, 8 * 1024 * 1024);
        var digest: [32]u8 = undefined;
        std.crypto.hash.sha2.Sha256.hash(bytes, &digest, .{});
        try manifest.writer().print("{s}  {s}\n", .{ std.fmt.fmtSliceHexLower(&digest), path[prefix.len..] });
        var cursor: usize = 0;
        while (std.mem.indexOfPos(u8, bytes, cursor, "/*")) |start| {
            const end = (std.mem.indexOfPos(u8, bytes, start + 2, "*/") orelse return error.UnterminatedHeaderComment) + 2;
            cursor = end;
            const comment = bytes[start..end];
            if (std.mem.indexOf(u8, comment, "Copyright") == null and std.mem.indexOf(u8, comment, "copyright") == null and
                std.mem.indexOf(u8, comment, "License") == null and std.mem.indexOf(u8, comment, "Permission") == null) continue;
            const record = try unique.getOrPut(comment);
            if (record.found_existing) continue;
            try notices.writer().print("--- {s} ---\n{s}\n\n", .{ path[prefix.len..], comment });
        }
    }
    try std.fs.cwd().writeFile(.{ .sub_path = if (windows) "LICENSES/MinGW-header-NOTICES" else "LICENSES/Darwin-header-NOTICES", .data = notices.items });
    try std.fs.cwd().writeFile(.{ .sub_path = if (windows) "evidence/platforms/windows-headers.sha256" else "evidence/platforms/darwin-headers.sha256", .data = manifest.items });
    if (windows) try std.fs.cwd().copyFile(try std.fmt.allocPrint(a, "{s}/libc/mingw/COPYING", .{args[2]}), std.fs.cwd(), "LICENSES/MinGW-w64-COPYING", .{});
    if (windows) try pthreadNotices(a, args[2]);
    std.debug.print("{d} C units x {d} targets, {d} distinct toolchain headers, {d} distinct copyright/license comments retained.\n", .{ units, targets.len, names.items.len, unique.count() });
}

fn pthreadNotices(a: std.mem.Allocator, lib: []const u8) !void {
    const root = try std.fmt.allocPrint(a, "{s}/libc/mingw/winpthreads", .{lib});
    var directory = try std.fs.cwd().openDir(root, .{ .iterate = true });
    defer directory.close();
    var walk = try directory.walk(a);
    defer walk.deinit();
    var names = std.ArrayList([]const u8).init(a);
    while (try walk.next()) |entry| if (entry.kind == .file and (std.mem.endsWith(u8, entry.path, ".c") or std.mem.endsWith(u8, entry.path, ".h"))) {
        try names.append(try a.dupe(u8, entry.path));
    };
    std.mem.sort([]const u8, names.items, {}, less);
    var seen = std.StringHashMap(void).init(a);
    var notices = std.ArrayList(u8).init(a);
    var manifest = std.ArrayList(u8).init(a);
    try notices.appendSlice("Pinned MinGW winpthreads source notices\n\nExact distinct copyright/license comments from the statically linked\nthread provider's source and headers in the pinned Zig toolchain.\n\n");
    for (names.items) |name| {
        const bytes = try directory.readFileAlloc(a, name, 4 * 1024 * 1024);
        var digest: [32]u8 = undefined;
        std.crypto.hash.sha2.Sha256.hash(bytes, &digest, .{});
        try manifest.writer().print("{s}  libc/mingw/winpthreads/{s}\n", .{ std.fmt.fmtSliceHexLower(&digest), name });
        var cursor: usize = 0;
        while (std.mem.indexOfPos(u8, bytes, cursor, "/*")) |start| {
            const end = (std.mem.indexOfPos(u8, bytes, start + 2, "*/") orelse return error.UnterminatedRuntimeComment) + 2;
            cursor = end;
            const comment = bytes[start..end];
            const lower = try std.ascii.allocLowerString(a, comment);
            if (std.mem.indexOf(u8, lower, "copyright") == null and std.mem.indexOf(u8, lower, "license") == null and std.mem.indexOf(u8, lower, "permission") == null) continue;
            if ((try seen.getOrPut(comment)).found_existing) continue;
            try notices.writer().print("--- libc/mingw/winpthreads/{s} ---\n{s}\n\n", .{ name, comment });
        }
    }
    try std.fs.cwd().writeFile(.{ .sub_path = "LICENSES/MinGW-winpthreads-NOTICES", .data = notices.items });
    try std.fs.cwd().writeFile(.{ .sub_path = "evidence/platforms/windows-winpthreads.sha256", .data = manifest.items });
    std.debug.print("{d} pinned winpthreads source/header files, {d} distinct copyright/license comments retained.\n", .{ names.items.len, seen.count() });
}

fn less(_: void, left: []const u8, right: []const u8) bool {
    return std.mem.lessThan(u8, left, right);
}
