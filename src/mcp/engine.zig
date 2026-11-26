// SPDX-License-Identifier: Apache-2.0
//! The one place the MCP adapter talks to the analysis engine.
//!
//! Today the engine is the `zibra` binary, invoked the same way the LSP
//! adapter's `integrations/server/backend.zig` invokes it (the verified form):
//!
//!     <engine> -n -N1 -json -f <script>    [-<flag>] <path>...
//!     <engine> -n -N1 -json -pe <pattern>  [-<flag>] <path>...
//!
//! `-n` keeps the engine from running a C preprocessor, `-N1` pins one thread
//! so output order is stable, and `-json` selects the JSON form of matches.
//! The token map flag names the language (`-C++`, `-Ada`, `-Java`, `-Python`);
//! languages without one use the default C map, exactly as the LSP does.
//!
//! The interface is deliberately shaped like `src/core/core.zig`: one
//! `handle(arena, Request) Reply` entry, one `Request` union, one `Reply`. An
//! in-process core replaces the body of `handle` and the helpers it calls, and
//! `main.zig` does not change. Nothing outside this file knows about argv,
//! temporary scripts or exit statuses.

const std = @import("std");
const assert = std.debug.assert;
const lang = @import("../lang/registry.zig");
const advisory = @import("../lang/advisory.zig");

/// Default engine binary, relative to the server's working directory.
pub const default_path = "./zig-out/bin/zibra";

/// Bounds on one engine invocation; excess is an error, never silent truncation.
const stdout_bytes_max = 8 * 1024 * 1024;
const stderr_bytes_max = 64 * 1024;
const timeout_seconds = 60;

pub const Language = struct {
    name: []const u8,
    /// Per-language caveats, carried from the registry so every front end can
    /// report the same ones.
    advisories: []const advisory.Advisory = &.{},
    /// The engine's token map flag; null selects the default C token map.
    flag: ?[]const u8 = null,
    /// Extensions used when the caller omits `language`.
    extensions: []const []const u8,
    /// Default review script; a comment-only script when the language has no
    /// default rules (JSON, plain text).
    rules: []const u8,
};

/// Engine-specific metadata per language: the token-map flag (null keeps the
/// default C map) and the review script used when the caller names no rules.
const Invocation = struct { flag: ?[]const u8 = null, rules: []const u8 };

/// One engine entry per registry language. The table is keyed by the registry
/// name and checked against it at compile time, so a language added to
/// `src/lang/registry.zig` cannot silently disappear from MCP; it either gets
/// an entry here or fails the build.
const engine_metadata = [_]struct { name: []const u8, invocation: Invocation }{
    .{ .name = "c", .invocation = .{ .rules = c_rules } },
    .{ .name = "c++", .invocation = .{ .flag = "-C++", .rules = c_rules } },
    .{ .name = "ada", .invocation = .{ .flag = "-Ada", .rules = ada_rules } },
    .{ .name = "java", .invocation = .{ .flag = "-Java", .rules = java_rules } },
    .{ .name = "python", .invocation = .{ .flag = "-Python", .rules = python_rules } },
    .{ .name = "rust", .invocation = .{ .rules = rust_rules } },
    .{ .name = "go", .invocation = .{ .rules = go_rules } },
    .{ .name = "javascript", .invocation = .{ .rules = c_rules } },
    .{ .name = "typescript", .invocation = .{ .rules = c_rules } },
    .{ .name = "json", .invocation = .{ .rules = no_rules } },
    .{ .name = "plain", .invocation = .{ .rules = no_rules } },
};

fn metadata(name: []const u8) Invocation {
    for (engine_metadata) |entry| {
        if (std.mem.eql(u8, entry.name, name)) return entry.invocation;
    }
    unreachable; // the comptime check above guarantees an entry
}

