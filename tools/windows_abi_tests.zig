// SPDX-License-Identifier: Apache-2.0

//! Execute unchanged Win64 machine code on the x86_64 Linux host. objcopy only
//! changes the object container; the callable functions use the Windows ABI.
//! This exercises varargs/asm aliases, not Windows kernel/CRT behavior.
const std = @import("std");
const assert = std.debug.assert;
const Allocator = std.mem.Allocator;
const Io = std.Io;
const print = std.fmt.allocPrint;
const windows = @import("windows.zig");
const restore_coff_aliases = @import("darwin.zig").restore_coff_aliases;

const root = "docs/evidence/platforms/windows-abi";

/// The test runner supplies the process io implementation and environment.
fn test_io() Io {
    return std.testing.io;
}

test "actual generated Windows main-name helper recognizes installed exe paths" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const allocator = arena.allocator();
    const io = test_io();
    const cwd = Io.Dir.cwd();
    const environ = std.testing.environ;
    const zig = try environ.getAlloc(allocator, "ZIBRA_ZIG17");
    const source_bytes = try cwd.readFileAlloc(
        io,
        "reference/generated/targets/x86_64-windows-gnu/src/cobra_prep.zig",
        allocator,
        .limited(4 * 1024 * 1024),
    );
    const start = std.mem.find(u8, source_bytes, "fn __zibra_main_name(") orelse
        return error.MissingMainNameHelper;
    const extension_marker = std.mem.find(u8, source_bytes[start..], //
        "\n// Zibra extension (Apache-2.0)");
    // The relex extension is appended after the main-name helper; the fixture
    // compiles the helper standalone and must not include the extension code.
    const helper = if (extension_marker) |at|
        source_bytes[start .. start + at]
    else
        source_bytes[start..];
    try std.testing.expect(std.mem.find(u8, helper, "basenameWindows") != null);
    const fixture = try std.mem.concat(allocator, u8, &.{ helper, main_name_driver });
    try cwd.createDirPath(io, root);
    try cwd.writeFile(io, .{ .sub_path = root ++ "/dispatch.zig", .data = fixture });
    _ = try command(allocator, io, &.{ zig, "run", root ++ "/dispatch.zig", "-lc" });
    const changed = windows.fix_main_name(allocator, "", "src/cobra_prep.c");
    try std.testing.expectError(error.WindowsMainNameShapeChanged, changed);
}

