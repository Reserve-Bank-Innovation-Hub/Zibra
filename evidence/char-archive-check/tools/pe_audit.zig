//! Verify PE32+ x86_64 console executables and each import against the selected
//! architecture's preprocessed definitions from the pinned MinGW toolchain.
const std = @import("std");
const Import = struct { dll: []const u8, symbol: []const u8 };
const Section = struct { rva: u32, size: u32, offset: u32 };
const Catalog = std.StringHashMap(std.StringHashMap(void));

pub fn main() !void {
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    const a = arena.allocator();
    const args = try std.process.argsAlloc(a);
    if (args.len != 2) return error.UsagePinnedZigLibrary;
    var catalog = Catalog.init(a);
    var definitions = std.ArrayList(u8).init(a);
    var imports = std.ArrayList(u8).init(a);
    var artifacts = std.ArrayList(u8).init(a);
    try imports.appendSlice("path\tdll\tsymbol\tdefinition\n");
    try artifacts.appendSlice("path\tsha256\timports\n");
    var count: usize = 0;
    for ([_][]const u8{ "bin", "reference", "tests" }) |kind| {
        const root = try std.fmt.allocPrint(a, "zig-out/x86_64-windows-gnu/{s}", .{kind});
        var directory = try std.fs.cwd().openDir(root, .{ .iterate = true });
        defer directory.close();
        var iterator = directory.iterate();
        var names = std.ArrayList([]const u8).init(a);
        while (try iterator.next()) |entry| if (entry.kind == .file and std.mem.endsWith(u8, entry.name, ".exe")) {
            try names.append(try a.dupe(u8, entry.name));
        };
        std.mem.sort([]const u8, names.items, {}, less);
        if (names.items.len != (if (std.mem.eql(u8, kind, "tests")) @as(usize, 7) else 27)) return error.ExecutableSetChanged;
        for (names.items) |name| {
            const path = try std.fmt.allocPrint(a, "{s}/{s}", .{ root, name });
            const bytes = try directory.readFileAlloc(a, name, 256 * 1024 * 1024);
            const items = try inspect(a, bytes);
            if (std.mem.endsWith(u8, name, "-rand-fixed.exe")) {
                var random_import = false;
                for (items) |item| {
                    if (std.mem.eql(u8, item.symbol, "_time64")) return error.TestClockStillImportsRealClock;
                    if (std.mem.eql(u8, item.symbol, "rand")) random_import = true;
                }
                if (!random_import) return error.RandomCliDoesNotUseCrtGenerator;
            }
            for (items) |item| {
                if (!allowedDll(item.dll)) return error.UnexpectedRuntimeDependency;
                if (!catalog.contains(item.dll))
                    try catalog.put(item.dll, try loadExports(a, args[1], item.dll, &definitions));
                if (!catalog.get(item.dll).?.contains(item.symbol)) {
                    std.debug.print("{s}: {s}!{s} is absent from x86_64 definitions\n", .{ path, item.dll, item.symbol });
                    return error.UnknownSystemImport;
                }
                try imports.writer().print("{s}\t{s}\t{s}\tpresent-x86_64\n", .{ path, item.dll, item.symbol });
            }
            try artifacts.writer().print("{s}\t{s}\t{d}\n", .{ path, hash(bytes), items.len });
            count += 1;
        }
    }
    try std.fs.cwd().writeFile(.{ .sub_path = "evidence/platforms/pe-x86_64-windows-gnu.tsv", .data = artifacts.items });
    try std.fs.cwd().writeFile(.{ .sub_path = "evidence/platforms/imports-x86_64-windows-gnu.tsv", .data = imports.items });
    try std.fs.cwd().writeFile(.{ .sub_path = "evidence/platforms/windows-import-definitions.sha256", .data = definitions.items });
    std.debug.print("{d} PE32+ x86_64 console executables (27 translated, 27 C references, 7 native test tools); imports verified against architecture-selected pinned MinGW definitions for {d} Windows system DLLs. Native execution not performed.\n", .{ count, catalog.count() });
}

