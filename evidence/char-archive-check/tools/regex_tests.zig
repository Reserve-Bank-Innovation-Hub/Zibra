//! Executes the four runtime regex units on Linux with the same official
//! translation/lowering process. Windows OS/CRT execution is a separate check.
const std = @import("std");

test "original and translated TRE agree on positive matches captures backreferences and rejected patterns" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const a = arena.allocator();
    const zig = try std.process.getEnvVarOwned(a, "ZIBRA_ZIG17");
    const root = "evidence/platforms/regex-host";
    try std.fs.cwd().makePath(root);
    var original_objects = std.ArrayList([]const u8).init(a);
    var candidate_objects = std.ArrayList([]const u8).init(a);
    for ([_][]const u8{ "regcomp", "regexec", "regerror", "tre-mem" }) |name| {
        const c_object = try std.fmt.allocPrint(a, root ++ "/{s}.c.o", .{name});
        const z_object = try std.fmt.allocPrint(a, root ++ "/{s}.zig.o", .{name});
        _ = try command(a, &.{ zig, "cc", "-target", "x86_64-linux-musl", "-std=c99", "-O2", "-UNDEBUG", "-I", "runtime/windows/include", "-include", "runtime/windows/include/regex_compat.h", "-c", try std.fmt.allocPrint(a, "runtime/windows/reference/regex/{s}.c", .{name}), "-o", c_object });
        _ = try command(a, &.{ zig, "build-obj", try std.fmt.allocPrint(a, "runtime/windows/host-generated/{s}.zig", .{name}), "-target", "x86_64-linux-musl", "-O", "ReleaseSafe", "-lc", try std.fmt.allocPrint(a, "-femit-bin={s}", .{z_object}) });
        try original_objects.append(c_object);
        try candidate_objects.append(z_object);
    }
    for ([_]struct { name: []const u8, objects: []const []const u8 }{
        .{ .name = "original", .objects = original_objects.items }, .{ .name = "candidate", .objects = candidate_objects.items },
    }) |version| {
        var args = std.ArrayList([]const u8).init(a);
        try args.appendSlice(&.{ zig, "build-exe", "tests/regex_driver.zig", "-target", "x86_64-linux-musl", "-O", "ReleaseSafe", "-lc", "-static", try std.fmt.allocPrint(a, "-femit-bin={s}/{s}", .{ root, version.name }) });
        try args.appendSlice(version.objects);
        _ = try command(a, args.items);
    }
    const Case = struct { pattern: []const u8, input: []const u8, flags: []const u8 = "1", execution_flags: []const u8 = "0", compiled: u8 = 0, matched: bool = true };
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
    var report = std.ArrayList(u8).init(a);
    for (cases, 0..) |case, i| {
        const original = try std.process.Child.run(.{ .allocator = a, .argv = &.{ root ++ "/original", case.pattern, case.input, case.flags, case.execution_flags } });
        const candidate = try std.process.Child.run(.{ .allocator = a, .argv = &.{ root ++ "/candidate", case.pattern, case.input, case.flags, case.execution_flags } });
        for ([_]struct { name: []const u8, value: std.process.Child.RunResult }{ .{ .name = "original", .value = original }, .{ .name = "candidate", .value = candidate } }) |version| {
            try std.fs.cwd().writeFile(.{ .sub_path = try std.fmt.allocPrint(a, root ++ "/{d}-{s}.stdout", .{ i, version.name }), .data = version.value.stdout });
            try std.fs.cwd().writeFile(.{ .sub_path = try std.fmt.allocPrint(a, root ++ "/{d}-{s}.stderr", .{ i, version.name }), .data = version.value.stderr });
        }
        try std.testing.expectEqual(std.process.Child.Term{ .Exited = 0 }, original.term);
        try std.testing.expectEqualStrings("", original.stderr);
        const expected = try std.fmt.allocPrint(a, "compile={d}\n", .{case.compiled});
        try std.testing.expect(std.mem.startsWith(u8, original.stdout, expected));
        if (case.compiled == 0) {
            const execution = if (case.matched) "execute=0 " else "execute=1 ";
            try std.testing.expect(std.mem.indexOf(u8, original.stdout, execution) != null);
        }
        try std.testing.expectEqual(original.term, candidate.term);
        try std.testing.expectEqualStrings(original.stdout, candidate.stdout);
        try std.testing.expectEqualStrings(original.stderr, candidate.stderr);
        try report.writer().print("{d}\texact\tcompile={d}\t{s}\n", .{ i, case.compiled, if (case.matched) "match" else "no-match" });
    }
    try std.fs.cwd().writeFile(.{ .sub_path = root ++ "/results.tsv", .data = report.items });
}

fn command(a: std.mem.Allocator, argv: []const []const u8) ![]const u8 {
    const result = try std.process.Child.run(.{ .allocator = a, .argv = argv, .max_output_bytes = 16 * 1024 * 1024 });
    if (result.term != .Exited or result.term.Exited != 0) {
        std.debug.print("{s}: {s}\n", .{ argv[0], result.stderr });
        return error.CommandFailed;
    }
    return result.stdout;
}
