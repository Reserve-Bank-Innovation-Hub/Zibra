// SPDX-License-Identifier: Apache-2.0

//! Retain exact copyright/license comments from the toolchain headers used by
//! the Darwin translations. Run with Zig 0.17.1: <zig17> <zig17-lib>.
const std = @import("std");
const assert = std.debug.assert;

/// The pinned Cobra tree has 56 C units; Windows adds four musl/TRE regex units.
const source_unit_count = 56;
const regex_units = [_][]const u8{ "regcomp", "regexec", "regerror", "tre-mem" };
const dependency_bytes_max = 4 * 1024 * 1024;
const header_bytes_max = 8 * 1024 * 1024;
const runtime_source_bytes_max = 4 * 1024 * 1024;

const windows_preamble =
    \\Windows translation header notices
    \\
    \\Exact copyright/license comments from headers used by the pinned Zig 0.17
    \\compiler for x86_64-windows-gnu: all 56 Cobra and four musl/TRE units.
    \\MinGW-w64-COPYING accompanies this file. Header paths are relative to the
    \\compiler library directory; exact hashes are in windows-headers.sha256.
    \\
    \\
;
const darwin_preamble =
    \\Darwin translation header notices
    \\
    \\Exact copyright/license comments from headers used by the pinned Zig 0.17
    \\compiler for both Darwin targets and all 56 Cobra translation units.
    \\The full Apple Public Source License 2.0 accompanies this file.
    \\Header paths are relative to the compiler library directory; exact hashes
    \\are recorded in docs/evidence/platforms/darwin-headers.sha256.
    \\
    \\
;
const winpthreads_preamble =
    \\Pinned MinGW winpthreads source notices
    \\
    \\Exact distinct copyright/license comments from the statically linked
    \\thread provider's source and headers in the pinned Zig toolchain.
    \\
    \\
;

/// Notice text and hash manifest built from a sorted list of files.
const Notices = struct {
    notices: std.ArrayList(u8),
    manifest: std.ArrayList(u8),
    /// Distinct retained comments, keyed by their exact text.
    unique: std.StringHashMap(void),

    fn init(allocator: std.mem.Allocator) Notices {
        return .{
            .notices = .empty,
            .manifest = .empty,
            .unique = std.StringHashMap(void).init(allocator),
        };
    }
};

pub fn main(init: std.process.Init) !void {
    const allocator = init.arena.allocator();
    const io = init.io;
    const args = try init.minimal.args.toSlice(allocator);
    assert(args.len > 0);
    if (args.len != 3 and args.len != 4) return error.UsageZigAndLibraryOptionalWindows;
    const windows = args.len == 4 and std.mem.eql(u8, args[3], "windows");
    if (args.len == 4 and !windows) return error.UnknownNoticeTarget;
    const zig = args[1];
    const zig_lib = args[2];
    const prefix = try std.fmt.allocPrint(allocator, "{s}/", .{zig_lib});
    const sources = try collect_sources(allocator, io, windows);
    const targets: []const []const u8 = if (windows)
        &.{"x86_64-windows-gnu"}
    else
        &.{ "x86_64-macos", "aarch64-macos" };
    var paths = std.StringHashMap(void).init(allocator);
    var units: usize = 0;
    for (sources) |source| {
        units += 1;
        for (targets) |target| {
            const scan = Scan{ .zig = zig, .target = target, .windows = windows, .prefix = prefix };
            try scan_dependencies(allocator, io, scan, source, &paths);
        }
    }
    const units_expected: usize = source_unit_count + if (windows) regex_units.len else 0;
    if (units != units_expected) return error.SourceUnitSetChanged;
    const names = try sorted_keys(allocator, &paths);
    assert(names.len == paths.count());
    var header = Notices.init(allocator);
    const preamble = if (windows) windows_preamble else darwin_preamble;
    try header.notices.appendSlice(allocator, preamble);
    assert(std.mem.endsWith(u8, preamble, "\n\n"));
    try collect_header_notices(allocator, io, names, prefix, &header);
    try write_header_outputs(allocator, io, windows, zig_lib, &header);
    std.debug.print("{d} C units x {d} targets, {d} distinct toolchain headers, " ++
        "{d} distinct copyright/license comments retained.\n", .{
        units, targets.len, names.len, header.unique.count(),
    });
}

