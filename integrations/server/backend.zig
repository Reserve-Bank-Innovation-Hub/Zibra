// SPDX-License-Identifier: Apache-2.0
const std = @import("std");
const builtin = @import("builtin");
const assert = std.debug.assert;
const model = @import("model.zig");
const rules = @import("rules.zig");
const lang = @import("lang");

/// Re-exported so that callers outside `integrations/server` (the web UI) can
/// construct documents without adding a second, conflicting module for the
/// same file.
pub const Model = model;
pub const Rules = rules;

/// Spawns the engine binary once per review: the LSP's only process seam (see
/// the `TODO(core)` note in `review`).
pub const Backend = struct {
    io: std.Io,
    engine: []const u8,
    directory: std.Io.Dir,
    directory_path: []const u8,
    environment: *std.process.Environ.Map,

    pub fn init(context: std.process.Init, engine_override: ?[]const u8) !Backend {
        const allocator = context.arena.allocator();
        const executable_directory = try std.process.executableDirPathAlloc(context.io, allocator);
        const engine = engine_override orelse try std.fs.path.join(allocator, &.{
            executable_directory, if (builtin.os.tag == .windows) "zibra.exe" else "zibra",
        });
        const temporary_root = context.environ_map.get("TMPDIR") orelse
            context.environ_map.get("TEMP") orelse if (builtin.os.tag == .windows) "." else "/tmp";
        var random: [16]u8 = undefined;
        try context.io.randomSecure(&random);
        const name = try std.fmt.allocPrint(allocator, "zibra-review-{x}", .{random});
        const path = try std.fs.path.join(allocator, &.{ temporary_root, name });
        const permissions: std.Io.Dir.Permissions = if (builtin.os.tag == .windows)
            .default_dir
        else
            .fromMode(0o700);
        try std.Io.Dir.cwd().createDir(context.io, path, permissions);
        errdefer std.Io.Dir.cwd().deleteDir(context.io, path) catch |err| {
            std.debug.print("cleanup directory: {s}\n", .{@errorName(err)});
        };
        const directory = try std.Io.Dir.cwd().openDir(context.io, path, .{});
        errdefer directory.close(context.io);
        var backend: Backend = .{
            .io = context.io,
            .engine = engine,
            .directory = directory,
            .directory_path = path,
            .environment = context.environ_map,
        };
        try backend.write_private("review.cobra", rules.text(&lang.registry.c));
        errdefer directory.deleteFile(context.io, "review.cobra") catch |err| {
            std.debug.print("cleanup rules: {s}\n", .{@errorName(err)});
        };
        // The backend never runs a workspace's .cobra_run or external rule scripts.
        try context.environ_map.put("C_BASE", path);
        return backend;
    }

    pub fn deinit(backend: *Backend) void {
        for ([_][]const u8{ "input.c", "review.cobra" }) |name| {
            backend.directory.deleteFile(backend.io, name) catch |err| {
                if (err != error.FileNotFound)
                    std.debug.print("cleanup: {s}\n", .{@errorName(err)});
            };
        }
        backend.directory.close(backend.io);
        std.Io.Dir.cwd().deleteDir(backend.io, backend.directory_path) catch |err| {
            std.debug.print("cleanup directory: {s}\n", .{@errorName(err)});
        };
    }

    pub fn review(
        backend: *Backend,
        store: *model.Store,
        index: u16,
        allocator: std.mem.Allocator,
    ) !void {
        const language = store.documents[index].language;
        const selected = rules.invocation(language);
        try backend.write_private("review.cobra", selected.script);
        try backend.write_private("input.c", store.documents[index].text());
        var arguments: [8][]const u8 = .{
            backend.engine, "-n", "-N1", "-json", "-f", "review.cobra", undefined, undefined,
        };
        var count: u8 = 6;
        if (selected.flag) |flag| {
            arguments[count] = flag;
            count += 1;
        }
        // The engine reads the copy by this fixed name; the language is selected by
        // the rule script and token-map flag, not by the file name.
        arguments[count] = "input.c";
        count += 1;
        assert(count <= arguments.len);
        const timeout: std.Io.Timeout = .{
            .duration = .{ .raw = .fromSeconds(10), .clock = .awake },
        };
        // TODO(core): this is the one seam where the LSP starts a process.
        // `src/core/core.zig` reviews in-process; when the swap lands, this
        // call becomes `core.handle(review_request)` and spawning stays only
        // for an explicit `--engine PATH`. Nothing else in the server knows
        // that the engine is a binary.
        const result = try std.process.run(allocator, backend.io, .{
            .argv = arguments[0..count],
            .cwd = .{ .dir = backend.directory },
            .environ_map = backend.environment,
            .stdout_limit = .limited(8 * 1024 * 1024),
            .stderr_limit = .limited(64 * 1024),
            .timeout = timeout.toDeadline(backend.io),
        });
        defer allocator.free(result.stdout);
        defer allocator.free(result.stderr);
        if (result.term != .exited or result.term.exited != 0) return error.AnalyzerFailed;
        if (result.stderr.len > 0) return error.AnalyzerDiagnostic;
        try parse_findings(store, index, result.stdout, allocator);
    }

    fn write_private(backend: *Backend, name: []const u8, bytes: []const u8) !void {
        const file = try backend.directory.createFile(backend.io, name, .{
            .permissions = if (builtin.os.tag == .windows) .default_file else .fromMode(0o600),
        });
        defer file.close(backend.io);
        try file.writeStreamingAll(backend.io, bytes);
    }
};

fn parse_findings(
    store: *model.Store,
    document: u16,
    bytes: []const u8,
    allocator: std.mem.Allocator,
) !void {
    // Cobra emits comma-separated objects per set, without a surrounding array.
    var start: ?usize = null;
    var quoted = false;
    var escaped = false;
    for (bytes, 0..) |byte, offset| {
        if (quoted) {
            if (escaped) {
                escaped = false;
            } else if (byte == '\\') {
                escaped = true;
            } else if (byte == '"') quoted = false;
            continue;
        }
        if (byte == '"') {
            quoted = true;
            continue;
        }
        if (byte == '{') {
            if (start != null) return error.InvalidAnalyzerOutput;
            start = offset;
        } else if (byte == '}') {
            const first = start orelse return error.InvalidAnalyzerOutput;
            try parse_finding(store, document, bytes[first .. offset + 1], allocator);
            start = null;
        } else if (start == null and !std.ascii.isWhitespace(byte) and byte != ',') {
            return error.InvalidAnalyzerOutput;
        }
    }
    if (start != null or quoted) return error.InvalidAnalyzerOutput;
}

fn parse_finding(
    store: *model.Store,
    document: u16,
    bytes: []const u8,
    allocator: std.mem.Allocator,
) !void {
    const parsed = try std.json.parseFromSlice(std.json.Value, allocator, bytes, .{});
    defer parsed.deinit();
    if (parsed.value != .object) return error.InvalidAnalyzerOutput;
    const kind = parsed.value.object.get("type") orelse return error.InvalidAnalyzerOutput;
    const line = parsed.value.object.get("line") orelse return error.InvalidAnalyzerOutput;
    if (kind != .string or line != .integer) return error.InvalidAnalyzerOutput;
    if (line.integer < 1 or line.integer > std.math.maxInt(u32))
        return error.InvalidAnalyzerOutput;
    const rule = std.meta.stringToEnum(model.Rule, kind.string) orelse
        return error.InvalidAnalyzerOutput;
    try store.add(document, @intCast(line.integer - 1), rule);
}
