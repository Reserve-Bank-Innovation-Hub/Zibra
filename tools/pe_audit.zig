// SPDX-License-Identifier: Apache-2.0

//! Verify PE32+ x86_64 console executables and each import against the selected
//! architecture's preprocessed definitions from the pinned MinGW toolchain.
const std = @import("std");
const assert = std.debug.assert;
const Import = struct { dll: []const u8, symbol: []const u8 };
const Section = struct { rva: u32, size: u32, offset: u32 };
const Catalog = std.StringHashMap(std.StringHashMap(void));

/// Executable directories below zig-out/x86_64-windows-gnu.
const kinds = [_][]const u8{ "bin", "reference", "tests" };
const executable_count = 27;
const test_tool_count = 7;
const executable_bytes_max = 256 * 1024 * 1024;
const definition_bytes_max = 4 * 1024 * 1024;
const include_bytes_max = 1024 * 1024;
const preprocessed_bytes_max = 8 * 1024 * 1024;
/// Upper bound on named imports from one DLL; exceeding it is rejected.
const thunks_per_dll_max = 8192;
const import_descriptor_bytes = 20;
const section_header_bytes = 40;

/// Report buffers and the lazily loaded export catalog shared by all executables.
const Audit = struct {
    allocator: std.mem.Allocator,
    io: std.Io,
    zig_lib: []const u8,
    catalog: Catalog,
    definitions: std.ArrayList(u8),
    imports: std.ArrayList(u8),
    artifacts: std.ArrayList(u8),
    count: usize = 0,
};

pub fn main(init: std.process.Init) !void {
    const allocator = init.arena.allocator();
    const io = init.io;
    const args = try init.minimal.args.toSlice(allocator);
    assert(args.len > 0);
    if (args.len != 2) return error.UsagePinnedZigLibrary;
    var audit = Audit{
        .allocator = allocator,
        .io = io,
        .zig_lib = args[1],
        .catalog = Catalog.init(allocator),
        .definitions = .empty,
        .imports = .empty,
        .artifacts = .empty,
    };
    try audit.imports.appendSlice(allocator, "path\tdll\tsymbol\tdefinition\n");
    try audit.artifacts.appendSlice(allocator, "path\tsha256\timports\n");
    for (kinds) |kind| try audit_directory(&audit, kind);
    assert(audit.count == 2 * executable_count + test_tool_count);
    // Every executable imports at least one symbol, which loads its DLL.
    assert(audit.catalog.count() > 0);
    const cwd = std.Io.Dir.cwd();
    try cwd.writeFile(io, .{
        .sub_path = "docs/evidence/platforms/pe-x86_64-windows-gnu.tsv",
        .data = audit.artifacts.items,
    });
    try cwd.writeFile(io, .{
        .sub_path = "docs/evidence/platforms/imports-x86_64-windows-gnu.tsv",
        .data = audit.imports.items,
    });
    try cwd.writeFile(io, .{
        .sub_path = "docs/evidence/platforms/windows-import-definitions.sha256",
        .data = audit.definitions.items,
    });
    std.debug.print("{d} PE32+ x86_64 console executables " ++
        "(27 translated, 27 C references, 7 native test tools); " ++
        "imports verified against architecture-selected pinned MinGW definitions " ++
        "for {d} Windows system DLLs. Native execution not performed.\n", .{
        audit.count, audit.catalog.count(),
    });
}

/// Checks every .exe of zig-out/x86_64-windows-gnu/<kind> and appends its rows.
fn audit_directory(audit: *Audit, kind: []const u8) !void {
    assert(kind.len <= 64 * 1024 * 1024);
    const count_before = audit.count;
    const allocator = audit.allocator;
    const io = audit.io;
    const root = try std.fmt.allocPrint(allocator, "zig-out/x86_64-windows-gnu/{s}", .{kind});
    var directory = try std.Io.Dir.cwd().openDir(io, root, .{ .iterate = true });
    defer directory.close(io);
    var iterator = directory.iterate();
    var names: std.ArrayList([]const u8) = .empty;
    while (try iterator.next(io)) |entry| {
        if (entry.kind == .file and std.mem.endsWith(u8, entry.name, ".exe")) {
            try names.append(allocator, try allocator.dupe(u8, entry.name));
        }
    }
    std.mem.sort([]const u8, names.items, {}, less);
    const tests = std.mem.eql(u8, kind, "tests");
    const expected: usize = if (tests) test_tool_count else executable_count;
    if (names.items.len != expected) return error.ExecutableSetChanged;
    for (names.items) |name| {
        const path = try std.fmt.allocPrint(allocator, "{s}/{s}", .{ root, name });
        const bytes = try directory.readFileAlloc(
            io,
            name,
            allocator,
            .limited(executable_bytes_max),
        );
        const items = try inspect(allocator, bytes);
        if (std.mem.endsWith(u8, name, "-rand-fixed.exe")) try check_fixed_clock(items);
        for (items) |item| try check_import(audit, path, item);
        try audit.artifacts.print(allocator, "{s}\t{s}\t{d}\n", .{
            path, hash(bytes), items.len,
        });
        audit.count += 1;
    }
    assert(audit.count == count_before + expected);
}

