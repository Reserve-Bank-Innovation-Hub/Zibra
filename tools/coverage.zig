// SPDX-License-Identifier: Apache-2.0

//! Audit every C function definition against an actual translated Zig body.
//! Run with Zig 0.17.1 after regeneration; clang only parses preprocessed C.
const std = @import("std");
const assert = std.debug.assert;

/// Largest clang JSON AST dump accepted for one unit.
const ast_bytes_max = 128 * 1024 * 1024;
/// Largest generated Zig unit read for one C unit.
const generated_bytes_max = 32 * 1024 * 1024;
/// The pinned Cobra tree has 56 C units; the Windows regex reference has four.
const source_unit_count = 56;
const regex_unit_count = 4;

/// Inputs and outputs selected by the command line.
const Config = struct {
    clang: []const u8,
    target: []const u8,
    clang_target: []const u8,
    linux: bool,
    windows: bool,
    regex: bool,
    source_root: []const u8,
    intermediate_root: []const u8,
    generated_root: []const u8,
    functions_path: []const u8,
    summary_path: []const u8,
};

/// Classification totals of translated Zig function declarations.
/// Invariant: `zig == c + macro + helper`.
const Counts = struct {
    /// C function definitions matched with a translated Zig body.
    c: usize = 0,
    /// All top-level Zig function declarations.
    zig: usize = 0,
    /// Translated macro wrappers (inline functions without a C definition).
    macro: usize = 0,
    /// Authored compatibility helpers.
    helper: usize = 0,

    fn consistent(counts: Counts) bool {
        assert(counts.c <= counts.zig);
        assert(counts.macro <= counts.zig);
        return counts.zig == counts.c + counts.macro + counts.helper;
    }
};

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const allocator = init.arena.allocator();
    const args = try init.minimal.args.toSlice(allocator);
    assert(args.len > 0);
    const config = try parse_config(allocator, args);
    const sources = try collect_sources(io, allocator, config);
    var report: std.ArrayList(u8) = .empty;
    try report.appendSlice(allocator, "source\tfunction\tstatus\n");
    var counts = Counts{};
    for (sources) |source| try audit_unit(io, allocator, config, source, &report, &counts);
    assert(counts.consistent());
    assert(counts.c <= counts.zig);
    try write_outputs(io, allocator, config, sources.len, report.items, counts);
}

fn parse_config(allocator: std.mem.Allocator, args: []const []const u8) !Config {
    if (args.len < 2 or args.len > 4) {
        return error.UsageCoverageClangPathOptionalTargetOptionalRegex;
    }
    const regex = args.len == 4 and std.mem.eql(u8, args[3], "regex");
    if (args.len == 4 and !regex) return error.UnknownCoverageGroup;
    const target = if (args.len >= 3) args[2] else "x86_64-linux-musl";
    const linux = std.mem.eql(u8, target, "x86_64-linux-musl");
    const windows = std.mem.eql(u8, target, "x86_64-windows-gnu");
    const clang_target = clang_target_for(target) orelse return error.UnsupportedCoverageTarget;
    const layout = OutputLayout{ .regex = regex, .linux = linux, .target = target };
    const config = Config{
        .clang = args[1],
        .target = target,
        .clang_target = clang_target,
        .linux = linux,
        .windows = windows,
        .regex = regex,
        .source_root = if (regex) "src/platform/windows/reference/regex" else "reference/upstream",
        .intermediate_root = if (regex)
            (if (windows) "intermediate/windows-regex" else "intermediate/windows-regex-host")
        else if (linux)
            "intermediate"
        else
            try std.fmt.allocPrint(allocator, "intermediate/targets/{s}", .{target}),
        .generated_root = if (regex)
            (if (windows)
                "src/platform/windows/generated"
            else
                "src/platform/windows/host-generated")
        else if (linux)
            "reference/generated"
        else
            try std.fmt.allocPrint(allocator, "reference/generated/targets/{s}", .{target}),
        .functions_path = try output_path(allocator, layout, "function-coverage", "tsv"),
        .summary_path = try output_path(allocator, layout, "translation-coverage", "txt"),
    };
    assert(!(config.linux and config.windows));
    assert(std.mem.startsWith(u8, config.intermediate_root, "intermediate"));
    return config;
}

fn clang_target_for(target: []const u8) ?[]const u8 {
    assert(target.len <= 64 * 1024 * 1024);
    if (std.mem.eql(u8, target, "x86_64-linux-musl")) return "x86_64-linux-musl";
    if (std.mem.eql(u8, target, "x86_64-windows-gnu")) return "x86_64-w64-windows-gnu";
    if (std.mem.eql(u8, target, "x86_64-macos")) return "x86_64-apple-macos11";
    if (std.mem.eql(u8, target, "aarch64-macos")) return "arm64-apple-macos11";
    return null;
}

