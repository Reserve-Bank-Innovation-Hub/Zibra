// SPDX-License-Identifier: Apache-2.0

//! Seam between the web UI and the one core (`src/core`).
//!
//! The web UI owns a private `0700` work directory under `TMPDIR`; sources are
//! written there with `0600` permissions and the core runs the engine with that
//! directory as its `cwd`, so Cobra's own output uses short, stable file names.
//! Every argv detail belongs to the core: `Core.handle(.{ .command = ... })`
//! adds `-n -N1`, the registry's token-map flag, `-c "quiet off; <script>;
//! <view>"` and the path. Nothing in `web/` builds an argument list.
//!
//! What remains here is Cobra-GUI semantics rather than argv: the four View..
//! entries (`changeformat 0..3`, re-exported from the core), the six
//! `find_it` checks of `reference/upstream/gui/icobra.tcl`, the pattern and set-name
//! validators, and the comma-less JSON-view match parser.
//!
//! The former `TODO(core)` seam is gone: there is no spawn in
//! `web/engine.zig`; the only process seam is `src/core/engine_backend.zig`.

const std = @import("std");
const builtin = @import("builtin");
const assert = std.debug.assert;
const core = @import("front").core;

pub const max_stdout = 8 * 1024 * 1024;
pub const max_stderr = 64 * 1024;
pub const max_analysis = 16 * 1024;
pub const max_name = 128;
/// The web renders the core's verbatim `stdout`; its line-item ceiling only
/// bounds the core's derived `items`, so it is set above the most lines an
/// 8 MiB output can hold at two bytes per line rather than at the core default.
const item_max = 4 * 1024 * 1024;

/// The four View.. entries of the Tk GUI (`changeformat 0..3`), owned by the
/// core because the view command is part of the engine invocation.
pub const View = core.View;
pub const view_commands = core.viewCommands;
/// The core's language caveats are passed through to the page, never acted on.
pub const Advisory = core.Advisory;
pub const Match = struct {
    kind: []const u8,
    message: []const u8,
    file: []const u8,
    line: u32,
    end_line: u32,
};

/// The six predefined checks of `find_it` in reference/upstream/gui/icobra.tcl.
pub const Check = struct {
    id: []const u8,
    label: []const u8,
    detail: []const u8,
    /// Cobra command used when a name is supplied; `{s}` is replaced by it.
    named: []const u8,
    /// Cobra command used when the name box is empty (matches everything).
    bare: []const u8,
    wants_name: bool,
};

pub const checks = [_]Check{
    .{
        .id = "function_def",
        .label = "Function Def",
        .detail = "Function definitions (GUI: ff <name>).",
        .named = "fcts; w .txt == {s}",
        .bare = "fcts",
        .wants_name = false,
    },
    .{
        .id = "function_calls",
        .label = "Function Calls",
        .detail = "Calls of <name> with any arguments (GUI: pe <name> ( .* ) \\;).",
        .named = "pe {s} ( .* ) \\;",
        .bare = "pe ( .* ) \\;",
        .wants_name = true,
    },
    .{
        .id = "typedef",
        .label = "Typedef",
        .detail = "Typedef declarations of <name> (GUI: pe typedef ^\\;* <name>).",
        .named = "pe typedef ^\\;* {s}",
        .bare = "pe typedef ^\\;*",
        .wants_name = true,
    },
    .{
        .id = "macro_def",
        .label = "Macro Def",
        .detail = "Preprocessor definitions of <name> (GUI: m /define <name>).",
        .named = "m /define {s}",
        .bare = "m /define",
        .wants_name = true,
    },
    .{
        .id = "struct_union_def",
        .label = "Struct/Union Def",
        .detail = "struct/union definitions named <name> (GUI: pe [struct union] ...).",
        .named = "pe [struct union] ^[\\; \\{]* {s} { .* }",
        .bare = "pe [struct union] ^[\\; \\{]* { .* }",
        .wants_name = true,
    },
    .{
        .id = "var_decl",
        .label = "Var Decl",
        .detail = "Declarations of variable <name> (GUI: pe @type ^[\\; ( ) { } @type]* <name>).",
        .named = "pe @type ^[\\; ( ) {{ }} @type]* {s}",
        .bare = "pe @type ^[\\; ( ) {{ }} @type]*",
        .wants_name = true,
    },
};

comptime {
    for (checks, 0..) |check, index| {
        assert(check.id.len > 0 and check.label.len > 0);
        assert(check.named.len > 0 and check.bare.len > 0);
        for (checks[index + 1 ..]) |other| assert(!std.mem.eql(u8, check.id, other.id));
    }
}

