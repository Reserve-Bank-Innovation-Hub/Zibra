// SPDX-License-Identifier: Apache-2.0

//! Build this driver with Zig 0.17.1. Preprocess using the same Zig 0.17 C
//! compiler/headers as the reference; translate with the official 2.0.1 package.
//!
//! The stages between preprocessing and translation (`prepare_unit`) and after
//! translation (`finish_unit`) are public so that `replay.zig` runs exactly this
//! sequence on the retained intermediates and compares the result with the
//! checked-in `reference/generated/` files.
const std = @import("std");
const assert = std.debug.assert;
const prepare = @import("prepare.zig").prepare;
const lower = @import("lower.zig").lower;
const fix_pinned_signedness = @import("fix.zig").fix_pinned_signedness;
const graph = @import("graph.zig");
const darwin = @import("darwin.zig");
const windows_tools = @import("windows.zig");
const extend = @import("extend.zig").extend;
const tiger_generated = @import("tiger_generated.zig");
const lexer_number = @import("lexer_number.zig");
const lexer_name = @import("lexer_name.zig");
const split_output = @import("split_output.zig");
const thread_limit = @import("thread_limit.zig");
const libc_scanners = @import("libc_scanners.zig");
const ruleset_extension = @import("ruleset_extension.zig");
const entry_assertions = @import("generated_entry_assertions.zig");
const entry_name = @import("entry_name.zig");
const return_assertions = @import("generated_return_assertions.zig");

/// The pinned Cobra distribution has exactly this many C translation units.
pub const unit_count = 56;
/// Upper bound for one upstream C source read for its report hash.
const source_size_max = 16 * 1024 * 1024;
/// Upper bound for the captured output of one compiler or translator run.
const command_output_max = 128 * 1024 * 1024;

pub const Target = enum { linux, macos, windows };

/// Run-wide settings derived from the command line and the target compiler.
const Config = struct {
    zig: []const u8,
    translator: []const u8,
    zig_lib: []const u8,
    target_name: []const u8,
    target: Target,
    signed_char: bool,
    clang: []const u8,
    intermediate_root: []const u8,
    generated_root: []const u8,
    staging_root: []const u8,
};

/// Every file name used for one upstream unit.
const UnitPaths = struct {
    source: []const u8,
    base: []const u8,
    prepared: []const u8,
    output: []const u8,
    staging: []const u8,
};

/// Prepared C text and the Windows variadic bodies selected while preparing it.
pub const Prepared = struct { output: []const u8, functions: []const []const u8 };

/// Inputs of the post-translation stages for one unit.
pub const Translation = struct {
    target: Target,
    /// Unit path relative to `reference/upstream/`, ending in `.c`.
    path: []const u8,
    prepared: []const u8,
    translated: []const u8,
    functions: []const []const u8,
    signed_char: bool,
};

pub const Finished = struct { output: []const u8, aliases: darwin.Aliases };

const goto_extern = "pub extern fn __zibra_goto([*c]const u8) void;\n";
const label_extern = "pub extern fn __zibra_label([*c]const u8) void;\n";
const windows_banner =
    "// Generated translation, modified by Zibra on 2026-11-02.\n" ++
    "// Sources: reference/upstream/{s} and pinned Zig/MinGW headers.\n" ++
    "// Official translate-c plus checked control-flow/ABI repairs; " ++
    "see PROVENANCE.md and LICENSES/.\n";