/// Selects where an evidence file is written.
const OutputLayout = struct { regex: bool, linux: bool, target: []const u8 };

/// The Linux Cobra evidence predates the per-platform layout and keeps its path.
fn output_path(
    allocator: std.mem.Allocator,
    layout: OutputLayout,
    stem: []const u8,
    extension: []const u8,
) ![]const u8 {
    assert(stem.len > 0 and extension.len > 0);
    const path = if (layout.regex)
        try std.fmt.allocPrint(allocator, "docs/evidence/platforms/regex-{s}-{s}.{s}", .{
            stem, layout.target, extension,
        })
    else if (layout.linux)
        try std.fmt.allocPrint(allocator, "docs/evidence/{s}.{s}", .{ stem, extension })
    else
        try std.fmt.allocPrint(allocator, "docs/evidence/platforms/{s}-{s}.{s}", .{
            stem, layout.target, extension,
        });
    assert(std.mem.startsWith(u8, path, "docs/evidence/"));
    return path;
}

/// Returns the sorted C units below the configured source root.
fn collect_sources(
    io: std.Io,
    allocator: std.mem.Allocator,
    config: Config,
) ![]const []const u8 {
    var sources: std.ArrayList([]const u8) = .empty;
    var dir = try std.Io.Dir.cwd().openDir(io, config.source_root, .{ .iterate = true });
    defer dir.close(io);
    var walk = try dir.walk(allocator);
    defer walk.deinit();
    while (try walk.next(io)) |entry| {
        if (entry.kind == .file and std.mem.endsWith(u8, entry.path, ".c"))
            try sources.append(allocator, try allocator.dupe(u8, entry.path));
    }
    std.mem.sort([]const u8, sources.items, {}, less);
    const expected: usize = if (config.regex) regex_unit_count else source_unit_count;
    if (sources.items.len != expected) return error.SourceUnitSetChanged;
    for (sources.items, 0..) |source, index| {
        assert(std.mem.endsWith(u8, source, ".c"));
        if (index > 0) assert(less({}, sources.items[index - 1], source));
    }
    return sources.items;
}

/// Matches every C definition of one unit with exactly one translated Zig body.
/// `report_allocator` owns the report block; `allocator` is per-unit scratch.
fn audit_unit(
    io: std.Io,
    report_allocator: std.mem.Allocator,
    config: Config,
    source: []const u8,
    report: *std.ArrayList(u8),
    counts: *Counts,
) !void {
    assert(std.mem.endsWith(u8, source, ".c"));
    assert(counts.consistent());
    var unit = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer unit.deinit();
    const allocator = unit.allocator();
    const stem = source[0 .. source.len - 2];
    const prepared = if (config.windows or config.regex)
        try std.fmt.allocPrint(allocator, "{s}/{s}.original.c", .{ config.intermediate_root, stem })
    else
        try std.fmt.allocPrint(allocator, "{s}/{s}", .{ config.intermediate_root, source });
    const generated = try std.fmt.allocPrint(allocator, "{s}/{s}.zig", .{
        config.generated_root,
        stem,
    });
    var functions = try collect_c_definitions(io, allocator, config, source, prepared);
    const bytes = try read_generated(io, allocator, generated);
    var tree = try std.zig.Ast.parse(allocator, bytes, .{});
    defer tree.deinit(allocator);
    if (tree.errors.len != 0) return error.InvalidGeneratedZig;
    const matched_before = counts.c;
    try audit_zig_bodies(report_allocator, allocator, &tree, &functions, source, report, counts);
    try check_all_translated(&functions, source, counts.c - matched_before);
    assert(counts.consistent());
}

/// Returns the unit's C function definitions, each marked as not yet matched.
fn collect_c_definitions(
    io: std.Io,
    allocator: std.mem.Allocator,
    config: Config,
    source: []const u8,
    prepared: []const u8,
) !std.StringHashMap(bool) {
    assert(std.mem.endsWith(u8, prepared, ".c"));
    const command = try std.process.run(allocator, io, .{
        .argv = &.{
            config.clang,     "-target",       config.clang_target, "-std=c99",
            "-ffreestanding", "-fsyntax-only", "-Xclang",           "-ast-dump=json",
            prepared,
        },
        .stdout_limit = .limited(ast_bytes_max),
        .stderr_limit = .limited(ast_bytes_max),
    });
    if (!command.term.success()) {
        std.debug.print("{s}: {s}\n", .{ source, command.stderr });
        return error.CParseFailed;
    }
    const parsed = try std.json.parseFromSlice(std.json.Value, allocator, command.stdout, .{});
    var functions = std.StringHashMap(bool).init(allocator);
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
    var values = functions.valueIterator();
    while (values.next()) |matched| assert(!matched.*);
    return functions;
}