fn loadExports(a: std.mem.Allocator, lib: []const u8, dll: []const u8, evidence: *std.ArrayList(u8)) !std.StringHashMap(void) {
    const base = try std.fmt.allocPrint(a, "{s}/libc/mingw/lib-common/{s}.def", .{ lib, dll[0 .. dll.len - 4] });
    const in_path = try std.fmt.allocPrint(a, "{s}.in", .{base});
    const path = if (std.fs.cwd().access(base, .{})) |_| base else |_| in_path;
    const original = try std.fs.cwd().readFileAlloc(a, path, 4 * 1024 * 1024);
    try evidence.writer().print("{s}  {s}\n", .{ hash(original), path });
    const include = try std.fmt.allocPrint(a, "{s}/libc/mingw/def-include", .{lib});
    for ([_][]const u8{ "func.def.in", "crt-aliases.def.in" }) |name| {
        const dependency = try std.fmt.allocPrint(a, "{s}/{s}", .{ include, name });
        const input = try std.fs.cwd().readFileAlloc(a, dependency, 1024 * 1024);
        if (std.mem.indexOf(u8, evidence.items, dependency) == null) try evidence.writer().print("{s}  {s}\n", .{ hash(input), dependency });
    }
    const result = try std.process.Child.run(.{ .allocator = a, .argv = &.{ "clang", "-target", "x86_64-w64-windows-gnu", "-E", "-P", "-x", "c", "-I", include, path }, .max_output_bytes = 8 * 1024 * 1024 });
    if (result.term != .Exited or result.term.Exited != 0) {
        std.debug.print("{s}: {s}\n", .{ path, result.stderr });
        return error.DefinitionPreprocessingFailed;
    }
    try std.fs.cwd().makePath("evidence/platforms/windows-definitions");
    const capture = try std.fmt.allocPrint(a, "evidence/platforms/windows-definitions/{s}.def", .{dll});
    try std.fs.cwd().writeFile(.{ .sub_path = capture, .data = result.stdout });
    try evidence.writer().print("{s}  {s}\n", .{ hash(result.stdout), capture });
    return parseExports(a, result.stdout);
}

fn parseExports(a: std.mem.Allocator, input: []const u8) !std.StringHashMap(void) {
    var exports = std.StringHashMap(void).init(a);
    errdefer exports.deinit();
    var lines = std.mem.tokenizeScalar(u8, input, '\n');
    var section = false;
    while (lines.next()) |line| {
        const text = std.mem.trim(u8, line, " \t\r");
        if (std.mem.eql(u8, text, "EXPORTS")) {
            section = true;
            continue;
        }
        if (!section or text.len == 0 or text[0] == ';') continue;
        var parts = std.mem.tokenizeAny(u8, text, " \t=;");
        const symbol = parts.next() orelse continue;
        if (std.mem.indexOfAny(u8, symbol, "()#") != null) return error.UnexpandedDefinition;
        try exports.put(std.mem.trim(u8, symbol, "\""), {});
        // DEF 'local == exported' aliases do not introduce an actual DLL
        // export named 'local'; the underlying export is checked separately.
        if (std.mem.indexOf(u8, text, "==")) |at| {
            _ = exports.remove(std.mem.trim(u8, symbol, "\""));
            var right = std.mem.tokenizeAny(u8, text[at + 2 ..], " \t;");
            try exports.put(std.mem.trim(u8, right.next() orelse return error.InvalidAlias, "\""), {});
        }
    }
    if (exports.count() == 0) return error.EmptyDefinition;
    return exports;
}

fn inspect(a: std.mem.Allocator, bytes: []const u8) ![]Import {
    if (try integer(u16, bytes, 0) != 0x5a4d) return error.InvalidDosHeader;
    const pe: usize = try integer(u32, bytes, 0x3c);
    if (try integer(u32, bytes, pe) != 0x4550) return error.InvalidPeSignature;
    if (try integer(u16, bytes, pe + 4) != 0x8664) return error.WrongArchitecture;
    const section_count = try integer(u16, bytes, pe + 6);
    const optional_size = try integer(u16, bytes, pe + 20);
    const characteristics = try integer(u16, bytes, pe + 22);
    if (characteristics & 2 == 0 or characteristics & 0x2000 != 0) return error.NotExecutable;
    const optional = pe + 24;
    if (optional_size < 240 or try integer(u16, bytes, optional) != 0x20b) return error.InvalidPe32PlusHeader;
    if (try integer(u16, bytes, optional + 68) != 3) return error.NotConsoleExecutable;
    if (try integer(u32, bytes, optional + 108) < 14) return error.MissingDataDirectories;
    if (try integer(u32, bytes, optional + 112 + 13 * 8) != 0) return error.DelayImportsNotAudited;
    const import_rva = try integer(u32, bytes, optional + 120);
    const import_size = try integer(u32, bytes, optional + 124);
    const sections = try a.alloc(Section, section_count);
    for (sections, 0..) |*section, i| {
        const offset = optional + optional_size + i * 40;
        section.* = .{ .rva = try integer(u32, bytes, offset + 12), .size = try integer(u32, bytes, offset + 16), .offset = try integer(u32, bytes, offset + 20) };
    }
    const start = try fileOffset(sections, import_rva, import_size, bytes.len);
    var result = std.ArrayList(Import).init(a);
    var cursor = start;
    while (true) : (cursor += 20) {
        if (cursor - start + 20 > import_size) return error.UnterminatedImportDirectory;
        const lookup = try integer(u32, bytes, cursor);
        const dll_rva = try integer(u32, bytes, cursor + 12);
        const first = try integer(u32, bytes, cursor + 16);
        if (lookup == 0 and dll_rva == 0 and first == 0) break;
        const dll_name = try cString(bytes, try fileOffset(sections, dll_rva, 1, bytes.len));
        const dll = try std.ascii.allocLowerString(a, dll_name);
        var thunk_rva = if (lookup != 0) lookup else first;
        var entries: usize = 0;
        while (true) : (thunk_rva = try std.math.add(u32, thunk_rva, 8)) {
            const thunk = try integer(u64, bytes, try fileOffset(sections, thunk_rva, 8, bytes.len));
            if (thunk == 0) break;
            if (thunk & 0x8000000000000000 != 0) return error.OrdinalImportNotAudited;
            if (thunk > std.math.maxInt(u32) or entries >= 8192) return error.InvalidImportThunk;
            const name_at = try fileOffset(sections, @intCast(thunk), 3, bytes.len);
            try result.append(.{ .dll = dll, .symbol = try cString(bytes, name_at + 2) });
            entries += 1;
        }
    }
    if (result.items.len == 0) return error.EmptyImports;
    return result.items;
}

