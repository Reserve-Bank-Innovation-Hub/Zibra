//! Executed host regressions for Darwin translation repairs. The runtime below
//! uses glibc's matching checked-call ABI; it is not a native macOS execution.
const std = @import("std");
const darwin = @import("darwin.zig");
const prepare = @import("prepare.zig").prepare;
const lower = @import("lower.zig").lower;
const fix = @import("fix.zig").fix;

test "Darwin asm labels link to exact C symbols and Blocks-only declarations fail on use" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const a = arena.allocator();
    const zig = try std.process.getEnvVarOwned(a, "ZIBRA_ZIG17");
    const lib = try std.process.getEnvVarOwned(a, "ZIBRA_LIB17");
    const translator = try std.process.getEnvVarOwned(a, "ZIBRA_TRANSLATE_C");
    const root = "evidence/platforms/aliases";
    try std.fs.cwd().makePath(root);
    for ([_][]const u8{ "helpers.zig", "c_builtins.zig" }) |name|
        try std.fs.cwd().copyFile(try std.fmt.allocPrint(a, "tooling/packages/translate-c/lib/{s}", .{name}), std.fs.cwd(), try std.fmt.allocPrint(a, root ++ "/{s}", .{name}), .{});
    const source = "extern int abi(int) __asm(\"_actual$ABI\");\nextern void (*signal(int, void (*)(int)))(int);\nint probe(void) { signal(2, (void (*)(int))1); return abi(1); }\n";
    try std.fs.cwd().writeFile(.{ .sub_path = root ++ "/original.c", .data = source });
    const blocks = "extern int blocked(int (^)(const char *)) __asm(\"_blocked$TEST\");\n";
    try std.fs.cwd().writeFile(.{ .sub_path = root ++ "/blocks.c", .data = blocks });
    for ([_][]const u8{ "x86_64-macos", "aarch64-macos" }) |target| {
        const target_arg = try std.fmt.allocPrint(a, "--target={s}", .{target});
        const lib_arg = try std.fmt.allocPrint(a, "--zig-lib={s}", .{lib});
        const translated = try command(a, &.{ translator, target_arg, "-lc", lib_arg, "--", root ++ "/original.c" });
        const aliases = try darwin.restoreAliases(a, source, try a.dupeZ(u8, translated));
        try std.testing.expectEqual(@as(usize, 1), aliases.declarations);
        try std.testing.expectEqual(@as(usize, 1), aliases.renamed);
        const fixed = try std.fmt.allocPrint(a, root ++ "/{s}.zig", .{target});
        try std.fs.cwd().writeFile(.{ .sub_path = fixed, .data = try darwin.fix(a, aliases.output, "fixture.c") });
        const c_object = try std.fmt.allocPrint(a, root ++ "/{s}.c.o", .{target});
        const z_object = try std.fmt.allocPrint(a, root ++ "/{s}.zig.o", .{target});
        _ = try command(a, &.{ zig, "cc", "-target", target, "-O2", "-c", root ++ "/original.c", "-o", c_object });
        _ = try command(a, &.{ zig, "build-obj", fixed, "-target", target, "-O", "ReleaseSafe", try std.fmt.allocPrint(a, "-femit-bin={s}", .{z_object}) });
        const c_imports = try command(a, &.{ "llvm-nm", "--undefined-only", "--just-symbol-name", c_object });
        const z_imports = try command(a, &.{ "llvm-nm", "--undefined-only", "--just-symbol-name", z_object });
        try std.testing.expectEqualStrings("_actual$ABI\n_signal\n", c_imports);
        try std.testing.expectEqualStrings(c_imports, z_imports);
        const block_zig = try command(a, &.{ translator, target_arg, "-lc", lib_arg, "--", root ++ "/blocks.c" });
        const block_aliases = try darwin.restoreAliases(a, blocks, try a.dupeZ(u8, block_zig));
        try std.testing.expectEqual(@as(usize, 1), block_aliases.declarations);
        try std.testing.expectEqual(@as(usize, 1), block_aliases.unavailable_prototypes);
        const blocked_path = try std.fmt.allocPrint(a, root ++ "/{s}-blocked.zig", .{target});
        try std.fs.cwd().writeFile(.{ .sub_path = blocked_path, .data = block_aliases.output });
        _ = try command(a, &.{ zig, "build-obj", blocked_path, "-target", target, "-O", "ReleaseSafe", "-fno-emit-bin" });
        try std.fs.cwd().writeFile(.{ .sub_path = blocked_path, .data = try std.mem.concat(a, u8, &.{ block_aliases.output, "\ncomptime { _ = blocked; }\n" }) });
        const rejected = try std.process.Child.run(.{ .allocator = a, .argv = &.{ zig, "build-obj", blocked_path, "-target", target, "-O", "ReleaseSafe", "-fno-emit-bin" } });
        try std.testing.expect(rejected.term == .Exited and rejected.term.Exited != 0);
        try std.testing.expect(std.mem.indexOf(u8, rejected.stderr, "unable to resolve prototype of function") != null);
        try std.fs.cwd().writeFile(.{ .sub_path = try std.fmt.allocPrint(a, root ++ "/{s}-blocked.stderr", .{target}), .data = rejected.stderr });
        try std.fs.cwd().writeFile(.{ .sub_path = try std.fmt.allocPrint(a, root ++ "/{s}-imports.txt", .{target}), .data = z_imports });
    }
}