/// Reads a generated unit and rejects any trace of an incomplete translation.
fn read_generated(io: std.Io, allocator: std.mem.Allocator, path: []const u8) ![:0]const u8 {
    const bytes = try std.Io.Dir.cwd().readFileAllocOptions(
        io,
        path,
        allocator,
        .limited(generated_bytes_max),
        .@"1",
        0,
    );
    if (std.mem.find(u8, bytes, "demoted to extern") != null or
        std.mem.find(u8, bytes, "__zibra_goto(") != null or
        std.mem.find(u8, bytes, "__zibra_label(") != null) return error.IncompleteTranslation;
    assert(bytes.len <= generated_bytes_max);
    assert(bytes[bytes.len] == 0);
    return bytes;
}

/// Classifies every top-level Zig function declaration of one generated unit.
fn audit_zig_bodies(
    report_allocator: std.mem.Allocator,
    allocator: std.mem.Allocator,
    tree: *const std.zig.Ast,
    functions: *std.StringHashMap(bool),
    source: []const u8,
    report: *std.ArrayList(u8),
    counts: *Counts,
) !void {
    assert(tree.errors.len == 0);
    const zig_before = counts.zig;
    var declarations: usize = 0;
    for (tree.rootDecls()) |node| {
        if (tree.nodeTag(node) != .fn_decl) continue;
        counts.zig += 1;
        declarations += 1;
        var buffer: [1]std.zig.Ast.Node.Index = undefined;
        const proto = tree.fullFnProto(&buffer, node).?;
        const spelling = tree.tokenSlice(proto.name_token.?);
        const name = if (std.mem.startsWith(u8, spelling, "@\""))
            try std.zig.string_literal.parseAlloc(allocator, spelling[1..])
        else
            spelling;
        const body = Body{
            .tree = tree,
            .proto = proto,
            .name = name,
            .functions = functions,
            .source = source,
            .report = report,
            .counts = counts,
        };
        try classify_body(report_allocator, body);
        assert(counts.consistent());
    }
    assert(counts.zig == zig_before + declarations);
}

/// The declaration being classified by `classify_body`.
const Body = struct {
    tree: *const std.zig.Ast,
    proto: std.zig.Ast.full.FnProto,
    name: []const u8,
    functions: *std.StringHashMap(bool),
    source: []const u8,
    report: *std.ArrayList(u8),
    counts: *Counts,
};

/// Counts one Zig function body as a C definition, helper or macro wrapper.
fn classify_body(report_allocator: std.mem.Allocator, body: Body) !void {
    const tree = body.tree;
    const proto = body.proto;
    const name = body.name;
    const source = body.source;
    const counts = body.counts;
    const report = body.report;
    const functions = body.functions;
    // The caller has counted this declaration but not yet classified it.
    assert(counts.zig == counts.c + counts.macro + counts.helper + 1);
    if (functions.getPtr(name)) |found| {
        if (found.*) return error.DuplicateTranslatedDefinition;
        found.* = true;
        counts.c += 1;
        try report.print(report_allocator, "{s}\t{s}\tbody-present\n", .{ source, name });
    } else if (compatibility_helper(name, source)) {
        counts.helper += 1;
    } else if (proto.extern_export_inline_token) |token| {
        if (tree.tokenTag(token) != .keyword_inline) {
            std.debug.print("unexpected modified Zig body {s}:{s} modifier {s}\n", .{
                source, name, tree.tokenSlice(token),
            });
            return error.UnexpectedZigBody;
        }
        counts.macro += 1;
    } else {
        std.debug.print("unexpected Zig body {s}:{s}\n", .{ source, name });
        return error.UnexpectedZigBody;
    }
    assert(counts.consistent());
}

/// Fails on the first C definition without a translated body. `matched` is the
/// number of definitions that `audit_zig_bodies` matched in this unit.
fn check_all_translated(
    functions: *std.StringHashMap(bool),
    source: []const u8,
    matched: usize,
) !void {
    assert(matched <= functions.count());
    var entries = functions.iterator();
    while (entries.next()) |entry| {
        if (!entry.value_ptr.*) {
            std.debug.print("missing Zig body {s}:{s}\n", .{ source, entry.key_ptr.* });
            return error.MissingTranslatedBody;
        }
    }
    assert(matched == functions.count());
}

