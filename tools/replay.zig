// SPDX-License-Identifier: Apache-2.0

//! Replays the deterministic Zig stages of `regenerate.zig` on retained
//! intermediates and compares each result byte for byte with `reference/generated/`.
//!
//! Regeneration needs the pinned Zig 0.17 preprocessor and translate-c, which
//! may be unavailable. The stages after translation are pure functions of the
//! retained `.c` and `.raw.zig` files, so refactors of `prepare`, `lower`,
//! `fix`, `darwin` and `windows` can be checked without those programs. This
//! tool calls the same `prepare_unit` and `finish_unit` functions that
//! `regenerate.zig` runs, so it checks the production sequence itself. The
//! checked-in generated files are the expected outcome; this tool never writes
//! to `reference/generated/`. Windows units also need `clang` (or `ZIBRA_CLANG`) for the
//! AST that selects variadic bodies.
//!
//! Build with Zig 0.17.1: `zig build-exe tools/replay.zig`, then run
//! `replay [target] [--prepare]` from the repository root.
const std = @import("std");
const assert = std.debug.assert;
const regenerate = @import("regenerate.zig");

const unit_count = regenerate.unit_count;
/// Largest retained intermediate is below 16 MiB; reject anything larger.
const file_size_max = 64 * 1024 * 1024;
/// Bound for one captured preprocessor output or clang JSON AST.
const command_output_max = 512 * 1024 * 1024;

const Target = regenerate.Target;

const Paths = struct {
    target_name: []const u8,
    intermediate_root: []const u8,
    generated_root: []const u8,
};

/// Read-only run context: the process I/O handle and the external tools that
/// environment variables select.
const Run = struct {
    io: std.Io,
    zig: []const u8,
    clang: []const u8,
};

pub fn main(init: std.process.Init) !void {
    const allocator = init.arena.allocator();
    const args = try init.minimal.args.toSlice(allocator);
    assert(args.len > 0);
    var target_name: []const u8 = "x86_64-linux-musl";
    var check_prepare = false;
    for (args[1..]) |arg| {
        if (std.mem.eql(u8, arg, "--prepare")) {
            check_prepare = true;
        } else {
            target_name = arg;
        }
    }
    const target = try regenerate.target_from_name(target_name);
    const paths = try paths_for(allocator, target, target_name);
    const run: Run = .{
        .io = init.io,
        .zig = init.environ_map.get("ZIBRA_ZIG") orelse "zig",
        .clang = init.environ_map.get("ZIBRA_CLANG") orelse "clang",
    };
    const sources = try regenerate.source_list(run.io, allocator);
    assert(sources.len == unit_count);

    var mismatches: usize = 0;
    for (sources) |path| {
        var unit_arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
        defer unit_arena.deinit();
        const unit = unit_arena.allocator();
        const matched = try replay_unit(unit, run, target, paths, path, check_prepare);
        if (!matched) mismatches += 1;
    }
    assert(mismatches <= unit_count);
    std.debug.print("replay {s}: {d}/{d} units identical\n", .{
        target_name, unit_count - mismatches, unit_count,
    });
    if (mismatches != 0) return error.ReplayMismatch;
}

fn paths_for(allocator: std.mem.Allocator, target: Target, name: []const u8) !Paths {
    assert(name.len <= 64 * 1024 * 1024);
    assert(name.len > 0);
    if (target == .linux) {
        return .{
            .target_name = name,
            .intermediate_root = "intermediate",
            .generated_root = "reference/generated",
        };
    }
    return .{
        .target_name = name,
        .intermediate_root = try std.fmt.allocPrint(allocator, "intermediate/targets/{s}", .{name}),
        .generated_root = try std.fmt.allocPrint(allocator, "reference/generated/targets/{s}", .{name}),
    };
}

