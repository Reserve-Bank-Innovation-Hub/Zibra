// SPDX-License-Identifier: Apache-2.0

//! TODO(inline): replace with the rewritten engine.
//!
//! Temporary engine adapter: the **only** file in the tree that spawns a
//! process. It runs the built engine binary once per request and returns its
//! raw output. Everything a front end sees goes through `core.Request` /
//! `core.Response`, so inlining the rewritten engine means replacing `run`
//! here and deleting the spawn; no front end, no test seam and no adapter
//! changes.
//!
//! `argv` below is the documented invocation for each request. It is a pure
//! function, exported so `core_tests.zig` can assert the table without a
//! binary, and it only uses Cobra flags that exist today (`-N1`, `-json`,
//! `-f`, `-c`, `-pe`, `-tok`, `-Java`, `-Python`, `-C++`, `-Ada`).
//!
//! | Request            | argv after `<engine>`                              |
//! |--------------------|----------------------------------------------------|
//! | analyze            | `-N1 -json -f <rule> [<language flag>] <path>`     |
//! | query              | `-json -pe <expression> <path>...`                 |
//! | symbols            | `-N1 -c symbols <path>`                            |
//! | call_graph         | `-N1 -c fcg <root|.>`                              |
//! | diagnostics        | `-N1 -tok <path>`                                  |
//! | review             | `-N1 -json -f <review script> <path>...`           |
//! | command            | `-n -N1 [<language flag>] -c <script> <path>`      |
//!
//! The engine keeps its existing command-line contract. `std.process.run`
//! connects the child's stdin to nothing, and every request carries its own
//! paths, so the core never inherits a terminal or a pipe.

const std = @import("std");
const assert = std.debug.assert;
const core = @import("core.zig");
const advisory = @import("../lang/advisory.zig");
const registry = @import("../lang/registry.zig");

/// The backend is stateless: `run` receives the core's `Config` on every call.
/// That keeps the interface context a constant instead of a pointer into a
/// `Core` that callers may move.
const anchor: u8 = 0;

pub fn backend() core.Backend {
    return .{ .context = @constCast(&anchor), .run = run };
}

fn run(
    raw: *anyopaque,
    gpa: std.mem.Allocator,
    config: *const core.Config,
    request: core.Request,
) core.BackendError!core.Outcome {
    _ = raw;
    const io = config.io orelse return error.IoUnavailable;
    try check_inputs(io, config, request);
    const invocation = try argv(gpa, config, request);
    defer invocation.deinit(gpa);
    const result = std.process.run(gpa, io, .{
        .argv = invocation.arguments,
        .cwd = if (config.cwd) |path| .{ .path = path } else .inherit,
        .environ_map = config.environ,
        .stdout_limit = .limited(config.stdout_limit),
        .stderr_limit = .limited(config.stderr_limit),
        .timeout = invocation_timeout(config.timeout_seconds).toDeadline(io),
    }) catch |err| return spawn_error(err);
    assert(result.stdout.len <= config.stdout_limit);
    assert(result.stderr.len <= config.stderr_limit);
    return .{
        .stdout = result.stdout,
        .stderr = result.stderr,
        .exit_status = exit_status(result.term),
        .owns_output = true,
    };
}

/// One engine command line plus, for a `command` request, the composed `-c`
/// script that the argument list points at.
pub const Invocation = struct {
    arguments: []const []const u8,
    /// Owned; non-null only for a `command` request.
    script: ?[]u8 = null,

    pub fn deinit(invocation: Invocation, gpa: std.mem.Allocator) void {
        assert(invocation.arguments.len >= 4);
        assert(invocation.script == null or invocation.script.?.len > 0);
        gpa.free(invocation.arguments);
        if (invocation.script) |script| gpa.free(script);
    }
};

/// The documented invocation for `request`. Callers reach it through
/// `Core.handle`, which validates the request shape first; the asserts below
/// restate those preconditions so a direct call fails loudly in tests rather
/// than spawning a meaningless command line.
pub fn argv(
    gpa: std.mem.Allocator,
    config: *const core.Config,
    request: core.Request,
) core.BackendError!Invocation {
    assert(config.engine_path.len > 0);
    var list: std.ArrayList([]const u8) = .empty;
    errdefer list.deinit(gpa);
    var script: ?[]u8 = null;
    errdefer if (script) |owned| gpa.free(owned);
    try list.append(gpa, config.engine_path);
    switch (request) {
        .analyze => |analyze| {
            assert(analyze.rules.len == 1);
            try list.appendSlice(gpa, &.{ "-N1", "-json", "-f", analyze.rules[0] });
            // The language flag selects the engine's keyword table; a
            // language without one keeps the engine's default.
            if (analyze.flag) |flag| {
                try list.append(gpa, flag);
            } else if (analyze.language) |language| {
                try append_language_flag(gpa, &list, language, analyze.path);
            }
            try list.append(gpa, analyze.path);
        },
        .query => |query| {
            assert(query.paths.len > 0);
            try list.appendSlice(gpa, &.{ "-json", "-pe", query.expression });
            try list.appendSlice(gpa, query.paths);
        },
        .symbols => |symbols| {
            try list.appendSlice(gpa, &.{ "-N1", "-c", "symbols", symbols.path });
        },
        .call_graph => |call_graph| {
            // With no root the engine is pointed at the working directory,
            // which the front end supplies through `Config.cwd`.
            try list.appendSlice(gpa, &.{ "-N1", "-c", "fcg" });
            try list.append(gpa, call_graph.root orelse ".");
        },
        .diagnostics => |diagnostics| {
            // `-tok` tokenizes and stops: it parses the file and reports
            // diagnostics without entering the interactive command loop.
            try list.appendSlice(gpa, &.{ "-N1", "-tok", diagnostics.path });
        },
        .review => |review| {
            assert(review.paths.len > 0);
            assert(config.review_script.len > 0);
            try list.appendSlice(gpa, &.{ "-N1", "-json", "-f", config.review_script });
            try list.appendSlice(gpa, review.paths);
        },
        .command => |command| {
            script = try command_script(gpa, command);
            // `-n` keeps the engine from running a C preprocessor; the script
            // is non-interactive, so `pe` marks tokens instead of defining an
            // auto-named pattern set.
            try list.appendSlice(gpa, &.{ "-n", "-N1" });
            if (command.language) |language|
                try append_language_flag(gpa, &list, language, command.path);
            try list.appendSlice(gpa, &.{ "-c", script.?, command.path });
        },
    }
    // Every documented invocation has the engine plus at least a mode flag, a
    // request flag and one input.
    assert(list.items.len >= 4);
    assert(std.mem.eql(u8, list.items[0], config.engine_path));
    return .{ .arguments = try list.toOwnedSlice(gpa), .script = script };
}