// Appended to the generated helper. Long lines are split with `++`; the bytes
// are unchanged.
const main_name_driver =
    \\
    \\extern "c" fn strstr([*c]const u8, [*c]const u8) [*c]u8;
    \\pub fn main() !void {
    \\    const std = @import("std");
    \\    for ([_][*:0]const u8{"zibra", "zibra.exe", "C:\\Tools\\zibra.exe",
++ " \"D:/Tools/ZIBRA.EXE\", \"cobra.exe\"}) |name|\n" ++
    \\        try std.testing.expect(__zibra_main_name(name) != null);
    \\    for ([_][*:0]const u8{"zibra-cfg.exe", "zibra.exe.old",
++ " \"C:\\\\zibra.exe\\\\binop.exe\", \"other.exe\"}) |name|\n" ++
    \\        try std.testing.expect(__zibra_main_name(name) == null);
    \\}
;

/// External toolchain paths supplied by the build.
const Tools = struct {
    zig: []const u8,
    lib: []const u8,
    translator: []const u8,
};

test "Win64 translated variadic wrappers and COFF aliases execute with original C ABI" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const allocator = arena.allocator();
    const io = test_io();
    const cwd = Io.Dir.cwd();
    const environ = std.testing.environ;
    const tools: Tools = .{
        .zig = try environ.getAlloc(allocator, "ZIBRA_ZIG17"),
        .lib = try environ.getAlloc(allocator, "ZIBRA_LIB17"),
        .translator = try environ.getAlloc(allocator, "ZIBRA_TRANSLATE_C"),
    };
    try cwd.createDirPath(io, root);
    try cwd.writeFile(io, .{ .sub_path = root ++ "/original.c", .data = source });
    try cwd.writeFile(io, .{ .sub_path = root ++ "/driver.zig", .data = driver });
    try write_translation(allocator, io, tools);
    try build_objects(allocator, io, tools.zig);
    var observations: [2]std.process.RunResult = undefined;
    for ([_][]const u8{ "original", "translated" }, 0..) |name, i| {
        observations[i] = try run_converted(allocator, io, tools.zig, name);
    }
    const exited = std.process.Child.Term{ .exited = 0 };
    try std.testing.expectEqual(exited, observations[0].term);
    try std.testing.expectEqualStrings("0\n7\n28\n1625\n115\n123\n", observations[0].stdout);
    try std.testing.expectEqualStrings("", observations[0].stderr);
    try std.testing.expectEqual(observations[0].term, observations[1].term);
    try std.testing.expectEqualStrings(observations[0].stdout, observations[1].stdout);
    try std.testing.expectEqualStrings(observations[0].stderr, observations[1].stderr);
    try check_traps(allocator, io);
}

/// Prepare, translate, alias, and repair the C fixture into translated.zig.
fn write_translation(allocator: Allocator, io: Io, tools: Tools) !void {
    const cwd = Io.Dir.cwd();
    const ast_json = try command(allocator, io, &.{
        "clang",         "-target", "x86_64-w64-windows-gnu", "-std=c99",
        "-fsyntax-only", "-Xclang", "-ast-dump=json",         root ++ "/original.c",
    });
    const ast = try std.json.parseFromSlice(std.json.Value, allocator, ast_json, .{});
    const prepared = try windows.prepare(allocator, source, ast.value);
    try std.testing.expectEqual(@as(usize, 3), prepared.functions.len);
    try cwd.writeFile(io, .{ .sub_path = root ++ "/prepared.c", .data = prepared.output });
    const lib_arg = try print(allocator, "--zig-lib={s}", .{tools.lib});
    const raw = try command(allocator, io, &.{
        tools.translator, "--target=x86_64-windows-gnu", "-lc",
        lib_arg,          "--",                          root ++ "/prepared.c",
    });
    try cwd.writeFile(io, .{ .sub_path = root ++ "/raw.zig", .data = raw });
    try std.testing.expect(std.mem.find(u8, raw, "demoted to extern") == null);
    const raw_z = try allocator.dupeSentinel(u8, raw, 0);
    const renamed = try restore_coff_aliases(allocator, prepared.output, raw_z);
    try std.testing.expectEqual(@as(usize, 1), renamed.declarations);
    try std.testing.expectEqual(@as(usize, 1), renamed.renamed);
    const renamed_z = try allocator.dupeSentinel(u8, renamed.output, 0);
    const output = try windows.fix(allocator, renamed_z, prepared.functions);
    try cwd.writeFile(io, .{ .sub_path = root ++ "/translated.zig", .data = output });
    for ([_][]const u8{ "helpers.zig", "c_builtins.zig" }) |name| {
        const helper = try print(allocator, "tooling/packages/translate-c/lib/{s}", .{name});
        const destination = try print(allocator, root ++ "/{s}", .{name});
        try cwd.copyFile(helper, cwd, destination, io, .{});
    }
}

/// Compile the C reference and the translation to COFF objects and LLVM IR.
fn build_objects(allocator: Allocator, io: Io, zig: []const u8) !void {
    assert(zig.len <= 64 * 1024 * 1024);
    assert(zig.len != 0);
    const cc = [_][]const u8{ zig, "cc", "-target", "x86_64-windows-gnu", "-std=c99", "-O2" };
    _ = try command(allocator, io, &(cc ++ [_][]const u8{
        "-ffreestanding",      "-fno-asynchronous-unwind-tables", "-c",
        root ++ "/original.c", "-o",                              root ++ "/original.obj",
    }));
    _ = try command(allocator, io, &(cc ++ [_][]const u8{
        "-ffreestanding", "-S", "-emit-llvm", root ++ "/original.c", "-o", root ++ "/original.ll",
    }));
    _ = try command(allocator, io, &.{
        zig,                                           "build-obj",
        root ++ "/translated.zig",                     "-target",
        "x86_64-windows-gnu",                          "-O",
        "ReleaseFast",                                 "-femit-bin=" ++ root ++ "/translated.obj",
        "-femit-llvm-ir=" ++ root ++ "/translated.ll",
    });
    const cwd = Io.Dir.cwd();
    for ([_][]const u8{ "original", "translated" }) |name| {
        const path = try print(allocator, root ++ "/{s}.ll", .{name});
        const ir = try cwd.readFileAlloc(io, path, allocator, .limited(4 * 1024 * 1024));
        const starts = std.mem.count(u8, ir, "call void @llvm.va_start.p0(");
        const ends = std.mem.count(u8, ir, "call void @llvm.va_end.p0(");
        try std.testing.expectEqual(@as(usize, 3), starts);
        try std.testing.expectEqual(@as(usize, 3), ends);
    }
}

/// Convert one COFF object to ELF, link it with the Linux driver, and run it.
fn run_converted(
    allocator: Allocator,
    io: Io,
    zig: []const u8,
    name: []const u8,
) !std.process.RunResult {
    assert(zig.len <= 64 * 1024 * 1024);
    assert(name.len != 0);
    const cwd = Io.Dir.cwd();
    const input = try print(allocator, root ++ "/{s}.obj", .{name});
    const object = try print(allocator, root ++ "/{s}.o", .{name});
    _ = try command(allocator, io, &.{
        "objcopy",                 "-O",                        "elf64-x86-64",
        "--strip-debug",           "--remove-section=.debug*",  "--remove-section=.pdata",
        "--remove-section=.xdata", "--remove-section=.drectve", input,
        object,
    });
    // GNU objcopy retains COFF's in-place addends but emits zero ELF RELA
    // addends. Move those values into RELA, subtracting the four-byte
    // instruction-relative base; executable/data section bytes stay exact.
    const elf = try cwd.readFileAlloc(io, object, allocator, .limited(8 * 1024 * 1024));
    const coff = try cwd.readFileAlloc(io, input, allocator, .limited(8 * 1024 * 1024));
    try restore_relative_addends(coff, elf);
    try cwd.writeFile(io, .{ .sub_path = object, .data = elf });
    // Retain and compare .text bytes before/after container conversion.
    const coff_text = try print(allocator, root ++ "/{s}-coff.text", .{name});
    const elf_text = try print(allocator, root ++ "/{s}-elf.text", .{name});
    const coff_dump = try print(allocator, ".text={s}", .{coff_text});
    const elf_dump = try print(allocator, ".text={s}", .{elf_text});
    _ = try command(allocator, io, &.{ "llvm-objcopy", "--dump-section", coff_dump, input });
    _ = try command(allocator, io, &.{ "llvm-objcopy", "--dump-section", elf_dump, object });
    try std.testing.expectEqualSlices(
        u8,
        try cwd.readFileAlloc(io, coff_text, allocator, .limited(1024 * 1024)),
        try cwd.readFileAlloc(io, elf_text, allocator, .limited(1024 * 1024)),
    );
    const binary = try print(allocator, root ++ "/{s}", .{name});
    const emit = try print(allocator, "-femit-bin={s}", .{binary});
    _ = try command(allocator, io, &.{
        zig,  "build-exe",   root ++ "/driver.zig", object,    "-target", "x86_64-linux-musl",
        "-O", "ReleaseSafe", "-lc",                 "-static", emit,
    });
    const observation = try std.process.run(allocator, io, .{ .argv = &.{binary} });
    const stdout_path = try print(allocator, root ++ "/{s}.stdout", .{name});
    const stderr_path = try print(allocator, root ++ "/{s}.stderr", .{name});
    try cwd.writeFile(io, .{ .sub_path = stdout_path, .data = observation.stdout });
    try cwd.writeFile(io, .{ .sub_path = stderr_path, .data = observation.stderr });
    return observation;
}

fn check_traps(allocator: Allocator, io: Io) !void {
    for ([_]struct { mode: []const u8, signal: std.posix.SIG }{
        .{ .mode = "6", .signal = .TRAP },
        .{ .mode = "7", .signal = .SEGV },
    }) |trap| {
        const original = try std.process.run(allocator, io, .{
            .argv = &.{ root ++ "/original", trap.mode },
        });
        const translated = try std.process.run(allocator, io, .{
            .argv = &.{ root ++ "/translated", trap.mode },
        });
        // These are Linux signals from actual Win64 trap instructions. They
        // do not establish Windows exception dispatch behavior.
        try std.testing.expectEqual(std.process.Child.Term{ .signal = trap.signal }, original.term);
        try std.testing.expectEqual(original.term, translated.term);
        try std.testing.expectEqualStrings(original.stdout, translated.stdout);
        try std.testing.expectEqualStrings(original.stderr, translated.stderr);
    }
}

/// Copy COFF REL32 addends into the zero RELA addends GNU objcopy emits.
fn restore_relative_addends(coff: []const u8, elf: []u8) !void {
    assert(coff.len <= 64 * 1024 * 1024);
    if (read(u16, coff, 0) != 0x8664 or read(u16, coff, 16) != 0 or
        !std.mem.eql(u8, elf[0..4], "\x7fELF") or elf[4] != 2 or elf[5] != 1 or
        read(u16, elf, 18) != 62 or read(u16, elf, 58) != 64) return error.UnsupportedContainer;
    const expected = try count_coff_relocations(coff);
    const changed = try patch_elf_relocations(elf);
    if (expected == 0 or expected != changed) return error.RelocationCountMismatch;
    assert(changed != 0);
}

/// Count `.text`/`.rdata` relocations; every one must be IMAGE_REL_AMD64_REL32.
fn count_coff_relocations(coff: []const u8) !usize {
    assert(coff.len <= 64 * 1024 * 1024);
    assert(read(u16, coff, 0) == 0x8664);
    var expected: usize = 0;
    for (0..read(u16, coff, 2)) |i| {
        const section = 20 + i * 40;
        const name = std.mem.sliceTo(coff[section..][0..8], 0);
        if (!std.mem.eql(u8, name, ".text") and !std.mem.eql(u8, name, ".rdata")) continue;
        const offset = read(u32, coff, section + 24);
        for (0..read(u16, coff, section + 32)) |j| {
            if (read(u16, coff, offset + j * 10 + 8) != 4) return error.UnsupportedCoffRelocation;
            expected += 1;
        }
    }
    return expected;
}

/// Write each R_X86_64_PC32 addend from the in-place value; returns the count.
fn patch_elf_relocations(elf: []u8) !usize {
    assert(elf.len <= 64 * 1024 * 1024);
    assert(read(u16, elf, 58) == 64);
    const section_base = read(u64, elf, 40);
    var changed: usize = 0;
    for (0..read(u16, elf, 60)) |i| {
        const section = section_base + i * 64;
        if (read(u32, elf, section + 4) != 4) continue; // SHT_RELA
        if (read(u64, elf, section + 56) != 24) return error.InvalidRelaSize;
        const data_section = section_base + read(u32, elf, section + 44) * 64;
        const data_offset = read(u64, elf, data_section + 24);
        const data_size = read(u64, elf, data_section + 32);
        const offset = read(u64, elf, section + 24);
        for (0..read(u64, elf, section + 32) / 24) |j| {
            const relocation = offset + j * 24;
            if (@as(u32, @truncate(read(u64, elf, relocation + 8))) != 2 or
                read(i64, elf, relocation + 16) != 0)
                return error.UnsupportedElfRelocation;
            const site = read(u64, elf, relocation);
            if (site + 4 > data_size) return error.RelocationOutsideSection;
            const addend = @as(i64, read(i32, elf, data_offset + site)) - 4;
            std.mem.writeInt(i64, elf[relocation + 16 ..][0..8], addend, .little);
            changed += 1;
        }
    }
    return changed;
}

fn read(comptime T: type, bytes: []const u8, offset: usize) T {
    assert(bytes.len <= 64 * 1024 * 1024);
    assert(offset + @sizeOf(T) <= bytes.len);
    return std.mem.readInt(T, bytes[offset..][0..@sizeOf(T)], .little);
}

/// Upper bound for the captured output of one child command.
const command_output_max = 16 * 1024 * 1024;

fn command(allocator: Allocator, io: Io, argv: []const []const u8) ![]const u8 {
    assert(argv.len != 0);
    const result = try std.process.run(allocator, io, .{
        .argv = argv,
        .stdout_limit = .limited(command_output_max),
        .stderr_limit = .limited(command_output_max),
    });
    if (result.term != .exited or result.term.exited != 0) {
        std.debug.print("{s}: {s}\n", .{ argv[0], result.stderr });
        return error.CommandFailed;
    }
    assert(result.stdout.len <= command_output_max);
    return result.stdout;
}

// Win64 C fixture. One long line is split with `++`; the bytes are unchanged.
const source =
    \\extern long long consume_ints(int, __builtin_va_list);
    \\extern double consume_doubles(int, __builtin_va_list);
    \\static void debugbreak(void) { __asm__ __volatile__("int {$}3":); }
    \\static void fastfail(unsigned int _Code) { __asm__ __volatile__("int {$}0x29"::"c"(_Code));
++ " __builtin_unreachable(); }\n" ++
    \\static long long isum(int count, ...) {
    \\  __builtin_va_list ap; __builtin_va_start(ap, count);
    \\  long long total=consume_ints(count,ap);
    \\  __builtin_va_end(ap); return total;
    \\}
    \\static long long fixed_many(int a, int b, int c, int d, int count, ...) {
    \\  __builtin_va_list ap; __builtin_va_start(ap, count);
    \\  long long total=a+b+c+d+consume_ints(count,ap);
    \\  __builtin_va_end(ap); return total;
    \\}
    \\static double dsum(int count, ...) {
    \\  __builtin_va_list ap; __builtin_va_start(ap, count);
    \\  double total=consume_doubles(count,ap);
    \\  __builtin_va_end(ap); return total;
    \\}
    \\extern int actual_windows_symbol(int);
    \\extern int renamed(int) __asm__("actual_windows_symbol");
    \\long long probe(int mode) {
    \\  switch(mode) {
    \\    case 0: return isum(0);
    \\    case 1: return isum(1,7LL);
    \\    case 2: return isum(7,1LL,2LL,3LL,4LL,5LL,6LL,7LL);
    \\    case 3: return (long long)(100*dsum(6,1.5,2.25,3.5,4.0,5.0,0.0));
    \\    case 4: return fixed_many(10,20,30,40,2,7LL,8LL);
    \\    case 6: debugbreak(); return 13;
    \\    case 7: fastfail(19);
    \\    default: return renamed(32);
    \\  }
    \\}
;
// Linux driver calling the converted Win64 objects. Its function names are
// fixture content, not Zibra code, and are kept byte-for-byte.
const driver =
    \\extern "c" fn printf([*:0]const u8, ...) c_int;
    \\extern fn probe(c_int) callconv(.{ .x86_64_win = .{} }) c_longlong;
    \\fn actual(value: c_int) callconv(.{ .x86_64_win = .{} }) c_int { return value + 91; }
    \\fn consumeInts(count: c_int, ap: [*]const u8) callconv(.{ .x86_64_win = .{} }) c_longlong {
    \\  const values: [*]align(1) const c_longlong = @ptrCast(ap);
    \\  var sum: c_longlong=0; for(0..@intCast(count)) |i| sum+=values[i]; return sum;
    \\}
    \\fn consumeDoubles(count: c_int, ap: [*]const u8) callconv(.{ .x86_64_win = .{} }) f64 {
    \\  const values: [*]align(1) const f64 = @ptrCast(ap);
    \\  var sum: f64=0; for(0..@intCast(count)) |i| sum+=values[i]; return sum;
    \\}
    \\comptime {
    \\  @export(&actual, .{ .name = "actual_windows_symbol" });
    \\  @export(&consumeInts, .{ .name = "consume_ints" });
    \\  @export(&consumeDoubles, .{ .name = "consume_doubles" });
    \\}
    \\pub export fn main(argc: c_int, argv: [*][*:0]u8) c_int {
    \\  if (argc == 2) return @intCast(probe(argv[1][0]-'0'));
    \\  for (0..6) |mode| { _ = printf("%lld\n",probe(@intCast(mode))); }
    \\  return 0;
    \\}
;