/// Returns the 56 upstream C units followed, for Windows, by the regex units.
fn collect_sources(
    allocator: std.mem.Allocator,
    io: std.Io,
    windows: bool,
) ![]const []const u8 {
    var dir = try std.Io.Dir.cwd().openDir(io, "reference/upstream", .{ .iterate = true });
    defer dir.close(io);
    var walker = try dir.walk(allocator);
    defer walker.deinit();
    var sources: std.ArrayList([]const u8) = .empty;
    while (try walker.next(io)) |entry| {
        if (entry.kind != .file or !std.mem.endsWith(u8, entry.path, ".c")) continue;
        try sources.append(allocator, try std.fmt.allocPrint(
            allocator,
            "reference/upstream/{s}",
            .{entry.path},
        ));
    }
    if (sources.items.len != source_unit_count) return error.SourceUnitSetChanged;
    if (windows) for (regex_units) |name| {
        const path = try std.fmt.allocPrint(
            allocator,
            "src/platform/windows/reference/regex/{s}.c",
            .{name},
        );
        try sources.append(allocator, path);
    };
    assert(sources.items.len == source_unit_count + if (windows) regex_units.len else 0);
    for (sources.items) |source| assert(std.mem.endsWith(u8, source, ".c"));
    return sources.items;
}

/// Settings of one dependency scan.
const Scan = struct {
    zig: []const u8,
    target: []const u8,
    windows: bool,
    /// Only dependencies below this compiler library prefix are recorded.
    prefix: []const u8,
};

/// Records every toolchain header that `zig cc -M` reports for one unit.
fn scan_dependencies(
    allocator: std.mem.Allocator,
    io: std.Io,
    scan: Scan,
    source: []const u8,
    paths: *std.StringHashMap(void),
) !void {
    assert(std.mem.endsWith(u8, scan.prefix, "/"));
    const paths_count_before = paths.count();
    const compat = if (std.mem.startsWith(u8, source, "src/platform/"))
        "src/platform/windows/include/regex_compat.h"
    else
        "src/platform/windows/include/cobra_compat.h";
    const include = "-Isrc/platform/windows/include";
    const argv: []const []const u8 = if (scan.windows) &.{
        scan.zig,                   "cc",                           "-target",  scan.target,
        "-std=c99",                 "-O2",                          "-UNDEBUG", "-DYY_NO_INPUT",
        "-DNO_SBRK",                include,                        "-include", compat,
        "-Ireference/upstream/src", "-Ireference/upstream/src_app", "-M",       "-MTunit",
        source,
    } else &.{
        scan.zig, "cc",       "-target",       scan.target,                "-std=c99",
        "-O2",    "-UNDEBUG", "-DYY_NO_INPUT", "-Ireference/upstream/src", "-Ireference/upstream/src_app",
        "-M",     "-MTunit",  source,
    };
    const command = try std.process.run(allocator, io, .{
        .argv = argv,
        .stdout_limit = .limited(dependency_bytes_max),
        .stderr_limit = .limited(dependency_bytes_max),
    });
    if (command.term != .exited or command.term.exited != 0) {
        std.debug.print("{s}\n", .{command.stderr});
        return error.DependencyScanFailed;
    }
    const deps = try std.mem.replaceOwned(u8, allocator, command.stdout, "\\\n", " ");
    var words = std.mem.tokenizeAny(u8, deps, " \t\r\n");
    const rule_target = words.next() orelse return error.EmptyDependencyScan;
    if (!std.mem.eql(u8, rule_target, "unit:")) return error.InvalidDependencyTarget;
    while (words.next()) |path| {
        if (std.mem.findScalar(u8, path, '\\') != null) {
            return error.EscapedDependencyPathUnsupported;
        }
        if (std.mem.startsWith(u8, path, scan.prefix)) try paths.put(path, {});
    }
    assert(paths.count() >= paths_count_before);
}

