// SPDX-License-Identifier: Apache-2.0

//! Executes the four runtime regex units on Linux with the same official
//! translation/lowering process. Windows OS/CRT execution is a separate check.
const std = @import("std");
const assert = std.debug.assert;
const Allocator = std.mem.Allocator;
const Io = std.Io;
const print = std.fmt.allocPrint;

const root = "docs/evidence/platforms/regex-host";
const units = [_][]const u8{ "regcomp", "regexec", "regerror", "tre-mem" };

/// The test runner supplies the process io implementation and environment.
fn test_io() Io {
    return std.testing.io;
}

test "original and translated TRE agree on matches captures and rejected patterns" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const allocator = arena.allocator();
    const io = test_io();
    const zig = try std.testing.environ.getAlloc(allocator, "ZIBRA_ZIG17");
    try Io.Dir.cwd().createDirPath(io, root);
    try build_drivers(allocator, io, zig);
    var report: std.ArrayList(u8) = .empty;
    for (cases, 0..) |case, i| {
        try check_case(allocator, io, case, i);
        try report.print(allocator, "{d}\texact\tcompile={d}\t{s}\n", .{
            i,
            case.compiled,
            if (case.matched) "match" else "no-match",
        });
    }
    assert(std.mem.count(u8, report.items, "\n") == cases.len);
    try Io.Dir.cwd().writeFile(io, .{ .sub_path = root ++ "/results.tsv", .data = report.items });
}

/// Link the regex driver against the C reference objects and, separately,
/// against the translated Zig objects.
fn build_drivers(allocator: Allocator, io: Io, zig: []const u8) !void {
    assert(zig.len <= 64 * 1024 * 1024);
    var original_objects: std.ArrayList([]const u8) = .empty;
    var candidate_objects: std.ArrayList([]const u8) = .empty;
    for (units) |name| {
        const c_object = try print(allocator, root ++ "/{s}.c.o", .{name});
        const z_object = try print(allocator, root ++ "/{s}.zig.o", .{name});
        const c_source = try print(
            allocator,
            "src/platform/windows/reference/regex/{s}.c",
            .{name},
        );
        _ = try command(allocator, io, &.{
            zig,                                           "cc",
            "-target",                                     "x86_64-linux-musl",
            "-std=c99",                                    "-O2",
            "-UNDEBUG",                                    "-I",
            "src/platform/windows/include",                "-include",
            "src/platform/windows/include/regex_compat.h", "-c",
            c_source,                                      "-o",
            c_object,
        });
        const z_source = try print(
            allocator,
            "src/platform/windows/host-generated/{s}.zig",
            .{name},
        );
        const emit = try print(allocator, "-femit-bin={s}", .{z_object});
        _ = try command(allocator, io, &.{
            zig,  "build-obj",   z_source, "-target", "x86_64-linux-musl",
            "-O", "ReleaseSafe", "-lc",    emit,
        });
        try original_objects.append(allocator, c_object);
        try candidate_objects.append(allocator, z_object);
    }
    assert(original_objects.items.len == units.len);
    for ([_]struct { name: []const u8, objects: []const []const u8 }{
        .{ .name = "original", .objects = original_objects.items },
        .{ .name = "candidate", .objects = candidate_objects.items },
    }) |version| {
        var args: std.ArrayList([]const u8) = .empty;
        const emit = try print(allocator, "-femit-bin={s}/{s}", .{ root, version.name });
        try args.appendSlice(allocator, &.{
            zig,  "build-exe",   "src/testing/regex_driver.zig", "-target", "x86_64-linux-musl",
            "-O", "ReleaseSafe", "-lc",                          "-static", emit,
        });
        try args.appendSlice(allocator, version.objects);
        _ = try command(allocator, io, args.items);
    }
}

const Case = struct {
    pattern: []const u8,
    input: []const u8,
    flags: []const u8 = "1",
    execution_flags: []const u8 = "0",
    compiled: u8 = 0,
    matched: bool = true,
};

