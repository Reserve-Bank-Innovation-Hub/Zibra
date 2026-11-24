//! Inspect linked Darwin artifacts against the compiler's pinned libSystem TBD.
//! Run with Zig 0.14.1: macho_audit <zig-lib> <x86_64-macos|aarch64-macos>.
const std = @import("std");

pub fn main() !void {
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    const a = arena.allocator();
    const args = try std.process.argsAlloc(a);
    if (args.len != 3) return error.UsageZigLibraryAndTarget;
    const target = args[2];
    const cpu: u32 = if (std.mem.eql(u8, target, "x86_64-macos")) 0x01000007 else if (std.mem.eql(u8, target, "aarch64-macos")) 0x0100000c else return error.UnsupportedTarget;
    const tbd_path = try std.fmt.allocPrint(a, "{s}/libc/darwin/libSystem.tbd", .{args[1]});
    const tbd = try std.fs.cwd().readFileAlloc(a, tbd_path, 32 * 1024 * 1024);
    var symbols = try exportsForTarget(a, tbd, target);
    defer symbols.deinit();
    var report = std.ArrayList(u8).init(a);
    var imports = std.ArrayList(u8).init(a);
    try report.writer().print("target={s}\nlibSystem_tbd_sha256={s}\ncompatible_export_symbols={d}\nnative_execution=false\n", .{ target, hash(tbd), symbols.count() });
    try report.appendSlice("path\tsha256\tundefined_symbols\tdependent_libraries\n");
    try imports.appendSlice("path\tsymbol\tTBD\n");
    for ([_][]const u8{ "bin", "reference" }) |kind| {
        const directory = try std.fmt.allocPrint(a, "zig-out/{s}/{s}", .{ target, kind });
        var dir = try std.fs.cwd().openDir(directory, .{ .iterate = true });
        defer dir.close();
        var iterator = dir.iterate();
        var names = std.ArrayList([]const u8).init(a);
        while (try iterator.next()) |entry| {
            if (entry.kind == .file and !std.mem.endsWith(u8, entry.name, ".dSYM")) try names.append(try a.dupe(u8, entry.name));
        }
        std.mem.sort([]const u8, names.items, {}, less);
        if (names.items.len != 27) return error.ExecutableSetChanged;
        for (names.items) |name| {
            const path = try std.fmt.allocPrint(a, "{s}/{s}", .{ directory, name });
            const bytes = try dir.readFileAlloc(a, name, 256 * 1024 * 1024);
            const info = try inspect(a, bytes, cpu);
            for (info.imports) |symbol| {
                if (!symbols.contains(symbol)) {
                    std.debug.print("{s}: import not in pinned TBD: {s}\n", .{ path, symbol });
                    return error.UnknownSystemImport;
                }
                try imports.writer().print("{s}\t{s}\tpresent\n", .{ path, symbol });
            }
            try report.writer().print("{s}\t{s}\t{d}\t{d}\n", .{ path, hash(bytes), info.imports.len, info.libraries });
        }
    }
    try std.fs.cwd().writeFile(.{ .sub_path = try std.fmt.allocPrint(a, "evidence/platforms/macho-{s}.tsv", .{target}), .data = report.items });
    try std.fs.cwd().writeFile(.{ .sub_path = try std.fmt.allocPrint(a, "evidence/platforms/imports-{s}.tsv", .{target}), .data = imports.items });
    std.debug.print("{s}: 27 translated and 27 C-reference executables; all imported symbols occur in compatible macOS export records of the pinned libSystem TBD. Each executable links only /usr/lib/libSystem.B.dylib. Native execution not performed.\n", .{target});
}