test "fortified calls preserve compiler bounds successful writes and aborts" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const a = arena.allocator();
    const zig = try std.process.getEnvVarOwned(a, "ZIBRA_ZIG17");
    const lib = try std.process.getEnvVarOwned(a, "ZIBRA_LIB17");
    const translator = try std.process.getEnvVarOwned(a, "ZIBRA_TRANSLATE_C");
    const root = "evidence/platforms/fortify";
    try std.fs.cwd().makePath(root);
    try std.fs.cwd().writeFile(.{ .sub_path = root ++ "/original.c", .data = fixture });
    const c = try command(a, &.{ zig, "cc", "-target", "x86_64-linux-gnu", "-std=c99", "-O2", "-UNDEBUG", "-E", "-P", root ++ "/original.c" });
    try std.fs.cwd().writeFile(.{ .sub_path = root ++ "/prepared.c", .data = try prepare(a, try darwin.prepare(a, c)) });
    const translated = try command(a, &.{ translator, "--target=x86_64-linux-gnu", "-lc", try std.fmt.allocPrint(a, "--zig-lib={s}", .{lib}), "--", root ++ "/prepared.c" });
    try std.testing.expect(std.mem.indexOf(u8, translated, "demoted to extern") == null);
    const lowered = try lower(a, try a.dupeZ(u8, translated));
    const result = try fix(a, try a.dupeZ(u8, try darwin.fix(a, lowered, "fixture.c")));
    try std.fs.cwd().writeFile(.{ .sub_path = root ++ "/translated.zig", .data = result });
    for ([_][]const u8{ "helpers.zig", "c_builtins.zig" }) |name|
        try std.fs.cwd().copyFile(try std.fmt.allocPrint(a, "tooling/packages/translate-c/lib/{s}", .{name}), std.fs.cwd(), try std.fmt.allocPrint(a, root ++ "/{s}", .{name}), .{});
    _ = try command(a, &.{ zig, "cc", "-target", "x86_64-linux-gnu", "-std=c99", "-O2", "-UNDEBUG", root ++ "/original.c", "-o", root ++ "/original" });
    _ = try command(a, &.{ zig, "build-exe", root ++ "/translated.zig", "-target", "x86_64-linux-gnu", "-O", "ReleaseSafe", "-lc", "-femit-bin=" ++ root ++ "/translated" });
    var failures: usize = 0;
    for ([_][]const u8{ "0", "1", "2", "3", "4", "5" }) |mode| {
        const original = try std.process.Child.run(.{ .allocator = a, .argv = &.{ root ++ "/original", mode } });
        const candidate = try std.process.Child.run(.{ .allocator = a, .argv = &.{ root ++ "/translated", mode } });
        const equal = std.meta.eql(original.term, candidate.term) and std.mem.eql(u8, original.stdout, candidate.stdout) and std.mem.eql(u8, original.stderr, candidate.stderr);
        if (std.mem.eql(u8, mode, "0")) {
            try std.testing.expectEqual(std.process.Child.Term{ .Exited = 0 }, original.term);
            try std.testing.expectEqualStrings("8 4 8 12 3 3\nabc\n", original.stdout);
        } else if (std.mem.eql(u8, mode, "4")) {
            try std.testing.expectEqual(std.process.Child.Term{ .Exited = 0 }, original.term);
            try std.testing.expectEqualStrings("18446744073709551615 0 18446744073709551615 0\n", original.stdout);
        } else if (std.mem.eql(u8, mode, "5")) {
            try std.testing.expectEqual(std.process.Child.Term{ .Exited = 0 }, original.term);
            try std.testing.expectEqualStrings("0 0 1\n", original.stdout);
        } else try std.testing.expectEqual(std.process.Child.Term{ .Signal = 6 }, original.term);
        const status = try std.fmt.allocPrint(a, "reference={any}\ncandidate={any}\nmatch={}\n", .{ original.term, candidate.term, equal });
        for ([_]struct { suffix: []const u8, bytes: []const u8 }{
            .{ .suffix = "reference.stdout", .bytes = original.stdout }, .{ .suffix = "candidate.stdout", .bytes = candidate.stdout },
            .{ .suffix = "reference.stderr", .bytes = original.stderr }, .{ .suffix = "candidate.stderr", .bytes = candidate.stderr },
            .{ .suffix = "status", .bytes = status },
        }) |item| try std.fs.cwd().writeFile(.{ .sub_path = try std.fmt.allocPrint(a, root ++ "/{s}.{s}", .{ mode, item.suffix }), .data = item.bytes });
        if (!equal) {
            std.debug.print("fortify mode{s} differs: {s}\nreference={s}\ncandidate={s}\n", .{ mode, status, original.stdout, candidate.stdout });
            failures += 1;
        }
    }
    try std.testing.expectEqual(@as(usize, 0), failures);
}

fn command(a: std.mem.Allocator, argv: []const []const u8) ![]const u8 {
    const result = try std.process.Child.run(.{ .allocator = a, .argv = argv, .max_output_bytes = 32 * 1024 * 1024 });
    if (result.term != .Exited or result.term.Exited != 0) {
        std.debug.print("{s}: {s}\n", .{ argv[0], result.stderr });
        return error.CommandFailed;
    }
    return result.stdout;
}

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
    \\        printf("%lu %lu %lu %lu %lu %lu\n", __builtin_object_size(local,1), __builtin_object_size(object.first,1), __builtin_object_size(object.last,1), __builtin_object_size(alias,1), __builtin_object_size(object.first+1,1), __builtin_object_size(&object.first[1],1));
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