const cases = [_]Case{
    .{ .pattern = "return", .input = "return 1;" },
    .{ .pattern = "^([a-z]+)([0-9]+)$", .input = "abc123" },
    .{ .pattern = "a|ab", .input = "abc" },
    .{ .pattern = "a*", .input = "" },
    .{ .pattern = "(a+)(a*)", .input = "aaaa" },
    .{ .pattern = "a+?", .input = "aaaa" },
    .{ .pattern = "[[:alpha:]_][[:alnum:]_]*", .input = "_item27" },
    .{ .pattern = "[^x]+", .input = "xxabcxx" },
    .{ .pattern = "(ab){2,4}", .input = "abababab" },
    .{ .pattern = "a{255}", .input = "a", .matched = false },
    .{ .pattern = "^abc$", .input = "ABC", .flags = "3" },
    .{ .pattern = "^abc$", .input = "x\nabc\ny", .flags = "5" },
    .{ .pattern = "a.b", .input = "a\nb", .flags = "1" },
    .{ .pattern = "a.b", .input = "a\nb", .flags = "5", .matched = false },
    .{ .pattern = "^abc$", .input = "abc", .execution_flags = "1", .matched = false },
    .{ .pattern = "^abc$", .input = "abc", .execution_flags = "2", .matched = false },
    .{ .pattern = "\\(ab\\)\\1", .input = "abab", .flags = "0" },
    .{ .pattern = "\\(a*\\)b\\1", .input = "aabaa", .flags = "0" },
    .{ .pattern = "abc", .input = "abc", .flags = "9" },
    .{ .pattern = "never", .input = "return", .matched = false },
    .{ .pattern = "[", .input = "", .compiled = 7 },
    .{ .pattern = "(", .input = "", .compiled = 8 },
    .{ .pattern = "\\", .input = "", .compiled = 5 },
    .{ .pattern = "[z-a]", .input = "", .compiled = 11 },
    .{ .pattern = "[[:unknown:]]", .input = "", .compiled = 4 },
    .{ .pattern = "a{256}", .input = "", .compiled = 10 },
    .{ .pattern = "\\1", .input = "", .flags = "0", .compiled = 6 },
};

/// Run one case on both drivers, record their output, and require the
/// reference to meet the independent expectation and the candidate to match it.
fn check_case(allocator: Allocator, io: Io, case: Case, i: usize) !void {
    assert(i < cases.len);
    const arguments = [_][]const u8{ case.pattern, case.input, case.flags, case.execution_flags };
    const original = try std.process.run(allocator, io, .{
        .argv = &([_][]const u8{root ++ "/original"} ++ arguments),
    });
    const candidate = try std.process.run(allocator, io, .{
        .argv = &([_][]const u8{root ++ "/candidate"} ++ arguments),
    });
    const cwd = Io.Dir.cwd();
    for ([_]struct { name: []const u8, value: std.process.RunResult }{
        .{ .name = "original", .value = original },
        .{ .name = "candidate", .value = candidate },
    }) |version| {
        const stdout_path = try print(allocator, root ++ "/{d}-{s}.stdout", .{ i, version.name });
        const stderr_path = try print(allocator, root ++ "/{d}-{s}.stderr", .{ i, version.name });
        try cwd.writeFile(io, .{ .sub_path = stdout_path, .data = version.value.stdout });
        try cwd.writeFile(io, .{ .sub_path = stderr_path, .data = version.value.stderr });
    }
    try std.testing.expectEqual(std.process.Child.Term{ .exited = 0 }, original.term);
    try std.testing.expectEqualStrings("", original.stderr);
    const expected = try print(allocator, "compile={d}\n", .{case.compiled});
    try std.testing.expect(std.mem.startsWith(u8, original.stdout, expected));
    if (case.compiled == 0) {
        const execution = if (case.matched) "execute=0 " else "execute=1 ";
        try std.testing.expect(std.mem.find(u8, original.stdout, execution) != null);
    }
    try std.testing.expectEqual(original.term, candidate.term);
    try std.testing.expectEqualStrings(original.stdout, candidate.stdout);
    try std.testing.expectEqualStrings(original.stderr, candidate.stderr);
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
