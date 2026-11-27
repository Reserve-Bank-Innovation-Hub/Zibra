//! Audit every C function definition against an actual translated Zig body.
//! Run with Zig 0.14.1 after regeneration; clang only parses preprocessed C.
const std = @import("std");

pub fn main() !void {
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    const a = arena.allocator();
    const args = try std.process.argsAlloc(a);
    if (args.len < 2 or args.len > 4) return error.UsageCoverageClangPathOptionalTargetOptionalRegex;
    const regex = args.len == 4 and std.mem.eql(u8, args[3], "regex");
    if (args.len == 4 and !regex) return error.UnknownCoverageGroup;
    const target = if (args.len >= 3) args[2] else "x86_64-linux-musl";
    const linux = std.mem.eql(u8, target, "x86_64-linux-musl");
    const windows = std.mem.eql(u8, target, "x86_64-windows-gnu");
    const clang_target = if (linux) "x86_64-linux-musl" else if (windows) "x86_64-w64-windows-gnu" else if (std.mem.eql(u8, target, "x86_64-macos")) "x86_64-apple-macos11" else if (std.mem.eql(u8, target, "aarch64-macos")) "arm64-apple-macos11" else return error.UnsupportedCoverageTarget;
    const intermediate_root = if (regex) (if (windows) "intermediate/windows-regex" else "intermediate/windows-regex-host") else if (linux) "intermediate" else try std.fmt.allocPrint(a, "intermediate/targets/{s}", .{target});
    const generated_root = if (regex) (if (windows) "runtime/windows/generated" else "runtime/windows/host-generated") else if (linux) "generated" else try std.fmt.allocPrint(a, "generated/targets/{s}", .{target});
    var sources = std.ArrayList([]const u8).init(a);
    var dir = try std.fs.cwd().openDir(if (regex) "runtime/windows/reference/regex" else "upstream", .{ .iterate = true });
    defer dir.close();
    var walk = try dir.walk(a);
    defer walk.deinit();
    while (try walk.next()) |entry| {
        if (entry.kind == .file and std.mem.endsWith(u8, entry.path, ".c"))
            try sources.append(try a.dupe(u8, entry.path));
    }
    std.mem.sort([]const u8, sources.items, {}, less);
    if (sources.items.len != @as(usize, if (regex) 4 else 56)) return error.SourceUnitSetChanged;
    var report = std.ArrayList(u8).init(a);
    try report.appendSlice("source\tfunction\tstatus\n");
    var c_count: usize = 0;
    var zig_count: usize = 0;
    var macro_count: usize = 0;
    var helper_count: usize = 0;
    for (sources.items) |source| {
        var unit = std.heap.ArenaAllocator.init(std.heap.page_allocator);
        defer unit.deinit();
        const u = unit.allocator();
        const prepared = if (windows or regex) try std.fmt.allocPrint(u, "{s}/{s}.original.c", .{ intermediate_root, source[0 .. source.len - 2] }) else try std.fmt.allocPrint(u, "{s}/{s}", .{ intermediate_root, source });
        const generated = try std.fmt.allocPrint(u, "{s}/{s}.zig", .{ generated_root, source[0 .. source.len - 2] });
        const command = try std.process.Child.run(.{
            .allocator = u,
            .argv = &.{ args[1], "-target", clang_target, "-std=c99", "-ffreestanding", "-fsyntax-only", "-Xclang", "-ast-dump=json", prepared },
            .max_output_bytes = 128 * 1024 * 1024,
        });
        if (command.term != .Exited or command.term.Exited != 0) {
            std.debug.print("{s}: {s}\n", .{ source, command.stderr });
            return error.CParseFailed;
        }
        const parsed = try std.json.parseFromSlice(std.json.Value, u, command.stdout, .{});
        var functions = std.StringHashMap(bool).init(u);
        for (parsed.value.object.get("inner").?.array.items) |decl| {
            const kind = decl.object.get("kind") orelse continue;
            if (!std.mem.eql(u8, kind.string, "FunctionDecl")) continue;
            const children = decl.object.get("inner") orelse continue;
            for (children.array.items) |child| {
                const tag = child.object.get("kind") orelse continue;
                if (!std.mem.eql(u8, tag.string, "CompoundStmt")) continue;
                const name = decl.object.get("name").?.string;
                const entry = try functions.getOrPut(name);
                if (entry.found_existing) return error.DuplicateCDefinition;
                entry.value_ptr.* = false;
            }
        }
        const bytes = try std.fs.cwd().readFileAllocOptions(u, generated, 32 * 1024 * 1024, null, 1, 0);
        if (std.mem.indexOf(u8, bytes, "demoted to extern") != null or
            std.mem.indexOf(u8, bytes, "__zibra_goto(") != null or
            std.mem.indexOf(u8, bytes, "__zibra_label(") != null) return error.IncompleteTranslation;
        var tree = try std.zig.Ast.parse(u, bytes, .zig);
        defer tree.deinit(u);
        if (tree.errors.len != 0) return error.InvalidGeneratedZig;
        for (tree.rootDecls()) |node| {
            if (tree.nodes.items(.tag)[node] != .fn_decl) continue;
            zig_count += 1;
            var buffer: [1]std.zig.Ast.Node.Index = undefined;
            const proto = tree.fullFnProto(&buffer, node).?;
            const spelling = tree.tokenSlice(proto.name_token.?);
            const name = if (std.mem.startsWith(u8, spelling, "@\""))
                try std.zig.string_literal.parseAlloc(u, spelling[1..])
            else
                spelling;
            if (functions.getPtr(name)) |found| {
                if (found.*) return error.DuplicateTranslatedDefinition;
                found.* = true;
                c_count += 1;
                try report.writer().print("{s}\t{s}\tbody-present\n", .{ source, name });
            } else if (compatibilityHelper(name)) {
                helper_count += 1;
            } else if (proto.extern_export_inline_token) |token| {
                if (tree.tokens.items(.tag)[token] != .keyword_inline) {
                    std.debug.print("unexpected modified Zig body {s}:{s} modifier {s}\n", .{ source, name, tree.tokenSlice(token) });
                    return error.UnexpectedZigBody;
                }
                macro_count += 1;
            } else {
                std.debug.print("unexpected Zig body {s}:{s}\n", .{ source, name });
                return error.UnexpectedZigBody;
            }
        }
        var entries = functions.iterator();
        while (entries.next()) |entry| {
            if (!entry.value_ptr.*) {
                std.debug.print("missing Zig body {s}:{s}\n", .{ source, entry.key_ptr.* });
                return error.MissingTranslatedBody;
            }
        }
    }
    const functions_path = if (regex) try std.fmt.allocPrint(a, "evidence/platforms/regex-function-coverage-{s}.tsv", .{target}) else if (linux) "evidence/function-coverage.tsv" else try std.fmt.allocPrint(a, "evidence/platforms/function-coverage-{s}.tsv", .{target});
    try std.fs.cwd().writeFile(.{ .sub_path = functions_path, .data = report.items });
    const summary = try std.fmt.allocPrint(a, "source_units={d}\nC_function_definitions_with_Zig_bodies={d}\nall_Zig_function_bodies={d}\ntranslated_macro_wrappers={d}\nauthored_compatibility_helpers={d}\nuntranslated_C_function_definitions=0\n" ++
        "C definition counts include header inline functions once per translation unit.\n" ++
        "C AST parsed from the exact regenerated preprocessed input; no extern declaration is counted as a body.\n", .{ sources.items.len, c_count, zig_count, macro_count, helper_count });
    const summary_path = if (regex) try std.fmt.allocPrint(a, "evidence/platforms/regex-translation-coverage-{s}.txt", .{target}) else if (linux) "evidence/translation-coverage.txt" else try std.fmt.allocPrint(a, "evidence/platforms/translation-coverage-{s}.txt", .{target});
    try std.fs.cwd().writeFile(.{ .sub_path = summary_path, .data = summary });
    std.debug.print("{s}", .{summary});
}

fn less(_: void, left: []const u8, right: []const u8) bool {
    return std.mem.lessThan(u8, left, right);
}

fn compatibilityHelper(name: []const u8) bool {
    if (std.mem.startsWith(u8, name, "__zibra_va_")) return true;
    if (std.mem.eql(u8, name, "__zibra_debugbreak") or std.mem.eql(u8, name, "__zibra_fastfail") or std.mem.eql(u8, name, "__zibra_preserve_return")) return true;
    for ([_][]const u8{ "__zibra_main_name", "__zibra_prim", "__zibra_object_size", "__zibra_object_size_offset", "__zibra_object_size_index", "__zibra_object_size_unknown", "__zibra_inf", "__zibra_infl", "__zibra_fabsl" }) |known| {
        if (std.mem.eql(u8, name, known)) return true;
    }
    return false;
}
