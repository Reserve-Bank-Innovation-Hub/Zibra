// SPDX-License-Identifier: Apache-2.0

//! Official translation of the unchanged musl/TRE Windows regex provider.
const std = @import("std");
const assert = std.debug.assert;
const Allocator = std.mem.Allocator;
const prepare = @import("prepare.zig").prepare;
const lower = @import("lower.zig").lower;
const windows = @import("windows.zig");
const windows_regex = @import("windows_regex.zig");
const restore_coff_aliases = @import("darwin.zig").restore_coff_aliases;

/// Upper bound for the captured output of one child command.
const command_output_max = 128 * 1024 * 1024;

const print = std.fmt.allocPrint;

const units = [_][]const u8{ "regcomp", "regexec", "regerror", "tre-mem" };

/// Paths and tools selected by the command line.
const Config = struct {
    zig: []const u8,
    translator: []const u8,
    zig_lib: []const u8,
    target: []const u8,
    is_windows: bool,
    intermediate: []const u8,
    generated: []const u8,
};

pub fn main() !void {
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    const allocator = arena.allocator();
    const args = try std.process.argsAlloc(allocator);
    assert(args.len > 0);
    const config = try parse_arguments(args);
    try windows.prepare_includes(allocator);
    try std.fs.cwd().makePath(config.intermediate);
    try std.fs.cwd().makePath(config.generated);
    var report = std.ArrayList(u8).init(allocator);
    for (units) |name| {
        // Each unit uses its own arena; only the report line outlives it.
        var unit = std.heap.ArenaAllocator.init(std.heap.page_allocator);
        defer unit.deinit();
        try translate_unit(unit.allocator(), config, name, report.writer());
    }
    assert(std.mem.count(u8, report.items, "\n") == units.len);
    for ([_][]const u8{ "helpers.zig", "c_builtins.zig" }) |name| {
        const source = try print(allocator, "tooling/packages/translate-c/lib/{s}", .{name});
        const destination = try print(allocator, "{s}/{s}", .{ config.generated, name });
        try std.fs.cwd().copyFile(source, std.fs.cwd(), destination, .{});
    }
    const report_path = try print(
        allocator,
        "evidence/platforms/regex-translation-{s}.tsv",
        .{config.target},
    );
    try std.fs.cwd().writeFile(.{ .sub_path = report_path, .data = report.items });
    std.debug.print(
        "Translated four unchanged musl/TRE regex units for {s}; no demoted bodies.\n",
        .{config.target},
    );
}

/// Arguments: zig17 translate-c zig17-lib [target]. The default target is
/// Windows; the Linux musl target produces the host-executable regression copy.
fn parse_arguments(args: []const [:0]u8) !Config {
    assert(args.len <= 64 * 1024 * 1024);
    if (args.len != 4 and args.len != 5) return error.UsageZig17TranslatorZig17LibOptionalTarget;
    const target: []const u8 = if (args.len == 5) args[4] else "x86_64-windows-gnu";
    const is_windows = std.mem.eql(u8, target, "x86_64-windows-gnu");
    if (!is_windows and !std.mem.eql(u8, target, "x86_64-linux-musl"))
        return error.UnsupportedRegexTarget;
    const config: Config = .{
        .zig = args[1],
        .translator = args[2],
        .zig_lib = args[3],
        .target = target,
        .is_windows = is_windows,
        .intermediate = if (is_windows)
            "intermediate/windows-regex"
        else
            "intermediate/windows-regex-host",
        .generated = if (is_windows)
            "runtime/windows/generated"
        else
            "runtime/windows/host-generated",
    };
    assert(config.is_windows == std.mem.eql(u8, config.target, "x86_64-windows-gnu"));
    return config;
}