/// The SDK exports most system libraries for arm64e, which is the system-library
/// ABI consumed by ordinary arm64 macOS clients. Accept the arm64 family only;
/// never accept another CPU or a different Apple platform's export record.
fn exportsForTarget(a: std.mem.Allocator, tbd: []const u8, target: []const u8) !std.StringHashMap(void) {
    var result = std.StringHashMap(void).init(a);
    errdefer result.deinit();
    var exports = false;
    var has_targets = false;
    var compatible = false;
    var cursor: usize = 0;
    while (cursor < tbd.len) {
        const start = cursor;
        const end = std.mem.indexOfScalarPos(u8, tbd, cursor, '\n') orelse tbd.len;
        cursor = @min(end + 1, tbd.len);
        const line = tbd[start..end];
        const text = std.mem.trim(u8, line, " \t\r");
        if (text.len == 0) continue;
        if (line[0] != ' ') {
            exports = std.mem.eql(u8, text, "exports:") or std.mem.eql(u8, text, "reexports:");
            has_targets = false;
            compatible = false;
        } else if (exports and std.mem.startsWith(u8, text, "- targets:")) {
            const list = try bracketList(tbd, start);
            cursor = list.end;
            has_targets = true;
            compatible = false;
            var tokens = std.mem.tokenizeAny(u8, list.values, " \t\r\n,'\"");
            while (tokens.next()) |token| {
                compatible = compatible or if (std.mem.eql(u8, target, "x86_64-macos")) std.mem.eql(u8, token, target) else std.mem.eql(u8, token, "arm64-macos") or std.mem.eql(u8, token, "arm64e-macos");
            }
        } else if (exports and (std.mem.startsWith(u8, text, "symbols:") or std.mem.startsWith(u8, text, "weak-symbols:") or std.mem.startsWith(u8, text, "thread-local-symbols:"))) {
            if (!has_targets) return error.ExportWithoutTarget;
            const list = try bracketList(tbd, start);
            cursor = list.end;
            if (compatible) {
                var tokens = std.mem.tokenizeAny(u8, list.values, " \t\r\n,'\"");
                while (tokens.next()) |token| try result.put(token, {});
            }
        }
    }
    if (result.count() == 0) return error.NoCompatibleExports;
    return result;
}

fn bracketList(input: []const u8, start: usize) !struct { values: []const u8, end: usize } {
    const open = std.mem.indexOfScalarPos(u8, input, start, '[') orelse return error.MissingTbdList;
    const close = std.mem.indexOfScalarPos(u8, input, open + 1, ']') orelse return error.UnterminatedTbdList;
    return .{ .values = input[open + 1 .. close], .end = close + 1 };
}

const Info = struct { imports: []const []const u8, libraries: usize };
fn inspect(a: std.mem.Allocator, bytes: []const u8, cpu: u32) !Info {
    if (try read32(bytes, 0) != 0xfeedfacf or try read32(bytes, 4) != cpu or try read32(bytes, 12) != 2) return error.InvalidMachOExecutable;
    const commands = try read32(bytes, 16);
    const command_bytes = try read32(bytes, 20);
    var cursor: usize = 32;
    var table: ?struct { offset: u32, count: u32, strings: u32, string_bytes: u32 } = null;
    var libraries: usize = 0;
    for (0..commands) |_| {
        const tag = try read32(bytes, cursor);
        const length = try read32(bytes, cursor + 4);
        if (length < 8 or cursor + length > bytes.len) return error.TruncatedLoadCommand;
        if (tag == 2) {
            if (table != null) return error.DuplicateSymbolTable;
            table = .{ .offset = try read32(bytes, cursor + 8), .count = try read32(bytes, cursor + 12), .strings = try read32(bytes, cursor + 16), .string_bytes = try read32(bytes, cursor + 20) };
        } else if (tag == 0xc or tag == 0x80000018 or tag == 0x8000001f or tag == 0x80000023) {
            const name_offset = try read32(bytes, cursor + 8);
            if (name_offset >= length) return error.InvalidLibraryOffset;
            const name = try terminated(bytes[cursor + name_offset .. cursor + length]);
            if (!std.mem.eql(u8, name, "/usr/lib/libSystem.B.dylib")) return error.UnexpectedDynamicDependency;
            libraries += 1;
        }
        cursor += length;
    }
    if (cursor != 32 + command_bytes or libraries != 1) return error.InvalidLoadCommands;
    const symtab = table orelse return error.NoSymbolTable;
    if (@as(usize, symtab.strings) + symtab.string_bytes > bytes.len) return error.TruncatedStrings;
    var imports = std.ArrayList([]const u8).init(a);
    for (0..symtab.count) |i| {
        const offset = @as(usize, symtab.offset) + i * 16;
        const string_index = try read32(bytes, offset);
        if (offset + 16 > bytes.len) return error.TruncatedSymbols;
        const n_type = bytes[offset + 4];
        if (n_type & 0xe0 != 0 or n_type & 0x0e != 0 or n_type & 1 == 0) continue;
        if (string_index >= symtab.string_bytes) return error.InvalidSymbolName;
        const name = try terminated(bytes[symtab.strings + string_index .. @as(usize, symtab.strings) + symtab.string_bytes]);
        if (name.len == 0) return error.EmptyImport;
        try imports.append(name);
    }
    if (imports.items.len == 0) return error.NoSystemImports;
    std.mem.sort([]const u8, imports.items, {}, less);
    return .{ .imports = imports.items, .libraries = libraries };
}

