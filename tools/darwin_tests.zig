// SPDX-License-Identifier: Apache-2.0

//! Executed host regressions for Darwin translation repairs. The runtime below
//! uses glibc's matching checked-call ABI; it is not a native macOS execution.
const std = @import("std");
const assert = std.debug.assert;
const Allocator = std.mem.Allocator;
const Io = std.Io;
const print = std.fmt.allocPrint;
const darwin = @import("darwin.zig");
const prepare = @import("prepare.zig").prepare;
const lower = @import("lower.zig").lower;
const fix = @import("fix.zig").fix;

/// The test runner supplies the process io implementation and environment.
fn test_io() Io {
    return std.testing.io;
}

test "Darwin asm labels link to exact C symbols and Blocks-only declarations fail on use" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const allocator = arena.allocator();
    const io = test_io();
    const cwd = std.Io.Dir.cwd();
    const tools = try Tools.from_environment(allocator);
    const root = "docs/evidence/platforms/aliases";
    try cwd.createDirPath(io, root);
    try copy_translator_helpers(allocator, io, root);
    try cwd.writeFile(io, .{ .sub_path = root ++ "/original.c", .data = alias_source });
    try cwd.writeFile(io, .{ .sub_path = root ++ "/blocks.c", .data = blocks_source });
    for ([_][]const u8{ "x86_64-macos", "aarch64-macos" }) |target| {
        const imports = try check_alias_imports(allocator, io, tools, root, target);
        try check_blocked_alias(allocator, io, tools, root, target);
        const imports_path = try print(allocator, root ++ "/{s}-imports.txt", .{target});
        try cwd.writeFile(io, .{ .sub_path = imports_path, .data = imports });
    }
}

const alias_source = "extern int abi(int) __asm(\"_actual$ABI\");\n" ++
    "extern void (*signal(int, void (*)(int)))(int);\n" ++
    "int probe(void) { signal(2, (void (*)(int))1); return abi(1); }\n";
const blocks_source = "extern int blocked(int (^)(const char *)) __asm(\"_blocked$TEST\");\n";

/// External toolchain paths supplied by the build.
const Tools = struct {
    zig: []const u8,
    lib: []const u8,
    translator: []const u8,

    fn from_environment(allocator: Allocator) !Tools {
        const environ = std.testing.environ;
        return .{
            .zig = try environ.getAlloc(allocator, "ZIBRA_ZIG17"),
            .lib = try environ.getAlloc(allocator, "ZIBRA_LIB17"),
            .translator = try environ.getAlloc(allocator, "ZIBRA_TRANSLATE_C"),
        };
    }

    fn translate(
        tools: Tools,
        allocator: Allocator,
        io: Io,
        target: []const u8,
        path: []const u8,
    ) ![]const u8 {
        assert(target.len != 0);
        assert(std.mem.endsWith(u8, path, ".c"));
        const target_arg = try print(allocator, "--target={s}", .{target});
        const lib_arg = try print(allocator, "--zig-lib={s}", .{tools.lib});
        const argv = &.{ tools.translator, target_arg, "-lc", lib_arg, "--", path };
        return command(allocator, io, argv);
    }
};

/// Copies the translated helper package next to the fixture sources.
fn copy_translator_helpers(allocator: Allocator, io: Io, root: []const u8) !void {
    assert(root.len <= 64 * 1024 * 1024);
    assert(root.len != 0);
    const cwd = std.Io.Dir.cwd();
    for ([_][]const u8{ "helpers.zig", "c_builtins.zig" }) |name| {
        const source = try print(allocator, "tooling/packages/translate-c/lib/{s}", .{name});
        const destination = try print(allocator, "{s}/{s}", .{ root, name });
        try cwd.copyFile(source, cwd, destination, io, .{});
    }
}