comptime {
    // Exactly one metadata row per registry language, and every row named by
    // the registry.
    if (engine_metadata.len != lang.all.len) @compileError("engine metadata must cover the registry");
    for (lang.all) |descriptor| {
        var found = false;
        for (engine_metadata) |entry| {
            if (std.mem.eql(u8, entry.name, descriptor.name)) found = true;
        }
        if (!found) @compileError("engine metadata is missing " ++ descriptor.name);
    }
}

/// The languages Zibra supports, generated once from the one registry so MCP,
/// the LSP, the web UI and the CLI cannot disagree about names or extensions.
const language_table = table: {
    var entries: [lang.all.len]Language = undefined;
    for (&lang.all, 0..) |*descriptor, index| entries[index] = describe(descriptor);
    break :table entries;
};

pub fn languages() []const Language {
    return &language_table;
}

fn describe(descriptor: *const lang.Language) Language {
    const invocation = metadata(descriptor.name);
    return .{
        .name = descriptor.name,
        .flag = invocation.flag,
        .extensions = descriptor.extensions,
        .rules = invocation.rules,
        .advisories = descriptor.advisories,
    };
}

// TODO(registry): replace with src/lang/registry.zig
pub fn language_by_name(name: []const u8) ?Language {
    assert(name.len > 0);
    // The registry owns the spellings and its aliases (`cpp`, `py`, `js`, …),
    // so an editor that says `cpp` and a descriptor named `c++` agree.
    const descriptor = advisory.lookup(name) orelse return null;
    for (languages()) |language| {
        if (std.mem.eql(u8, language.name, descriptor.name)) return language;
    }
    return null;
}

// TODO(registry): replace with src/lang/registry.zig
pub fn language_by_path(path: []const u8) ?Language {
    assert(path.len > 0);
    for (languages()) |language| {
        for (language.extensions) |extension| {
            if (std.mem.endsWith(u8, path, extension)) return language;
        }
    }
    return null;
}

// TODO(registry): replace with src/lang/registry.zig
pub fn join_language_names(allocator: std.mem.Allocator) ![]const u8 {
    var names: std.ArrayList([]const u8) = .empty;
    defer names.deinit(allocator);
    for (languages()) |language| try names.append(allocator, language.name);
    const joined = try std.mem.join(allocator, ", ", names.items);
    assert(joined.len > 0);
    assert(names.items.len == languages().len);
    return joined;
}

pub const Analyze = struct {
    path: []const u8,
    language: ?[]const u8 = null,
    /// Path to a Cobra rule script; null selects the language's default.
    rules: ?[]const u8 = null,
};

pub const Query = struct {
    expression: []const u8,
    paths: []const []const u8,
    language: ?[]const u8 = null,
};

pub const Diagnostics = struct { path: []const u8, language: ?[]const u8 = null };
pub const Review = struct { paths: []const []const u8, language: ?[]const u8 = null };

/// A transport-free analysis request; mirrors `core.Request`.
pub const Request = union(enum) {
    analyze: Analyze,
    query: Query,
    symbols: struct { path: []const u8 },
    call_graph: struct { root: ?[]const u8 = null },
    diagnostics: Diagnostics,
    review: Review,
};

/// One analyzed file, for the per-file analysis snapshots resources expose.
pub const FileReply = struct { path: []const u8, text: []const u8 };

pub const Reply = struct {
    /// Engine output, arena-owned; empty when nothing matched.
    text: []const u8 = "",
    files: []const FileReply = &.{},
    /// Engine stderr, arena-owned; usually a rejected invocation.
    diagnostic: []const u8 = "",
    status: u8 = 0,
};

const Run = struct { stdout: []const u8, stderr: []const u8, status: u8 };