pub fn main(init: std.process.Init) !void {
    const allocator = init.arena.allocator();
    const args = try init.minimal.args.toSlice(allocator);
    assert(args.len > 0);
    if (args.len != 4 and args.len != 5) {
        return error.UsageRegenerateZig17TranslatorZig17LibOptionalTarget;
    }
    const config = try configure(allocator, args, init.environ_map, init.io);
    const sources = try source_list(init.io, allocator);
    assert(sources.len == unit_count);
    var report = std.ArrayList(u8).empty;
    for (sources) |path| {
        // Each unit's intermediates are released before the next unit starts.
        var unit_arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
        defer unit_arena.deinit();
        try translate_unit(unit_arena.allocator(), allocator, init.io, &config, path, &report);
    }
    assert(std.mem.count(u8, report.items, "\tplain_char_signed=") == unit_count);
    // Validate every unit before replacing any production-generated file.
    try install_staged(allocator, init.io, &config, sources);
    try copy_helpers(allocator, init.io, &config);
    try write_report(allocator, init.io, &config, report.items);
    std.debug.print(
        "Translated {d} C units for {s}; no demoted bodies or goto markers remain.\n",
        .{ sources.len, config.target_name },
    );
}

fn configure(
    allocator: std.mem.Allocator,
    args: []const [:0]const u8,
    env: *const std.process.Environ.Map,
    io: std.Io,
) !Config {
    assert(args.len == 4 or args.len == 5);
    const target_name: []const u8 = if (args.len == 5) args[4] else "x86_64-linux-musl";
    const target = try target_from_name(target_name);
    // Match the actual reference compiler ABI, including targets on which
    // plain char is unsigned. Never infer char signedness from host behavior.
    const target_macros = try command(allocator, io, &.{
        args[1], "cc", "-target", target_name, "-dM", "-E", "-x", "c", "/dev/null",
    });
    const unsigned_char = std.mem.find(u8, target_macros, "#define __CHAR_UNSIGNED__");
    if (target == .windows) try windows_tools.prepare_includes(allocator, io);
    const linux = target == .linux;
    const config: Config = .{
        .zig = args[1],
        .translator = args[2],
        .zig_lib = args[3],
        .target_name = target_name,
        .target = target,
        .signed_char = unsigned_char == null,
        .clang = env.get("ZIBRA_CLANG") orelse "clang",
        .intermediate_root = if (linux) "intermediate" else try std.fmt.allocPrint(
            allocator,
            "intermediate/targets/{s}",
            .{target_name},
        ),
        .generated_root = if (linux) "reference/generated" else try std.fmt.allocPrint(
            allocator,
            "reference/generated/targets/{s}",
            .{target_name},
        ),
        .staging_root = if (linux) "intermediate/next-generated" else try std.fmt.allocPrint(
            allocator,
            "intermediate/next-generated/{s}",
            .{target_name},
        ),
    };
    assert(std.mem.startsWith(u8, config.generated_root, "reference/generated"));
    assert(std.mem.startsWith(u8, config.staging_root, "intermediate/next-generated"));
    return config;
}

pub fn target_from_name(name: []const u8) !Target {
    assert(name.len <= 64 * 1024 * 1024);
    if (std.mem.eql(u8, name, "x86_64-linux-musl")) return .linux;
    if (std.mem.eql(u8, name, "x86_64-windows-gnu")) return .windows;
    if (std.mem.eql(u8, name, "x86_64-macos")) return .macos;
    if (std.mem.eql(u8, name, "aarch64-macos")) return .macos;
    return error.UnsupportedTranslationTarget;
}

/// Returns every upstream C unit path, relative to `reference/upstream/`, sorted bytewise.
pub fn source_list(io: std.Io, allocator: std.mem.Allocator) ![]const []const u8 {
    var sources = std.ArrayList([]const u8).empty;
    var upstream = try std.Io.Dir.cwd().openDir(io, "reference/upstream", .{ .iterate = true });
    defer upstream.close(io);
    var walk = try upstream.walk(allocator);
    defer walk.deinit();
    while (try walk.next(io)) |entry| {
        if (entry.kind == .file and std.mem.endsWith(u8, entry.path, ".c")) {
            try sources.append(allocator, try allocator.dupe(u8, entry.path));
        }
    }
    std.mem.sort([]const u8, sources.items, {}, less);
    if (sources.items.len != unit_count) return error.PinnedCobraSourceSetChanged;
    assert(std.sort.isSorted([]const u8, sources.items, {}, less));
    return sources.items;
}