fn append_language_flag(
    gpa: std.mem.Allocator,
    list: *std.ArrayList([]const u8),
    language: []const u8,
    path: []const u8,
) core.BackendError!void {
    if (language_flag(language, path)) |flag| try list.append(gpa, flag);
}

/// `quiet off;` makes the engine print the counts the interactive GUI shows;
/// the view command, when there is one, is the `changeformat` equivalent.
fn command_script(
    gpa: std.mem.Allocator,
    command: core.Command,
) core.BackendError![]u8 {
    assert(command.script.len > 0);
    const view = core.viewCommands(command.view);
    if (view.len == 0) return std.fmt.allocPrint(gpa, "quiet off; {s}", .{command.script});
    return std.fmt.allocPrint(gpa, "quiet off; {s}; {s}", .{ command.script, view });
}

/// The engine's token-map flag for `language` reading `path`, or null to keep
/// the default keyword table. The flag and the spelling aliases are the
/// registry's (`Language.engine_flag`, `advisory.lookup`); this file keeps no
/// table. The path matters for one case: Objective-C++ (`.mm`) uses the C++
/// map while Objective-C (`.m`) keeps the C map.
pub fn language_flag(language: []const u8, path: []const u8) ?[]const u8 {
    assert(language.len > 0);
    assert(path.len > 0);
    const descriptor = advisory.lookup(language) orelse return null;
    return registry.engineFlagFor(descriptor, path);
}

/// Checks every input before spawning, so a missing file is a handled
/// `error.FileNotFound` instead of an engine message the adapter has to parse.
fn check_inputs(
    io: std.Io,
    config: *const core.Config,
    request: core.Request,
) core.BackendError!void {
    switch (request) {
        .analyze => |analyze| try check_path(io, config, analyze.path),
        .query => |query| for (query.paths) |path| try check_path(io, config, path),
        .symbols => |symbols| try check_path(io, config, symbols.path),
        .diagnostics => |diagnostics| try check_path(io, config, diagnostics.path),
        .call_graph => |call_graph| {
            if (call_graph.root) |root| try check_path(io, config, root);
        },
        .review => |review| for (review.paths) |path| try check_path(io, config, path),
        .command => |command| try check_path(io, config, command.path),
    }
}

fn check_path(io: std.Io, config: *const core.Config, path: []const u8) core.BackendError!void {
    assert(path.len > 0);
    if (config.cwd) |cwd| {
        const directory = std.Io.Dir.cwd().openDir(io, cwd, .{}) catch |err|
            return if (err == error.FileNotFound) error.FileNotFound else error.EngineFailed;
        defer directory.close(io);
        try stat(directory, io, path);
    } else try stat(std.Io.Dir.cwd(), io, path);
}

fn stat(directory: std.Io.Dir, io: std.Io, path: []const u8) core.BackendError!void {
    assert(path.len > 0);
    _ = directory.statFile(io, path, .{}) catch |err| switch (err) {
        error.FileNotFound => return error.FileNotFound,
        else => return error.EngineFailed,
    };
}

fn invocation_timeout(seconds: u64) std.Io.Timeout {
    if (seconds == 0) return .none;
    return .{ .duration = .{
        .raw = std.Io.Duration.fromSeconds(@intCast(seconds)),
        .clock = .awake,
    } };
}

fn spawn_error(err: std.process.RunError) core.BackendError {
    return switch (err) {
        error.OutOfMemory => error.OutOfMemory,
        error.FileNotFound => error.FileNotFound,
        error.StreamTooLong => error.EngineOutputTooLong,
        else => error.EngineFailed,
    };
}

/// Signals have no exit code of their own; the shell convention is
/// `128 + signo`, and 255 marks a status the core cannot represent.
fn exit_status(term: std.process.Child.Term) u8 {
    return switch (term) {
        .exited => |code| code,
        .signal => |signal| 128 +| (std.math.cast(u8, @backingInt(signal)) orelse 127),
        .stopped, .unknown => 255,
    };
}