pub const Engine = struct {
    allocator: std.mem.Allocator,
    io: std.Io,
    /// Owned copy of the engine path.
    path: []u8,
    /// Owned directory for generated rule scripts.
    temporary_directory: []u8,

    pub const Options = struct {
        /// Engine binary; null selects `default_path`.
        path: ?[]const u8 = null,
        /// Directory for generated rule scripts; null selects `/tmp`.
        temporary_directory: ?[]const u8 = null,
    };

    pub fn init(allocator: std.mem.Allocator, io: std.Io, options: Options) !Engine {
        const resolved = options.path orelse default_path;
        if (resolved.len == 0) return error.InvalidEnginePath;
        assert(resolved.len > 0);
        const copy = try allocator.dupe(u8, resolved);
        errdefer allocator.free(copy);
        const temporary = try allocator.dupe(u8, options.temporary_directory orelse "/tmp");
        return .{
            .allocator = allocator,
            .io = io,
            .path = copy,
            .temporary_directory = temporary,
        };
    }

    pub fn deinit(engine: *Engine) void {
        assert(engine.temporary_directory.len > 0);
        engine.allocator.free(engine.path);
        engine.allocator.free(engine.temporary_directory);
        assert(engine.path.len > 0);
    }

    /// Whether the engine binary exists and is executable.
    pub fn available(engine: *const Engine) bool {
        assert(engine.path.len > 0);
        std.Io.Dir.cwd().access(engine.io, engine.path, .{ .execute = true }) catch return false;
        return true;
    }

    /// The single entry point; `main.zig` calls nothing else to analyze code.
    pub fn handle(engine: *Engine, arena: std.mem.Allocator, request: Request) !Reply {
        // A missing binary surfaces as `error.EngineNotFound` from `run`, after
        // the language is validated, so a typo is reported as a typo.
        assert(engine.path.len > 0);
        assert(engine.temporary_directory.len > 0);
        return switch (request) {
            .analyze => |options| engine.analyze_file(arena, options),
            .diagnostics => |options| engine.analyze_file(arena, .{
                .path = options.path,
                .language = options.language,
            }),
            .review => |options| engine.review_files(arena, options.paths, options.language),
            .query => |options| engine.query_paths(arena, options),
            // The shell engine exposes token queries, not symbols or a call
            // graph. The in-process core will implement both without touching
            // main.zig.
            .symbols => return error.SymbolsNotImplemented,
            .call_graph => return error.CallGraphNotImplemented,
        };
    }

    fn analyze_file(engine: *Engine, arena: std.mem.Allocator, options: Analyze) !Reply {
        assert(options.path.len > 0);
        if (!valid_argument(options.path)) return error.InvalidPath;
        if (options.rules) |rules| {
            if (!valid_argument(rules)) return error.RulesNotFound;
        }
        const language = try resolve(.{
            .path = options.path,
            .language = options.language,
            .rules = options.rules,
        });
        const executed = try engine.run_rules(arena, language, options.rules, &.{options.path});
        const files = try arena.alloc(FileReply, 1);
        files[0] = .{ .path = options.path, .text = executed.stdout };
        return .{
            .text = executed.stdout,
            .files = files,
            .diagnostic = executed.stderr,
            .status = executed.status,
        };
    }

    fn review_files(
        engine: *Engine,
        arena: std.mem.Allocator,
        paths: []const []const u8,
        language: ?[]const u8,
    ) !Reply {
        if (paths.len == 0) return error.NoPaths;
        assert(language == null or language.?.len > 0);
        for (paths) |path| {
            if (!valid_argument(path)) return error.InvalidPath;
        }
        var files: std.ArrayList(FileReply) = .empty;
        var combined: std.ArrayList(u8) = .empty;
        var reply: Reply = .{};
        for (paths) |path| {
            const resolved = try resolve(.{ .path = path, .language = language });
            const executed = try engine.run_rules(arena, resolved, null, &.{path});
            try files.append(arena, .{ .path = path, .text = executed.stdout });
            if (combined.items.len > 0) try combined.append(arena, '\n');
            try combined.appendSlice(arena, executed.stdout);
            if (executed.status != 0) reply.status = executed.status;
            if (executed.stderr.len > 0) reply.diagnostic = executed.stderr;
        }
        reply.text = combined.items;
        reply.files = files.items;
        assert(reply.files.len == paths.len);
        return reply;
    }

    fn query_paths(engine: *Engine, arena: std.mem.Allocator, options: Query) !Reply {
        if (options.expression.len == 0 or options.paths.len == 0) return error.NoExpression;
        assert(options.paths.len > 0);
        // A leading '-' would be read as an engine option, not a pattern.
        if (!valid_argument(options.expression)) return error.InvalidExpression;
        for (options.paths) |path| {
            if (!valid_argument(path)) return error.InvalidPath;
        }
        var argv: std.ArrayList([]const u8) = .empty;
        try argv.appendSlice(arena, &.{
            engine.path, "-n", "-N1", "-json", "-pe", options.expression,
        });
        const language = try resolve(.{ .path = options.paths[0], .language = options.language });
        if (language) |entry| {
            if (entry.flag) |flag| try argv.append(arena, flag);
        }
        try argv.appendSlice(arena, options.paths);
        const executed = try engine.run(arena, argv.items);
        return .{
            .text = executed.stdout,
            .diagnostic = executed.stderr,
            .status = executed.status,
        };
    }

    fn run_rules(
        engine: *Engine,
        arena: std.mem.Allocator,
        language: ?Language,
        rules: ?[]const u8,
        paths: []const []const u8,
    ) !Run {
        assert(paths.len > 0);
        const script = try engine.script_file(arena, language, rules);
        assert(script.len > 0);
        // Only generated scripts are ours to remove; a caller-supplied path stays.
        defer if (rules == null) std.Io.Dir.cwd().deleteFile(engine.io, script) catch {};
        var argv: std.ArrayList([]const u8) = .empty;
        try argv.appendSlice(arena, &.{ engine.path, "-n", "-N1", "-json", "-f", script });
        if (language) |entry| {
            if (entry.flag) |flag| try argv.append(arena, flag);
        }
        try argv.appendSlice(arena, paths);
        return engine.run(arena, argv.items);
    }

    fn script_file(
        engine: *Engine,
        arena: std.mem.Allocator,
        language: ?Language,
        rules: ?[]const u8,
    ) ![]const u8 {
        assert(rules == null or rules.?.len > 0);
        if (rules) |path| {
            std.Io.Dir.cwd().access(engine.io, path, .{ .read = true }) catch
                return error.RulesNotFound;
            return path;
        }
        const script = if (language) |entry| entry.rules else c_rules;
        var random: [8]u8 = undefined;
        std.Io.random(engine.io, &random);
        const name = try std.fmt.allocPrint(arena, "{s}/zibra-mcp-{x:0>16}.cobra", .{
            engine.temporary_directory,
            std.mem.readInt(u64, &random, .little),
        });
        const file = try std.Io.Dir.cwd().createFile(engine.io, name, .{
            .permissions = .fromMode(0o600),
        });
        defer file.close(engine.io);
        try file.writeStreamingAll(engine.io, script);
        return name;
    }

    fn run(engine: *Engine, arena: std.mem.Allocator, argv: []const []const u8) !Run {
        assert(argv.len > 2);
        assert(array_contains(argv, engine.path));
        const timeout: std.Io.Timeout = .{
            .duration = .{ .raw = .fromSeconds(timeout_seconds), .clock = .awake },
        };
        const result = std.process.run(arena, engine.io, .{
            .argv = argv,
            .stdout_limit = .limited(stdout_bytes_max),
            .stderr_limit = .limited(stderr_bytes_max),
            .timeout = timeout.toDeadline(engine.io),
        }) catch |err| return switch (err) {
            error.FileNotFound => error.EngineNotFound,
            error.StreamTooLong => error.EngineOutputTooLong,
            else => err,
        };
        const status = switch (result.term) {
            .exited => |code| code,
            else => return error.EngineAborted,
        };
        return .{
            .stdout = result.stdout,
            .stderr = result.stderr,
            .status = status,
        };
    }
};

