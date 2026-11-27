// SPDX-License-Identifier: Apache-2.0

//! Windows runtime declaration inputs. Implementations remain separate from
//! Cobra; unchanged musl sources are retained as independent runtime references.
const std = @import("std");
const assert = std.debug.assert;
const Allocator = std.mem.Allocator;
const variadic = @import("windows_variadic.zig");
pub const Prepared = variadic.Prepared;

/// MinGW inline assembly replaced by marker calls that translate-c accepts.
const intrinsic_calls = [_]struct {
    original: []const u8,
    replacement: []const u8,
    declaration: []const u8,
}{
    .{
        .original = "__asm__ __volatile__(\"int {$}3\":);",
        .replacement = "__zibra_debugbreak();",
        .declaration = "extern void __zibra_debugbreak(void);\n",
    },
    .{
        .original = "__asm__ __volatile__(\"int {$}0x29\"::\"c\"(_Code));",
        .replacement = "__zibra_fastfail(_Code);",
        .declaration = "extern void __zibra_fastfail(unsigned int);\n",
    },
};

/// Zig inline-assembly bodies for the translated marker declarations.
const intrinsic_bodies = [_]struct { declaration: []const u8, body: []const u8 }{
    .{
        .declaration = "pub extern fn __zibra_debugbreak() void;",
        .body = "inline fn __zibra_debugbreak() void { asm volatile (\"int $3\"); }",
    },
    .{
        .declaration = "pub extern fn __zibra_fastfail(c_uint) void;",
        .body = "inline fn __zibra_fastfail(code: c_uint) void { " ++
            "asm volatile (\"int $0x29\" : : [code] \"{ecx}\" (code)); }",
    },
};

comptime {
    assert(intrinsic_calls.len == intrinsic_bodies.len);
}

pub fn prepare(allocator: Allocator, input: []const u8, ast: std.json.Value) !Prepared {
    assert(input.len <= 64 * 1024 * 1024);
    const forwarded = try variadic.prepare(allocator, input, ast);
    var output = forwarded.output;
    var declarations: std.ArrayList(u8) = .empty;
    for (intrinsic_calls) |item| {
        const count = std.mem.count(u8, output, item.original);
        if (count > 1) return error.DuplicateWindowsIntrinsic;
        if (count == 1) {
            const original = item.original;
            output = try std.mem.replaceOwned(u8, allocator, output, original, item.replacement);
            try declarations.appendSlice(allocator, item.declaration);
        }
        assert(std.mem.find(u8, output, item.original) == null);
    }
    return .{
        .output = try std.mem.concat(allocator, u8, &.{ declarations.items, output }),
        .functions = forwarded.functions,
    };
}

pub fn fix(allocator: Allocator, input: [:0]const u8, functions: []const []const u8) ![]const u8 {
    assert(functions.len <= 64 * 1024 * 1024);
    var output = try variadic.restore(allocator, input, functions);
    for (intrinsic_bodies) |item| {
        const count = std.mem.count(u8, output, item.declaration);
        if (count > 1) return error.DuplicateWindowsIntrinsic;
        if (count == 1) {
            output = try std.mem.replaceOwned(u8, allocator, output, item.declaration, item.body);
        }
        assert(std.mem.find(u8, output, item.declaration) == null);
    }
    return output;
}

pub fn fix_main_name(allocator: Allocator, input: []const u8, path: []const u8) ![]const u8 {
    const expected: usize = @intFromBool(std.mem.eql(u8, path, "src/cobra_prep.c"));
    const basename = "const base = std.fs.path.basename(std.mem.span(name));";
    const identity = "if (std.mem.eql(u8, base, \"zibra\")) return @constCast(name);";
    if (std.mem.count(u8, input, basename) != expected or
        std.mem.count(u8, input, identity) != expected)
        return error.WindowsMainNameShapeChanged;
    const basename_windows = "const base = std.fs.path.basenameWindows(std.mem.span(name));";
    const identity_exe = "if (std.mem.eql(u8, base, \"zibra\") or " ++
        "std.ascii.eqlIgnoreCase(base, \"zibra.exe\")) return @constCast(name);";
    const fixed = try std.mem.replaceOwned(u8, allocator, input, basename, basename_windows);
    const result = try std.mem.replaceOwned(u8, allocator, fixed, identity, identity_exe);
    assert(expected <= 1);
    assert(result.len == input.len + expected *
        (basename_windows.len - basename.len + identity_exe.len - identity.len));
    return result;
}