fn replay_unit(
    allocator: std.mem.Allocator,
    run: Run,
    target: Target,
    paths: Paths,
    path: []const u8,
    check_prepare: bool,
) !bool {
    assert(path.len <= 64 * 1024 * 1024);
    assert(std.mem.endsWith(u8, path, ".c"));
    const stem = path[0 .. path.len - 2];
    const base = try std.fmt.allocPrint(allocator, "{s}/{s}", .{ paths.intermediate_root, stem });
    const prepared_path = try std.fmt.allocPrint(allocator, "{s}.c", .{base});
    const raw_path = try std.fmt.allocPrint(allocator, "{s}.raw.zig", .{base});
    const expected_path = try std.fmt.allocPrint(
        allocator,
        "{s}/{s}.zig",
        .{ paths.generated_root, stem },
    );
    const prepared = try read(allocator, run.io, prepared_path);
    const translated = try read(allocator, run.io, raw_path);
    const expected = try read(allocator, run.io, expected_path);

    // Windows keeps the exact preprocessed text, which also selects the
    // variadic bodies that the post-translation stages restore.
    var windows: ?regenerate.Prepared = null;
    if (target == .windows) windows = try prepare_windows(allocator, run, base, path);
    var prepare_matched = true;
    if (check_prepare) {
        prepare_matched = try replay_prepare(
            allocator,
            run,
            target,
            paths,
            path,
            prepared,
            windows,
        );
        if (!prepare_matched) std.debug.print("MISMATCH prepare {s}.c\n", .{base});
    }
    const finished = try regenerate.finish_unit(allocator, .{
        .target = target,
        .path = path,
        .prepared = prepared,
        .translated = translated,
        .functions = if (windows) |prepared_windows| prepared_windows.functions else &.{},
        // Every recorded translation report has `plain_char_signed=true`; the
        // supported targets all use signed plain char.
        .signed_char = true,
    });
    const actual = finished.output;
    const final_matched = std.mem.eql(u8, actual, expected);
    if (!final_matched) {
        std.debug.print("MISMATCH final {s} ({d} vs {d} bytes)\n", .{
            expected_path, actual.len, expected.len,
        });
    }
    return final_matched and prepare_matched;
}

/// Rebuilds the prepared C from the preprocessed text where it is retained.
fn replay_prepare(
    allocator: std.mem.Allocator,
    run: Run,
    target: Target,
    paths: Paths,
    path: []const u8,
    prepared: []const u8,
    windows: ?regenerate.Prepared,
) !bool {
    assert(path.len <= 64 * 1024 * 1024);
    assert((target == .windows) == (windows != null));
    const actual = switch (target) {
        .windows => windows.?.output,
        // Linux `.i` files predate the final regeneration and macOS keeps none,
        // so preprocess again. A mismatch can come from the compiler headers
        // as well as from `prepare`; compare against the pinned compiler first.
        .macos, .linux => output: {
            const preprocessed = try preprocess(allocator, run, paths, target, path);
            const staged = try regenerate.prepare_unit(allocator, target, preprocessed, null);
            break :output staged.output;
        },
    };
    return std.mem.eql(u8, actual, prepared);
}

/// Same command as `regenerate.zig`; `ZIBRA_ZIG` selects the compiler.
fn preprocess(
    allocator: std.mem.Allocator,
    run: Run,
    paths: Paths,
    target: Target,
    path: []const u8,
) ![]const u8 {
    assert(path.len <= 64 * 1024 * 1024);
    // Windows preprocessed text is retained, so it is never rebuilt here.
    assert(target != .windows);
    const source = try std.fmt.allocPrint(allocator, "reference/upstream/{s}", .{path});
    const hosting = regenerate.hosting_flag(path);
    const argv = try regenerate.preprocess_argv(
        allocator,
        run.zig,
        paths.target_name,
        target,
        hosting,
        source,
    );
    return command(allocator, run.io, argv);
}

/// Re-runs the Windows preparation on the retained `.original.c` text.
fn prepare_windows(
    allocator: std.mem.Allocator,
    run: Run,
    base: []const u8,
    path: []const u8,
) !regenerate.Prepared {
    assert(base.len <= 64 * 1024 * 1024);
    const original_path = try std.fmt.allocPrint(allocator, "{s}.original.c", .{base});
    const original = try read(allocator, run.io, original_path);
    const ast = try clang_ast(allocator, run, original_path, path);
    return regenerate.prepare_unit(allocator, .windows, original, ast);
}

fn clang_ast(
    allocator: std.mem.Allocator,
    run: Run,
    original_path: []const u8,
    path: []const u8,
) !std.json.Value {
    assert(original_path.len <= 64 * 1024 * 1024);
    const argv = regenerate.clang_ast_argv(
        run.clang,
        regenerate.hosting_flag(path),
        original_path,
    );
    const ast_json = try command(allocator, run.io, &argv);
    const parsed = try std.json.parseFromSlice(std.json.Value, allocator, ast_json, .{});
    return parsed.value;
}

fn read(allocator: std.mem.Allocator, io: std.Io, path: []const u8) ![]const u8 {
    assert(path.len <= 64 * 1024 * 1024);
    assert(path.len > 0);
    return std.Io.Dir.cwd().readFileAlloc(io, path, allocator, .limited(file_size_max));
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
