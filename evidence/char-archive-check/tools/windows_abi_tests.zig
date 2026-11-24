//! Execute unchanged Win64 machine code on the x86_64 Linux host. objcopy only
//! changes the object container; the callable functions use the Windows ABI.
//! This exercises varargs/asm aliases, not Windows kernel/CRT behavior.
const std = @import("std");
const windows = @import("windows.zig");
const aliases = @import("darwin.zig").restoreCoffAliases;

test "actual generated Windows main-name helper recognizes installed exe paths" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const a = arena.allocator();
    const zig = try std.process.getEnvVarOwned(a, "ZIBRA_ZIG17");
    const source_bytes = try std.fs.cwd().readFileAlloc(a, "generated/targets/x86_64-windows-gnu/src/cobra_prep.zig", 4 * 1024 * 1024);
    const start = std.mem.indexOf(u8, source_bytes, "fn __zibra_main_name(") orelse return error.MissingMainNameHelper;
    const helper = source_bytes[start..];
    try std.testing.expect(std.mem.indexOf(u8, helper, "basenameWindows") != null);
    const fixture = try std.mem.concat(a, u8, &.{
        helper,
        \\
        \\extern "c" fn strstr([*c]const u8, [*c]const u8) [*c]u8;
        \\pub fn main() !void {
        \\    const std = @import("std");
        \\    for ([_][*:0]const u8{"zibra", "zibra.exe", "C:\\Tools\\zibra.exe", "D:/Tools/ZIBRA.EXE", "cobra.exe"}) |name|
        \\        try std.testing.expect(__zibra_main_name(name) != null);
        \\    for ([_][*:0]const u8{"zibra-cfg.exe", "zibra.exe.old", "C:\\zibra.exe\\binop.exe", "other.exe"}) |name|
        \\        try std.testing.expect(__zibra_main_name(name) == null);
        \\}
    });
    try std.fs.cwd().makePath("evidence/platforms/windows-abi");
    try std.fs.cwd().writeFile(.{ .sub_path = "evidence/platforms/windows-abi/dispatch.zig", .data = fixture });
    _ = try command(a, &.{ zig, "run", "evidence/platforms/windows-abi/dispatch.zig", "-lc" });
    try std.testing.expectError(error.WindowsMainNameShapeChanged, windows.fixMainName(a, "", "src/cobra_prep.c"));
}