const license_header = "// SPDX-License-Identifier: Apache-2.0\n\n";

/// Fixed headers written beside the adapted musl regex header.
const include_files = [_]struct { path: []const u8, data: []const u8 }{
    // Cobra does not call setlocale; its C runtime remains in the initial C
    // locale. musl's error-message lookup is the identity in that locale.
    .{
        .path = "src/platform/windows/include/locale_impl.h",
        .data = license_header ++ "/* Cobra retains the initial C locale. */\n" ++
            "#define LCTRANS_CUR(message) (message)\n",
    },
    .{
        .path = "src/platform/windows/include/regex_compat.h",
        .data = license_header ++
            "/* Pinned musl limits.h values; PE static objects need no ELF visibility. */\n" ++
            "#define CHARCLASS_NAME_MAX 14\n#define RE_DUP_MAX 255\n#define hidden\n",
    },
    .{
        .path = "src/platform/windows/include/cobra_compat.h",
        .data = license_header ++
            "/* Preserve CRT declarations before naming Cobra's global eof flag. */\n" ++
            "#include <io.h>\n#define eof __zibra_eof\n" ++
            "/* Private implemented named-semaphore ABI; do not use MinGW ENOSYS stubs. */\n" ++
            "#define sem_open __zibra_sem_open\n#define sem_close __zibra_sem_close\n" ++
            "#define sem_unlink __zibra_sem_unlink\n" ++
            "#define sem_wait __zibra_sem_wait\n#define sem_trywait __zibra_sem_trywait\n" ++
            "#define sem_post __zibra_sem_post\n#define sem_getvalue __zibra_sem_getvalue\n",
    },
    .{
        .path = "src/platform/windows/include/termios.h",
        .data = license_header ++
            "/* Declaration contract for the Zig Windows console adapter. */\n" ++
            "#ifndef ZIBRA_TERMIOS_H\n#define ZIBRA_TERMIOS_H\n" ++
            "struct termios { unsigned int c_iflag, c_lflag, __windows_mode; };\n" ++
            "#define ISIG 1u\n#define ICANON 2u\n#define ECHO 8u\n#define IGNCR 128u\n" ++
            "#define TCSANOW 0\n" ++
            "int tcgetattr(int, struct termios *);\n" ++
            "int tcsetattr(int, int, const struct termios *);\n#endif\n",
    },
    .{
        .path = "src/platform/windows/include/sys/times.h",
        .data = license_header ++
            "/* Declaration contract for Cobra's elapsed-time measurement. */\n" ++
            "#ifndef ZIBRA_TIMES_H\n#define ZIBRA_TIMES_H\n#include <time.h>\n" ++
            "struct tms { clock_t tms_utime, tms_stime, tms_cutime, tms_cstime; };\n" ++
            "#define _SC_CLK_TCK 2\nclock_t times(struct tms *);\nlong sysconf(int);\n#endif\n",
    },
};

/// Write the Windows include directory relative to the current directory.
pub fn prepare_includes(allocator: Allocator, io: std.Io) !void {
    const header_size_max = 64 * 1024;
    const cwd = std.Io.Dir.cwd();
    const header = try cwd.readFileAlloc(
        io,
        "src/platform/windows/reference/regex/regex.h",
        allocator,
        .limited(header_size_max),
    );
    assert(header.len <= header_size_max);
    const needle = "#include <features.h>\n\n#define __NEED_regoff_t\n#define __NEED_size_t\n\n" ++
        "#include <bits/alltypes.h>";
    if (std.mem.count(u8, header, needle) != 1) return error.RegexHeaderTypesChanged;
    const replacement = "#include <stddef.h>\ntypedef ptrdiff_t regoff_t;";
    const output = try std.mem.replaceOwned(u8, allocator, header, needle, replacement);
    assert(output.len == header.len - needle.len + replacement.len);
    try cwd.createDirPath(io, "src/platform/windows/include");
    try cwd.createDirPath(io, "src/platform/windows/include/sys");
    try cwd.writeFile(io, .{ .sub_path = "src/platform/windows/include/regex.h", .data = output });
    for (include_files) |file| {
        assert(std.mem.startsWith(u8, file.data, license_header));
        try cwd.writeFile(io, .{ .sub_path = file.path, .data = file.data });
    }
}
