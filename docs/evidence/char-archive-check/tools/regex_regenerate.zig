//! Official translation of the unchanged musl/TRE Windows regex provider.
const std = @import("std");
const prepare = @import("prepare.zig").prepare;
const lower = @import("lower.zig").lower;
const windows = @import("windows.zig");
const aliases = @import("darwin.zig").restoreCoffAliases;

pub fn main() !void {
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    const a = arena.allocator();
    const args = try std.process.argsAlloc(a);
    if (args.len != 4 and args.len != 5) return error.UsageZig17TranslatorZig17LibOptionalTarget;
    const target = if (args.len == 5) args[4] else "x86_64-windows-gnu";
    const is_windows = std.mem.eql(u8, target, "x86_64-windows-gnu");
    if (!is_windows and !std.mem.eql(u8, target, "x86_64-linux-musl")) return error.UnsupportedRegexTarget;
    const intermediate = if (is_windows) "intermediate/windows-regex" else "intermediate/windows-regex-host";
    const generated = if (is_windows) "runtime/windows/generated" else "runtime/windows/host-generated";
    try windows.prepareIncludes(a);
    try std.fs.cwd().makePath(intermediate);
    try std.fs.cwd().makePath(generated);
    var report = std.ArrayList(u8).init(a);
    for ([_][]const u8{ "regcomp", "regexec", "regerror", "tre-mem" }) |name| {
        var unit = std.heap.ArenaAllocator.init(std.heap.page_allocator);
        defer unit.deinit();
        const u = unit.allocator();
        const source = try std.fmt.allocPrint(u, "runtime/windows/reference/regex/{s}.c", .{name});
        const original = try command(u, &.{ args[1], "cc", "-target", target, "-I", "runtime/windows/include", "-include", "runtime/windows/include/regex_compat.h", "-std=c99", "-O2", "-UNDEBUG", "-E", "-P", source });
        const original_path = try std.fmt.allocPrint(u, "{s}/{s}.original.c", .{ intermediate, name });
        try std.fs.cwd().writeFile(.{ .sub_path = original_path, .data = original });
        const clang = std.process.getEnvVarOwned(u, "ZIBRA_CLANG") catch "clang";
        const ast_json = try command(u, &.{ clang, "-target", if (is_windows) "x86_64-w64-windows-gnu" else target, "-std=c99", "-Wno-everything", "-fsyntax-only", "-Xclang", "-ast-dump=json", original_path });
        const ast = try std.json.parseFromSlice(std.json.Value, u, ast_json, .{});
        const adapted = try windows.prepare(u, original, ast.value);
        const prepared = try prepare(u, try @import("windows_regex.zig").prepare(u, adapted.output, name));
        const prepared_path = try std.fmt.allocPrint(u, "{s}/{s}.c", .{ intermediate, name });
        try std.fs.cwd().writeFile(.{ .sub_path = prepared_path, .data = prepared });
        const lib = try std.fmt.allocPrint(u, "--zig-lib={s}", .{args[3]});
        const target_flag = try std.fmt.allocPrint(u, "--target={s}", .{target});
        const translated = try command(u, &.{ args[2], target_flag, "-lc", lib, "--", prepared_path });
        try std.fs.cwd().writeFile(.{ .sub_path = try std.fmt.allocPrint(u, "{s}/{s}.raw.zig", .{ intermediate, name }), .data = translated });
        if (std.mem.indexOf(u8, translated, "demoted to extern") != null) return error.FunctionBodyNotTranslated;
        const renamed = try aliases(u, prepared, try u.dupeZ(u8, translated));
        const lowered = try lower(u, try u.dupeZ(u8, renamed.output));
        const fixed = try @import("windows_regex.zig").fix(u, try windows.fix(u, try u.dupeZ(u8, lowered), adapted.functions), name);
        const no_goto = try std.mem.replaceOwned(u8, u, fixed, "pub extern fn __zibra_goto([*c]const u8) void;\n", "");
        const stripped = try std.mem.replaceOwned(u8, u, no_goto, "pub extern fn __zibra_label([*c]const u8) void;\n", "");
        const final = try std.fmt.allocPrint(u, "// Generated translation, modified by Zibra on 2026-11-02.\n// Sources: {s} and pinned Zig target headers.\n// Official translate-c plus checked control-flow/ABI repairs; see PROVENANCE.md and LICENSES/.\n{s}", .{ source, stripped });
        if (std.mem.indexOf(u8, final, "__zibra_goto(") != null or std.mem.indexOf(u8, final, "__zibra_label(") != null) return error.UnloweredControlFlow;
        const destination = try std.fmt.allocPrint(u, "{s}/{s}.zig", .{ generated, name });
        try std.fs.cwd().writeFile(.{ .sub_path = destination, .data = final });
        var hash: [32]u8 = undefined;
        std.crypto.hash.sha2.Sha256.hash(final, &hash, .{});
        try report.writer().print("{s}\t{s}\t{s}\tasm_declarations={d}\tasm_renamed={d}\tvariadic_bodies={d}\n", .{ source, destination, std.fmt.fmtSliceHexLower(&hash), renamed.declarations, renamed.renamed, adapted.functions.len });
    }
    for ([_][]const u8{ "helpers.zig", "c_builtins.zig" }) |name| {
        const source = try std.fmt.allocPrint(a, "tooling/packages/translate-c/lib/{s}", .{name});
        const destination = try std.fmt.allocPrint(a, "{s}/{s}", .{ generated, name });
        try std.fs.cwd().copyFile(source, std.fs.cwd(), destination, .{});
    }
    const report_path = try std.fmt.allocPrint(a, "evidence/platforms/regex-translation-{s}.tsv", .{target});
    try std.fs.cwd().writeFile(.{ .sub_path = report_path, .data = report.items });
    std.debug.print("Translated four unchanged musl/TRE regex units for {s}; no demoted bodies.\n", .{target});
}

fn command(a: std.mem.Allocator, argv: []const []const u8) ![]const u8 {
    const result = try std.process.Child.run(.{ .allocator = a, .argv = argv, .max_output_bytes = 128 * 1024 * 1024 });
    if (result.term != .Exited or result.term.Exited != 0) {
        std.debug.print("{s}: {s}\n", .{ argv[0], result.stderr });
        return error.CommandFailed;
    }
    return result.stdout;
}