/// Preprocess, adapt, translate, lower, and repair one regex unit, then write
/// its generated Zig file and append one report line.
fn translate_unit(
    allocator: Allocator,
    config: Config,
    name: []const u8,
    report: anytype,
) !void {
    assert(name.len <= 64 * 1024 * 1024);
    assert(name.len != 0);
    const directory = config.intermediate;
    const source = try print(allocator, "runtime/windows/reference/regex/{s}.c", .{name});
    const original_path = try print(allocator, "{s}/{s}.original.c", .{ directory, name });
    const original = try preprocess(allocator, config, source);
    try std.fs.cwd().writeFile(.{ .sub_path = original_path, .data = original });
    const ast_json = try clang_ast(allocator, config, original_path);
    const ast = try std.json.parseFromSlice(std.json.Value, allocator, ast_json, .{});
    const adapted = try windows.prepare(allocator, original, ast.value);
    const adapted_regex = try windows_regex.prepare(allocator, adapted.output, name);
    const prepared = try prepare(allocator, adapted_regex);
    const prepared_path = try print(allocator, "{s}/{s}.c", .{ directory, name });
    try std.fs.cwd().writeFile(.{ .sub_path = prepared_path, .data = prepared });
    const lib = try print(allocator, "--zig-lib={s}", .{config.zig_lib});
    const target_flag = try print(allocator, "--target={s}", .{config.target});
    const translated = try command(allocator, &.{
        config.translator, target_flag, "-lc", lib, "--", prepared_path,
    });
    const raw_path = try print(allocator, "{s}/{s}.raw.zig", .{ directory, name });
    try std.fs.cwd().writeFile(.{ .sub_path = raw_path, .data = translated });
    if (std.mem.indexOf(u8, translated, "demoted to extern") != null)
        return error.FunctionBodyNotTranslated;
    const translated_z = try allocator.dupeZ(u8, translated);
    const renamed = try restore_coff_aliases(allocator, prepared, translated_z);
    const lowered = try lower(allocator, try allocator.dupeZ(u8, renamed.output));
    const lowered_z = try allocator.dupeZ(u8, lowered);
    const repaired = try windows.fix(allocator, lowered_z, adapted.functions);
    const fixed = try windows_regex.fix(allocator, repaired, name);
    const final = try finish_unit(allocator, source, fixed);
    const destination = try print(allocator, "{s}/{s}.zig", .{ config.generated, name });
    try std.fs.cwd().writeFile(.{ .sub_path = destination, .data = final });
    var hash: [32]u8 = undefined;
    std.crypto.hash.sha2.Sha256.hash(final, &hash, .{});
    const line = "{s}\t{s}\t{s}\tasm_declarations={d}\tasm_renamed={d}\tvariadic_bodies={d}\n";
    try report.print(line, .{
        source,
        destination,
        std.fmt.fmtSliceHexLower(&hash),
        renamed.declarations,
        renamed.renamed,
        adapted.functions.len,
    });
}

/// Remove the lowered control-flow marker externs and add the provenance header.
fn finish_unit(allocator: Allocator, source: []const u8, fixed: []const u8) ![]const u8 {
    const goto_marker = "pub extern fn __zibra_goto([*c]const u8) void;\n";
    const label_marker = "pub extern fn __zibra_label([*c]const u8) void;\n";
    const no_goto = try std.mem.replaceOwned(u8, allocator, fixed, goto_marker, "");
    const stripped = try std.mem.replaceOwned(u8, allocator, no_goto, label_marker, "");
    const final = try std.fmt.allocPrint(
        allocator,
        "// Generated translation, modified by Zibra on 2026-11-02.\n" ++
            "// Sources: {s} and pinned Zig target headers.\n" ++
            "// Official translate-c plus checked control-flow/ABI repairs; " ++
            "see PROVENANCE.md and LICENSES/.\n{s}",
        .{ source, stripped },
    );
    if (std.mem.indexOf(u8, final, "__zibra_goto(") != null or
        std.mem.indexOf(u8, final, "__zibra_label(") != null)
        return error.UnloweredControlFlow;
    assert(std.mem.endsWith(u8, final, stripped));
    assert(final.len > stripped.len);
    return final;
}

fn preprocess(allocator: Allocator, config: Config, source: []const u8) ![]const u8 {
    assert(source.len <= 64 * 1024 * 1024);
    assert(std.mem.endsWith(u8, source, ".c"));
    return command(allocator, &.{
        config.zig, "cc",
        "-target",  config.target,
        "-I",       "runtime/windows/include",
        "-include", "runtime/windows/include/regex_compat.h",
        "-std=c99", "-O2",
        "-UNDEBUG", "-E",
        "-P",       source,
    });
}

fn clang_ast(allocator: Allocator, config: Config, path: []const u8) ![]const u8 {
    assert(path.len <= 64 * 1024 * 1024);
    assert(path.len != 0);
    const clang = std.process.getEnvVarOwned(allocator, "ZIBRA_CLANG") catch "clang";
    const clang_target = if (config.is_windows) "x86_64-w64-windows-gnu" else config.target;
    return command(allocator, &.{
        clang,             "-target",       clang_target, "-std=c99",
        "-Wno-everything", "-fsyntax-only", "-Xclang",    "-ast-dump=json",
        path,
    });
}

fn command(allocator: Allocator, argv: []const []const u8) ![]const u8 {
    assert(argv.len != 0);
    const result = try std.process.Child.run(.{
        .allocator = allocator,
        .argv = argv,
        .max_output_bytes = command_output_max,
    });
    if (result.term != .Exited or result.term.Exited != 0) {
        std.debug.print("{s}: {s}\n", .{ argv[0], result.stderr });
        return error.CommandFailed;
    }
    assert(result.stdout.len <= command_output_max);
    return result.stdout;
}
