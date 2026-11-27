// SPDX-License-Identifier: Apache-2.0

//! Zibra's one core service, transport-free.
//!
//! Every front end (LSP, MCP, web UI, CLI) builds a `Request`, calls
//! `Core.handle`, and renders the `Response` in its own transport. The core is
//! therefore the single place that knows what "analyze", "query", "symbols",
//! "call graph", "diagnostics", "review" and "command" mean; adapters only
//! translate between their wire format and these types.
//!
//! Boundaries, by construction:
//!
//!   * The core owns **no socket, no stdin, no stdout and no file watcher**.
//!     It never writes to a terminal, never reads the environment and never
//!     looks at a directory it was not told about.
//!   * The only code that touches the filesystem or spawns a process is the
//!     plugged-in `Backend`. Today that is `engine_backend.zig`, the temporary
//!     adapter marked `TODO(inline)` that runs the built engine binary. Swapping
//!     in the rewritten engine touches that file only.
//!   * The core reports per-language `Advisory` values from
//!     `src/lang/advisory.zig`; it never drops or rewrites a finding because a
//!     caveat applies.
//!
//! Memory: `Request` strings are borrowed for the duration of `handle` only.
//! Every `Response` owns its slices and must be released with
//! `Response.deinit` on the allocator given to `Core.init`. `Response.advisories`
//! points at static data and is never freed.
//!
//! Errors: `handle` returns a handled error (`Error`) for a malformed request,
//! a missing input file, an unavailable I/O backend or an engine failure. It
//! does not panic on any request a front end can construct from user input.

const std = @import("std");
const assert = std.debug.assert;
// Both `src/lang` files are canonical and shared; the core is compiled with
// `src/` as its module root (`src/front.zig` for front ends, `src/zibra.zig`
// for the source tree), so these relative imports resolve. See README.md.
const lang = @import("../lang/advisory.zig");
pub const registry = @import("../lang/registry.zig");
const engine_backend = @import("engine_backend.zig");

pub const Advisory = lang.Advisory;

/// The one language descriptor type (`src/lang/language.zig`, reached through
/// the registry). A front end that stores a file's language and the core that
/// reports its advisories therefore share a type; there is no core copy.
pub const Language = registry.Language;

/// Longest `command` script the core accepts, in bytes. Linux caps one argv
/// word at 128 KiB; the ceiling leaves room for the composed view command.
pub const script_bytes_max = 100 * 1024;

/// How a review is presented. Both modes report the same items and the same
/// advisories; `human` is meant for a person reading output, `agentic` for a
/// tool consuming structured results. The LSP flag `--mode human|agentic` maps
/// onto this type.
pub const Mode = enum { human, agentic };

/// Severity of one `Diagnostic`, in the order engines usually rank them.
pub const Severity = enum { err, warning, note };

/// The Tk GUI's View.. entries (`changeformat 0..3`). `none` appends no view
/// command, which is what a `command` script that already ends in `dp <set>`
/// or `ps json <set>` needs.
pub const View = enum {
    none,
    tokens,
    context,
    marked,
    json,

    /// Accepts the API spellings `tokens`, `context`, `marked`, `json` and the
    /// script spelling `raw` (the old web enum), nothing else.
    pub fn parse(text: []const u8) ?View {
        assert(text.len <= 64);
        if (std.mem.eql(u8, text, "raw")) return .none;
        const found = std.meta.stringToEnum(View, text) orelse return null;
        if (found == .none) return null;
        return found;
    }
};

/// The view command appended to a `command` script, exactly as the GUI's
/// `changeformat 0..3` selects it. Empty for `none`.
pub fn viewCommands(view: View) []const u8 {
    assert(@backingInt(view) < @typeInfo(View).@"enum".field_names.len);
    return switch (view) {
        // View.. Tokens:  changeformat 0 -> mode tok + default command `l`
        .tokens => "mode tok; l",
        // View.. Context: changeformat 1 -> json_format off, mode src, `d`
        .context => "json_format off; mode src; d",
        // View.. Marked:  changeformat 2 -> mode pre + default command `p`
        .marked => "mode pre; p",
        // View.. JSON:    changeformat 3 -> `json` over the same marks
        .json => "json",
        .none => "",
    };
}

/// One result. The scaffold passes backend output through verbatim; positions
/// and rule identities become structured fields when the engine is inlined.
pub const Item = struct {
    /// The backend's output for this item, verbatim: one JSON object for
    /// `-json` requests (`analyze`, `review`), one line for the text requests.
    /// Whitespace *between* records is not part of any item.
    text: []const u8,
};