test "Win64 translated variadic wrappers and COFF aliases execute with original C ABI" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const a = arena.allocator();
    const zig = try std.process.getEnvVarOwned(a, "ZIBRA_ZIG17");
    const lib = try std.process.getEnvVarOwned(a, "ZIBRA_LIB17");
    const translator = try std.process.getEnvVarOwned(a, "ZIBRA_TRANSLATE_C");
    const root = "evidence/platforms/windows-abi";
    try std.fs.cwd().makePath(root);
    try std.fs.cwd().writeFile(.{ .sub_path = root ++ "/original.c", .data = source });
    try std.fs.cwd().writeFile(.{ .sub_path = root ++ "/driver.zig", .data = driver });
    const ast_json = try command(a, &.{ "clang", "-target", "x86_64-w64-windows-gnu", "-std=c99", "-fsyntax-only", "-Xclang", "-ast-dump=json", root ++ "/original.c" });
    const ast = try std.json.parseFromSlice(std.json.Value, a, ast_json, .{});
    const prepared = try windows.prepare(a, source, ast.value);
    try std.testing.expectEqual(@as(usize, 3), prepared.functions.len);
    try std.fs.cwd().writeFile(.{ .sub_path = root ++ "/prepared.c", .data = prepared.output });
    const raw = try command(a, &.{ translator, "--target=x86_64-windows-gnu", "-lc", try std.fmt.allocPrint(a, "--zig-lib={s}", .{lib}), "--", root ++ "/prepared.c" });
    try std.fs.cwd().writeFile(.{ .sub_path = root ++ "/raw.zig", .data = raw });
    try std.testing.expect(std.mem.indexOf(u8, raw, "demoted to extern") == null);
    const renamed = try aliases(a, prepared.output, try a.dupeZ(u8, raw));
    try std.testing.expectEqual(@as(usize, 1), renamed.declarations);
    try std.testing.expectEqual(@as(usize, 1), renamed.renamed);
    const output = try windows.fix(a, try a.dupeZ(u8, renamed.output), prepared.functions);
    try std.fs.cwd().writeFile(.{ .sub_path = root ++ "/translated.zig", .data = output });
    for ([_][]const u8{ "helpers.zig", "c_builtins.zig" }) |name|
        try std.fs.cwd().copyFile(try std.fmt.allocPrint(a, "tooling/packages/translate-c/lib/{s}", .{name}), std.fs.cwd(), try std.fmt.allocPrint(a, root ++ "/{s}", .{name}), .{});
    _ = try command(a, &.{ zig, "cc", "-target", "x86_64-windows-gnu", "-std=c99", "-O2", "-ffreestanding", "-fno-asynchronous-unwind-tables", "-c", root ++ "/original.c", "-o", root ++ "/original.obj" });
    _ = try command(a, &.{ zig, "cc", "-target", "x86_64-windows-gnu", "-std=c99", "-O2", "-ffreestanding", "-S", "-emit-llvm", root ++ "/original.c", "-o", root ++ "/original.ll" });
    _ = try command(a, &.{ zig, "build-obj", root ++ "/translated.zig", "-target", "x86_64-windows-gnu", "-O", "ReleaseFast", "-femit-bin=" ++ root ++ "/translated.obj", "-femit-llvm-ir=" ++ root ++ "/translated.ll" });
    for ([_][]const u8{ "original", "translated" }) |name| {
        const ir = try std.fs.cwd().readFileAlloc(a, try std.fmt.allocPrint(a, root ++ "/{s}.ll", .{name}), 4 * 1024 * 1024);
        try std.testing.expectEqual(@as(usize, 3), std.mem.count(u8, ir, "call void @llvm.va_start.p0("));
        try std.testing.expectEqual(@as(usize, 3), std.mem.count(u8, ir, "call void @llvm.va_end.p0("));
    }
    var observations: [2]std.process.Child.RunResult = undefined;
    for ([_][]const u8{ "original", "translated" }, 0..) |name, i| {
        const input = try std.fmt.allocPrint(a, root ++ "/{s}.obj", .{name});
        const object = try std.fmt.allocPrint(a, root ++ "/{s}.o", .{name});
        _ = try command(a, &.{ "objcopy", "-O", "elf64-x86-64", "--strip-debug", "--remove-section=.debug*", "--remove-section=.pdata", "--remove-section=.xdata", "--remove-section=.drectve", input, object });
        // GNU objcopy retains COFF's in-place addends but emits zero ELF RELA
        // addends. Move those values into RELA, subtracting the four-byte
        // instruction-relative base; executable/data section bytes stay exact.
        const elf = try std.fs.cwd().readFileAlloc(a, object, 8 * 1024 * 1024);
        try restoreRelativeAddends(try std.fs.cwd().readFileAlloc(a, input, 8 * 1024 * 1024), elf);
        try std.fs.cwd().writeFile(.{ .sub_path = object, .data = elf });
        // Retain and compare .text bytes before/after container conversion.
        const coff_text = try std.fmt.allocPrint(a, root ++ "/{s}-coff.text", .{name});
        const elf_text = try std.fmt.allocPrint(a, root ++ "/{s}-elf.text", .{name});
        _ = try command(a, &.{ "llvm-objcopy", "--dump-section", try std.fmt.allocPrint(a, ".text={s}", .{coff_text}), input });
        _ = try command(a, &.{ "llvm-objcopy", "--dump-section", try std.fmt.allocPrint(a, ".text={s}", .{elf_text}), object });
        try std.testing.expectEqualSlices(u8, try std.fs.cwd().readFileAlloc(a, coff_text, 1024 * 1024), try std.fs.cwd().readFileAlloc(a, elf_text, 1024 * 1024));
        const binary = try std.fmt.allocPrint(a, root ++ "/{s}", .{name});
        _ = try command(a, &.{ zig, "build-exe", root ++ "/driver.zig", object, "-target", "x86_64-linux-musl", "-O", "ReleaseSafe", "-lc", "-static", try std.fmt.allocPrint(a, "-femit-bin={s}", .{binary}) });
        observations[i] = try std.process.Child.run(.{ .allocator = a, .argv = &.{binary} });
        try std.fs.cwd().writeFile(.{ .sub_path = try std.fmt.allocPrint(a, root ++ "/{s}.stdout", .{name}), .data = observations[i].stdout });
        try std.fs.cwd().writeFile(.{ .sub_path = try std.fmt.allocPrint(a, root ++ "/{s}.stderr", .{name}), .data = observations[i].stderr });
    }
    try std.testing.expectEqual(std.process.Child.Term{ .Exited = 0 }, observations[0].term);
    try std.testing.expectEqualStrings("0\n7\n28\n1625\n115\n123\n", observations[0].stdout);
    try std.testing.expectEqualStrings("", observations[0].stderr);
    try std.testing.expectEqual(observations[0].term, observations[1].term);
    try std.testing.expectEqualStrings(observations[0].stdout, observations[1].stdout);
    try std.testing.expectEqualStrings(observations[0].stderr, observations[1].stderr);
    for ([_]struct { mode: []const u8, signal: u32 }{ .{ .mode = "6", .signal = 5 }, .{ .mode = "7", .signal = 11 } }) |trap| {
        const original = try std.process.Child.run(.{ .allocator = a, .argv = &.{ root ++ "/original", trap.mode } });
        const translated = try std.process.Child.run(.{ .allocator = a, .argv = &.{ root ++ "/translated", trap.mode } });
        // These are Linux signals from actual Win64 trap instructions. They
        // do not establish Windows exception dispatch behavior.
        try std.testing.expectEqual(std.process.Child.Term{ .Signal = trap.signal }, original.term);
        try std.testing.expectEqual(original.term, translated.term);
        try std.testing.expectEqualStrings(original.stdout, translated.stdout);
        try std.testing.expectEqualStrings(original.stderr, translated.stderr);
    }
}