fn sorted_keys(
    allocator: std.mem.Allocator,
    paths: *const std.StringHashMap(void),
) ![]const []const u8 {
    var names: std.ArrayList([]const u8) = .empty;
    var iter = paths.keyIterator();
    while (iter.next()) |name| try names.append(allocator, name.*);
    std.mem.sort([]const u8, names.items, {}, less);
    assert(names.items.len == paths.count());
    for (names.items, 0..) |name, index| {
        if (index > 0) assert(less({}, names.items[index - 1], name));
    }
    return names.items;
}

/// Hashes each header and keeps the first copy of every notice-like comment.
fn collect_header_notices(
    allocator: std.mem.Allocator,
    io: std.Io,
    names: []const []const u8,
    prefix: []const u8,
    header: *Notices,
) !void {
    for (names) |path| {
        assert(std.mem.startsWith(u8, path, prefix));
        const relative = path[prefix.len..];
        const bytes = try std.Io.Dir.cwd().readFileAlloc(
            io,
            path,
            allocator,
            .limited(header_bytes_max),
        );
        try append_digest(allocator, &header.manifest, bytes, "", relative);
        var comments = CommentIterator{ .bytes = bytes };
        while (comments.next()) |comment| {
            if (std.mem.find(u8, comment, "Copyright") == null and
                std.mem.find(u8, comment, "copyright") == null and
                std.mem.find(u8, comment, "License") == null and
                std.mem.find(u8, comment, "Permission") == null) continue;
            const record = try header.unique.getOrPut(comment);
            if (record.found_existing) continue;
            try header.notices.print(allocator, "--- {s} ---\n{s}\n\n", .{ relative, comment });
        }
        if (comments.unterminated) return error.UnterminatedHeaderComment;
    }
    assert(header.unique.count() <= header.notices.items.len);
}

fn write_header_outputs(
    allocator: std.mem.Allocator,
    io: std.Io,
    windows: bool,
    zig_lib: []const u8,
    header: *const Notices,
) !void {
    assert(zig_lib.len <= 64 * 1024 * 1024);
    assert(header.notices.items.len > 0);
    const cwd = std.Io.Dir.cwd();
    try cwd.writeFile(io, .{
        .sub_path = if (windows)
            "LICENSES/MinGW-header-NOTICES"
        else
            "LICENSES/Darwin-header-NOTICES",
        .data = header.notices.items,
    });
    try cwd.writeFile(io, .{
        .sub_path = if (windows)
            "docs/evidence/platforms/windows-headers.sha256"
        else
            "docs/evidence/platforms/darwin-headers.sha256",
        .data = header.manifest.items,
    });
    if (windows) {
        const copying = try std.fmt.allocPrint(allocator, "{s}/libc/mingw/COPYING", .{zig_lib});
        try cwd.copyFile(copying, cwd, "LICENSES/MinGW-w64-COPYING", io, .{});
    }
    if (windows) try pthread_notices(allocator, io, zig_lib);
}

/// Appends "<sha256>  <label_prefix><label>\n" for `bytes` to `manifest`.
fn append_digest(
    allocator: std.mem.Allocator,
    manifest: *std.ArrayList(u8),
    bytes: []const u8,
    label_prefix: []const u8,
    label: []const u8,
) !void {
    assert(bytes.len <= 64 * 1024 * 1024);
    const manifest_len_before = manifest.items.len;
    var digest: [32]u8 = undefined;
    std.crypto.hash.sha2.Sha256.hash(bytes, &digest, .{});
    const hex = std.fmt.bytesToHex(digest, .lower);
    try manifest.print(allocator, "{s}  {s}{s}\n", .{ &hex, label_prefix, label });
    // 64 hexadecimal digits, two spaces, the label and a newline.
    assert(manifest.items.len == manifest_len_before + 67 + label_prefix.len + label.len);
}