pub const Diagnostic = struct {
    severity: Severity = .err,
    /// One line of backend diagnostics, trimmed.
    message: []const u8,
};

pub const Response = struct {
    items: []const Item,
    diagnostics: []const Diagnostic,
    /// The engine's stdout and stderr verbatim. `items` and `diagnostics` are
    /// derived views of these bytes; an adapter that renders or re-parses the
    /// output (the web UI) keeps the exact text, blank lines and indentation
    /// included. Both slices are always owned by the response.
    stdout: []const u8,
    stderr: []const u8,
    /// The engine's exit status for this request, propagated unchanged.
    exit_status: u8,
    /// How many bytes the engine wrote to stderr. `diagnostics` keeps the
    /// non-empty lines only, so an adapter that treats *any* stderr output as a
    /// failure (the language server always has) reads this instead of counting
    /// diagnostics: a lone newline is not a diagnostic, but it is output.
    /// Always `stderr.len`.
    stderr_bytes: usize,
    /// Advisories for the language the request named; static, never freed.
    advisories: []const Advisory,

    pub fn deinit(response: *const Response, gpa: std.mem.Allocator) void {
        assert(response.stderr_bytes == response.stderr.len);
        // Items are derived by splitting the engine output, so they can never
        // outnumber the bytes that produced them.
        assert(response.items.len <= response.stdout.len + 1);
        assert(response.diagnostics.len <= response.stderr.len + 1);
        for (response.items) |item| gpa.free(item.text);
        for (response.diagnostics) |diagnostic| gpa.free(diagnostic.message);
        gpa.free(response.items);
        gpa.free(response.diagnostics);
        gpa.free(response.stdout);
        gpa.free(response.stderr);
    }
};

/// One Cobra command script over one file in one engine session (the GUI's
/// command window), with an optional `changeformat` view appended.
pub const Command = struct {
    path: []const u8,
    /// The commands that produce the marks, e.g. `pe int main`.
    script: []const u8,
    view: View = .none,
    /// Language spelling, e.g. "java"; selects the engine token map.
    language: ?[]const u8 = null,
};

/// The core's request vocabulary. Field names and shapes follow the
/// restructure plan; adapters add nothing to it.
pub const Request = union(enum) {
    /// Run the named rule scripts over one file. Exactly one rule script is
    /// supported by the temporary backend; see `README.md`.
    analyze: struct {
        path: []const u8,
        /// Language spelling, e.g. "java" or "c++"; null lets the engine
        /// decide from its defaults.
        language: ?[]const u8 = null,
        rules: []const []const u8,
        /// The engine's token-map flag, e.g. `-C++`, when the front end chose
        /// it from a path the engine will not see: the language server copies
        /// the document to `input.c`, so only it knows the real extension.
        flag: ?[]const u8 = null,
    },
    /// Pattern-expression query over one or more files.
    query: struct { expression: []const u8, paths: []const []const u8 },
    /// Identifier-to-declaration links for one file.
    symbols: struct { path: []const u8 },
    /// Function call graph, optionally rooted at one path; null means the
    /// configured working directory.
    call_graph: struct { root: ?[]const u8 = null },
    /// Engine diagnostics for one file.
    diagnostics: struct { path: []const u8 },
    /// Review one or more files with the configured review script.
    review: struct { paths: []const []const u8, mode: Mode = .human },
    /// Run one Cobra command script in one engine session over one file, as the
    /// Tk GUI's command window does, with an optional `changeformat` view
    /// appended. The web UI's Tokens/Context/Marked/JSON views and pattern-set
    /// scripts are this variant; the script text is Cobra commands, never argv.
    command: Command,

    /// The language the request names, if any. Requests that name none are
    /// left to the engine's defaults and report no advisories.
    pub fn language(request: Request) ?[]const u8 {
        assert(@backingInt(request) < @typeInfo(Request).@"union".field_names.len);
        return switch (request) {
            .analyze => |analyze| analyze.language,
            .command => |command| command.language,
            else => null,
        };
    }
};

