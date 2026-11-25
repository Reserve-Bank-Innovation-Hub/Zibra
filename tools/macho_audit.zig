// SPDX-License-Identifier: Apache-2.0

//! Inspect linked Darwin artifacts against the compiler's pinned libSystem TBD.
//! Run with Zig 0.14.1: macho_audit <zig-lib> <x86_64-macos|aarch64-macos>.
const std = @import("std");
const assert = std.debug.assert;

/// Mach-O CPU types (CPU_TYPE_X86_64 and CPU_TYPE_ARM64).
const cpu_x86_64: u32 = 0x01000007;
const cpu_arm64: u32 = 0x0100000c;
const magic_64: u32 = 0xfeedfacf;
const file_type_execute: u32 = 2;
const mach_header_64_bytes = 32;
const nlist_64_bytes = 16;
const load_command_symtab: u32 = 0x2;
/// LC_LOAD_DYLIB, LC_LOAD_WEAK_DYLIB, LC_REEXPORT_DYLIB and LC_LOAD_UPWARD_DYLIB.
const load_commands_dylib = [_]u32{ 0xc, 0x80000018, 0x8000001f, 0x80000023 };
const system_library = "/usr/lib/libSystem.B.dylib";
/// Each target directory holds 27 translated or 27 C-reference executables.
const executable_count = 27;
const tbd_bytes_max = 32 * 1024 * 1024;
const executable_bytes_max = 256 * 1024 * 1024;
const tbd_separators = " \t\r\n,'\"";

pub fn main() !void {
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    const allocator = arena.allocator();
    const args = try std.process.argsAlloc(allocator);
    assert(args.len > 0);
    if (args.len != 3) return error.UsageZigLibraryAndTarget;
    const target = args[2];
    const cpu: u32 = if (std.mem.eql(u8, target, "x86_64-macos"))
        cpu_x86_64
    else if (std.mem.eql(u8, target, "aarch64-macos"))
        cpu_arm64
    else
        return error.UnsupportedTarget;
    const tbd_path = try std.fmt.allocPrint(allocator, "{s}/libc/darwin/libSystem.tbd", .{args[1]});
    const tbd = try std.fs.cwd().readFileAlloc(allocator, tbd_path, tbd_bytes_max);
    var symbols = try exports_for_target(allocator, tbd, target);
    defer symbols.deinit();
    assert(symbols.count() > 0);
    var report = std.ArrayList(u8).init(allocator);
    var imports = std.ArrayList(u8).init(allocator);
    try report.writer().print("target={s}\nlibSystem_tbd_sha256={s}\n" ++
        "compatible_export_symbols={d}\nnative_execution=false\n", .{
        target, hash(tbd), symbols.count(),
    });
    try report.appendSlice("path\tsha256\tundefined_symbols\tdependent_libraries\n");
    try imports.appendSlice("path\tsymbol\tTBD\n");
    const audit = Audit{ .target = target, .cpu = cpu, .symbols = &symbols };
    for ([_][]const u8{ "bin", "reference" }) |kind| {
        try audit_directory(allocator, audit, kind, &report, &imports);
    }
    const report_path = try std.fmt.allocPrint(allocator, "evidence/platforms/macho-{s}.tsv", .{
        target,
    });
    try std.fs.cwd().writeFile(.{ .sub_path = report_path, .data = report.items });
    const imports_path = try std.fmt.allocPrint(allocator, "evidence/platforms/imports-{s}.tsv", .{
        target,
    });
    try std.fs.cwd().writeFile(.{ .sub_path = imports_path, .data = imports.items });
    std.debug.print("{s}: 27 translated and 27 C-reference executables; " ++
        "all imported symbols occur in compatible macOS export records of the pinned " ++
        "libSystem TBD. Each executable links only /usr/lib/libSystem.B.dylib. " ++
        "Native execution not performed.\n", .{target});
}

/// Settings shared by every executable of one target.
const Audit = struct {
    target: []const u8,
    cpu: u32,
    symbols: *const std.StringHashMap(void),
};