/// The fixed-clock test tools must use the CRT generator and no real clock.
fn check_fixed_clock(items: []const Import) !void {
    assert(items.len <= 64 * 1024 * 1024);
    assert(items.len > 0);
    var random_import = false;
    for (items) |item| {
        if (std.mem.eql(u8, item.symbol, "_time64")) return error.TestClockStillImportsRealClock;
        if (std.mem.eql(u8, item.symbol, "rand")) random_import = true;
    }
    if (!random_import) return error.RandomCliDoesNotUseCrtGenerator;
}

/// Verifies one import against the pinned definitions of its DLL.
fn check_import(audit: *Audit, path: []const u8, item: Import) !void {
    const imports_len_before = audit.imports.items.len;
    if (!allowed_dll(item.dll)) return error.UnexpectedRuntimeDependency;
    if (!audit.catalog.contains(item.dll)) {
        const definitions = &audit.definitions;
        const exports = try load_exports(
            audit.allocator,
            audit.io,
            audit.zig_lib,
            item.dll,
            definitions,
        );
        try audit.catalog.put(item.dll, exports);
    }
    assert(audit.catalog.contains(item.dll));
    if (!audit.catalog.get(item.dll).?.contains(item.symbol)) {
        std.debug.print("{s}: {s}!{s} is absent from x86_64 definitions\n", .{
            path, item.dll, item.symbol,
        });
        return error.UnknownSystemImport;
    }
    try audit.imports.print(audit.allocator, "{s}\t{s}\t{s}\tpresent-x86_64\n", .{
        path, item.dll, item.symbol,
    });
    assert(audit.imports.items.len > imports_len_before);
}

/// Preprocesses the DLL's pinned MinGW definition file and records the hashes
/// of every input and of the captured output in `evidence`.
fn load_exports(
    allocator: std.mem.Allocator,
    io: std.Io,
    lib: []const u8,
    dll: []const u8,
    evidence: *std.ArrayList(u8),
) !std.StringHashMap(void) {
    assert(std.mem.endsWith(u8, dll, ".dll"));
    const evidence_len_before = evidence.items.len;
    const cwd = std.Io.Dir.cwd();
    const base = try std.fmt.allocPrint(allocator, "{s}/libc/mingw/lib-common/{s}.def", .{
        lib, dll[0 .. dll.len - 4],
    });
    const in_path = try std.fmt.allocPrint(allocator, "{s}.in", .{base});
    const path = if (cwd.access(io, base, .{})) |_| base else |_| in_path;
    const original = try cwd.readFileAlloc(io, path, allocator, .limited(definition_bytes_max));
    try evidence.print(allocator, "{s}  {s}\n", .{ hash(original), path });
    const include = try std.fmt.allocPrint(allocator, "{s}/libc/mingw/def-include", .{lib});
    for ([_][]const u8{ "func.def.in", "crt-aliases.def.in" }) |name| {
        const dependency = try std.fmt.allocPrint(allocator, "{s}/{s}", .{ include, name });
        const input = try cwd.readFileAlloc(io, dependency, allocator, .limited(include_bytes_max));
        if (std.mem.find(u8, evidence.items, dependency) == null) {
            try evidence.print(allocator, "{s}  {s}\n", .{ hash(input), dependency });
        }
    }
    const result = try std.process.run(allocator, io, .{
        .argv = &.{
            "clang", "-target", "x86_64-w64-windows-gnu", "-E",    "-P",
            "-x",    "c",       "-I",                     include, path,
        },
        .stdout_limit = .limited(preprocessed_bytes_max),
        .stderr_limit = .limited(preprocessed_bytes_max),
    });
    if (result.term != .exited or result.term.exited != 0) {
        std.debug.print("{s}: {s}\n", .{ path, result.stderr });
        return error.DefinitionPreprocessingFailed;
    }
    try cwd.createDirPath(io, "docs/evidence/platforms/windows-definitions");
    const capture = try std.fmt.allocPrint(
        allocator,
        "docs/evidence/platforms/windows-definitions/{s}.def",
        .{dll},
    );
    try cwd.writeFile(io, .{ .sub_path = capture, .data = result.stdout });
    try evidence.print(allocator, "{s}  {s}\n", .{ hash(result.stdout), capture });
    assert(evidence.items.len > evidence_len_before);
    return parse_exports(allocator, result.stdout);
}