/// What the core needs from its front end. Strings are borrowed, except where
/// noted. `io` is null in tests that inject a backend; the engine backend then
/// returns `error.IoUnavailable` instead of spawning.
pub const Config = struct {
    /// Path to the engine executable used by the temporary backend.
    engine_path: []const u8 = "zibra",
    /// Rule script `review` runs. Resolved by the engine (cwd or `C_BASE`);
    /// the core does not look it up.
    review_script: []const u8 = "rules/main/tiger_style.cobra",
    /// Working directory for engine invocations; null inherits the caller's.
    cwd: ?[]const u8 = null,
    /// Environment for the engine; null inherits the caller's. The engine
    /// reads `C_BASE`, so adapters that serve reviews pass it here.
    environ: ?*const std.process.Environ.Map = null,
    /// I/O implementation used to spawn the engine. `null` in tests.
    io: ?std.Io = null,
    /// Byte ceilings for one engine invocation.
    stdout_limit: usize = 64 * 1024 * 1024,
    stderr_limit: usize = 64 * 1024,
    /// Wall-clock ceiling per engine invocation; 0 means no timeout.
    timeout_seconds: u64 = 10,
    /// Ceiling on items and diagnostics kept from one invocation.
    item_max: usize = 16384,
};

/// The seam between the core and an engine implementation. Implementations
/// own their `context`; the core only borrows it.
pub const Backend = struct {
    context: *anyopaque,
    /// Runs one request on one thread. `config` is the core's copy.
    run: *const fn (
        context: *anyopaque,
        gpa: std.mem.Allocator,
        config: *const Config,
        request: Request,
    ) BackendError!Outcome,
};

/// Failure modes a backend may report. Request-shape mistakes are caught by
/// the core before a backend is called.
pub const BackendError = error{
    OutOfMemory,
    /// The backend needs I/O the front end did not provide.
    IoUnavailable,
    /// An input path or the engine executable is missing.
    FileNotFound,
    /// The engine could not be started or waited for.
    EngineFailed,
    /// The engine produced more output than `Config` allows.
    EngineOutputTooLong,
};

/// Every error `Core.handle` returns.
pub const Error = BackendError || error{
    MissingPath,
    MissingPaths,
    MissingExpression,
    MissingScript,
    MissingRules,
    MultipleRules,
    InvalidPath,
    InvalidScript,
    InvalidConfig,
    ItemLimitExceeded,
    /// A `-json` request's output was not a stream of JSON objects. The engine
    /// is asked for `-json` only for `analyze` and `review`; anything outside
    /// `{...}` records (other than whitespace and the separating commas) is
    /// reported instead of being passed on as a fragment.
    InvalidOutput,
};

/// Raw engine result as returned by a backend.
pub const Outcome = struct {
    stdout: []const u8,
    stderr: []const u8,
    exit_status: u8,
    /// True when the backend allocated `stdout`/`stderr` with the core's
    /// allocator and hands ownership over. False for borrowed bytes.
    owns_output: bool = false,

    pub fn deinit(outcome: *const Outcome, gpa: std.mem.Allocator) void {
        assert(outcome.stdout.len <= 64 * 1024 * 1024);
        assert(outcome.stderr.len <= 64 * 1024 * 1024);
        if (!outcome.owns_output) return;
        gpa.free(outcome.stdout);
        gpa.free(outcome.stderr);
    }
};