/// Checks every executable of zig-out/<target>/<kind> and appends its rows.
fn audit_directory(
    allocator: std.mem.Allocator,
    audit: Audit,
    kind: []const u8,
    report: *std.ArrayList(u8),
    imports: *std.ArrayList(u8),
) !void {
    assert(audit.cpu == cpu_x86_64 or audit.cpu == cpu_arm64);
    const directory = try std.fmt.allocPrint(allocator, "zig-out/{s}/{s}", .{ audit.target, kind });
    var dir = try std.fs.cwd().openDir(directory, .{ .iterate = true });
    defer dir.close();
    var iterator = dir.iterate();
    var names = std.ArrayList([]const u8).init(allocator);
    while (try iterator.next()) |entry| {
        if (entry.kind == .file and !std.mem.endsWith(u8, entry.name, ".dSYM")) {
            try names.append(try allocator.dupe(u8, entry.name));
        }
    }
    std.mem.sort([]const u8, names.items, {}, less);
    if (names.items.len != executable_count) return error.ExecutableSetChanged;
    for (names.items) |name| {
        const path = try std.fmt.allocPrint(allocator, "{s}/{s}", .{ directory, name });
        const bytes = try dir.readFileAlloc(allocator, name, executable_bytes_max);
        const info = try inspect(allocator, bytes, audit.cpu);
        assert(info.imports.len > 0 and info.libraries == 1);
        for (info.imports) |symbol| {
            if (!audit.symbols.contains(symbol)) {
                std.debug.print("{s}: import not in pinned TBD: {s}\n", .{ path, symbol });
                return error.UnknownSystemImport;
            }
            try imports.writer().print("{s}\t{s}\tpresent\n", .{ path, symbol });
        }
        try report.writer().print("{s}\t{s}\t{d}\t{d}\n", .{
            path, hash(bytes), info.imports.len, info.libraries,
        });
    }
}

/// The SDK exports most system libraries for arm64e, which is the system-library
/// ABI consumed by ordinary arm64 macOS clients. Accept the arm64 family only;
/// never accept another CPU or a different Apple platform's export record.
fn exports_for_target(
    allocator: std.mem.Allocator,
    tbd: []const u8,
    target: []const u8,
) !std.StringHashMap(void) {
    assert(std.mem.eql(u8, target, "x86_64-macos") or std.mem.eql(u8, target, "aarch64-macos"));
    var result = std.StringHashMap(void).init(allocator);
    errdefer result.deinit();
    var exports = false;
    var has_targets = false;
    var compatible = false;
    var cursor: usize = 0;
    // Every iteration advances the cursor, so the loop runs at most tbd.len times.
    while (cursor < tbd.len) {
        const start = cursor;
        const end = std.mem.indexOfScalarPos(u8, tbd, cursor, '\n') orelse tbd.len;
        cursor = @min(end + 1, tbd.len);
        const line = tbd[start..end];
        const text = std.mem.trim(u8, line, " \t\r");
        if (text.len == 0) {
            assert(cursor > start);
            continue;
        }
        if (line[0] != ' ') {
            exports = std.mem.eql(u8, text, "exports:") or std.mem.eql(u8, text, "reexports:");
            has_targets = false;
            compatible = false;
        } else if (exports and std.mem.startsWith(u8, text, "- targets:")) {
            const list = try bracket_list(tbd, start);
            cursor = list.end;
            has_targets = true;
            compatible = list_has_compatible_target(list.values, target);
        } else if (exports and is_symbol_list(text)) {
            if (!has_targets) return error.ExportWithoutTarget;
            const list = try bracket_list(tbd, start);
            cursor = list.end;
            if (compatible) {
                var tokens = std.mem.tokenizeAny(u8, list.values, tbd_separators);
                while (tokens.next()) |token| try result.put(token, {});
            }
        }
        assert(cursor > start);
    }
    if (result.count() == 0) return error.NoCompatibleExports;
    return result;
}

fn is_symbol_list(text: []const u8) bool {
    assert(text.len <= 64 * 1024 * 1024);
    assert(text.len <= 64 * 1024 * 1024);
    return std.mem.startsWith(u8, text, "symbols:") or
        std.mem.startsWith(u8, text, "weak-symbols:") or
        std.mem.startsWith(u8, text, "thread-local-symbols:");
}

