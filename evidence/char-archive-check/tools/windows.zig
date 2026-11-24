//! Windows runtime declaration inputs. Implementations remain separate from
//! Cobra; unchanged musl sources are retained as independent runtime references.
const std = @import("std");
const variadic = @import("windows_variadic.zig");
pub const Prepared = variadic.Prepared;

pub fn prepare(a: std.mem.Allocator, input: []const u8, ast: std.json.Value) !Prepared {
    const forwarded = try variadic.prepare(a, input, ast);
    var output = forwarded.output;
    var declarations = std.ArrayList(u8).init(a);
    for ([_]struct { original: []const u8, replacement: []const u8, declaration: []const u8 }{
        .{ .original = "__asm__ __volatile__(\"int {$}3\":);", .replacement = "__zibra_debugbreak();", .declaration = "extern void __zibra_debugbreak(void);\n" },
        .{ .original = "__asm__ __volatile__(\"int {$}0x29\"::\"c\"(_Code));", .replacement = "__zibra_fastfail(_Code);", .declaration = "extern void __zibra_fastfail(unsigned int);\n" },
    }) |item| {
        const count = std.mem.count(u8, output, item.original);
        if (count > 1) return error.DuplicateWindowsIntrinsic;
        if (count == 1) {
            output = try std.mem.replaceOwned(u8, a, output, item.original, item.replacement);
            try declarations.appendSlice(item.declaration);
        }
    }
    return .{ .output = try std.mem.concat(a, u8, &.{ declarations.items, output }), .functions = forwarded.functions };
}

pub fn fix(a: std.mem.Allocator, input: [:0]const u8, functions: []const []const u8) ![]const u8 {
    var output = try variadic.restore(a, input, functions);
    for ([_]struct { declaration: []const u8, body: []const u8 }{
        .{ .declaration = "pub extern fn __zibra_debugbreak() void;", .body = "inline fn __zibra_debugbreak() void { asm volatile (\"int $3\"); }" },
        .{ .declaration = "pub extern fn __zibra_fastfail(c_uint) void;", .body = "inline fn __zibra_fastfail(code: c_uint) void { asm volatile (\"int $0x29\" : : [code] \"{ecx}\" (code)); }" },
    }) |item| {
        const count = std.mem.count(u8, output, item.declaration);
        if (count > 1) return error.DuplicateWindowsIntrinsic;
        if (count == 1) output = try std.mem.replaceOwned(u8, a, output, item.declaration, item.body);
    }
    return output;
}

pub fn fixMainName(a: std.mem.Allocator, input: []const u8, path: []const u8) ![]const u8 {
    const expected: usize = @intFromBool(std.mem.eql(u8, path, "src/cobra_prep.c"));
    const basename = "const base = std.fs.path.basename(std.mem.span(name));";
    const identity = "if (std.mem.eql(u8, base, \"zibra\")) return @constCast(name);";
    if (std.mem.count(u8, input, basename) != expected or std.mem.count(u8, input, identity) != expected)
        return error.WindowsMainNameShapeChanged;
    const fixed = try std.mem.replaceOwned(u8, a, input, basename, "const base = std.fs.path.basenameWindows(std.mem.span(name));");
    return std.mem.replaceOwned(u8, a, fixed, identity, "if (std.mem.eql(u8, base, \"zibra\") or std.ascii.eqlIgnoreCase(base, \"zibra.exe\")) return @constCast(name);");
}

pub fn prepareIncludes(a: std.mem.Allocator) !void {
    const header = try std.fs.cwd().readFileAlloc(a, "runtime/windows/reference/regex/regex.h", 64 * 1024);
    const needle = "#include <features.h>\n\n#define __NEED_regoff_t\n#define __NEED_size_t\n\n#include <bits/alltypes.h>";
    if (std.mem.count(u8, header, needle) != 1) return error.RegexHeaderTypesChanged;
    const output = try std.mem.replaceOwned(u8, a, header, needle, "#include <stddef.h>\ntypedef ptrdiff_t regoff_t;");
    try std.fs.cwd().makePath("runtime/windows/include");
    try std.fs.cwd().makePath("runtime/windows/include/sys");
    try std.fs.cwd().writeFile(.{ .sub_path = "runtime/windows/include/regex.h", .data = output });
    // Cobra does not call setlocale; its C runtime remains in the initial C
    // locale. musl's error-message lookup is the identity in that locale.
    try std.fs.cwd().writeFile(.{ .sub_path = "runtime/windows/include/locale_impl.h", .data = "/* Cobra retains the initial C locale. */\n#define LCTRANS_CUR(message) (message)\n" });
    try std.fs.cwd().writeFile(.{ .sub_path = "runtime/windows/include/regex_compat.h", .data = "/* Pinned musl limits.h values; PE static objects need no ELF visibility. */\n" ++
        "#define CHARCLASS_NAME_MAX 14\n#define RE_DUP_MAX 255\n#define hidden\n" });
    try std.fs.cwd().writeFile(.{ .sub_path = "runtime/windows/include/cobra_compat.h", .data = "/* Preserve CRT declarations before naming Cobra's global eof flag. */\n#include <io.h>\n#define eof __zibra_eof\n" ++
        "/* Private implemented named-semaphore ABI; do not use MinGW ENOSYS stubs. */\n" ++
        "#define sem_open __zibra_sem_open\n#define sem_close __zibra_sem_close\n#define sem_unlink __zibra_sem_unlink\n" ++
        "#define sem_wait __zibra_sem_wait\n#define sem_trywait __zibra_sem_trywait\n#define sem_post __zibra_sem_post\n#define sem_getvalue __zibra_sem_getvalue\n" });
    try std.fs.cwd().writeFile(.{ .sub_path = "runtime/windows/include/termios.h", .data = "/* Declaration contract for the Zig Windows console adapter. */\n" ++
        "#ifndef ZIBRA_TERMIOS_H\n#define ZIBRA_TERMIOS_H\n" ++
        "struct termios { unsigned int c_iflag, c_lflag, __windows_mode; };\n" ++
        "#define ISIG 1u\n#define ICANON 2u\n#define ECHO 8u\n#define IGNCR 128u\n#define TCSANOW 0\n" ++
        "int tcgetattr(int, struct termios *);\nint tcsetattr(int, int, const struct termios *);\n#endif\n" });
    try std.fs.cwd().writeFile(.{ .sub_path = "runtime/windows/include/sys/times.h", .data = "/* Declaration contract for Cobra's elapsed-time measurement. */\n" ++
        "#ifndef ZIBRA_TIMES_H\n#define ZIBRA_TIMES_H\n#include <time.h>\n" ++
        "struct tms { clock_t tms_utime, tms_stime, tms_cutime, tms_cstime; };\n" ++
        "#define _SC_CLK_TCK 2\nclock_t times(struct tms *);\nlong sysconf(int);\n#endif\n" });
}