/// Engine arguments are passed as argv, never through a shell, but a leading
/// '-' would still be parsed as an option, so such values are refused.
fn valid_argument(argument: []const u8) bool {
    return argument.len > 0 and argument[0] != '-';
}

fn array_contains(haystack: []const []const u8, needle: []const u8) bool {
    assert(needle.len > 0);
    for (haystack) |item| {
        if (std.mem.eql(u8, item, needle)) return true;
    }
    return false;
}

const ResolveOptions = struct {
    path: []const u8,
    language: ?[]const u8 = null,
    rules: ?[]const u8 = null,
};

fn resolve(options: ResolveOptions) !?Language {
    assert(options.path.len > 0);
    if (options.language) |name| {
        return language_by_name(name) orelse error.UnknownLanguage;
    }
    return language_by_path(options.path);
}

/// The built-in default review scripts. They are the same Cobra patterns the
/// LSP adapter ships today, reduced to the checks that survive every language
/// variant; callers pass `rules` for the full set.
// TODO(core): take the rule set from the core's rule catalogue.
const c_rules =
    "# Zibra default C-family review candidates (MCP built-in subset).\n" ++
    "pe allocation: [malloc calloc realloc free] (\n" ++
    "ps json allocation\n" ++
    "pe unsafe_call: [gets strcpy strcat sprintf] (\n" ++
    "ps json unsafe_call\n" ++
    "pe loop_bound: while ( [1 true] )\n" ++
    "ps json loop_bound\n" ++
    "pe loop_bound: for ( \\; \\; )\n" ++
    "ps json loop_bound\n" ++
    "pe function_length: @ident ( .* ) { .* } @6 (.range >= 70)\n" ++
    "ps json function_length\n";