fn parse_exports(allocator: std.mem.Allocator, input: []const u8) !std.StringHashMap(void) {
    assert(input.len <= 64 * 1024 * 1024);
    var exports = std.StringHashMap(void).init(allocator);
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
        if (std.mem.findAny(u8, symbol, "()#") != null) return error.UnexpandedDefinition;
        try exports.put(std.mem.trim(u8, symbol, "\""), {});
        // DEF 'local == exported' aliases do not introduce an actual DLL
        // export named 'local'; the underlying export is checked separately.
        if (std.mem.find(u8, text, "==")) |at| {
            _ = exports.remove(std.mem.trim(u8, symbol, "\""));
            var right = std.mem.tokenizeAny(u8, text[at + 2 ..], " \t;");
            const exported = right.next() orelse return error.InvalidAlias;
            try exports.put(std.mem.trim(u8, exported, "\""), {});
        }
        assert(section and exports.count() > 0);
    }
    if (exports.count() == 0) return error.EmptyDefinition;
    return exports;
}

/// Location of the section table and import directory of a validated image.
const Headers = struct { sections: []const Section, import_rva: u32, import_size: u32 };

fn inspect(allocator: std.mem.Allocator, bytes: []const u8) ![]Import {
    const headers = try read_headers(allocator, bytes);
    const imports = try collect_imports(allocator, bytes, headers);
    assert(imports.len > 0);
    for (imports) |item| {
        for (item.dll) |byte| assert(!std.ascii.isUpper(byte));
    }
    return imports;
}

/// Validates the DOS, COFF and PE32+ optional headers of a console executable.
fn read_headers(allocator: std.mem.Allocator, bytes: []const u8) !Headers {
    assert(bytes.len <= 64 * 1024 * 1024);
    if (try integer(u16, bytes, 0) != 0x5a4d) return error.InvalidDosHeader;
    const pe: usize = try integer(u32, bytes, 0x3c);
    if (try integer(u32, bytes, pe) != 0x4550) return error.InvalidPeSignature;
    if (try integer(u16, bytes, pe + 4) != 0x8664) return error.WrongArchitecture;
    const section_count = try integer(u16, bytes, pe + 6);
    const optional_size = try integer(u16, bytes, pe + 20);
    const characteristics = try integer(u16, bytes, pe + 22);
    // Require IMAGE_FILE_EXECUTABLE_IMAGE and reject IMAGE_FILE_DLL.
    if (characteristics & 2 == 0 or characteristics & 0x2000 != 0) return error.NotExecutable;
    const optional = pe + 24;
    if (optional_size < 240 or try integer(u16, bytes, optional) != 0x20b) {
        return error.InvalidPe32PlusHeader;
    }
    if (try integer(u16, bytes, optional + 68) != 3) return error.NotConsoleExecutable;
    if (try integer(u32, bytes, optional + 108) < 14) return error.MissingDataDirectories;
    // Data directory 13 is the delay-load import table.
    if (try integer(u32, bytes, optional + 112 + 13 * 8) != 0) return error.DelayImportsNotAudited;
    const import_rva = try integer(u32, bytes, optional + 120);
    const import_size = try integer(u32, bytes, optional + 124);
    const sections = try allocator.alloc(Section, section_count);
    for (sections, 0..) |*section, i| {
        const offset = optional + optional_size + i * section_header_bytes;
        section.* = .{
            .rva = try integer(u32, bytes, offset + 12),
            .size = try integer(u32, bytes, offset + 16),
            .offset = try integer(u32, bytes, offset + 20),
        };
    }
    assert(sections.len == section_count);
    return .{ .sections = sections, .import_rva = import_rva, .import_size = import_size };
}

/// Walks the import directory. It must end with a null descriptor inside
/// `import_size`, so the loop runs at most import_size / 20 times.
fn collect_imports(allocator: std.mem.Allocator, bytes: []const u8, headers: Headers) ![]Import {
    assert(bytes.len <= 64 * 1024 * 1024);
    const sections = headers.sections;
    const start = try file_offset(sections, headers.import_rva, headers.import_size, bytes.len);
    var result: std.ArrayList(Import) = .empty;
    var cursor = start;
    while (true) : (cursor += import_descriptor_bytes) {
        if (cursor - start + import_descriptor_bytes > headers.import_size) {
            return error.UnterminatedImportDirectory;
        }
        const lookup = try integer(u32, bytes, cursor);
        const dll_rva = try integer(u32, bytes, cursor + 12);
        const first = try integer(u32, bytes, cursor + 16);
        if (lookup == 0 and dll_rva == 0 and first == 0) break;
        const dll_name = try c_string(bytes, try file_offset(sections, dll_rva, 1, bytes.len));
        const dll = try std.ascii.allocLowerString(allocator, dll_name);
        const thunk_rva = if (lookup != 0) lookup else first;
        try append_thunks(allocator, bytes, sections, dll, thunk_rva, &result);
    }
    assert(cursor - start + import_descriptor_bytes <= headers.import_size);
    if (result.items.len == 0) return error.EmptyImports;
    return result.items;
}

