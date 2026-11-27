// SPDX-License-Identifier: Apache-2.0
//!
//! The language server's link to Zibra's one core.
//!
//! `Backend` still owns everything that is a *transport* concern: the private
//! temporary directory, the copy of the document text, the per-language rule
//! script and the reading of findings. The analysis itself is
//! `core.Core.handle`: the LSP no longer builds an engine command line and no
//! longer starts a process. On this path `src/core/engine_backend.zig` is the
//! only spawn site, and an explicit `--engine PATH` reaches it through
//! `core.Config.engine_path`, which is why that testing path keeps running the
//! shipped binary unchanged.
//!
//! Each review is `core.Request.analyze` with one rule script and the
//! document's registry language: the LSP selects the script and the token-map
//! flag per document, which is exactly what `analyze` names. The flag comes
//! from the registry descriptor through `rules.flag`, read from the document's
//! own path rather than from the `input.c` copy, so an Objective-C++ document
//! (`.mm`) is reviewed with the C++ map while Objective-C (`.m`) keeps the C
//! one. The core returns the engine's JSON records as one item each, so this
//! file only turns a record into a finding.
//!
//! The core's `analyze` invocation is `<engine> -N1 -json -f <script>
//! [-<flag>] <path>`. The server used to pass `-n` before `-N1`; that flag is
//! redundant here: the engine starts with preprocessing already disabled
//! (`no_cpp = 1` in the pinned source), only `-cpp` or a script's own `cpp on`
//! enables it, and neither the server nor these rule scripts do. Dropping it
//! leaves stdout, stderr and the exit status byte-identical.

const std = @import("std");
const builtin = @import("builtin");
const assert = std.debug.assert;
const model = @import("model.zig");
const rules = @import("rules.zig");
const lang = @import("front").lang;
const core = @import("front").core;

/// Re-exported so that callers outside `src/lsp` (the web UI) can construct
/// documents without adding a second, conflicting module for the same file.
pub const Model = model;
pub const Rules = rules;

/// Byte ceilings and wall-clock limit for one engine invocation. They are the
/// ones the server has always used for a review; `item_max` is the output
/// ceiling itself, because a JSON record is at least one byte long and the
/// store, not the core, is what refuses a finding it cannot hold.
const stdout_limit = 8 * 1024 * 1024;
const stderr_limit = 64 * 1024;
const timeout_seconds = 10;

/// The document and rule script names inside the private directory. The engine
/// reads the copy by this fixed name; the language is selected by the rule
/// script and the token-map flag, never by the copy's name. That is why
/// `review` passes the flag derived from the document's own path.
const input_name = "input.c";
const script_name = "review.cobra";

pub const Backend = struct {
    io: std.Io,
    engine: []const u8,
    directory: std.Io.Dir,
    directory_path: []const u8,
    environment: *std.process.Environ.Map,

    pub fn init(context: std.process.Init, engine_override: ?[]const u8) !Backend {
        assert(engine_override == null or engine_override.?.len > 0);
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
        try backend.write_private(script_name, rules.text(&lang.registry.c));
        errdefer directory.deleteFile(context.io, script_name) catch |err| {
            std.debug.print("cleanup rules: {s}\n", .{@errorName(err)});
        };
        // The backend never runs a workspace's .cobra_run or external rule scripts.
        try context.environ_map.put("C_BASE", path);
        return backend;
    }

    pub fn deinit(backend: *Backend) void {
        assert(backend.directory_path.len > 0);
        for ([_][]const u8{ input_name, script_name }) |name| {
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

    /// Reviews one stored document and records its findings in `store`. The
    /// caller keeps the previous findings and restores them if this fails.
    pub fn review(
        backend: *Backend,
        store: *model.Store,
        index: u16,
        allocator: std.mem.Allocator,
    ) !void {
        assert(index < model.document_max);
        assert(store.documents[index].used);
        const language = store.documents[index].language;
        // The engine reads the copy as `input.c`; the token map is the
        // document's own, so `.mm` (Objective-C++) gets `-C++` and `.m` keeps
        // the C map. The decision is the registry's, through `rules.flag`.
        const document_path = store.documents[index].uri_slice();
        try backend.write_private(script_name, rules.text(language));
        try backend.write_private(input_name, store.documents[index].text());
        const config: core.Config = .{
            .engine_path = backend.engine,
            .review_script = script_name,
            .cwd = backend.directory_path,
            .environ = backend.environment,
            .io = backend.io,
            .stdout_limit = stdout_limit,
            .stderr_limit = stderr_limit,
            .timeout_seconds = timeout_seconds,
            .item_max = stdout_limit,
        };
        var instance = core.Core.init(allocator, &config) catch |err| return failure(err);
        defer instance.deinit();
        // `analyze` runs exactly this document's language script over the copy;
        // the flag and the script are the document's, never the workspace's.
        const request: core.Request = .{ .analyze = .{
            .path = input_name,
            .flag = rules.flag(language, document_path),
            .language = language.name,
            .rules = &.{script_name},
        } };
        const response = instance.handle(request) catch |err| return failure(err);
        defer response.deinit(allocator);
        if (response.exit_status != 0) return error.AnalyzerFailed;
        // Any stderr byte, not just a diagnostic line: that is the check this
        // server has always made, and `stderr_bytes` reports it exactly.
        if (response.stderr_bytes > 0) return error.AnalyzerDiagnostic;
        for (response.items) |item| try parse_finding(store, index, item.text, allocator);
    }

    fn write_private(backend: *Backend, name: []const u8, bytes: []const u8) !void {
        const file = try backend.directory.createFile(backend.io, name, .{
            .permissions = if (builtin.os.tag == .windows) .default_file else .fromMode(0o600),
        });
        defer file.close(backend.io);
        try file.writeStreamingAll(backend.io, bytes);
    }
};

/// Reports a core error under the name the client has always seen.
///
/// A non-zero engine status and non-empty stderr are checked before this, as
/// `AnalyzerFailed` and `AnalyzerDiagnostic`; a missing engine or input stays
/// `FileNotFound`. The rest keep the old messages: the server's JSON stream
/// used to be parsed here, so its parse failure was `InvalidAnalyzerOutput`;
/// the streaming limit was stdlib's `StreamTooLong`; and a request too long for
/// the core's item ceiling is a stream the store could not hold either.
fn failure(err: core.Error) anyerror {
    return switch (err) {
        error.FileNotFound => error.FileNotFound,
        error.OutOfMemory => error.OutOfMemory,
        error.InvalidOutput => error.InvalidAnalyzerOutput,
        error.EngineOutputTooLong => error.StreamTooLong,
        error.ItemLimitExceeded => error.FindingCapacityExceeded,
        error.EngineFailed,
        error.IoUnavailable,
        error.InvalidConfig,
        error.MissingPath,
        error.MissingPaths,
        error.MissingExpression,
        // Only a `command` request carries a script; `analyze` never reaches
        // these, so they are unreachable for the server.
        error.MissingScript,
        error.InvalidScript,
        error.MissingRules,
        error.MultipleRules,
        error.InvalidPath,
        => error.AnalyzerFailed,
    };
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