/// Link C and translated Zig objects; both must import the labeled symbols.
fn check_alias_imports(
    allocator: Allocator,
    io: Io,
    tools: Tools,
    comptime root: []const u8,
    target: []const u8,
) ![]const u8 {
    assert(root.len <= 64 * 1024 * 1024);
    const cwd = std.Io.Dir.cwd();
    const translated = try tools.translate(allocator, io, target, root ++ "/original.c");
    const translated_z = try allocator.dupeSentinel(u8, translated, 0);
    const aliases = try darwin.restore_aliases(allocator, alias_source, translated_z);
    try std.testing.expectEqual(@as(usize, 1), aliases.declarations);
    try std.testing.expectEqual(@as(usize, 1), aliases.renamed);
    const fixed = try print(allocator, root ++ "/{s}.zig", .{target});
    const fixed_source = try darwin.fix(allocator, aliases.output, "fixture.c");
    try cwd.writeFile(io, .{ .sub_path = fixed, .data = fixed_source });
    const c_object = try print(allocator, root ++ "/{s}.c.o", .{target});
    const z_object = try print(allocator, root ++ "/{s}.zig.o", .{target});
    _ = try command(allocator, io, &.{
        tools.zig, "cc", "-target", target, "-O2", "-c", root ++ "/original.c", "-o", c_object,
    });
    const emit = try print(allocator, "-femit-bin={s}", .{z_object});
    _ = try command(allocator, io, &.{
        tools.zig, "build-obj", fixed, "-target", target, "-O", "ReleaseSafe", emit,
    });
    const c_imports = try undefined_symbols(allocator, io, c_object);
    const z_imports = try undefined_symbols(allocator, io, z_object);
    try std.testing.expectEqualStrings("_actual$ABI\n_signal\n", c_imports);
    try std.testing.expectEqualStrings(c_imports, z_imports);
    return z_imports;
}

fn undefined_symbols(allocator: Allocator, io: Io, object: []const u8) ![]const u8 {
    assert(object.len <= 64 * 1024 * 1024);
    const argv = &.{ "llvm-nm", "--undefined-only", "--just-symbol-name", object };
    return command(allocator, io, argv);
}

/// A Blocks-only declaration compiles while unused and fails when referenced.
fn check_blocked_alias(
    allocator: Allocator,
    io: Io,
    tools: Tools,
    comptime root: []const u8,
    target: []const u8,
) !void {
    assert(root.len <= 64 * 1024 * 1024);
    const cwd = std.Io.Dir.cwd();
    const block_zig = try tools.translate(allocator, io, target, root ++ "/blocks.c");
    const block_zig_z = try allocator.dupeSentinel(u8, block_zig, 0);
    const block_aliases = try darwin.restore_aliases(allocator, blocks_source, block_zig_z);
    try std.testing.expectEqual(@as(usize, 1), block_aliases.declarations);
    try std.testing.expectEqual(@as(usize, 1), block_aliases.unavailable_prototypes);
    const blocked_path = try print(allocator, root ++ "/{s}-blocked.zig", .{target});
    try cwd.writeFile(io, .{ .sub_path = blocked_path, .data = block_aliases.output });
    const build = [_][]const u8{
        tools.zig, "build-obj", blocked_path,  "-target",
        target,    "-O",        "ReleaseSafe", "-fno-emit-bin",
    };
    _ = try command(allocator, io, &build);
    const referenced = try std.mem.concat(allocator, u8, &.{
        block_aliases.output,
        "\ncomptime { _ = blocked; }\n",
    });
    try cwd.writeFile(io, .{ .sub_path = blocked_path, .data = referenced });
    const rejected = try std.process.run(allocator, io, .{ .argv = &build });
    try std.testing.expect(rejected.term == .exited and rejected.term.exited != 0);
    const message = "unable to resolve prototype of function";
    try std.testing.expect(std.mem.find(u8, rejected.stderr, message) != null);
    const stderr_path = try print(allocator, root ++ "/{s}-blocked.stderr", .{target});
    try cwd.writeFile(io, .{ .sub_path = stderr_path, .data = rejected.stderr });
}