pub const Core = struct {
    gpa: std.mem.Allocator,
    config: Config,
    backend: Backend,

    /// The production core: the temporary engine backend, replaced by the
    /// inlined engine without changing this signature.
    pub fn init(gpa: std.mem.Allocator, config: *const Config) !Core {
        if (config.engine_path.len == 0) return error.InvalidConfig;
        if (config.item_max == 0) return error.InvalidConfig;
        const core = Core{
            .gpa = gpa,
            .config = config.*,
            .backend = engine_backend.backend(),
        };
        assert(core.config.engine_path.len > 0);
        return core;
    }

    /// Test seam: the same core over a caller-supplied backend, so tests need
    /// no engine binary and no I/O.
    pub fn init_with_backend(
        gpa: std.mem.Allocator,
        config: *const Config,
        backend: Backend,
    ) Core {
        const core = Core{ .gpa = gpa, .config = config.*, .backend = backend };
        // The injected backend is the one this core will call.
        assert(core.backend.run == backend.run);
        return core;
    }

    /// The single entry point. Validates the request, runs it through the
    /// backend, and returns owned results. Never panics on adapter input.
    pub fn handle(core: *Core, request: Request) Error!Response {
        try validate(request);
        var outcome = try core.backend.run(
            core.backend.context,
            core.gpa,
            &core.config,
            request,
        );
        defer outcome.deinit(core.gpa);
        const language_advisories: []const Advisory = if (request.language()) |language|
            core.advisories(language)
        else
            &.{};
        // The verbatim bytes are duplicated first: every result below must be
        // freeable from the same allocator the caller hands `deinit`.
        const stdout = try core.gpa.dupe(u8, outcome.stdout);
        errdefer core.gpa.free(stdout);
        const stderr = try core.gpa.dupe(u8, outcome.stderr);
        errdefer core.gpa.free(stderr);
        var items: std.ArrayList(Item) = .empty;
        errdefer {
            for (items.items) |item| core.gpa.free(item.text);
            items.deinit(core.gpa);
        }
        var diagnostics: std.ArrayList(Diagnostic) = .empty;
        errdefer {
            for (diagnostics.items) |diagnostic| core.gpa.free(diagnostic.message);
            diagnostics.deinit(core.gpa);
        }
        try append_output(core.gpa, &items, outcome.stdout, core.config.item_max, request);
        try append_diagnostics(core.gpa, &diagnostics, outcome.stderr, core.config.item_max);
        assert(items.items.len <= core.config.item_max);
        const owned_items = try items.toOwnedSlice(core.gpa);
        errdefer free_items(core.gpa, owned_items);
        assert(owned_items.len <= core.config.item_max);
        const owned_diagnostics = try diagnostics.toOwnedSlice(core.gpa);
        return .{
            .items = owned_items,
            .diagnostics = owned_diagnostics,
            .stdout = stdout,
            .stderr = stderr,
            .exit_status = outcome.exit_status,
            .stderr_bytes = stderr.len,
            .advisories = language_advisories,
        };
    }

    /// Advisories for a language spelling, for adapters that enumerate
    /// metadata. Static data; empty for an unknown language.
    pub fn advisories(core: *const Core, language: []const u8) []const Advisory {
        assert(core.config.item_max > 0);
        assert(language.len <= 64);
        return lang.for_language(language);
    }

    pub fn deinit(core: *Core) void {
        assert(core.config.item_max > 0);
        // Results belong to the caller and nothing is retained between
        // requests, so the core holds no memory to release today. The method
        // exists so that the inlined engine can own state without changing
        // any adapter.
    }
};

fn validate(request: Request) Error!void {
    switch (request) {
        .analyze => |analyze| {
            try require_path(analyze.path);
            // The temporary engine takes one `-f` script per invocation; a
            // second one would silently replace the first.
            if (analyze.rules.len == 0) return error.MissingRules;
            if (analyze.rules.len > 1) return error.MultipleRules;
            for (analyze.rules) |rule| try require_path(rule);
            // `engine_backend.argv` builds `-f` from exactly one script.
            assert(analyze.rules.len == 1);
            // A front end may name the engine's token-map flag when the path
            // the engine sees is not the path the user opened.
            if (analyze.flag) |flag| try require_flag(flag);
        },
        .query => |query| {
            if (query.expression.len == 0) return error.MissingExpression;
            try require_paths(query.paths);
            assert(query.paths.len > 0);
        },
        .symbols => |symbols| try require_path(symbols.path),
        .diagnostics => |diagnostics| try require_path(diagnostics.path),
        .call_graph => |call_graph| {
            if (call_graph.root) |root| try require_path(root);
        },
        .review => |review| {
            try require_paths(review.paths);
            assert(review.paths.len > 0);
        },
        .command => |command| {
            try require_path(command.path);
            if (command.script.len == 0) return error.MissingScript;
            try require_script(command.script);
        },
    }
}

fn require_path(path: []const u8) Error!void {
    if (path.len == 0) return error.MissingPath;
    // An embedded NUL cannot travel through argv, and a path beyond the
    // platform limit cannot be opened; both are request errors, not something
    // the engine should be asked to interpret.
    if (std.mem.indexOfScalar(u8, path, 0) != null) return error.InvalidPath;
    if (path.len >= std.fs.max_path_bytes) return error.InvalidPath;
    assert(path.len > 0);
}

fn require_paths(paths: []const []const u8) Error!void {
    if (paths.len == 0) return error.MissingPaths;
    for (paths) |path| try require_path(path);
    assert(paths.len > 0);
}

/// The script travels as one argv word. It cannot carry a NUL, and a script
/// beyond `script_bytes_max` cannot be executed by any supported platform.
fn require_script(script: []const u8) Error!void {
    assert(script.len > 0);
    if (std.mem.indexOfScalar(u8, script, 0) != null) return error.InvalidScript;
    if (script.len > script_bytes_max) return error.InvalidScript;
    assert(script.len <= script_bytes_max);
}