fn read32(bytes: []const u8, offset: usize) !u32 {
    if (offset > bytes.len or bytes.len - offset < 4) return error.TruncatedMachO;
    return std.mem.readInt(u32, bytes[offset..][0..4], .little);
}
fn terminated(bytes: []const u8) ![]const u8 {
    return bytes[0 .. std.mem.indexOfScalar(u8, bytes, 0) orelse return error.UnterminatedMachOString];
}
fn hash(bytes: []const u8) [64]u8 {
    var digest: [32]u8 = undefined;
    std.crypto.hash.sha2.Sha256.hash(bytes, &digest, .{});
    return std.fmt.bytesToHex(digest, .lower);
}
fn less(_: void, left: []const u8, right: []const u8) bool {
    return std.mem.lessThan(u8, left, right);
}

test "invalid and truncated Mach-O input is rejected" {
    try std.testing.expectError(error.TruncatedMachO, inspect(std.testing.allocator, "", 0x01000007));
    try std.testing.expectError(error.InvalidMachOExecutable, inspect(std.testing.allocator, &([_]u8{0} ** 32), 0x01000007));
    try std.testing.expectError(error.UnterminatedMachOString, terminated("missing terminator"));
}

test "TBD exports reject wrong architecture and platform records" {
    const fixture =
        \\--- !tapi-tbd
        \\targets: [ x86_64-macos, arm64-macos ]
        \\exports:
        \\  - targets: [ x86_64-macos ]
        \\    symbols: [ _intel_only ]
        \\  - targets: [ arm64-macos, arm64e-macos ]
        \\    symbols: [ _arm_only ]
        \\  - targets: [ x86_64-maccatalyst, arm64e-maccatalyst ]
        \\    symbols: [ _wrong_platform ]
        \\  - targets: [ x86_64-macos, arm64e-macos ]
        \\    symbols: [ '_shared$ABI' ]
        \\parent-umbrella:
        \\  - targets: [ x86_64-macos, arm64-macos ]
        \\    symbols: [ _not_an_export ]
    ;
    var intel = try exportsForTarget(std.testing.allocator, fixture, "x86_64-macos");
    defer intel.deinit();
    var arm = try exportsForTarget(std.testing.allocator, fixture, "aarch64-macos");
    defer arm.deinit();
    try std.testing.expectEqual(@as(u32, 2), intel.count());
    try std.testing.expectEqual(@as(u32, 2), arm.count());
    try std.testing.expect(intel.contains("_intel_only") and !intel.contains("_arm_only"));
    try std.testing.expect(arm.contains("_arm_only") and !arm.contains("_intel_only"));
    try std.testing.expect(intel.contains("_shared$ABI") and arm.contains("_shared$ABI"));
    try std.testing.expect(!intel.contains("_wrong_platform") and !arm.contains("_wrong_platform"));
    try std.testing.expect(!intel.contains("_not_an_export") and !arm.contains("_not_an_export"));
}