/// Runs every stage for one upstream unit and stages its generated Zig file.
fn translate_unit(
    allocator: std.mem.Allocator,
    report_allocator: std.mem.Allocator,
    io: std.Io,
    config: *const Config,
    path: []const u8,
    report: *std.ArrayList(u8),
) !void {
    assert(path.len <= 64 * 1024 * 1024);
    const paths = try unit_paths(allocator, config, path);
    const cwd = std.Io.Dir.cwd();
    try cwd.createDirPath(io, std.fs.path.dirname(paths.prepared).?);
    try cwd.createDirPath(io, std.fs.path.dirname(paths.staging).?);
    const hosting = hosting_flag(path);
    const preprocessed = try command(allocator, io, try preprocess_argv(
        allocator,
        config.zig,
        config.target_name,
        config.target,
        hosting,
        paths.source,
    ));
    try check_lexer_declarations(path, preprocessed);
    var ast: ?std.json.Value = null;
    if (config.target == .windows) {
        ast = try windows_ast(allocator, io, config.clang, paths.base, preprocessed, hosting);
    }
    const prepared = try prepare_unit(allocator, config.target, preprocessed, ast);
    try cwd.writeFile(io, .{ .sub_path = paths.prepared, .data = prepared.output });
    const translated = try translate(allocator, io, config, paths);
    if (std.mem.find(u8, translated, "demoted to extern") != null) {
        std.debug.print(
            "{s}: official translation demoted a body; inspect {s}.raw.zig\n",
            .{ path, paths.base },
        );
        return error.FunctionBodyNotTranslated;
    }
    const finished = try finish_unit(allocator, .{
        .target = config.target,
        .path = path,
        .prepared = prepared.output,
        .translated = translated,
        .functions = prepared.functions,
        .signed_char = config.signed_char,
    });
    try cwd.writeFile(io, .{ .sub_path = paths.staging, .data = finished.output });
    // The staged file is replaced into `reference/generated/` only after every unit passes.
    assert(!std.mem.eql(u8, paths.staging, paths.output));
    const variadic_bodies = prepared.functions.len;
    try write_report_line(
        allocator,
        report_allocator,
        io,
        config,
        paths,
        translated,
        finished,
        variadic_bodies,
        report,
    );
}

fn unit_paths(allocator: std.mem.Allocator, config: *const Config, path: []const u8) !UnitPaths {
    assert(std.mem.endsWith(u8, path, ".c"));
    const stem = path[0 .. path.len - 2];
    assert(stem.len > 0);
    const base = try std.fmt.allocPrint(allocator, "{s}/{s}", .{ config.intermediate_root, stem });
    const generated = config.generated_root;
    return .{
        .source = try std.fmt.allocPrint(allocator, "reference/upstream/{s}", .{path}),
        .base = base,
        .prepared = try std.fmt.allocPrint(allocator, "{s}.c", .{base}),
        .output = try std.fmt.allocPrint(allocator, "{s}/{s}.zig", .{ generated, stem }),
        .staging = try std.fmt.allocPrint(allocator, "{s}/{s}.zig", .{ config.staging_root, stem }),
    };
}

/// Only the parallel-sort random unit is preprocessed freestanding.
pub fn hosting_flag(path: []const u8) []const u8 {
    assert(path.len <= 64 * 1024 * 1024);
    assert(std.mem.endsWith(u8, path, ".c"));
    const freestanding = std.mem.eql(u8, path, "rules/version5/parallel_sort/rand.c");
    return if (freestanding) "-ffreestanding" else "-fhosted";
}