fn fileOffset(sections: []const Section, rva: u32, size: u32, file_size: usize) !usize {
    for (sections) |section| {
        if (rva < section.rva) continue;
        const delta = rva - section.rva;
        if (delta > section.size or size > section.size - delta) continue;
        const offset: usize = @as(usize, section.offset) + delta;
        if (offset > file_size or size > file_size - offset) return error.TruncatedPe;
        return offset;
    }
    return error.InvalidRelativeAddress;
}
fn integer(comptime T: type, bytes: []const u8, offset: usize) !T {
    if (offset > bytes.len or @sizeOf(T) > bytes.len - offset) return error.TruncatedPe;
    return std.mem.readInt(T, bytes[offset..][0..@sizeOf(T)], .little);
}
fn cString(bytes: []const u8, offset: usize) ![]const u8 {
    if (offset >= bytes.len) return error.TruncatedPe;
    const end = std.mem.indexOfScalarPos(u8, bytes, offset, 0) orelse return error.UnterminatedPeString;
    return bytes[offset..end];
}
fn allowedDll(dll: []const u8) bool {
    return std.mem.eql(u8, dll, "kernel32.dll") or std.mem.eql(u8, dll, "ntdll.dll") or std.mem.eql(u8, dll, "advapi32.dll") or
        (std.mem.startsWith(u8, dll, "api-ms-win-crt-") and std.mem.endsWith(u8, dll, "-l1-1-0.dll"));
}
fn hash(bytes: []const u8) [64]u8 {
    var digest: [32]u8 = undefined;
    std.crypto.hash.sha2.Sha256.hash(bytes, &digest, .{});
    return std.fmt.bytesToHex(digest, .lower);
}
fn less(_: void, left: []const u8, right: []const u8) bool {
    return std.mem.lessThan(u8, left, right);
}

test "PE audit rejects truncated inputs wrong architectures and third-party DLLs" {
    try std.testing.expectError(error.TruncatedPe, inspect(std.testing.allocator, &.{}));
    var bytes: [256]u8 = @splat(0);
    std.mem.writeInt(u16, bytes[0..2], 0x5a4d, .little);
    std.mem.writeInt(u32, bytes[0x3c..][0..4], 128, .little);
    std.mem.writeInt(u32, bytes[128..][0..4], 0x4550, .little);
    std.mem.writeInt(u16, bytes[132..][0..2], 0xaa64, .little);
    try std.testing.expectError(error.WrongArchitecture, inspect(std.testing.allocator, &bytes));
    try std.testing.expect(!allowedDll("libwinpthread-1.dll"));
    try std.testing.expect(!allowedDll("ucrt-replacement.dll"));
    var exports = try parseExports(std.testing.allocator, "LIBRARY sample\nEXPORTS\nactual\nalias == actual\n");
    defer exports.deinit();
    try std.testing.expect(exports.contains("actual"));
    try std.testing.expect(!exports.contains("alias"));
    try std.testing.expectError(error.UnexpandedDefinition, parseExports(std.testing.allocator, "EXPORTS\nF_ARM64(only_arm)\n"));
}