/// Yields C block comments in order. An unterminated comment ends the
/// iteration and sets `unterminated`. The cursor advances past every comment,
/// so the iteration is bounded by bytes.len / 4 comments.
const CommentIterator = struct {
    bytes: []const u8,
    cursor: usize = 0,
    unterminated: bool = false,

    fn next(iterator: *CommentIterator) ?[]const u8 {
        assert(!iterator.unterminated);
        const start = std.mem.findPos(u8, iterator.bytes, iterator.cursor, "/*") orelse
            return null;
        const close = std.mem.findPos(u8, iterator.bytes, start + 2, "*/") orelse {
            iterator.unterminated = true;
            return null;
        };
        const end = close + 2;
        assert(end > iterator.cursor and end <= iterator.bytes.len);
        iterator.cursor = end;
        return iterator.bytes[start..end];
    }
};

/// Retains the notices of the statically linked winpthreads sources.
fn pthread_notices(allocator: std.mem.Allocator, io: std.Io, lib: []const u8) !void {
    const root = try std.fmt.allocPrint(allocator, "{s}/libc/mingw/winpthreads", .{lib});
    var directory = try std.Io.Dir.cwd().openDir(io, root, .{ .iterate = true });
    defer directory.close(io);
    const names = try collect_runtime_sources(allocator, io, directory);
    var runtime = Notices.init(allocator);
    try runtime.notices.appendSlice(allocator, winpthreads_preamble);
    assert(std.mem.endsWith(u8, winpthreads_preamble, "\n\n"));
    for (names) |name| {
        const bytes = try directory.readFileAlloc(
            io,
            name,
            allocator,
            .limited(runtime_source_bytes_max),
        );
        try append_digest(allocator, &runtime.manifest, bytes, "libc/mingw/winpthreads/", name);
        var comments = CommentIterator{ .bytes = bytes };
        while (comments.next()) |comment| {
            const lower = try std.ascii.allocLowerString(allocator, comment);
            if (std.mem.find(u8, lower, "copyright") == null and
                std.mem.find(u8, lower, "license") == null and
                std.mem.find(u8, lower, "permission") == null) continue;
            if ((try runtime.unique.getOrPut(comment)).found_existing) continue;
            try runtime.notices.print(
                allocator,
                "--- libc/mingw/winpthreads/{s} ---\n{s}\n\n",
                .{ name, comment },
            );
        }
        if (comments.unterminated) return error.UnterminatedRuntimeComment;
    }
    assert(runtime.unique.count() <= runtime.notices.items.len);
    const cwd = std.Io.Dir.cwd();
    try cwd.writeFile(io, .{
        .sub_path = "LICENSES/MinGW-winpthreads-NOTICES",
        .data = runtime.notices.items,
    });
    try cwd.writeFile(io, .{
        .sub_path = "docs/evidence/platforms/windows-winpthreads.sha256",
        .data = runtime.manifest.items,
    });
    std.debug.print("{d} pinned winpthreads source/header files, " ++
        "{d} distinct copyright/license comments retained.\n", .{
        names.len, runtime.unique.count(),
    });
}

/// Returns the sorted .c and .h paths below the winpthreads directory.
fn collect_runtime_sources(
    allocator: std.mem.Allocator,
    io: std.Io,
    directory: std.Io.Dir,
) ![]const []const u8 {
    var walk = try directory.walk(allocator);
    defer walk.deinit();
    var names: std.ArrayList([]const u8) = .empty;
    while (try walk.next(io)) |entry| {
        if (entry.kind != .file) continue;
        if (!std.mem.endsWith(u8, entry.path, ".c") and !std.mem.endsWith(u8, entry.path, ".h")) {
            continue;
        }
        try names.append(allocator, try allocator.dupe(u8, entry.path));
    }
    std.mem.sort([]const u8, names.items, {}, less);
    for (names.items) |name| {
        assert(std.mem.endsWith(u8, name, ".c") or std.mem.endsWith(u8, name, ".h"));
    }
    return names.items;
}

fn less(_: void, left: []const u8, right: []const u8) bool {
    assert(left.len <= 64 * 1024 * 1024);
    return std.mem.lessThan(u8, left, right);
}