/// The reference preprocessor command; Windows adds the compatibility headers.
pub fn preprocess_argv(
    allocator: std.mem.Allocator,
    zig: []const u8,
    target_name: []const u8,
    target: Target,
    hosting: []const u8,
    source: []const u8,
) ![]const []const u8 {
    assert(std.mem.startsWith(u8, source, "reference/upstream/"));
    const windows_flags = [_][]const u8{
        "-I",                                          "src/platform/windows/include", "-include",
        "src/platform/windows/include/cobra_compat.h", "-DNO_SBRK",
    };
    const target_flags: []const []const u8 = if (target == .windows) &windows_flags else &.{};
    const argv = try std.mem.concat(allocator, []const u8, &.{
        &.{ zig, "cc", "-target", target_name },
        target_flags,
        &.{
            "-I",       "reference/upstream/src", "-I",    "reference/upstream/src_app", "-std=c99", "-O2",
            "-UNDEBUG", "-DYY_NO_INPUT",          hosting, "-E",                         "-P",       source,
        },
    });
    assert(argv.len == 16 + target_flags.len);
    assert(argv[argv.len - 1].ptr == source.ptr);
    return argv;
}

/// The clang command whose JSON AST selects the Windows variadic bodies.
pub fn clang_ast_argv(
    clang: []const u8,
    hosting: []const u8,
    original_path: []const u8,
) [10][]const u8 {
    assert(std.mem.eql(u8, hosting, "-fhosted") or std.mem.eql(u8, hosting, "-ffreestanding"));
    assert(std.mem.endsWith(u8, original_path, ".original.c"));
    return .{
        clang,                    "-target",
        "x86_64-w64-windows-gnu", "-std=c99",
        hosting,                  "-Wno-everything",
        "-fsyntax-only",          "-Xclang",
        "-ast-dump=json",         original_path,
    };
}

/// The signed-char lexer repair assumes these exact plain-char buffers.
fn check_lexer_declarations(path: []const u8, preprocessed: []const u8) !void {
    assert(path.len <= 64 * 1024 * 1024);
    if (!std.mem.eql(u8, path, "src/cobra_lex.c")) return;
    if (std.mem.count(u8, preprocessed, "char lex_in[8192];") != 1 or
        std.mem.count(u8, preprocessed, "char lex_pback[8];") != 1 or
        std.mem.find(u8, preprocessed, "unsigned char lex_in[") != null or
        std.mem.find(u8, preprocessed, "unsigned char lex_pback[") != null)
    {
        return error.LexerCharDeclarationsChanged;
    }
}

/// Retains the exact Windows preprocessed text and returns clang's AST for it.
fn windows_ast(
    allocator: std.mem.Allocator,
    io: std.Io,
    clang: []const u8,
    base: []const u8,
    preprocessed: []const u8,
    hosting: []const u8,
) !std.json.Value {
    assert(base.len <= 64 * 1024 * 1024);
    assert(std.mem.startsWith(u8, base, "intermediate/targets/"));
    const original_path = try std.fmt.allocPrint(allocator, "{s}.original.c", .{base});
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = original_path, .data = preprocessed });
    const argv = clang_ast_argv(clang, hosting, original_path);
    const ast_json = try command(allocator, io, &argv);
    const ast = try std.json.parseFromSlice(std.json.Value, allocator, ast_json, .{});
    return ast.value;
}

/// Target-specific C preparation followed by the common goto-marker pass.
/// `ast` is clang's AST of `preprocessed` and is required exactly for Windows.
pub fn prepare_unit(
    allocator: std.mem.Allocator,
    target: Target,
    preprocessed: []const u8,
    ast: ?std.json.Value,
) !Prepared {
    assert((target == .windows) == (ast != null));
    var functions: []const []const u8 = &.{};
    const staged = switch (target) {
        .linux => preprocessed,
        .macos => try darwin.prepare(allocator, preprocessed),
        .windows => staged: {
            const variadic = try windows_tools.prepare(allocator, preprocessed, ast.?);
            functions = variadic.functions;
            break :staged variadic.output;
        },
    };
    const output = try prepare(allocator, staged);
    // `prepare` always declares both marker functions ahead of the unit.
    assert(std.mem.startsWith(u8, output, "extern void __zibra_goto(const char *);\n"));
    return .{ .output = output, .functions = functions };
}