pub fn find_check(id: []const u8) ?Check {
    assert(id.len <= max_stdout);
    for (checks) |check| if (std.mem.eql(u8, check.id, id)) return check;
    return null;
}

/// Names are embedded in a Cobra command script, so only identifier-shaped
/// text is accepted; this also keeps `with .txt == <name>` unambiguous.
pub fn valid_name(name: []const u8) bool {
    assert(name.len <= max_stdout);
    if (name.len == 0 or name.len > max_name) return false;
    for (name, 0..) |byte, index| {
        if (std.ascii.isAlphabetic(byte) or byte == '_') continue;
        if (index > 0 and std.ascii.isDigit(byte)) continue;
        return false;
    }
    return true;
}

pub fn analysis(check: Check, name: []const u8, allocator: std.mem.Allocator) ![]const u8 {
    assert(name.len == 0 or valid_name(name));
    if (name.len == 0) return check.bare;
    const marker = "{s}";
    const index = std.mem.indexOf(u8, check.named, marker) orelse
        return error.MissingPlaceholder;
    return std.mem.concat(allocator, u8, &.{
        check.named[0..index], name, check.named[index + marker.len ..],
    });
}

/// A pattern set definition is sent as `pe <name>: <pattern>`, so the name and
/// pattern must survive the command-line splitter (`;` is a separator, `#`
/// starts a comment and newlines end the script).
pub fn valid_set_name(name: []const u8) bool {
    assert(name.len <= max_stdout);
    return valid_name(name);
}

pub fn valid_pattern(pattern: []const u8) bool {
    assert(pattern.len <= max_stdout);
    if (pattern.len == 0 or pattern.len > max_analysis) return false;
    for (pattern, 0..) |byte, index| {
        if (byte == '\r' or byte == '\n' or byte == 0) return false;
        // `;` starts a new command and `#` a comment unless backslash-escaped;
        // the GUI writes semicolons as `\;` and so must API clients.
        if (byte == ';' or byte == '#') {
            if (index == 0 or pattern[index - 1] != '\\') return false;
        }
    }
    return true;
}

/// One analysis: the base name inside the work directory, the Cobra commands
/// that produce the marks and the view to append, plus the file's language so
/// the core can append the registry's token-map flag and report advisories.
pub const Invocation = struct {
    file: []const u8,
    analysis: []const u8,
    view: View,
    language: ?[]const u8 = null,
};

/// The core's response with the pieces the routes render. `deinit` releases
/// the response on the engine's allocator.
pub const Output = struct {
    gpa: std.mem.Allocator,
    response: core.Response,
    stdout: []const u8,
    stderr: []const u8,
    exit_code: u8,
    advisories: []const Advisory,

    pub fn deinit(output: Output) void {
        assert(output.response.stderr_bytes == output.response.stderr.len);
        output.response.deinit(output.gpa);
    }
};