test "fortified calls preserve compiler bounds successful writes and aborts" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const allocator = arena.allocator();
    const io = test_io();
    const tools = try Tools.from_environment(allocator);
    const root = "docs/evidence/platforms/fortify";
    try std.Io.Dir.cwd().createDirPath(io, root);
    try build_fortify_programs(allocator, io, tools, root);
    var failures: usize = 0;
    for ([_][]const u8{ "0", "1", "2", "3", "4", "5" }) |mode| {
        if (!try compare_fortify_mode(allocator, io, root, mode)) failures += 1;
    }
    try std.testing.expectEqual(@as(usize, 0), failures);
}

/// Build the original C fixture and its prepared, translated, repaired Zig.
fn build_fortify_programs(
    allocator: Allocator,
    io: Io,
    tools: Tools,
    comptime root: []const u8,
) !void {
    assert(root.len <= 64 * 1024 * 1024);
    const cwd = std.Io.Dir.cwd();
    const target = "x86_64-linux-gnu";
    try cwd.writeFile(io, .{ .sub_path = root ++ "/original.c", .data = fixture });
    const c = try command(allocator, io, &.{
        tools.zig, "cc",       "-target", target, "-std=c99",
        "-O2",     "-UNDEBUG", "-E",      "-P",   root ++ "/original.c",
    });
    const prepared = try prepare(allocator, try darwin.prepare(allocator, c));
    try cwd.writeFile(io, .{ .sub_path = root ++ "/prepared.c", .data = prepared });
    const translated = try tools.translate(allocator, io, target, root ++ "/prepared.c");
    try std.testing.expect(std.mem.find(u8, translated, "demoted to extern") == null);
    const translated_z = try allocator.dupeSentinel(u8, translated, 0);
    const lowered = try lower(allocator, translated_z);
    const repaired = try darwin.fix(allocator, lowered, "fixture.c");
    const repaired_z = try allocator.dupeSentinel(u8, repaired, 0);
    const result = try fix(allocator, repaired_z);
    try cwd.writeFile(io, .{ .sub_path = root ++ "/translated.zig", .data = result });
    try copy_translator_helpers(allocator, io, root);
    _ = try command(allocator, io, &.{
        tools.zig,
        "cc",
        "-target",
        target,
        "-std=c99",
        "-O2",
        "-UNDEBUG",
        root ++ "/original.c",
        "-o",
        root ++ "/original",
    });
    _ = try command(allocator, io, &.{
        tools.zig,
        "build-exe",
        root ++ "/translated.zig",
        "-target",
        target,
        "-O",
        "ReleaseSafe",
        "-lc",
        "-femit-bin=" ++ root ++ "/translated",
    });
}

/// Run one mode of both programs, record the observations, and check the
/// independent expected reference outcome. Returns whether both agree.
fn compare_fortify_mode(
    allocator: Allocator,
    io: Io,
    comptime root: []const u8,
    mode: []const u8,
) !bool {
    assert(root.len <= 64 * 1024 * 1024);
    assert(mode.len == 1);
    const original = try std.process.run(allocator, io, .{
        .argv = &.{ root ++ "/original", mode },
    });
    const candidate = try std.process.run(allocator, io, .{
        .argv = &.{ root ++ "/translated", mode },
    });
    const equal = std.meta.eql(original.term, candidate.term) and
        std.mem.eql(u8, original.stdout, candidate.stdout) and
        std.mem.eql(u8, original.stderr, candidate.stderr);
    try expect_fortify_reference(mode, original);
    const status = try print(allocator, "reference={f}\ncandidate={f}\nmatch={}\n", .{
        original.term,
        candidate.term,
        equal,
    });
    const cwd = std.Io.Dir.cwd();
    for ([_]struct { suffix: []const u8, bytes: []const u8 }{
        .{ .suffix = "reference.stdout", .bytes = original.stdout },
        .{ .suffix = "candidate.stdout", .bytes = candidate.stdout },
        .{ .suffix = "reference.stderr", .bytes = original.stderr },
        .{ .suffix = "candidate.stderr", .bytes = candidate.stderr },
        .{ .suffix = "status", .bytes = status },
    }) |item| {
        const path = try print(allocator, root ++ "/{s}.{s}", .{ mode, item.suffix });
        try cwd.writeFile(io, .{ .sub_path = path, .data = item.bytes });
    }
    if (!equal) {
        std.debug.print("fortify mode{s} differs: {s}\nreference={s}\ncandidate={s}\n", .{
            mode,
            status,
            original.stdout,
            candidate.stdout,
        });
    }
    return equal;
}