/// Runs the official translator on the prepared C and retains its raw output.
fn translate(
    allocator: std.mem.Allocator,
    io: std.Io,
    config: *const Config,
    paths: UnitPaths,
) ![]const u8 {
    assert(std.mem.endsWith(u8, paths.prepared, ".c"));
    const lib = try std.fmt.allocPrint(allocator, "--zig-lib={s}", .{config.zig_lib});
    const target_flag = try std.fmt.allocPrint(allocator, "--target={s}", .{config.target_name});
    const translated = try command(allocator, io, &.{
        config.translator, target_flag, "-lc", lib, "--", paths.prepared,
    });
    const raw_path = try std.fmt.allocPrint(allocator, "{s}.raw.zig", .{paths.base});
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = raw_path, .data = translated });
    assert(translated.len <= 64 * 1024 * 1024);
    return translated;
}

/// Pre-lowering splits, in a fixed order. Each pass count-checks its own source
/// shape and returns its input unchanged for unrelated units.
fn pre_lowering(
    allocator: std.mem.Allocator,
    translated: []const u8,
    unit: Translation,
) ![]const u8 {
    const split_usage = try split_output.split(
        allocator,
        try allocator.dupeSentinel(u8, translated, 0),
        unit.path,
    );
    assert(split_usage.helpers == 0 or
        std.mem.eql(u8, unit.path, "src/cobra_prep.c") or
        std.mem.eql(u8, unit.path, "src/cobra_lib.c"));
    const bounded = try thread_limit.bound(allocator, split_usage.output, unit.path);
    // The six hot C string primitives become page-safe vectorised definitions
    // that forward to the helper appended once per unit.
    const scanned = try libc_scanners.replace(allocator, bounded, unit.path);
    // `.zibra` is an accepted `-f` extension beside `.cobra` and `.def`.
    const rulesets = try ruleset_extension.repair(allocator, scanned, unit.path);
    const entry = try entry_assertions.apply(allocator, rulesets, unit.path);
    const post = try return_assertions.apply(allocator, entry, unit.path);
    // The engine entry becomes `zibra_engine_entry`, so the CLI owns `main`
    // and can dispatch `zibra mcp` before Cobra sees the arguments.
    const renamed = try entry_name.rename(allocator, post, unit.path);
    const split_number = try lexer_number.repair(allocator, renamed, unit.path);
    const platform: lexer_name.Platform = switch (unit.target) {
        .linux => .linux,
        .macos => .macos,
        .windows => .windows,
    };
    const split_name = try lexer_name.repair(allocator, split_number, unit.path, platform);
    assert(split_name.replacements ==
        @intFromBool(std.mem.eql(u8, unit.path, "src/cobra_lex.c")));
    return split_name.output;
}