pub const Engine = struct {
    /// General-purpose allocator: the core allocates one response with it and
    /// `Output.deinit` returns it, so request memory does not accumulate.
    gpa: std.mem.Allocator,
    /// Startup arena: the executable path, work directory and environment
    /// live for the whole process.
    arena: std.mem.Allocator,
    io: std.Io,
    instance: core.Core,
    rules: ?[]const u8,
    /// Heap-allocated because `core.Config.environ` points at it and the
    /// engine value itself moves when `App.init` returns.
    environment: *std.process.Environ.Map,
    directory: std.Io.Dir,
    directory_path: []const u8,

    pub fn init(context: std.process.Init, engine_override: ?[]const u8) !Engine {
        if (engine_override) |path| assert(path.len > 0);
        const allocator = context.arena.allocator();
        const executable_directory = try std.process.executableDirPathAlloc(context.io, allocator);
        const executable = engine_override orelse try std.fs.path.join(allocator, &.{
            executable_directory, if (builtin.os.tag == .windows) "zibra.exe" else "zibra",
        });
        const rules = try find_rules(context, allocator, executable_directory);
        const environment = try allocator.create(std.process.Environ.Map);
        errdefer allocator.destroy(environment);
        environment.* = try context.environ_map.clone(allocator);
        errdefer environment.deinit();
        if (rules) |directory| try environment.put("C_BASE", directory);
        const directory_path = try create_work_dir(context, allocator);
        errdefer std.Io.Dir.cwd().deleteTree(context.io, directory_path) catch {};
        const directory = try std.Io.Dir.cwd().openDir(context.io, directory_path, .{});
        errdefer directory.close(context.io);
        const config: core.Config = .{
            .engine_path = executable,
            .cwd = directory_path,
            .environ = environment,
            .io = context.io,
            .stdout_limit = max_stdout,
            .stderr_limit = max_stderr,
            .item_max = item_max,
        };
        return .{
            .gpa = context.gpa,
            .arena = allocator,
            .io = context.io,
            .instance = try core.Core.init(context.gpa, &config),
            .rules = rules,
            .environment = environment,
            .directory = directory,
            .directory_path = directory_path,
        };
    }

    pub fn deinit(engine: *Engine) void {
        assert(engine.directory_path.len > 0);
        assert(engine.rules == null or engine.rules.?.len > 0);
        engine.instance.deinit();
        engine.environment.deinit();
        engine.arena.destroy(engine.environment);
        engine.directory.close(engine.io);
        std.Io.Dir.cwd().deleteTree(engine.io, engine.directory_path) catch |err| {
            std.debug.print("cleanup directory: {s}\n", .{@errorName(err)});
        };
    }

    /// Writes the source into the work directory under a sanitized base name.
    pub fn write_source(
        engine: *Engine,
        allocator: std.mem.Allocator,
        name: []const u8,
        source: []const u8,
    ) ![]const u8 {
        assert(name.len <= max_stdout);
        assert(source.len <= max_stdout);
        const safe = try sanitize_name(allocator, name);
        const file = try engine.directory.createFile(engine.io, safe, .{
            .permissions = if (builtin.os.tag == .windows) .default_file else .fromMode(0o600),
        });
        defer file.close(engine.io);
        try file.writeStreamingAll(engine.io, source);
        return safe;
    }

    /// Runs one command script through `src/core`; the caller owns the output
    /// and releases it with `Output.deinit`.
    pub fn run(engine: *Engine, invocation: Invocation) !Output {
        assert(invocation.file.len > 0);
        assert(invocation.analysis.len > 0);
        const response = try engine.instance.handle(.{ .command = .{
            .path = invocation.file,
            .script = invocation.analysis,
            .view = invocation.view,
            .language = invocation.language,
        } });
        return .{
            .gpa = engine.gpa,
            .response = response,
            .stdout = response.stdout,
            .stderr = response.stderr,
            .exit_code = response.exit_status,
            .advisories = response.advisories,
        };
    }
};

fn create_work_dir(context: std.process.Init, allocator: std.mem.Allocator) ![]const u8 {
    const temporary_root = context.environ_map.get("TMPDIR") orelse
        context.environ_map.get("TEMP") orelse if (builtin.os.tag == .windows) "." else "/tmp";
    var random: [16]u8 = undefined;
    try context.io.randomSecure(&random);
    const name = try std.fmt.allocPrint(allocator, "zibra-web-{x}", .{random});
    const path = try std.fs.path.join(allocator, &.{ temporary_root, name });
    try std.Io.Dir.cwd().createDir(context.io, path, work_dir_permissions());
    return path;
}

fn work_dir_permissions() std.Io.Dir.Permissions {
    if (builtin.os.tag == .windows) return .default_dir;
    return .fromMode(0o700);
}

fn find_rules(
    context: std.process.Init,
    allocator: std.mem.Allocator,
    executable_directory: []const u8,
) !?[]const u8 {
    if (context.environ_map.get("C_BASE")) |value| {
        if (exists(context.io, value)) return value;
    }
    const installed = try std.fs.path.join(allocator, &.{
        executable_directory, "..", "share", "zibra", "upstream", "rules",
    });
    if (exists(context.io, installed)) return installed;
    if (exists(context.io, "reference/upstream/rules")) return "reference/upstream/rules";
    return null;
}

fn exists(io: std.Io, path: []const u8) bool {
    std.Io.Dir.cwd().access(io, path, .{}) catch return false;
    return true;
}

pub fn sanitize_name(allocator: std.mem.Allocator, name: []const u8) ![]const u8 {
    assert(name.len <= max_stdout);
    const base = std.fs.path.basename(name);
    if (base.len == 0) return allocator.dupe(u8, "input");
    const safe = try allocator.alloc(u8, base.len);
    for (base, 0..) |byte, index| {
        safe[index] = if (std.ascii.isAlphanumeric(byte) or byte == '.' or
            byte == '_' or byte == '-') byte else '_';
    }
    return safe;
}

/// Cobra's JSON view writes comma-less objects (`{ ... }\n  { ... }`), so the
/// text is split on brace boundaries and each object parsed on its own.
pub fn parse_matches(allocator: std.mem.Allocator, text: []const u8) ![]Match {
    assert(text.len <= max_stdout);
    var matches: std.ArrayListUnmanaged(Match) = .empty;
    errdefer matches.deinit(allocator);
    var start: ?usize = null;
    var quoted = false;
    var escaped = false;
    for (text, 0..) |byte, offset| {
        if (quoted) {
            if (escaped) {
                escaped = false;
            } else if (byte == '\\') {
                escaped = true;
            } else if (byte == '"') quoted = false;
            continue;
        }
        switch (byte) {
            '"' => quoted = true,
            '{' => {
                if (start == null) start = offset;
            },
            '}' => {
                const first = start orelse return error.InvalidJsonView;
                const entry = try parse_match(allocator, text[first .. offset + 1]);
                try matches.append(allocator, entry);
                start = null;
            },
            else => {},
        }
    }
    if (start != null or quoted) return error.InvalidJsonView;
    return matches.toOwnedSlice(allocator);
}