/// Returns whether a TBD `targets` list names a record usable by `target`.
fn list_has_compatible_target(values: []const u8, target: []const u8) bool {
    assert(values.len <= 64 * 1024 * 1024);
    const intel = std.mem.eql(u8, target, "x86_64-macos");
    assert(intel or std.mem.eql(u8, target, "aarch64-macos"));
    var compatible = false;
    var tokens = std.mem.tokenizeAny(u8, values, tbd_separators);
    while (tokens.next()) |token| {
        compatible = compatible or if (intel)
            std.mem.eql(u8, token, target)
        else
            std.mem.eql(u8, token, "arm64-macos") or std.mem.eql(u8, token, "arm64e-macos");
    }
    return compatible;
}

/// Returns the text between the first '[' at or after `start` and the next ']'.
fn bracket_list(input: []const u8, start: usize) !struct { values: []const u8, end: usize } {
    assert(start < input.len);
    const open = std.mem.indexOfScalarPos(u8, input, start, '[') orelse
        return error.MissingTbdList;
    const close = std.mem.indexOfScalarPos(u8, input, open + 1, ']') orelse
        return error.UnterminatedTbdList;
    assert(start <= open and open < close and close < input.len);
    return .{ .values = input[open + 1 .. close], .end = close + 1 };
}

const Info = struct { imports: []const []const u8, libraries: usize };
const SymbolTable = struct { offset: u32, count: u32, strings: u32, string_bytes: u32 };
const LoadCommands = struct { table: SymbolTable, libraries: usize };

fn inspect(allocator: std.mem.Allocator, bytes: []const u8, cpu: u32) !Info {
    assert(cpu == cpu_x86_64 or cpu == cpu_arm64);
    if (try read_u32(bytes, 0) != magic_64 or try read_u32(bytes, 4) != cpu or
        try read_u32(bytes, 12) != file_type_execute) return error.InvalidMachOExecutable;
    const commands = try read_load_commands(bytes);
    const symtab = commands.table;
    if (@as(usize, symtab.strings) + symtab.string_bytes > bytes.len) {
        return error.TruncatedStrings;
    }
    const imports = try collect_imports(allocator, bytes, symtab);
    assert(commands.libraries == 1);
    return .{ .imports = imports, .libraries = commands.libraries };
}

/// Walks the load commands; the only dynamic dependency may be libSystem.
/// Each command is at least eight bytes and must lie inside the file, so the
/// loop stops with an error after at most bytes.len / 8 commands.
fn read_load_commands(bytes: []const u8) !LoadCommands {
    const commands = try read_u32(bytes, 16);
    const command_bytes = try read_u32(bytes, 20);
    var cursor: usize = mach_header_64_bytes;
    var table: ?SymbolTable = null;
    var libraries: usize = 0;
    for (0..commands) |_| {
        const tag = try read_u32(bytes, cursor);
        const length = try read_u32(bytes, cursor + 4);
        if (length < 8 or cursor + length > bytes.len) return error.TruncatedLoadCommand;
        if (tag == load_command_symtab) {
            if (table != null) return error.DuplicateSymbolTable;
            table = .{
                .offset = try read_u32(bytes, cursor + 8),
                .count = try read_u32(bytes, cursor + 12),
                .strings = try read_u32(bytes, cursor + 16),
                .string_bytes = try read_u32(bytes, cursor + 20),
            };
        } else if (std.mem.indexOfScalar(u32, &load_commands_dylib, tag) != null) {
            const name_offset = try read_u32(bytes, cursor + 8);
            if (name_offset >= length) return error.InvalidLibraryOffset;
            const name = try terminated(bytes[cursor + name_offset .. cursor + length]);
            if (!std.mem.eql(u8, name, system_library)) return error.UnexpectedDynamicDependency;
            libraries += 1;
        }
        cursor += length;
        assert(cursor <= bytes.len);
    }
    if (cursor != mach_header_64_bytes + command_bytes or libraries != 1) {
        return error.InvalidLoadCommands;
    }
    const symtab = table orelse return error.NoSymbolTable;
    assert(libraries == 1);
    return .{ .table = symtab, .libraries = libraries };
}