fn write_outputs(
    io: std.Io,
    allocator: std.mem.Allocator,
    config: Config,
    unit_count: usize,
    report: []const u8,
    counts: Counts,
) !void {
    assert(counts.consistent());
    assert(std.mem.startsWith(u8, report, "source\tfunction\tstatus\n"));
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = config.functions_path, .data = report });
    const summary = try std.fmt.allocPrint(allocator, "source_units={d}\n" ++
        "C_function_definitions_with_Zig_bodies={d}\n" ++
        "all_Zig_function_bodies={d}\n" ++
        "translated_macro_wrappers={d}\n" ++
        "authored_compatibility_helpers={d}\n" ++
        "untranslated_C_function_definitions=0\n" ++
        "C definition counts include header inline functions once per translation unit.\n" ++
        "C AST parsed from the exact regenerated preprocessed input; " ++
        "no extern declaration is counted as a body.\n", .{
        unit_count, counts.c, counts.zig, counts.macro, counts.helper,
    });
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = config.summary_path, .data = summary });
    std.debug.print("{s}", .{summary});
}

fn less(_: void, left: []const u8, right: []const u8) bool {
    assert(left.len <= 64 * 1024 * 1024);
    return std.mem.lessThan(u8, left, right);
}

/// Authored helpers have no C definition; the numeric helpers belong to one unit.
fn compatibility_helper(name: []const u8, source: []const u8) bool {
    assert(name.len <= 64 * 1024 * 1024);
    if (std.mem.eql(u8, name, "__zibra_shift_count") or
        std.mem.eql(u8, name, "__zibra_signed_remainder"))
        return std.mem.eql(u8, source, "src/cobra_prog.c");
    if (std.mem.startsWith(u8, name, "__zibra_va_")) return true;
    if (std.mem.eql(u8, name, "__zibra_debugbreak") or
        std.mem.eql(u8, name, "__zibra_fastfail") or
        std.mem.eql(u8, name, "__zibra_preserve_return")) return true;
    for (helper_names) |known| {
        if (std.mem.eql(u8, name, known)) return true;
    }
    // Opt-in Zibra extension bodies (tools/extend.zig) have no C definition and
    // live in a fixed unit each.
    for (extension_helpers) |entry| {
        if (std.mem.eql(u8, name, entry.name)) return std.mem.eql(u8, source, entry.source);
    }
    return false;
}

const helper_names = [_][]const u8{
    "__zibra_main_name",
    "__zibra_prim",
    "__zibra_object_size",
    "__zibra_object_size_offset",
    "__zibra_object_size_index",
    "__zibra_object_size_unknown",
    "__zibra_inf",
    "__zibra_infl",
    "__zibra_fabsl",
};

/// Opt-in Zibra extension function bodies (tools/extend.zig), each restricted
/// to the unit where the extension appends it.
const ExtensionHelper = struct { name: []const u8, source: []const u8 };
const extension_helpers = [_]ExtensionHelper{
    .{ .name = "zibra_lone_tick", .source = "src/cobra_lex.c" },
    .{ .name = "zibra_tick_kind", .source = "src/cobra_lex.c" },
    .{ .name = "zibra_tick_next", .source = "src/cobra_lex.c" },
    .{ .name = "zibra_quote_type", .source = "src/cobra_lex.c" },
    .{ .name = "zibra_ticks_command", .source = "src/cobra_lib.c" },
    .{ .name = "zibra_relex", .source = "src/cobra_lib.c" },
    .{ .name = "zibra_relex_input", .source = "src/cobra_prep.c" },
};

test "numeric helpers are distinct from original bodies and restricted to their owner" {
    try std.testing.expect(compatibility_helper("__zibra_shift_count", "src/cobra_prog.c"));
    try std.testing.expect(compatibility_helper("__zibra_signed_remainder", "src/cobra_prog.c"));
    try std.testing.expect(!compatibility_helper("__zibra_shift_count", "src/cobra_array.c"));
    try std.testing.expect(!compatibility_helper("eval_prog", "src/cobra_prog.c"));
}

test "extension helpers are restricted to their extension unit" {
    for (extension_helpers) |entry| {
        try std.testing.expect(compatibility_helper(entry.name, entry.source));
        try std.testing.expect(!compatibility_helper(entry.name, "src/eval_prog.c"));
    }
    try std.testing.expect(!compatibility_helper("zibra_lone_tick", "src/cobra_lib.c"));
    try std.testing.expect(!compatibility_helper("zibra_relex_input", "src/cobra_lex.c"));
}