fn parse_match(allocator: std.mem.Allocator, bytes: []const u8) !Match {
    const parsed = try std.json.parseFromSlice(std.json.Value, allocator, bytes, .{});
    defer parsed.deinit();
    if (parsed.value != .object) return error.InvalidJsonView;
    const object = parsed.value.object;
    const line = object.get("line") orelse return error.InvalidJsonView;
    if (line != .integer or line.integer < 0 or line.integer > std.math.maxInt(u32))
        return error.InvalidJsonView;
    const kind = field(object, "type") orelse return error.InvalidJsonView;
    const file = field(object, "file") orelse return error.InvalidJsonView;
    const message = field(object, "message") orelse "";
    const start: u32 = @intCast(line.integer);
    return .{
        .kind = try allocator.dupe(u8, kind),
        .message = try allocator.dupe(u8, message),
        .file = try allocator.dupe(u8, file),
        .line = start,
        .end_line = end_line(message, start),
    };
}

fn field(object: std.json.ObjectMap, name: []const u8) ?[]const u8 {
    const value = object.get(name) orelse return null;
    if (value != .string) return null;
    return value.string;
}

fn end_line(message: []const u8, line: u32) u32 {
    const marker = "lines ";
    const index = std.mem.indexOf(u8, message, marker) orelse return line;
    const rest = message[index + marker.len ..];
    const dots = std.mem.indexOf(u8, rest, "..") orelse return line;
    const tail = rest[dots + 2 ..];
    const stop = std.mem.indexOfScalar(u8, tail, ' ') orelse tail.len;
    return std.fmt.parseInt(u32, tail[0..stop], 10) catch line;
}

test "sanitize keeps a safe base name" {
    const allocator = std.testing.allocator;
    const name = try sanitize_name(allocator, "/tmp/a b/c;d.c");
    defer allocator.free(name);
    try std.testing.expectEqualStrings("c_d.c", name);
}

test "view commands come from the core, not a second table" {
    try std.testing.expectEqualStrings("mode tok; l", view_commands(.tokens));
    try std.testing.expectEqualStrings("json_format off; mode src; d", view_commands(.context));
    try std.testing.expectEqualStrings("mode pre; p", view_commands(.marked));
    try std.testing.expectEqualStrings("json", view_commands(.json));
    try std.testing.expectEqualStrings("", view_commands(.none));
}

test "checks render named and bare commands" {
    const allocator = std.testing.allocator;
    const calls = find_check("function_calls").?;
    const named = try analysis(calls, "add", allocator);
    defer allocator.free(named);
    try std.testing.expectEqualStrings("pe add ( .* ) \\;", named);
    try std.testing.expectEqualStrings("pe ( .* ) \\;", calls.bare);
    try std.testing.expect(std.mem.eql(u8, find_check("function_def").?.bare, "fcts"));
    try std.testing.expect(valid_name("add"));
    try std.testing.expect(!valid_name("add(1)"));
    try std.testing.expect(!valid_pattern("int; rm"));
    try std.testing.expect(valid_pattern("f ( .* ) \\;"));
    try std.testing.expect(!valid_pattern("f # comment"));
}

test "json view objects parse without commas" {
    const allocator = std.testing.allocator;
    const text =
        \\[
        \\  { "type" : "Patterns",
        \\    "message" : "lines 10..10",
        \\    "file" : "t.c",
        \\    "line" : 10,
        \\    "cobra" : "1 1 2"
        \\  }
        \\  { "type" : "Marked",
        \\    "message" : " ",
        \\    "file" : "t.c",
        \\    "line" : 5,
        \\    "cobra" : "1 2 1"
        \\  }
        \\
        \\]
    ;
    const matches = try parse_matches(allocator, text);
    defer {
        for (matches) |entry| {
            allocator.free(entry.kind);
            allocator.free(entry.message);
            allocator.free(entry.file);
        }
        allocator.free(matches);
    }
    try std.testing.expectEqual(@as(usize, 2), matches.len);
    try std.testing.expectEqual(@as(u32, 10), matches[0].line);
    try std.testing.expectEqual(@as(u32, 10), matches[0].end_line);
    try std.testing.expectEqual(@as(u32, 5), matches[1].line);
}
