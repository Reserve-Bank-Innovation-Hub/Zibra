// SPDX-License-Identifier: Apache-2.0
//! The one place the MCP adapter talks to the analysis engine.
//!
//! Today the engine is the `zibra` binary, invoked the same way the LSP
//! adapter's `integrations/server/backend.zig` invokes it (the verified form):
//!
//!     <engine> -n -N1 -json -f <script>    [-<flag>] <path>...
//!     <engine> -n -N1 -json -pe <pattern>  [-<flag>] <path>...
//!     <engine> -n -N1 [-<flag>] -c declarations <path>
//!     <engine> -n -N1 [-<flag>] -c "fcts; l" <path>
//!     <engine> -n -N1 -preserve -c fcg [-<flag>] <path>
//!     <engine> -n -N1 [-<flag>] -c "context a; context b" <path>
//!
//! `-n` keeps the engine from running a C preprocessor, `-N1` pins one thread
//! so output order is stable, and `-json` selects the JSON form of matches.
//! The `-c` commands are the engine's own symbol and call-graph commands; they
//! print text, not JSON, so `symbols` and `call_graph` convert that text and
//! document every limit of the conversion where it happens.
//! The token map flag names the language (`-C++`, `-Ada`, `-Java`, `-Python`);
//! languages without one use the default C map, exactly as the LSP does. The
//! flag is descriptor data selected per file: `registry.engineFlagFor` reads
//! the path's extension, so Objective-C++ (`.mm`) is `-C++` while Objective-C
//! (`.m`) keeps the C map. This file keeps no language-to-flag table.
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

/// One registry language as MCP presents it. The engine's token-map flag is
/// not a column here: the descriptor decides it, from the reviewed file's own
/// extension (see `path_flag`), so `.mm` is Objective-C++ while `.m` is C.
pub const Language = struct {
    name: []const u8,
    /// Per-language caveats, carried from the registry so every front end can
    /// report the same ones.
    advisories: []const advisory.Advisory = &.{},
    /// Extensions used when the caller omits `language`.
    extensions: []const []const u8,
    /// Default review script; a comment-only script when the language has no
    /// default rules (JSON, plain text).
    rules: []const u8,
};

/// Engine-specific metadata per language: the review script used when the
/// caller names no rules. The token map comes from the registry descriptor.
const Invocation = struct { rules: []const u8 };

/// One engine entry per registry language. The table is keyed by the registry
/// name and checked against it at compile time, so a language added to
/// `src/lang/registry.zig` cannot silently disappear from MCP; it either gets
/// an entry here or fails the build.
const engine_metadata = [_]struct { name: []const u8, invocation: Invocation }{
    .{ .name = "c", .invocation = .{ .rules = c_rules } },
    .{ .name = "c++", .invocation = .{ .rules = cpp_rules } },
    .{ .name = "objective-c", .invocation = .{ .rules = c_rules } },
    .{ .name = "zig", .invocation = .{ .rules = zig_rules } },
    .{ .name = "odin", .invocation = .{ .rules = odin_rules } },
    .{ .name = "d", .invocation = .{ .rules = d_rules } },
    .{ .name = "csharp", .invocation = .{ .rules = csharp_rules } },
    .{ .name = "kotlin", .invocation = .{ .rules = kotlin_rules } },
    .{ .name = "swift", .invocation = .{ .rules = swift_rules } },
    .{ .name = "ada", .invocation = .{ .rules = ada_rules } },
    .{ .name = "java", .invocation = .{ .rules = java_rules } },
    .{ .name = "python", .invocation = .{ .rules = python_rules } },
    .{ .name = "rust", .invocation = .{ .rules = rust_rules } },
    .{ .name = "go", .invocation = .{ .rules = go_rules } },
    .{ .name = "haskell", .invocation = .{ .rules = haskell_rules } },
    .{ .name = "cython", .invocation = .{ .rules = cython_rules } },
    .{ .name = "javascript", .invocation = .{ .rules = javascript_rules } },
    .{ .name = "typescript", .invocation = .{ .rules = typescript_rules } },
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
    if (engine_metadata.len != lang.all.len)
        @compileError("engine metadata must cover the registry");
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
        .extensions = descriptor.extensions,
        .rules = invocation.rules,
        .advisories = descriptor.advisories,
    };
}

/// The engine's token-map flag for `path` under `language`: the registry
/// descriptor decides, from the file's own extension, so Objective-C++ (`.mm`)
/// asks for `-C++` while Objective-C (`.m`) keeps the engine's default C map.
/// Null keeps that default; there is no second language-to-flag table here.
fn path_flag(language: ?Language, path: []const u8) ?[]const u8 {
    const entry = language orelse return null;
    assert(path.len > 0);
    const descriptor = advisory.lookup(entry.name) orelse return null;
    return lang.engineFlagFor(descriptor, path);
}