const java_rules =
    "# Zibra default Java review candidates (MCP built-in subset).\n" ++
    "pe loop_bound: while ( [1 true] )\n" ++
    "ps json loop_bound\n" ++
    "pe loop_bound: for ( \\; \\; )\n" ++
    "ps json loop_bound\n";

const ada_rules =
    "# Zibra default Ada review candidates (MCP built-in subset).\n" ++
    "pe loop_bound: loop\n" ++
    "ps json loop_bound\n";

const python_rules =
    "# Zibra default Python review candidates (MCP built-in subset).\n" ++
    "pe loop_bound: while [True 1] :\n" ++
    "ps json loop_bound\n";

const rust_rules =
    "# Zibra default Rust review candidates (MCP built-in subset).\n" ++
    "pe loop_bound: loop {\n" ++
    "ps json loop_bound\n" ++
    "pe loop_bound: while [true 1] {\n" ++
    "ps json loop_bound\n";

const go_rules =
    "# Zibra default Go review candidates (MCP built-in subset).\n" ++
    "pe loop_bound: for {\n" ++
    "ps json loop_bound\n";

const no_rules =
    "# This language has no code rules; line width is checked outside the engine.\n";

test "the registry names the supported languages exactly once" {
    try std.testing.expectEqual(@as(usize, 11), languages().len);
    // Aliases reach the registry's canonical spelling, so `cpp` still selects
    // the C++ token map after the descriptor took its language's own name.
    const cpp = language_by_name("cpp") orelse return error.MissingCpp;
    try std.testing.expectEqualStrings("c++", cpp.name);
    try std.testing.expectEqualStrings("-C++", cpp.flag.?);
    try std.testing.expect(language_by_name("java") != null);
    try std.testing.expect(language_by_name("klingon") == null);
    for (languages(), 0..) |language, index| {
        for (languages()[index + 1 ..]) |other| {
            try std.testing.expect(!std.mem.eql(u8, language.name, other.name));
        }
    }
}

test "engine arguments reject option-looking values" {
    try std.testing.expect(valid_argument("src/a.c"));
    try std.testing.expect(!valid_argument("-f"));
    try std.testing.expect(!valid_argument(""));
}

test "paths select a language and scripts declare a JSON set name" {
    try std.testing.expectEqualStrings("python", language_by_path("a/b.py").?.name);
    try std.testing.expect(language_by_path("a/b.unknown") == null);
    try std.testing.expect(std.mem.indexOf(u8, c_rules, "ps json allocation") != null);
}