fn restoreRelativeAddends(coff: []const u8, elf: []u8) !void {
    if (read(u16, coff, 0) != 0x8664 or read(u16, coff, 16) != 0 or
        !std.mem.eql(u8, elf[0..4], "\x7fELF") or elf[4] != 2 or elf[5] != 1 or
        read(u16, elf, 18) != 62 or read(u16, elf, 58) != 64) return error.UnsupportedContainer;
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
            if (@as(u32, @truncate(read(u64, elf, relocation + 8))) != 2 or read(i64, elf, relocation + 16) != 0)
                return error.UnsupportedElfRelocation;
            const site = read(u64, elf, relocation);
            if (site + 4 > data_size) return error.RelocationOutsideSection;
            const addend = @as(i64, read(i32, elf, data_offset + site)) - 4;
            std.mem.writeInt(i64, elf[relocation + 16 ..][0..8], addend, .little);
            changed += 1;
        }
    }
    if (expected == 0 or expected != changed) return error.RelocationCountMismatch;
}
fn read(comptime T: type, bytes: []const u8, offset: usize) T {
    return std.mem.readInt(T, bytes[offset..][0..@sizeOf(T)], .little);
}

fn command(a: std.mem.Allocator, argv: []const []const u8) ![]const u8 {
    const result = try std.process.Child.run(.{ .allocator = a, .argv = argv, .max_output_bytes = 16 * 1024 * 1024 });
    if (result.term != .Exited or result.term.Exited != 0) {
        std.debug.print("{s}: {s}\n", .{ argv[0], result.stderr });
        return error.CommandFailed;
    }
    return result.stdout;
}

const source =
    \\extern long long consume_ints(int, __builtin_va_list);
    \\extern double consume_doubles(int, __builtin_va_list);
    \\static void debugbreak(void) { __asm__ __volatile__("int {$}3":); }
    \\static void fastfail(unsigned int _Code) { __asm__ __volatile__("int {$}0x29"::"c"(_Code)); __builtin_unreachable(); }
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