/// The post-translation stages, in order: restore asm aliases, lower goto
/// markers, target repairs, pinned common repairs, the Windows entry-point
/// name, marker declaration removal and the Windows provenance banner.
pub fn finish_unit(allocator: std.mem.Allocator, unit: Translation) !Finished {
    assert(std.mem.endsWith(u8, unit.path, ".c"));
    // Only Windows preparation selects variadic bodies to restore.
    assert(unit.target == .windows or unit.functions.len == 0);
    const translated_z = try allocator.dupeSentinel(u8, unit.translated, 0);
    const aliases: darwin.Aliases = switch (unit.target) {
        .macos => try darwin.restore_aliases(allocator, unit.prepared, translated_z),
        .windows => try darwin.restore_coff_aliases(allocator, unit.prepared, translated_z),
        .linux => .{ .output = unit.translated, .declarations = 0, .renamed = 0 },
    };
    const pre_lowered = try pre_lowering(allocator, aliases.output, unit);
    const lowered = try lower(allocator, try allocator.dupeSentinel(u8, pre_lowered, 0));
    const repaired = switch (unit.target) {
        .macos => try darwin.fix(allocator, lowered, unit.path),
        .windows => try windows_tools.fix(
            allocator,
            try allocator.dupeSentinel(u8, lowered, 0),
            unit.functions,
        ),
        .linux => lowered,
    };
    const repaired_z = try allocator.dupeSentinel(u8, repaired, 0);
    const common = try fix_pinned_signedness(allocator, repaired_z, unit.path, unit.signed_char);
    const named = if (unit.target == .windows)
        try windows_tools.fix_main_name(allocator, common, unit.path)
    else
        common;
    const no_goto = try std.mem.replaceOwned(u8, allocator, named, goto_extern, "");
    const stripped = try std.mem.replaceOwned(u8, allocator, no_goto, label_extern, "");
    const bannered = if (unit.target == .windows)
        try std.fmt.allocPrint(allocator, windows_banner ++ "{s}", .{ unit.path, stripped })
    else
        stripped;
    // Zibra keeps the graph computation but removes the external `dot` and
    // `window.tcl` display shell-outs, before the opt-in extensions stage.
    const no_display = try graph.remove_display(allocator, bannered, unit.path);
    // Opt-in Zibra extensions are the last stage, after every Cobra repair.
    const extended = try extend(allocator, no_display, unit.path);
    // Count-checked Tiger Style repairs: argument invariants and width. The
    // checker returns the exact insertion count so a translation-shape change
    // fails regeneration instead of silently dropping an assertion.
    const staged = try tiger_generated.repair(allocator, extended, unit.path);
    assert(staged.insertions > 0 or staged.functions == 0);
    const output = staged.output;
    if (std.mem.find(u8, output, "__zibra_goto(") != null or
        std.mem.find(u8, output, "__zibra_label(") != null) return error.UnloweredMarker;
    // Renames can shorten identifiers; the counted repair result is authoritative.
    assert(output.len > 0);
    return .{ .output = output, .aliases = aliases };
}

/// `report_allocator` outlives every unit; the report must not grow in the
/// per-unit arena that is released after the line is written.
fn write_report_line(
    allocator: std.mem.Allocator,
    report_allocator: std.mem.Allocator,
    io: std.Io,
    config: *const Config,
    paths: UnitPaths,
    translated: []const u8,
    finished: Finished,
    variadic_bodies: usize,
    report: *std.ArrayList(u8),
) !void {
    const report_len = report.items.len;
    var source_hash: [32]u8 = undefined;
    var output_hash: [32]u8 = undefined;
    const source_bytes = try std.Io.Dir.cwd().readFileAlloc(
        io,
        paths.source,
        allocator,
        .limited(source_size_max),
    );
    std.crypto.hash.sha2.Sha256.hash(source_bytes, &source_hash, .{});
    std.crypto.hash.sha2.Sha256.hash(finished.output, &output_hash, .{});
    try report.print(report_allocator, "translated\t{s}\t{s}\tbodies={d}\tfinal_bodies={d}" ++
        "\tsource_sha256={s}\toutput_sha256={s}", .{
        paths.source,
        paths.output,
        try body_count(allocator, translated),
        try body_count(allocator, finished.output),
        std.fmt.bytesToHex(source_hash, .lower),
        std.fmt.bytesToHex(output_hash, .lower),
    });
    const aliases = finished.aliases;
    switch (config.target) {
        .macos => try report.print(report_allocator, "\tasm_declarations={d}\tasm_renamed={d}" ++
            "\tunused_unavailable_header_prototypes={d}", .{
            aliases.declarations, aliases.renamed, aliases.unavailable_prototypes,
        }),
        .windows => try report.print(
            report_allocator,
            "\tasm_declarations={d}\tasm_renamed={d}\tvariadic_bodies={d}",
            .{ aliases.declarations, aliases.renamed, variadic_bodies },
        ),
        .linux => {},
    }
    try report.print(report_allocator, "\tplain_char_signed={}\n", .{config.signed_char});
    assert(report.items.len > report_len);
    assert(report.items[report.items.len - 1] == '\n');
}