/// Returns the sorted names of undefined external symbols. Each entry must be
/// readable from the file, so the loop ends with an error after at most
/// bytes.len / 16 entries.
fn collect_imports(
    allocator: std.mem.Allocator,
    bytes: []const u8,
    symtab: SymbolTable,
) ![]const []const u8 {
    assert(@as(usize, symtab.strings) + symtab.string_bytes <= bytes.len);
    var imports = std.ArrayList([]const u8).init(allocator);
    for (0..symtab.count) |index| {
        const offset = @as(usize, symtab.offset) + index * nlist_64_bytes;
        const string_index = try read_u32(bytes, offset);
        if (offset + nlist_64_bytes > bytes.len) return error.TruncatedSymbols;
        const n_type = bytes[offset + 4];
        // Keep only undefined (N_UNDF), external, non-debugging entries.
        if (n_type & 0xe0 != 0 or n_type & 0x0e != 0 or n_type & 1 == 0) continue;
        if (string_index >= symtab.string_bytes) return error.InvalidSymbolName;
        const strings_end = @as(usize, symtab.strings) + symtab.string_bytes;
        const name = try terminated(bytes[symtab.strings + string_index .. strings_end]);
        if (name.len == 0) return error.EmptyImport;
        try imports.append(name);
    }
    if (imports.items.len == 0) return error.NoSystemImports;
    std.mem.sort([]const u8, imports.items, {}, less);
    assert(imports.items.len <= symtab.count);
    return imports.items;
}

fn read_u32(bytes: []const u8, offset: usize) !u32 {
    assert(bytes.len <= 64 * 1024 * 1024);
    assert(bytes.len <= 64 * 1024 * 1024);
    if (offset > bytes.len or bytes.len - offset < 4) return error.TruncatedMachO;
    return std.mem.readInt(u32, bytes[offset..][0..4], .little);
}
fn terminated(bytes: []const u8) ![]const u8 {
    assert(bytes.len <= 64 * 1024 * 1024);
    assert(bytes.len <= 64 * 1024 * 1024);
    return bytes[0 .. std.mem.indexOfScalar(u8, bytes, 0) orelse
        return error.UnterminatedMachOString];
}
fn hash(bytes: []const u8) [64]u8 {
    assert(bytes.len <= 64 * 1024 * 1024);
    assert(bytes.len <= 64 * 1024 * 1024);
    var digest: [32]u8 = undefined;
    std.crypto.hash.sha2.Sha256.hash(bytes, &digest, .{});
    return std.fmt.bytesToHex(digest, .lower);
}
fn less(_: void, left: []const u8, right: []const u8) bool {
    assert(left.len <= 64 * 1024 * 1024);
    assert(left.len <= 64 * 1024 * 1024);
    return std.mem.lessThan(u8, left, right);
}

test "invalid and truncated Mach-O input is rejected" {
    try std.testing.expectError(
        error.TruncatedMachO,
        inspect(std.testing.allocator, "", 0x01000007),
    );
    try std.testing.expectError(
        error.InvalidMachOExecutable,
        inspect(std.testing.allocator, &([_]u8{0} ** 32), 0x01000007),
    );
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
    var intel = try exports_for_target(std.testing.allocator, fixture, "x86_64-macos");
    defer intel.deinit();
    var arm = try exports_for_target(std.testing.allocator, fixture, "aarch64-macos");
    defer arm.deinit();
    try std.testing.expectEqual(@as(u32, 2), intel.count());
    try std.testing.expectEqual(@as(u32, 2), arm.count());
    try std.testing.expect(intel.contains("_intel_only") and !intel.contains("_arm_only"));
    try std.testing.expect(arm.contains("_arm_only") and !arm.contains("_intel_only"));
    try std.testing.expect(intel.contains("_shared$ABI") and arm.contains("_shared$ABI"));
    try std.testing.expect(!intel.contains("_wrong_platform") and !arm.contains("_wrong_platform"));
    try std.testing.expect(!intel.contains("_not_an_export") and !arm.contains("_not_an_export"));
}