/// Appends the named imports of one DLL's null-terminated thunk table.
/// Ordinal imports and more than `thunks_per_dll_max` entries are rejected.
fn append_thunks(
    allocator: std.mem.Allocator,
    bytes: []const u8,
    sections: []const Section,
    dll: []const u8,
    thunk_rva_first: u32,
    result: *std.ArrayList(Import),
) !void {
    const result_len_before = result.items.len;
    var thunk_rva = thunk_rva_first;
    var entries: usize = 0;
    while (true) : (thunk_rva = try std.math.add(u32, thunk_rva, 8)) {
        const thunk = try integer(u64, bytes, try file_offset(sections, thunk_rva, 8, bytes.len));
        if (thunk == 0) break;
        if (thunk & 0x8000000000000000 != 0) return error.OrdinalImportNotAudited;
        if (thunk > std.math.maxInt(u32) or entries >= thunks_per_dll_max) {
            return error.InvalidImportThunk;
        }
        // The hint/name entry is a two-byte hint followed by the name.
        const name_at = try file_offset(sections, @intCast(thunk), 3, bytes.len);
        const symbol = try c_string(bytes, name_at + 2);
        try result.append(allocator, .{ .dll = dll, .symbol = symbol });
        entries += 1;
    }
    assert(entries <= thunks_per_dll_max);
    assert(result.items.len == result_len_before + entries);
}

fn file_offset(sections: []const Section, rva: u32, size: u32, file_size: usize) !usize {
    assert(sections.len <= 64 * 1024 * 1024);
    for (sections) |section| {
        if (rva < section.rva) continue;
        const delta = rva - section.rva;
        if (delta > section.size or size > section.size - delta) continue;
        const offset: usize = @as(usize, section.offset) + delta;
        if (offset > file_size or size > file_size - offset) return error.TruncatedPe;
        assert(offset + size <= file_size);
        return offset;
    }
    return error.InvalidRelativeAddress;
}
fn integer(comptime T: type, bytes: []const u8, offset: usize) !T {
    assert(bytes.len <= 64 * 1024 * 1024);
    if (offset > bytes.len or @sizeOf(T) > bytes.len - offset) return error.TruncatedPe;
    return std.mem.readInt(T, bytes[offset..][0..@sizeOf(T)], .little);
}
fn c_string(bytes: []const u8, offset: usize) ![]const u8 {
    assert(bytes.len <= 64 * 1024 * 1024);
    if (offset >= bytes.len) return error.TruncatedPe;
    const end = std.mem.findScalarPos(u8, bytes, offset, 0) orelse
        return error.UnterminatedPeString;
    assert(offset <= end and end < bytes.len);
    return bytes[offset..end];
}
fn allowed_dll(dll: []const u8) bool {
    assert(dll.len <= 64 * 1024 * 1024);
    return std.mem.eql(u8, dll, "kernel32.dll") or std.mem.eql(u8, dll, "ntdll.dll") or
        std.mem.eql(u8, dll, "advapi32.dll") or
        (std.mem.startsWith(u8, dll, "api-ms-win-crt-") and
            std.mem.endsWith(u8, dll, "-l1-1-0.dll"));
}
fn hash(bytes: []const u8) [64]u8 {
    assert(bytes.len <= 64 * 1024 * 1024);
    var digest: [32]u8 = undefined;
    std.crypto.hash.sha2.Sha256.hash(bytes, &digest, .{});
    return std.fmt.bytesToHex(digest, .lower);
}
fn less(_: void, left: []const u8, right: []const u8) bool {
    assert(left.len <= 64 * 1024 * 1024);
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
    try std.testing.expect(!allowed_dll("libwinpthread-1.dll"));
    try std.testing.expect(!allowed_dll("ucrt-replacement.dll"));
    var exports = try parse_exports(
        std.testing.allocator,
        "LIBRARY sample\nEXPORTS\nactual\nalias == actual\n",
    );
    defer exports.deinit();
    try std.testing.expect(exports.contains("actual"));
    try std.testing.expect(!exports.contains("alias"));
    try std.testing.expectError(
        error.UnexpandedDefinition,
        parse_exports(std.testing.allocator, "EXPORTS\nF_ARM64(only_arm)\n"),
    );
}