fn install_staged(
    allocator: std.mem.Allocator,
    io: std.Io,
    config: *const Config,
    sources: []const []const u8,
) !void {
    assert(sources.len == unit_count);
    for (sources) |path| {
        assert(std.mem.endsWith(u8, path, ".c"));
        const stem = path[0 .. path.len - 2];
        const staged = try std.fmt.allocPrint(
            allocator,
            "{s}/{s}.zig",
            .{ config.staging_root, stem },
        );
        const destination = try std.fmt.allocPrint(
            allocator,
            "{s}/{s}.zig",
            .{ config.generated_root, stem },
        );
        const cwd = std.Io.Dir.cwd();
        try cwd.createDirPath(io, std.fs.path.dirname(destination).?);
        try cwd.copyFile(staged, cwd, destination, io, .{});
    }
}

/// Generated units import the translator's runtime helpers from their directory.
fn copy_helpers(allocator: std.mem.Allocator, io: std.Io, config: *const Config) !void {
    assert(config.generated_root.len > 0);
    for ([_][]const u8{ "src", "src_app", "rules/version5/parallel_sort" }) |dir| {
        for ([_][]const u8{ "helpers.zig", "c_builtins.zig" }) |name| {
            const source = try std.fmt.allocPrint(
                allocator,
                "tooling/packages/translate-c/lib/{s}",
                .{name},
            );
            const destination = try std.fmt.allocPrint(
                allocator,
                "{s}/{s}/{s}",
                .{ config.generated_root, dir, name },
            );
            const cwd = std.Io.Dir.cwd();
            const bytes = try cwd.readFileAlloc(io, source, allocator, .limited(1024 * 1024));
            const repaired = try tiger_generated.repair(allocator, bytes, name);
            try cwd.writeFile(io, .{ .sub_path = destination, .data = repaired.output });
        }
    }
}

fn write_report(
    allocator: std.mem.Allocator,
    io: std.Io,
    config: *const Config,
    report: []const u8,
) !void {
    assert(report.len <= 64 * 1024 * 1024);
    assert(report.len > 0 and report[report.len - 1] == '\n');
    const report_path = if (config.target == .linux)
        "docs/evidence/translation.tsv"
    else
        try std.fmt.allocPrint(
            allocator,
            "docs/evidence/platforms/translation-{s}.tsv",
            .{config.target_name},
        );
    const cwd = std.Io.Dir.cwd();
    try cwd.createDirPath(io, std.fs.path.dirname(report_path).?);
    try cwd.writeFile(io, .{ .sub_path = report_path, .data = report });
}

fn body_count(allocator: std.mem.Allocator, source: []const u8) !usize {
    assert(source.len <= 64 * 1024 * 1024);
    var tree = try std.zig.Ast.parse(
        allocator,
        try allocator.dupeSentinel(u8, source, 0),
        .{},
    );
    defer tree.deinit(allocator);
    if (tree.errors.len != 0) return error.InvalidGeneratedZig;
    var count: usize = 0;
    for (tree.rootDecls()) |node| {
        if (tree.nodeTag(node) == .fn_decl) count += 1;
    }
    assert(count <= tree.rootDecls().len);
    return count;
}

fn less(_: void, left: []const u8, right: []const u8) bool {
    assert(left.len <= 64 * 1024 * 1024);
    return std.mem.lessThan(u8, left, right);
}

fn command(allocator: std.mem.Allocator, io: std.Io, argv: []const []const u8) ![]const u8 {
    assert(argv.len <= 64 * 1024 * 1024);
    assert(argv.len > 0);
    const result = try std.process.run(allocator, io, .{
        .argv = argv,
        .stdout_limit = .limited(command_output_max),
        .stderr_limit = .limited(command_output_max),
    });
    if (result.term != .exited or result.term.exited != 0) {
        std.debug.print("{s}: {s}\n", .{ argv[0], result.stderr });
        return error.TranslationCommandFailed;
    }
    return result.stdout;
}