/// The language's token-map flag without a file behind it, for listings and
/// descriptions. Per-extension nuance needs a path: see `path_flag`.
pub fn language_flag(language: Language) ?[]const u8 {
    assert(language.name.len > 0);
    const descriptor = advisory.lookup(language.name) orelse return null;
    return lang.engineFlag(descriptor);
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

/// One file whose definitions the engine reports.
pub const Symbols = struct { path: []const u8 };

/// A source file whose call graph the engine reports; `.` is the schema's
/// default and is a directory, which the engine cannot read (see
/// `error.CallGraphRootDirectory`).
pub const CallGraph = struct { root: ?[]const u8 = null };

/// A transport-free analysis request; mirrors `core.Request`.
pub const Request = union(enum) {
    analyze: Analyze,
    query: Query,
    symbols: Symbols,
    call_graph: CallGraph,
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
            .symbols => |options| engine.symbols_file(arena, options),
            .call_graph => |options| engine.call_graph_file(arena, options),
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
        // Every path in one query is reviewed with the first path's token map,
        // the same path that selected the language.
        if (path_flag(language, options.paths[0])) |flag| try argv.append(arena, flag);
        try argv.appendSlice(arena, options.paths);
        const executed = try engine.run(arena, argv.items);
        return .{
            .text = executed.stdout,
            .diagnostic = executed.stderr,
            .status = executed.status,
        };
    }

    /// Symbols the engine can report for one file, as JSON:
    ///
    ///     {"path": "a.c",
    ///      "symbols": [{"name": "main", "kind": "function", "file": "a.c",
    ///                   "line": 7},
    ///                  {"name": "counter", "kind": "variable", "file": "a.c",
    ///                   "line": 3, "type": "int"},
    ///                  {"name": "point", "kind": "struct", "file": "a.c",
    ///                   "line": 4}],
    ///      "not_reported": ["macro", "typedef"]}
    ///
    /// The engine's `declarations` command lists struct, union, enum and
    /// variable declarations; its `fcts` command lists function definitions.
    /// It skips `typedef` lines outright and never reports `#define` names, so
    /// those two kinds are named in `not_reported` instead of being dropped
    /// silently. The order is the engine's order: declarations, then functions.
    fn symbols_file(engine: *Engine, arena: std.mem.Allocator, options: Symbols) !Reply {
        assert(options.path.len > 0);
        if (!valid_argument(options.path)) return error.InvalidPath;
        const language = try resolve(.{ .path = options.path });
        const declared = try engine.run(
            arena,
            try declarations_argv(arena, engine.path, language, options.path),
        );
        const defined = try engine.run(
            arena,
            try functions_argv(arena, engine.path, language, options.path),
        );
        if (failed_run(declared)) return engine_failure(declared);
        if (failed_run(defined)) return engine_failure(defined);
        var symbols: std.ArrayList(SymbolEntry) = .empty;
        try parse_declarations(arena, declared.stdout, &symbols);
        try parse_functions(arena, defined.stdout, options.path, &symbols);
        const payload = SymbolsPayload{
            .path = options.path,
            .symbols = symbols.items,
            .not_reported = &.{ "macro", "typedef" },
        };
        const text = try std.json.Stringify.valueAlloc(arena, payload, .{
            .emit_null_optional_fields = false,
        });
        return .{ .text = text };
    }

    /// The call graph the engine produces for one source file, as JSON:
    ///
    ///     {"root": "a.c", "command": "context",
    ///      "functions": [{"name": "main", "file": "a.c", "line": 7}],
    ///      "edges": [{"caller": "main", "callee": "caller",
    ///                 "file": "a.c", "line": 7}]}
    ///
    /// `command` names the engine command that supplied the edges: `fcg` walks
    /// the whole graph and writes Graphviz text, which carries no call site, so
    /// its edges have no `file`/`line`. `fcg` only prints that file when the
    /// graph has more than 32 nodes (otherwise it opens a viewer and deletes
    /// it), so smaller graphs use the engine's `context` command, one second
    /// per function, which does carry the call site. `context` therefore only
    /// runs for inputs with at most `context_limit` functions; beyond that the
    /// request is `error.CallGraphTooLarge` rather than a partial graph.
    fn call_graph_file(engine: *Engine, arena: std.mem.Allocator, options: CallGraph) !Reply {
        const root = options.root orelse ".";
        if (!valid_argument(root)) return error.InvalidPath;
        if (is_directory(engine, root)) return error.CallGraphRootDirectory;
        const language = try resolve(.{ .path = root });
        const defined_run = try engine.run(
            arena,
            try functions_argv(arena, engine.path, language, root),
        );
        if (failed_run(defined_run)) return engine_failure(defined_run);
        var nodes: std.ArrayList(SymbolEntry) = .empty;
        try parse_functions(arena, defined_run.stdout, root, &nodes);
        var edges: std.ArrayList(CallEdge) = .empty;
        var command: []const u8 = "context";
        if (nodes.items.len > fcg_threshold) {
            const dot_run = try engine.run(
                arena,
                try fcg_argv(arena, engine.path, root, language),
            );
            if (failed_run(dot_run)) return engine_failure(dot_run);
            if (try read_dot_edges(engine, arena, dot_run.stdout)) |dot_edges| {
                command = "fcg";
                try edges.appendSlice(arena, dot_edges);
            }
        }
        if (edges.items.len == 0 and std.mem.eql(u8, command, "context")) {
            if (nodes.items.len > context_limit) return error.CallGraphTooLarge;
            try collect_context_edges(engine, arena, root, language, nodes.items, &edges);
        }
        const payload = CallGraphPayload{
            .root = root,
            .command = command,
            .functions = try call_nodes(arena, nodes.items),
            .edges = edges.items,
        };
        const text = try std.json.Stringify.valueAlloc(arena, payload, .{
            .emit_null_optional_fields = false,
        });
        return .{ .text = text };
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
        if (path_flag(language, paths[0])) |flag| try argv.append(arena, flag);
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
        // `fromMode` exists only where the permission type is a POSIX mode;
        // Windows uses file attributes, where `default_file` is the mode-free
        // equivalent the standard library defines for that target.
        const permissions: std.Io.File.Permissions =
            if (@hasDecl(std.Io.File.Permissions, "fromMode"))
                .fromMode(0o600)
            else
                .default_file;
        const file = try std.Io.Dir.cwd().createFile(engine.io, name, .{
            .permissions = permissions,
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

/// The engine's `fcg` command prints a Graphviz file only when the graph has
/// more than this many nodes; at or below it, it opens a viewer and deletes the
/// file, so `call_graph` asks `context` instead.
const fcg_threshold = 32;

/// The engine's `context` command spawns a graph viewer and sleeps one second
/// per function, so `call_graph` uses it only for inputs this small. Beyond it
/// the answer is `error.CallGraphTooLarge`, never a partial graph.
const context_limit = 32;

/// The engine's `fcts` command marks every function definition; `l` (list)
/// prints the marks as `<line>:` headers and tab-separated entries whose third
/// field is the name.
const functions_command = "fcts; l";

/// The engine's `declarations` command; it prints `<file>:<line>: <type>
/// <name>` for every declaration it recognizes.
const declarations_command = "declarations";

/// `<engine> -n -N1 [-<flag>] -c declarations <path>`. The `-<flag>` is the
/// token map for `path` under `language`, never a caller-supplied string.
pub fn declarations_argv(
    arena: std.mem.Allocator,
    engine_path: []const u8,
    language: ?Language,
    path: []const u8,
) ![]const []const u8 {
    assert(engine_path.len > 0);
    assert(path.len > 0);
    const flag = path_flag(language, path);
    return cobra_argv(arena, engine_path, flag, declarations_command, &.{path});
}

/// `<engine> -n -N1 [-<flag>] -c "fcts; l" <path>`.
pub fn functions_argv(
    arena: std.mem.Allocator,
    engine_path: []const u8,
    language: ?Language,
    path: []const u8,
) ![]const []const u8 {
    assert(path.len > 0);
    const flag = path_flag(language, path);
    return cobra_argv(arena, engine_path, flag, functions_command, &.{path});
}

/// `<engine> -n -N1 -preserve -c fcg [-<flag>] <path>`. `-preserve` keeps the
/// Graphviz file the engine writes; without it the engine deletes the file
/// before it exits and the edges are unrecoverable.
pub fn fcg_argv(
    arena: std.mem.Allocator,
    engine_path: []const u8,
    root: []const u8,
    language: ?Language,
) ![]const []const u8 {
    assert(root.len > 0);
    var argv: std.ArrayList([]const u8) = .empty;
    try argv.appendSlice(arena, &.{ engine_path, "-n", "-N1", "-preserve" });
    if (path_flag(language, root)) |flag| try argv.append(arena, flag);
    try argv.appendSlice(arena, &.{ "-c", "fcg", root });
    assert(argv.items.len >= 7);
    return argv.items;
}

/// `<engine> -n -N1 [-<flag>] -c <command> <path>`.
fn cobra_argv(
    arena: std.mem.Allocator,
    engine_path: []const u8,
    flag: ?[]const u8,
    command: []const u8,
    paths: []const []const u8,
) ![]const []const u8 {
    assert(engine_path.len > 0);
    assert(command.len > 0);
    assert(paths.len > 0);
    var argv: std.ArrayList([]const u8) = .empty;
    try argv.appendSlice(arena, &.{ engine_path, "-n", "-N1" });
    if (flag) |value| try argv.append(arena, value);
    try argv.appendSlice(arena, &.{ "-c", command });
    try argv.appendSlice(arena, paths);
    assert(argv.items.len >= 6);
    return argv.items;
}

/// `<engine> -n -N1 [-<flag>] -c "context a; context b" <path>`.
pub fn context_argv(
    arena: std.mem.Allocator,
    engine_path: []const u8,
    command: []const u8,
    root: []const u8,
    language: ?Language,
) ![]const []const u8 {
    assert(std.mem.startsWith(u8, command, "context "));
    const flag = path_flag(language, root);
    return cobra_argv(arena, engine_path, flag, command, &.{root});
}

/// The engine command that asks `context` for every named function, e.g.
/// `context main; context helper`. Names that are not plain identifiers (C++
/// operators, qualified names) are skipped by `context_names`.
pub fn context_command(arena: std.mem.Allocator, names: []const []const u8) ![]const u8 {
    assert(names.len > 0);
    var command: std.ArrayList(u8) = .empty;
    for (names, 0..) |name, index| {
        assert(is_identifier(name));
        if (index > 0) try command.appendSlice(arena, "; ");
        try command.print(arena, "context {s}", .{name});
    }
    return command.items;
}

/// Names `context` can accept: plain identifiers only, first use of each.
fn context_names(arena: std.mem.Allocator, defined: []const SymbolEntry) ![]const []const u8 {
    assert(defined.len > 0);
    var names: std.ArrayList([]const u8) = .empty;
    for (defined) |entry| {
        if (!is_identifier(entry.name)) continue;
        var seen = false;
        for (names.items) |existing| {
            if (std.mem.eql(u8, existing, entry.name)) seen = true;
        }
        if (!seen) try names.append(arena, entry.name);
    }
    assert(names.items.len <= defined.len);
    return names.items;
}

fn is_identifier(text: []const u8) bool {
    if (text.len == 0) return false;
    if (!std.ascii.isAlphabetic(text[0]) and text[0] != '_') return false;
    for (text[1..]) |byte| {
        if (!std.ascii.isAlphanumeric(byte) and byte != '_') return false;
    }
    return true;
}

/// Runs `context` for each defined function and appends the call sites.
fn collect_context_edges(
    engine: *Engine,
    arena: std.mem.Allocator,
    root: []const u8,
    language: ?Language,
    defined: []const SymbolEntry,
    edges: *std.ArrayList(CallEdge),
) !void {
    if (defined.len == 0) return;
    const names = try context_names(arena, defined);
    if (names.len == 0) return;
    const executed = try engine.run(arena, try context_argv(
        arena,
        engine.path,
        try context_command(arena, names),
        root,
        language,
    ));
    if (failed_run(executed)) return error.CallGraphUnavailable;
    try parse_context(arena, executed.stdout, names, edges);
    assert(edges.items.len <= executed.stdout.len);
}

/// The engine exits 0 even when it cannot read a path, so its stderr decides.
fn failed_run(executed: Run) bool {
    if (executed.status != 0) return true;
    return std.mem.indexOf(u8, executed.stderr, "cannot open file") != null;
}

/// A rejected engine invocation; `main.zig` renders a non-zero status as a
/// tool error and keeps the engine's own words.
fn engine_failure(executed: Run) Reply {
    const text = if (executed.stderr.len > 0) executed.stderr else executed.stdout;
    return .{ .text = text, .status = 1 };
}

fn is_directory(engine: *Engine, path: []const u8) bool {
    assert(path.len > 0);
    if (std.Io.Dir.cwd().openDir(engine.io, path, .{})) |directory| {
        directory.close(engine.io);
        return true;
    } else |_| {
        return false;
    }
}

/// Reads and deletes the Graphviz file named by the engine's `wrote: <path>
/// (<n> nodes, <m> edges)` line, or null when `fcg` printed no file.
fn read_dot_edges(
    engine: *Engine,
    arena: std.mem.Allocator,
    stdout: []const u8,
) !?[]CallEdge {
    const path = dot_path(stdout) orelse return null;
    defer std.Io.Dir.cwd().deleteFile(engine.io, path) catch {};
    const text = std.Io.Dir.cwd().readFileAlloc(
        engine.io,
        path,
        arena,
        .limited(stdout_bytes_max),
    ) catch return error.CallGraphUnreadable;
    return try parse_dot(arena, text);
}

const dot_marker = "wrote: ";
const dot_prefix = "/tmp/cobra_dot_";

/// The path in the engine's `wrote: /tmp/cobra_dot_XXXX (n nodes, m edges)`.
fn dot_path(stdout: []const u8) ?[]const u8 {
    const marker = std.mem.indexOf(u8, stdout, dot_marker) orelse return null;
    const rest = stdout[marker + dot_marker.len ..];
    const end = std.mem.indexOfScalar(u8, rest, ' ') orelse return null;
    const path = rest[0..end];
    if (!std.mem.startsWith(u8, path, dot_prefix)) return null;
    return path;
}

const SymbolEntry = struct {
    name: []const u8,
    kind: []const u8,
    file: []const u8,
    line: u32,
    type: ?[]const u8 = null,
};

const SymbolsPayload = struct {
    path: []const u8,
    symbols: []const SymbolEntry,
    not_reported: []const []const u8,
};

const CallNode = struct { name: []const u8, file: []const u8, line: u32 };

const CallEdge = struct {
    caller: []const u8,
    callee: []const u8,
    file: ?[]const u8 = null,
    line: ?u32 = null,
};

const CallGraphPayload = struct {
    root: []const u8,
    command: []const u8,
    functions: []const CallNode,
    edges: []const CallEdge,
};

fn call_nodes(arena: std.mem.Allocator, defined: []const SymbolEntry) ![]const CallNode {
    const nodes = try arena.alloc(CallNode, defined.len);
    for (defined, nodes) |entry, *node| {
        node.* = .{ .name = entry.name, .file = entry.file, .line = entry.line };
    }
    assert(nodes.len == defined.len);
    return nodes;
}

fn parse_declarations(
    arena: std.mem.Allocator,
    text: []const u8,
    entries: *std.ArrayList(SymbolEntry),
) !void {
    assert(entries.items.len <= text.len);
    var lines = std.mem.splitScalar(u8, text, '\n');
    while (lines.next()) |line| {
        const entry = declaration_entry(line) orelse continue;
        try entries.append(arena, entry);
    }
}

/// One `<file>:<line>: <type> <name>` line from the engine's `declarations`.
fn declaration_entry(line: []const u8) ?SymbolEntry {
    const marker = std.mem.lastIndexOf(u8, line, ": ") orelse return null;
    const location = line[0..marker];
    const rest = line[marker + 2 ..];
    if (std.mem.indexOfScalar(u8, rest, '\t') != null) return null;
    const colon = std.mem.lastIndexOfScalar(u8, location, ':') orelse return null;
    const file = std.mem.trim(u8, location[0..colon], " ");
    const number = std.fmt.parseUnsigned(u32, location[colon + 1 ..], 10) catch return null;
    const space = std.mem.indexOfScalar(u8, rest, ' ') orelse return null;
    const type_name = rest[0..space];
    const name = std.mem.trim(u8, rest[space + 1 ..], " \t");
    if (file.len == 0 or type_name.len == 0 or name.len == 0) return null;
    if (std.mem.indexOfScalar(u8, name, ' ') != null) return null;
    const kind = declaration_kind(type_name);
    const variable = std.mem.eql(u8, kind, "variable");
    return .{
        .name = name,
        .kind = kind,
        .file = file,
        .line = number,
        .type = if (variable) type_name else null,
    };
}

fn declaration_kind(type_name: []const u8) []const u8 {
    assert(type_name.len > 0);
    if (std.mem.eql(u8, type_name, "struct")) return "struct";
    if (std.mem.eql(u8, type_name, "union")) return "union";
    if (std.mem.eql(u8, type_name, "enum")) return "enum";
    return "variable";
}

fn parse_functions(
    arena: std.mem.Allocator,
    text: []const u8,
    path: []const u8,
    entries: *std.ArrayList(SymbolEntry),
) !void {
    assert(path.len > 0);
    var lines = std.mem.splitScalar(u8, text, '\n');
    while (lines.next()) |line| {
        const entry = function_entry(line, path) orelse continue;
        try entries.append(arena, entry);
    }
}

/// One `<index>: <enclosing>():<tab><line><tab><name>` line from `fcts; l`.
fn function_entry(line: []const u8, path: []const u8) ?SymbolEntry {
    const first = std.mem.indexOfScalar(u8, line, '\t') orelse return null;
    const rest = line[first + 1 ..];
    const second = std.mem.indexOfScalar(u8, rest, '\t') orelse return null;
    const number = std.fmt.parseUnsigned(u32, std.mem.trim(u8, rest[0..second], " "), 10) catch
        return null;
    const name = std.mem.trim(u8, rest[second + 1 ..], " \t");
    if (name.len == 0) return null;
    return .{ .name = name, .kind = "function", .file = path, .line = number };
}

/// Graphviz lines from `fcg`, `  caller_ -> callee_;`. Node ids carry one
/// trailing underscore that is not part of the function name.
fn parse_dot(arena: std.mem.Allocator, text: []const u8) ![]CallEdge {
    var edges: std.ArrayList(CallEdge) = .empty;
    var lines = std.mem.splitScalar(u8, text, '\n');
    while (lines.next()) |line| {
        const arrow = std.mem.indexOf(u8, line, " -> ") orelse continue;
        const rest = line[arrow + 4 ..];
        const semicolon = std.mem.indexOfScalar(u8, rest, ';') orelse continue;
        const caller = strip_node(line[0..arrow]);
        const callee = strip_node(rest[0..semicolon]);
        if (caller.len == 0 or callee.len == 0) continue;
        try edges.append(arena, .{ .caller = caller, .callee = callee });
    }
    assert(edges.items.len <= text.len);
    return edges.items;
}

fn strip_node(text: []const u8) []const u8 {
    const trimmed = std.mem.trim(u8, text, " ");
    if (std.mem.endsWith(u8, trimmed, "_")) return trimmed[0 .. trimmed.len - 1];
    return trimmed;
}

/// Parses the `context` blocks for `names`, in the order they were asked for:
///
///     a.c:3-5
///     calls:
///         a.c:4: helper()
///     is called by:
///
/// Only the `calls:` section is used; every defined caller reports its own
/// callees, so the callers section would repeat the same edges.
fn parse_context(
    arena: std.mem.Allocator,
    text: []const u8,
    names: []const []const u8,
    edges: *std.ArrayList(CallEdge),
) !void {
    assert(names.len > 0);
    const State = enum { outside, calls };
    var state: State = .outside;
    var caller: ?[]const u8 = null;
    var next: usize = 0;
    var lines = std.mem.splitScalar(u8, text, '\n');
    while (lines.next()) |line| {
        if (std.mem.eql(u8, line, "is called by:")) {
            state = .outside;
            continue;
        }
        if (std.mem.eql(u8, line, "calls:")) {
            state = if (caller != null) .calls else .outside;
            continue;
        }
        if (line.len == 0) continue;
        if (line[0] != '\t') {
            caller = if (next < names.len) names[next] else null;
            next += 1;
            state = .outside;
            continue;
        }
        if (state != .calls) continue;
        const target = callee_entry(line[1..]) orelse continue;
        try edges.append(arena, .{
            .caller = caller.?,
            .callee = target.name,
            .file = target.file,
            .line = target.line,
        });
    }
    assert(next <= names.len + 1);
}

const CallTarget = struct { name: []const u8, file: []const u8, line: u32 };

/// One `<file>:<line>: <name>()` line from a `context` block.
fn callee_entry(text: []const u8) ?CallTarget {
    const tab = std.mem.indexOfScalar(u8, text, '\t') orelse text.len;
    const head = text[0..tab];
    if (!std.mem.endsWith(u8, head, "()")) return null;
    const marker = std.mem.lastIndexOf(u8, head, ": ") orelse return null;
    const location = head[0..marker];
    const name = head[marker + 2 .. head.len - 2];
    const colon = std.mem.lastIndexOfScalar(u8, location, ':') orelse return null;
    const file = std.mem.trim(u8, location[0..colon], " ");
    const number = std.fmt.parseUnsigned(u32, location[colon + 1 ..], 10) catch return null;
    if (file.len == 0 or name.len == 0) return null;
    return .{ .name = name, .file = file, .line = number };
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

/// C++ allocation is `new` and `delete`, the C calls, the smart-pointer
/// factories and types, and standard container construction and growth. The
/// type list is matched after `std ::` because `string` has no `<...>`. The
/// names are distinct so each pattern keeps its own JSON type: the engine
/// renames a repeated `pe` name, and the rename would hide an earlier rule.
/// A declaration may allocate nothing until it grows; this is the review list,
/// not a lifetime proof.
const cpp_rules =
    "# Zibra default C++ review candidates (MCP built-in subset).\n" ++
    "pe allocation_new: new\n" ++
    "ps json allocation_new\n" ++
    "pe allocation_delete: ^= delete\n" ++
    "ps json allocation_delete\n" ++
    "pe allocation_call: [malloc calloc realloc free] (\n" ++
    "ps json allocation_call\n" ++
    "pe allocation_shared: [make_shared make_unique] [< (]\n" ++
    "ps json allocation_shared\n" ++
    "pe allocation_container: std s:@oper [vector string map unordered_map list] @0 (:s.txt == \"::\")\n" ++
    "ps json allocation_container\n" ++
    "pe allocation_growth: \\. [push_back emplace_back resize reserve append insert] (\n" ++
    "ps json allocation_growth\n" ++
    "pe allocation_smart: [shared_ptr unique_ptr weak_ptr] <\n" ++
    "ps json allocation_smart\n" ++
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
    "ps json loop_bound\n" ++
    "pe loop_bound: while [True true TRUE] loop\n" ++
    "ps json loop_bound\n" ++
    "pe allocation: ^is [new New NEW]\n" ++
    "ps json allocation\n" ++
    "pe assertion: pragma [Assert assert ASSERT]\n" ++
    "ps json assertion\n" ++
    "pe goto_flow: goto\n" ++
    "ps json goto_flow\n" ++
    "pe unchecked: [Unchecked_Conversion unchecked_conversion UNCHECKED_CONVERSION Unchecked_Deallocation unchecked_deallocation UNCHECKED_DEALLOCATION]\n" ++
    "ps json unchecked\n";

const javascript_rules =
    "# Zibra default JavaScript review candidates (MCP built-in subset).\n" ++
    "pe loop_bound: while ( [1 true] )\n" ++
    "ps json loop_bound\n" ++
    "pe loop_bound: for ( \\; \\; )\n" ++
    "ps json loop_bound\n" ++
    "pe allocation: new\n" ++
    "ps json allocation\n" ++
    "pe dynamic_call: eval (\n" ++
    "ps json dynamic_call\n" ++
    "pe loose_equality: [== !=] ^=\n" ++
    "ps json loose_equality\n";

const typescript_rules =
    "# Zibra default TypeScript review candidates (MCP built-in subset).\n" ++
    "pe loop_bound: while ( [1 true] )\n" ++
    "ps json loop_bound\n" ++
    "pe loop_bound: for ( \\; \\; )\n" ++
    "ps json loop_bound\n" ++
    "pe allocation: new\n" ++
    "ps json allocation\n" ++
    "pe dynamic_call: eval (\n" ++
    "ps json dynamic_call\n" ++
    "pe loose_equality: [== !=] ^=\n" ++
    "ps json loose_equality\n" ++
    "pe any_type: : any\n" ++
    "ps json any_type\n";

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

const kotlin_rules =
    "# Zibra default Kotlin review candidates (MCP built-in subset).\n" ++
    "pe loop_bound: while ( [1 true] )\n" ++
    "ps json loop_bound\n" ++
    "pe not_null: ! !\n" ++
    "ps json not_null\n";

const csharp_rules =
    "# Zibra default C# review candidates (MCP built-in subset).\n" ++
    "pe loop_bound: while ( [1 true] )\n" ++
    "ps json loop_bound\n" ++
    "pe async_void: async void\n" ++
    "ps json async_void\n";

const haskell_rules =
    "# Zibra default Haskell review candidates (MCP built-in subset).\n" ++
    "pe partial: [head tail init last] (\n" ++
    "ps json partial\n" ++
    "pe unsafe: [unsafePerformIO unsafeCoerce]\n" ++
    "ps json unsafe\n";

const cython_rules =
    "# Zibra default Cython review candidates (MCP built-in subset).\n" ++
    "pe loop_bound: while ( [1 true] )\n" ++
    "ps json loop_bound\n" ++
    "pe allocation: [malloc calloc realloc free] (\n" ++
    "ps json allocation\n";

const swift_rules =
    "# Zibra default Swift review candidates (MCP built-in subset).\n" ++
    "pe loop_bound: while [true 1] {\n" ++
    "ps json loop_bound\n" ++
    "pe allocation: [Array String] (\n" ++
    "ps json allocation\n" ++
    "pe manual_allocation: \\. allocate (\n" ++
    "ps json manual_allocation\n";

const d_rules =
    "# Zibra default D review candidates (MCP built-in subset).\n" ++
    "pe loop_bound: while ( [true 1] )\n" ++
    "ps json loop_bound\n" ++
    "pe allocation: [malloc calloc realloc free] (\n" ++
    "ps json allocation\n" ++
    "pe allocation: new\n" ++
    "ps json allocation\n" ++
    "pe gc_control: GC \\. [disable enable collect minimize]\n" ++
    "ps json gc_control\n";

const zig_rules =
    "# Zibra default Zig review candidates (MCP built-in subset).\n" ++
    "pe allocation: [alloc free] (\n" ++
    "ps json allocation\n" ++
    "pe loop_bound: while ( [true 1] )\n" ++
    "ps json loop_bound\n";

const odin_rules =
    "# Zibra default Odin review candidates (MCP built-in subset).\n" ++
    "pe allocation: [make new delete] (\n" ++
    "ps json allocation\n" ++
    "pe loop_bound: for {\n" ++
    "ps json loop_bound\n" ++
    "pe bounds_check: no_bounds_check\n" ++
    "ps json bounds_check\n";

const no_rules =
    "# This language has no code rules; line width is checked outside the engine.\n";

test "the registry names the supported languages exactly once" {
    try std.testing.expectEqual(@as(usize, 20), languages().len);
    // Aliases reach the registry's canonical spelling, so `cpp` still selects
    // the C++ token map after the descriptor took its language's own name.
    const cpp = language_by_name("cpp") orelse return error.MissingCpp;
    try std.testing.expectEqualStrings("c++", cpp.name);
    try std.testing.expectEqualStrings("-C++", language_flag(cpp).?);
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
    try std.testing.expect(std.mem.indexOf(u8, cpp_rules, "pe allocation_new: new\n") != null);
    try std.testing.expect(std.mem.indexOf(u8, cpp_rules, "pe allocation_delete: ^= delete\n") != null);
    try std.testing.expect(std.mem.indexOf(u8, cpp_rules, "pe allocation_shared: [make_shared make_unique] [< (]\n") != null);
    try std.testing.expect(std.mem.indexOf(u8, cpp_rules, "pe allocation_growth: \\. [push_back emplace_back resize reserve append insert] (\n") != null);
    try std.testing.expect(std.mem.indexOf(u8, javascript_rules, "ps json loop_bound") != null);
    try std.testing.expect(std.mem.indexOf(u8, typescript_rules, "ps json any_type") != null);
    try std.testing.expect(std.mem.indexOf(u8, ada_rules, "ps json loop_bound") != null);
}

test "a declarations line becomes a typed symbol entry" {
    const point = declaration_entry("a.c:4: struct point") orelse return error.Unparsed;
    try std.testing.expectEqualStrings("point", point.name);
    try std.testing.expectEqualStrings("struct", point.kind);
    try std.testing.expectEqual(@as(u32, 4), point.line);
    try std.testing.expect(point.type == null);
    const counter = declaration_entry("a.c:8: int counter") orelse return error.Unparsed;
    try std.testing.expectEqualStrings("variable", counter.kind);
    try std.testing.expectEqualStrings("int", counter.type.?);
    // Lines the engine prints for other commands are not declarations.
    try std.testing.expect(declaration_entry("  1:       helper():\t    11 \thelper") == null);
    try std.testing.expect(declaration_entry("11:") == null);
}

test "an fcts list line becomes a function entry" {
    const entry = function_entry("  2:       caller():\t    13 \tcaller", "a.c") orelse
        return error.Unparsed;
    try std.testing.expectEqualStrings("caller", entry.name);
    try std.testing.expectEqualStrings("function", entry.kind);
    try std.testing.expectEqual(@as(u32, 13), entry.line);
    try std.testing.expect(function_entry("13:", "a.c") == null);
}

test "fcg Graphviz text becomes caller and callee edges" {
    var arena_state = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena_state.deinit();
    const arena = arena_state.allocator();
    const dot = "digraph fcg {\n  xchange_ -> ctokens_;\t// :: \n  r_apply_ -> apply_;\n}\n";
    const edges = try parse_dot(arena, dot);
    try std.testing.expectEqual(@as(usize, 2), edges.len);
    try std.testing.expectEqualStrings("xchange", edges[0].caller);
    try std.testing.expectEqualStrings("ctokens", edges[0].callee);
    try std.testing.expect(edges[0].file == null);
    // The engine's `wrote:` line names the file; anything else is not ours.
    const stdout = "wrote: /tmp/cobra_dot_bABjKk (197 nodes, 315 edges)\n";
    try std.testing.expectEqualStrings("/tmp/cobra_dot_bABjKk", dot_path(stdout).?);
    try std.testing.expect(dot_path("no graph here\n") == null);
}

test "context output becomes call sites for the asked function" {
    var arena_state = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena_state.deinit();
    const arena = arena_state.allocator();
    const text = "a.c:3-5\ncalls:\n\ta.c:4: helper()\nis called by:\n\ta.c:7: main()\n";
    var edges: std.ArrayList(CallEdge) = .empty;
    try parse_context(arena, text, &.{"caller"}, &edges);
    try std.testing.expectEqual(@as(usize, 1), edges.items.len);
    try std.testing.expectEqualStrings("caller", edges.items[0].caller);
    try std.testing.expectEqualStrings("helper", edges.items[0].callee);
    try std.testing.expectEqual(@as(u32, 4), edges.items[0].line.?);
    try std.testing.expect(is_identifier("main_v2"));
    try std.testing.expect(!is_identifier("operator+"));
}