fn expect_fortify_reference(mode: []const u8, original: std.process.RunResult) !void {
    assert(mode.len <= 64 * 1024 * 1024);
    assert(mode.len == 1);
    const exited = std.process.Child.Term{ .exited = 0 };
    if (std.mem.eql(u8, mode, "0")) {
        try std.testing.expectEqual(exited, original.term);
        try std.testing.expectEqualStrings("8 4 8 12 3 3\nabc\n", original.stdout);
    } else if (std.mem.eql(u8, mode, "4")) {
        try std.testing.expectEqual(exited, original.term);
        const expected = "18446744073709551615 0 18446744073709551615 0\n";
        try std.testing.expectEqualStrings(expected, original.stdout);
    } else if (std.mem.eql(u8, mode, "5")) {
        try std.testing.expectEqual(exited, original.term);
        try std.testing.expectEqualStrings("0 0 1\n", original.stdout);
    } else try std.testing.expectEqual(std.process.Child.Term{ .signal = .ABRT }, original.term);
}

/// Upper bound for the captured output of one child command.
const command_output_max = 32 * 1024 * 1024;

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

// The C program compared under each fortify mode. One long line is split
// with `++`; the program bytes are unchanged.
const fixture =
    \\extern int printf(const char *, ...);
    \\extern void (*signal(int, void (*)(int)))(int);
    \\extern int raise(int);
    \\static int effects;
    \\static char *effect(char *p) { effects++; return p; }
    \\int main(int argc, char **argv) {
    \\    char local[8];
    \\    struct { char first[4]; char last[8]; } object;
    \\    char *alias = object.first;
    \\    int mode = argc > 1 ? argv[1][0] - '0' : 0;
    \\    if (mode == 0) {
    \\        printf("%lu %lu %lu %lu %lu %lu\n", __builtin_object_size(local,1),
++ " __builtin_object_size(object.first,1), __builtin_object_size(object.last,1)," ++
    " __builtin_object_size(alias,1), __builtin_object_size(object.first+1,1)," ++
    " __builtin_object_size(&object.first[1],1));\n" ++
    \\        __builtin___strcpy_chk(local, "abc", __builtin_object_size(local,1));
    \\        printf("%s\n", local);
    \\    } else if (mode == 1) {
    \\        __builtin___strcpy_chk(object.first, "12345", __builtin_object_size(object.first,1));
    \\        printf("%s\n", object.first);
    \\    } else if (mode == 2) {
    \\        __builtin___sprintf_chk(local, 0, __builtin_object_size(local,1), "%s", "0123456789");
    \\        printf("%s\n", local);
    \\    } else if (mode == 3) {
    \\        __builtin___memset_chk(local, 'x', 20, __builtin_object_size(local,0));
    \\        printf("%s\n", local);
    \\    } else if (mode == 4) {
    \\        alias = local;
    \\        unsigned long post = __builtin_object_size(alias++,1);
    \\        unsigned long called = __builtin_object_size(effect(local),1);
    \\        printf("%lu %ld %lu %d\n",post,(long)(alias-local),called,effects);
    \\    } else {
    \\        unsigned long prior = (unsigned long)signal(12, (void (*)(int))1);
    \\        int raised = raise(12);
    \\        unsigned long ignored = (unsigned long)signal(12, (void (*)(int))0);
    \\        printf("%lu %d %lu\n", prior, raised, ignored);
    \\    }
    \\    return 0;
    \\}
    \\
;