/// A token-map flag is one argv word: `-` and a name the engine accepts. A
/// value the engine would read as a path, or that carries whitespace or a NUL,
/// is a configuration mistake, not something to pass on.
fn require_flag(flag: []const u8) Error!void {
    if (flag.len < 2 or flag[0] != '-') return error.InvalidConfig;
    for (flag) |byte| {
        if (std.ascii.isWhitespace(byte) or byte == 0) return error.InvalidConfig;
    }
}

fn append_lines(
    gpa: std.mem.Allocator,
    items: *std.ArrayList(Item),
    bytes: []const u8,
    limit: usize,
) Error!void {
    var lines = std.mem.splitScalar(u8, bytes, '\n');
    while (lines.next()) |raw| {
        const line = std.mem.trim(u8, raw, " \t\r");
        if (line.len == 0) continue;
        if (items.items.len >= limit) return error.ItemLimitExceeded;
        try items.append(gpa, .{ .text = try gpa.dupe(u8, line) });
    }
    assert(items.items.len <= limit);
}

/// The requests whose backend invocation carries `-json` (`engine_backend.argv`
/// is the table). Only those produce records rather than lines.
fn is_json(request: Request) bool {
    return switch (request) {
        .analyze, .review => true,
        else => false,
    };
}

fn append_output(
    gpa: std.mem.Allocator,
    items: *std.ArrayList(Item),
    bytes: []const u8,
    limit: usize,
    request: Request,
) Error!void {
    if (is_json(request)) return append_records(gpa, items, bytes, limit);
    return append_lines(gpa, items, bytes, limit);
}

/// Splits the engine's `-json` output into one item per record.
///
/// Cobra prints a record over several lines and separates records with commas,
/// so splitting on lines would cut objects in half and hand an adapter JSON
/// fragments. This scanner tracks quoting and bracketing the way a JSON reader
/// would, keeps each `{...}` record byte for byte, and rejects a stream that is
/// not a sequence of records rather than passing a fragment on as an item.
fn append_records(
    gpa: std.mem.Allocator,
    items: *std.ArrayList(Item),
    bytes: []const u8,
    limit: usize,
) Error!void {
    var start: ?usize = null;
    var quoted = false;
    var escaped = false;
    for (bytes, 0..) |byte, offset| {
        if (quoted) {
            if (escaped) {
                escaped = false;
            } else if (byte == '\\') {
                escaped = true;
            } else if (byte == '"') {
                quoted = false;
            }
            continue;
        }
        switch (byte) {
            '"' => quoted = true,
            '{' => {
                // Records never nest: without a `}` between them, a second `{`
                // is a second record the engine did not separate.
                if (start != null) return error.InvalidOutput;
                start = offset;
            },
            '}' => {
                const first = start orelse return error.InvalidOutput;
                if (items.items.len >= limit) return error.ItemLimitExceeded;
                try items.append(gpa, .{
                    .text = try gpa.dupe(u8, bytes[first .. offset + 1]),
                });
                start = null;
            },
            else => {
                if (start != null) continue;
                if (std.ascii.isWhitespace(byte) or byte == ',') continue;
                return error.InvalidOutput;
            },
        }
    }
    if (start != null or quoted) return error.InvalidOutput;
    assert(items.items.len <= limit);
}

fn append_diagnostics(
    gpa: std.mem.Allocator,
    diagnostics: *std.ArrayList(Diagnostic),
    bytes: []const u8,
    limit: usize,
) BackendError!void {
    var lines = std.mem.splitScalar(u8, bytes, '\n');
    while (lines.next()) |raw| {
        const line = std.mem.trim(u8, raw, " \t\r");
        if (line.len == 0) continue;
        if (diagnostics.items.len >= limit) return error.EngineOutputTooLong;
        try diagnostics.append(gpa, .{
            .severity = severity(line),
            .message = try gpa.dupe(u8, line),
        });
    }
    assert(diagnostics.items.len <= limit);
}

/// The engine prefixes its messages with the class; anything else is a note.
fn severity(line: []const u8) Severity {
    // Callers pass lines that `append_diagnostics` already trimmed.
    assert(line.len > 0);
    if (std.mem.startsWith(u8, line, "error")) return .err;
    if (std.mem.startsWith(u8, line, "warning")) return .warning;
    return .note;
}

fn free_items(gpa: std.mem.Allocator, items: []const Item) void {
    for (items) |item| gpa.free(item.text);
    gpa.free(items);
}

/// Present only so `zig build-exe src/core/core.zig` can compile the contract
/// on its own, as the gate in `README.md` requires. Front ends import the core
/// as a module and never use this entry point; it deliberately does no I/O.
pub fn main() void {}
