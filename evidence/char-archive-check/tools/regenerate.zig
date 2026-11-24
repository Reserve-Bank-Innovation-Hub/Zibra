//! Build this driver with Zig 0.14.1. Preprocess using the same Zig 0.17 C
//! compiler/headers as the reference; translate with the official 2.0.1 package.
const std = @import("std");
const prepare = @import("prepare.zig").prepare;
const lower = @import("lower.zig").lower;
const fix = @import("fix.zig").fixPinnedSignedness;
const darwin = @import("darwin.zig");
const windows_tools = @import("windows.zig");

pub fn main() !void {
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    const a = arena.allocator();
    const args = try std.process.argsAlloc(a);
    if (args.len != 4 and args.len != 5) return error.UsageRegenerateZig17TranslatorZig17LibOptionalTarget;
    const target = if (args.len == 5) args[4] else "x86_64-linux-musl";
    const linux = std.mem.eql(u8, target, "x86_64-linux-musl");
    const windows = std.mem.eql(u8, target, "x86_64-windows-gnu");
    const macos = std.mem.eql(u8, target, "x86_64-macos") or std.mem.eql(u8, target, "aarch64-macos");
    if (!linux and !windows and !macos)
        return error.UnsupportedTranslationTarget;
    // Match the actual reference compiler ABI, including targets on which
    // plain char is unsigned. Never infer char signedness from host behavior.
    const target_macros = try command(a, &.{ args[1], "cc", "-target", target, "-dM", "-E", "-x", "c", "/dev/null" });
    const signed_char = std.mem.indexOf(u8, target_macros, "#define __CHAR_UNSIGNED__") == null;
    if (windows) try windows_tools.prepareIncludes(a);
    const intermediate_root = if (linux) "intermediate" else try std.fmt.allocPrint(a, "intermediate/targets/{s}", .{target});
    const generated_root = if (linux) "generated" else try std.fmt.allocPrint(a, "generated/targets/{s}", .{target});
    const staging_root = if (linux) "intermediate/next-generated" else try std.fmt.allocPrint(a, "intermediate/next-generated/{s}", .{target});
    var sources = std.ArrayList([]const u8).init(a);
    var upstream = try std.fs.cwd().openDir("upstream", .{ .iterate = true });
    defer upstream.close();
    var walk = try upstream.walk(a);
    defer walk.deinit();
    while (try walk.next()) |entry| {
        if (entry.kind == .file and std.mem.endsWith(u8, entry.path, ".c"))
            try sources.append(try a.dupe(u8, entry.path));
    }
    std.mem.sort([]const u8, sources.items, {}, less);
    if (sources.items.len != 56) return error.PinnedCobraSourceSetChanged;
    var report = std.ArrayList(u8).init(a);
    for (sources.items) |path| {
        var unit_arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
        defer unit_arena.deinit();
        const u = unit_arena.allocator();
        const source = try std.fmt.allocPrint(u, "upstream/{s}", .{path});
        const base = try std.fmt.allocPrint(u, "{s}/{s}", .{ intermediate_root, path[0 .. path.len - 2] });
        const prepared_path = try std.fmt.allocPrint(u, "{s}.c", .{base});
        const output_path = try std.fmt.allocPrint(u, "{s}/{s}.zig", .{ generated_root, path[0 .. path.len - 2] });
        const staging_path = try std.fmt.allocPrint(u, "{s}/{s}.zig", .{ staging_root, path[0 .. path.len - 2] });
        try std.fs.cwd().makePath(std.fs.path.dirname(prepared_path).?);
        try std.fs.cwd().makePath(std.fs.path.dirname(staging_path).?);
        const hosting = if (std.mem.eql(u8, path, "rules/version5/parallel_sort/rand.c")) "-ffreestanding" else "-fhosted";
        const preprocessed = try command(u, if (windows) &.{ args[1], "cc", "-target", target, "-I", "runtime/windows/include", "-include", "runtime/windows/include/cobra_compat.h", "-DNO_SBRK", "-I", "upstream/src", "-I", "upstream/src_app", "-std=c99", "-O2", "-UNDEBUG", "-DYY_NO_INPUT", hosting, "-E", "-P", source } else &.{ args[1], "cc", "-target", target, "-I", "upstream/src", "-I", "upstream/src_app", "-std=c99", "-O2", "-UNDEBUG", "-DYY_NO_INPUT", hosting, "-E", "-P", source });
        if (std.mem.eql(u8, path, "src/cobra_lex.c")) {
            if (std.mem.count(u8, preprocessed, "char lex_in[8192];") != 1 or
                std.mem.count(u8, preprocessed, "char lex_pback[8];") != 1 or
                std.mem.indexOf(u8, preprocessed, "unsigned char lex_in[") != null or
                std.mem.indexOf(u8, preprocessed, "unsigned char lex_pback[") != null)
                return error.LexerCharDeclarationsChanged;
        }
        var windows_prepared: windows_tools.Prepared = .{ .output = preprocessed, .functions = &.{} };
        if (windows) {
            const original_path = try std.fmt.allocPrint(u, "{s}.original.c", .{base});
            try std.fs.cwd().writeFile(.{ .sub_path = original_path, .data = preprocessed });
            const clang = std.process.getEnvVarOwned(u, "ZIBRA_CLANG") catch "clang";
            const ast_json = try command(u, &.{ clang, "-target", "x86_64-w64-windows-gnu", "-std=c99", hosting, "-Wno-everything", "-fsyntax-only", "-Xclang", "-ast-dump=json", original_path });
            const ast = try std.json.parseFromSlice(std.json.Value, u, ast_json, .{});
            windows_prepared = try windows_tools.prepare(u, preprocessed, ast.value);
        }
        const prepared = try prepare(u, if (macos) try darwin.prepare(u, preprocessed) else windows_prepared.output);
        try std.fs.cwd().writeFile(.{ .sub_path = prepared_path, .data = prepared });
        const lib = try std.fmt.allocPrint(u, "--zig-lib={s}", .{args[3]});
        const target_flag = try std.fmt.allocPrint(u, "--target={s}", .{target});
        const translated = try command(u, &.{ args[2], target_flag, "-lc", lib, "--", prepared_path });
        try std.fs.cwd().writeFile(.{ .sub_path = try std.fmt.allocPrint(u, "{s}.raw.zig", .{base}), .data = translated });
        if (std.mem.indexOf(u8, translated, "demoted to extern") != null) {
            std.debug.print("{s}: official translation demoted a body; inspect {s}.raw.zig\n", .{ path, base });
            return error.FunctionBodyNotTranslated;
        }
        const aliases: darwin.Aliases = if (macos) try darwin.restoreAliases(u, prepared, try u.dupeZ(u8, translated)) else if (windows) try darwin.restoreCoffAliases(u, prepared, try u.dupeZ(u8, translated)) else .{ .output = translated, .declarations = 0, .renamed = 0 };
        const lowered = try lower(u, try u.dupeZ(u8, aliases.output));
        const common_fixed = try fix(u, try u.dupeZ(u8, if (macos) try darwin.fix(u, lowered, path) else if (windows) try windows_tools.fix(u, try u.dupeZ(u8, lowered), windows_prepared.functions) else lowered), path, signed_char);
        const fixed = if (windows) try windows_tools.fixMainName(u, common_fixed, path) else common_fixed;
        const no_goto = try std.mem.replaceOwned(u8, u, fixed, "pub extern fn __zibra_goto([*c]const u8) void;\n", "");
        const stripped = try std.mem.replaceOwned(u8, u, no_goto, "pub extern fn __zibra_label([*c]const u8) void;\n", "");
        const final = if (windows) try std.fmt.allocPrint(u, "// Generated translation, modified by Zibra on 2026-11-02.\n// Sources: upstream/{s} and pinned Zig/MinGW headers.\n// Official translate-c plus checked control-flow/ABI repairs; see PROVENANCE.md and LICENSES/.\n{s}", .{ path, stripped }) else stripped;
        if (std.mem.indexOf(u8, final, "__zibra_goto(") != null or
            std.mem.indexOf(u8, final, "__zibra_label(") != null) return error.UnloweredMarker;
        try std.fs.cwd().writeFile(.{ .sub_path = staging_path, .data = final });
        var source_hash: [32]u8 = undefined;
        var output_hash: [32]u8 = undefined;
        const source_bytes = try std.fs.cwd().readFileAlloc(u, source, 16 * 1024 * 1024);
        std.crypto.hash.sha2.Sha256.hash(source_bytes, &source_hash, .{});
        std.crypto.hash.sha2.Sha256.hash(final, &output_hash, .{});
        try report.writer().print("translated\t{s}\t{s}\tbodies={d}\tfinal_bodies={d}\tsource_sha256={s}\toutput_sha256={s}", .{
            source,                                 output_path,                            try bodyCount(u, translated), try bodyCount(u, final),
            std.fmt.fmtSliceHexLower(&source_hash), std.fmt.fmtSliceHexLower(&output_hash),
        });
        if (macos) try report.writer().print("\tasm_declarations={d}\tasm_renamed={d}\tunused_unavailable_header_prototypes={d}", .{ aliases.declarations, aliases.renamed, aliases.unavailable_prototypes });
        if (windows) try report.writer().print("\tasm_declarations={d}\tasm_renamed={d}\tvariadic_bodies={d}", .{ aliases.declarations, aliases.renamed, windows_prepared.functions.len });
        try report.writer().print("\tplain_char_signed={}\n", .{signed_char});
    }
    // Validate every unit before replacing any production-generated file.
    for (sources.items) |path| {
        const staged = try std.fmt.allocPrint(a, "{s}/{s}.zig", .{ staging_root, path[0 .. path.len - 2] });
        const destination = try std.fmt.allocPrint(a, "{s}/{s}.zig", .{ generated_root, path[0 .. path.len - 2] });
        try std.fs.cwd().makePath(std.fs.path.dirname(destination).?);
        try std.fs.cwd().copyFile(staged, std.fs.cwd(), destination, .{});
    }
    for ([_][]const u8{ "src", "src_app", "rules/version5/parallel_sort" }) |dir| {
        for ([_][]const u8{ "helpers.zig", "c_builtins.zig" }) |name| {
            const source = try std.fmt.allocPrint(a, "tooling/packages/translate-c/lib/{s}", .{name});
            const dest = try std.fmt.allocPrint(a, "{s}/{s}/{s}", .{ generated_root, dir, name });
            try std.fs.cwd().copyFile(source, std.fs.cwd(), dest, .{});
        }
    }
    const report_path = if (linux) "evidence/translation.tsv" else try std.fmt.allocPrint(a, "evidence/platforms/translation-{s}.tsv", .{target});
    try std.fs.cwd().makePath(std.fs.path.dirname(report_path).?);
    try std.fs.cwd().writeFile(.{ .sub_path = report_path, .data = report.items });
    std.debug.print("Translated {d} C units for {s}; no demoted bodies or goto markers remain.\n", .{ sources.items.len, target });
}

fn bodyCount(a: std.mem.Allocator, source: []const u8) !usize {
    var tree = try std.zig.Ast.parse(a, try a.dupeZ(u8, source), .zig);
    defer tree.deinit(a);
    if (tree.errors.len != 0) return error.InvalidGeneratedZig;
    var count: usize = 0;
    for (tree.rootDecls()) |node| if (tree.nodes.items(.tag)[node] == .fn_decl) {
        count += 1;
    };
    return count;
}

fn less(_: void, left: []const u8, right: []const u8) bool {
    return std.mem.lessThan(u8, left, right);
}

fn command(a: std.mem.Allocator, argv: []const []const u8) ![]const u8 {
    const result = try std.process.Child.run(.{ .allocator = a, .argv = argv, .max_output_bytes = 128 * 1024 * 1024 });
    if (result.term != .Exited or result.term.Exited != 0) {
        std.debug.print("{s}: {s}\n", .{ argv[0], result.stderr });
        return error.TranslationCommandFailed;
    }
    return result.stdout;
}
