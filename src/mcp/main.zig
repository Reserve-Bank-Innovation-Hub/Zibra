// SPDX-License-Identifier: Apache-2.0
//! Zibra MCP server: JSON-RPC 2.0 over stdio, newline-delimited.
//!
//! Implements the MCP methods `initialize`, `ping`, `tools/list`, `tools/call`,
//! `resources/list` and `resources/read`. Every capability is one tool; the
//! per-file analysis snapshots are one resource per analyzed path
//! (`zibra://analysis/<path>`). `engine.zig` is the only file that talks to the
//! analysis engine, so swapping the shelled-out binary for `src/core` does not
//! touch this adapter.
//!
//! Usage: `zibra-mcp [--engine PATH]`; the engine defaults to
//! `./zig-out/bin/zibra`.

const std = @import("std");
const assert = std.debug.assert;
const jsonrpc = @import("../stdx/jsonrpc.zig");
const engine = @import("engine.zig");

pub const name = "zibra";
pub const version = "0.1.0";

/// Newest protocol revision this server implements. `initialize` echoes the
/// client's version when it is one of `protocol_versions`, as MCP requires,
/// and otherwise answers with this one.
pub const latest_protocol_version = "2025-06-18";
const protocol_versions = [_][]const u8{ "2024-11-05", "2025-03-26", "2025-06-18" };

const instructions =
    "Zibra reviews source code against Tiger Style. Use tools/list for the " ++
    "available checks, analyze or review to run them, and resources/list for " ++
    "the analysis snapshots cached from earlier calls.";

const analysis_uri_prefix = "zibra://analysis/";
/// One line of stdio input; a longer message is rejected, not truncated.
const line_bytes_max = 1024 * 1024;
const argv_max = 64;

pub fn main(init: std.process.Init) !void {
    const argument_allocator = init.arena.allocator();
    const args = try init.minimal.args.toSlice(argument_allocator);
    assert(args.len >= 1);
    return run(init, args[1..]);
}

/// Serve MCP over stdio using an explicit argument list (the arguments after
/// the program name). `zibra mcp` reaches this through the CLI, which has
/// already consumed the `mcp` word, so the standalone `zibra-mcp` binary and
/// the subcommand share one implementation.
pub fn run(init: std.process.Init, args: []const []const u8) !void {
    assert(args.len <= argv_max);
    if (args.len > argv_max) return error.TooManyArguments;
    var options: Options = .{};
    options.parse(args) catch {
        // A bad argument is a usage error, not a crash report.
        try std.Io.File.stderr().writeStreamingAll(
            init.io,
            "zibra-mcp: invalid arguments; run `zibra-mcp --help`\n",
        );
        std.process.exit(2);
    };
    if (options.help) {
        try std.Io.File.stdout().writeStreamingAll(
            init.io,
            "zibra-mcp [--engine PATH]\n" ++
                "  MCP server over stdio. --engine selects the analysis binary\n" ++
                "  (default: " ++ engine.default_path ++ ").\n",
        );
        return;
    }
    var server = try Server.init(init.gpa, init.io, .{
        .engine_path = options.engine,
        .temporary_directory = init.environ_map.get("TMPDIR"),
    });
    defer server.deinit();
    try server.serve();
}

pub const Options = struct {
    engine: ?[]const u8 = null,
    help: bool = false,

    fn parse(options: *Options, args: []const []const u8) !void {
        var index: usize = 0;
        while (index < args.len) : (index += 1) {
            const argument = args[index];
            if (std.mem.eql(u8, argument, "--help") or std.mem.eql(u8, argument, "-h")) {
                options.help = true;
            } else if (std.mem.eql(u8, argument, "--engine")) {
                index += 1;
                if (index == args.len) return error.MissingOptionValue;
                options.engine = args[index];
            } else if (std.mem.startsWith(u8, argument, "--engine=")) {
                options.engine = argument["--engine=".len..];
            } else return error.UnknownOption;
        }
        // An empty `--engine=` must be a usage error, never a panic.
        if (options.engine) |path| {
            if (path.len == 0) return error.InvalidEnginePath;
        }
    }
};

pub const ToolOutcome = struct {
    text: []const u8,
    is_error: bool = false,
};

pub const Server = struct {
    allocator: std.mem.Allocator,
    io: std.Io,
    engine: engine.Engine,
    /// `zibra://analysis/<path>` to the last analysis text; both owned.
    snapshots: std.StringHashMap([]const u8),
    /// Reserved working memory for one stdio line.
    line: []u8,

    pub const Config = struct {
        /// Analysis engine binary; null selects `engine.default_path`.
        engine_path: ?[]const u8 = null,
        temporary_directory: ?[]const u8 = null,
    };

    pub fn init(allocator: std.mem.Allocator, io: std.Io, options: Config) !Server {
        const line = try allocator.alloc(u8, line_bytes_max);
        errdefer allocator.free(line);
        assert(line.len == line_bytes_max);
        return .{
            .allocator = allocator,
            .io = io,
            .engine = try engine.Engine.init(allocator, io, .{
                .path = options.engine_path,
                .temporary_directory = options.temporary_directory,
            }),
            .snapshots = std.StringHashMap([]const u8).init(allocator),
            .line = line,
        };
    }

    pub fn deinit(server: *Server) void {
        assert(server.line.len > 0);
        var iterator = server.snapshots.iterator();
        var count: usize = 0;
        while (iterator.next()) |entry| {
            server.allocator.free(entry.key_ptr.*);
            server.allocator.free(entry.value_ptr.*);
            count += 1;
        }
        assert(count == server.snapshots.count());
        server.snapshots.deinit();
        server.engine.deinit();
        server.allocator.free(server.line);
    }

    /// Reads newline-delimited requests until end of input and answers each.
    pub fn serve(server: *Server) !void {
        assert(server.line.len >= 4096);
        var reader = std.Io.File.stdin().readerStreaming(server.io, server.line);
        var buffer: [16 * 1024]u8 = undefined;
        var writer = std.Io.File.stdout().writer(server.io, &buffer);
        const out = &writer.interface;
        while (true) {
            const message = (try jsonrpc.read_message(&reader.interface)) orelse break;
            try server.handle_message(message, out);
            try out.flush();
        }
    }

    /// Handles one message and writes at most one response line to `out`.
    /// Notifications (an absent `id`) are accepted and need no state change.
    pub fn handle_message(server: *Server, bytes: []const u8, out: *std.Io.Writer) !void {
        if (bytes.len == 0) return error.EmptyMessage;
        assert(bytes.len <= jsonrpc.message_bytes_max);
        var arena_state = std.heap.ArenaAllocator.init(server.allocator);
        defer arena_state.deinit();
        const arena = arena_state.allocator();
        const parsed = jsonrpc.parse_request(arena, bytes) catch |err| {
            return server.write_parse_failure(out, err);
        };
        if (!parsed.id_present) return;
        server.dispatch(arena, parsed.request, out) catch |err| {
            return server.write_failure(out, parsed.request.id, err);
        };
    }

    fn dispatch(
        server: *Server,
        arena: std.mem.Allocator,
        request: jsonrpc.Request,
        out: *std.Io.Writer,
    ) !void {
        const method = request.method;
        const id = request.id;
        assert(method.len > 0);
        if (std.mem.eql(u8, method, "initialize")) {
            return server.initialize(id, request.params, out);
        }
        if (std.mem.eql(u8, method, "ping")) {
            return jsonrpc.write_result(out, id, jsonrpc.empty_object);
        }
        if (std.mem.eql(u8, method, "tools/list")) {
            return jsonrpc.write_result(out, id, try tools_value(arena));
        }
        if (std.mem.eql(u8, method, "tools/call")) {
            return server.tools_call(arena, id, request.params, out);
        }
        if (std.mem.eql(u8, method, "resources/list")) {
            return server.resources_list(arena, id, out);
        }
        if (std.mem.eql(u8, method, "resources/read")) {
            return server.resources_read(arena, id, request.params, out);
        }
        return error.MethodNotFound;
    }

    fn initialize(
        server: *Server,
        id: ?jsonrpc.Id,
        params: std.json.Value,
        out: *std.Io.Writer,
    ) !void {
        _ = server;
        var protocol: []const u8 = latest_protocol_version;
        if (params == .object) {
            if (params.object.get("protocolVersion")) |value| {
                if (value == .string and supported_protocol(value.string)) protocol = value.string;
            }
        }
        assert(params == .null or params == .object);
        assert(protocol.len > 0);
        try jsonrpc.write_result(out, id, .{
            .protocolVersion = protocol,
            .capabilities = .{
                .tools = jsonrpc.empty_object,
                .resources = .{ .subscribe = false, .listChanged = false },
            },
            .serverInfo = .{ .name = name, .version = version },
            .instructions = instructions,
        });
    }

    fn tools_call(
        server: *Server,
        arena: std.mem.Allocator,
        id: ?jsonrpc.Id,
        params: std.json.Value,
        out: *std.Io.Writer,
    ) !void {
        assert(params == .null or params == .object);
        const tool_name = (try string_argument(params, "name")) orelse return error.InvalidParams;
        assert(tool_name.len > 0);
        const arguments = if (params == .object)
            params.object.get("arguments") orelse std.json.Value.null
        else
            std.json.Value.null;
        const tool_outcome = try server.invoke_tool(arena, tool_name, arguments);
        assert(tool_outcome.text.len > 0 or tool_outcome.is_error);
        try jsonrpc.write_result(out, id, .{
            .content = try content_value(arena, tool_outcome),
            .isError = tool_outcome.is_error,
        });
    }

    fn invoke_tool(
        server: *Server,
        arena: std.mem.Allocator,
        tool_name: []const u8,
        arguments: std.json.Value,
    ) !ToolOutcome {
        assert(tool_name.len > 0);
        if (std.mem.eql(u8, tool_name, "analyze")) {
            return server.analyze_tool(arena, arguments);
        }
        if (std.mem.eql(u8, tool_name, "diagnostics")) {
            return server.diagnostics_tool(arena, arguments);
        }
        if (std.mem.eql(u8, tool_name, "review")) {
            return server.review_tool(arena, arguments);
        }
        if (std.mem.eql(u8, tool_name, "query")) {
            return server.query_tool(arena, arguments);
        }
        if (std.mem.eql(u8, tool_name, "symbols")) {
            return server.symbols_tool(arena, arguments);
        }
        if (std.mem.eql(u8, tool_name, "call_graph")) {
            return server.call_graph_tool(arena, arguments);
        }
        if (std.mem.eql(u8, tool_name, "list_languages")) return list_languages(arena);
        return error.UnknownTool;
    }

    fn analyze_tool(
        server: *Server,
        arena: std.mem.Allocator,
        arguments: std.json.Value,
    ) !ToolOutcome {
        assert(arguments != .array);
        const request: engine.Request = .{ .analyze = .{
            .path = try required_string(arguments, "path"),
            .language = try string_argument(arguments, "language"),
            .rules = try string_argument(arguments, "rules"),
        } };
        return server.run_engine(arena, request);
    }

    fn diagnostics_tool(
        server: *Server,
        arena: std.mem.Allocator,
        arguments: std.json.Value,
    ) !ToolOutcome {
        assert(arguments != .array);
        const request: engine.Request = .{ .diagnostics = .{
            .path = try required_string(arguments, "path"),
            .language = try string_argument(arguments, "language"),
        } };
        return server.run_engine(arena, request);
    }

    fn review_tool(
        server: *Server,
        arena: std.mem.Allocator,
        arguments: std.json.Value,
    ) !ToolOutcome {
        assert(arguments != .array);
        const paths = try string_array_argument(arena, arguments, "paths");
        if (paths.len == 0) return error.InvalidParams;
        const request: engine.Request = .{ .review = .{
            .paths = paths,
            .language = try string_argument(arguments, "language"),
        } };
        return server.run_engine(arena, request);
    }

    fn query_tool(
        server: *Server,
        arena: std.mem.Allocator,
        arguments: std.json.Value,
    ) !ToolOutcome {
        assert(arguments != .array);
        const paths = try string_array_argument(arena, arguments, "paths");
        if (paths.len == 0) return error.InvalidParams;
        const request: engine.Request = .{ .query = .{
            .expression = try required_string(arguments, "expression"),
            .paths = paths,
            .language = try string_argument(arguments, "language"),
        } };
        return server.run_engine(arena, request);
    }

    fn symbols_tool(
        server: *Server,
        arena: std.mem.Allocator,
        arguments: std.json.Value,
    ) !ToolOutcome {
        assert(arguments != .array);
        const request: engine.Request = .{ .symbols = .{
            .path = try required_string(arguments, "path"),
        } };
        return server.run_engine(arena, request);
    }

    fn call_graph_tool(
        server: *Server,
        arena: std.mem.Allocator,
        arguments: std.json.Value,
    ) !ToolOutcome {
        assert(arguments != .array);
        const request: engine.Request = .{ .call_graph = .{
            .root = try string_argument(arguments, "root"),
        } };
        return server.run_engine(arena, request);
    }

    /// Runs one engine request. Engine failures become an `isError` result, as
    /// MCP separates tool execution errors from protocol errors.
    fn run_engine(server: *Server, arena: std.mem.Allocator, request: engine.Request) !ToolOutcome {
        assert(server.engine.path.len > 0);
        const reply = server.engine.handle(arena, request) catch |err| {
            return .{ .text = try failure_text(arena, server.engine.path, err), .is_error = true };
        };
        try server.remember(reply.files);
        return outcome(arena, reply);
    }

    /// Caches one snapshot per analyzed file; memory is owned by the server.
    fn remember(server: *Server, files: []const engine.FileReply) !void {
        for (files) |file| {
            assert(file.path.len > 0);
            const uri = try analysis_uri(server.allocator, file.path);
            errdefer server.allocator.free(uri);
            const text = try server.allocator.dupe(u8, file.text);
            errdefer server.allocator.free(text);
            const entry = try server.snapshots.getOrPut(uri);
            if (entry.found_existing) {
                server.allocator.free(entry.key_ptr.*);
                server.allocator.free(entry.value_ptr.*);
            }
            entry.key_ptr.* = uri;
            entry.value_ptr.* = text;
        }
    }

    fn resources_list(
        server: *Server,
        arena: std.mem.Allocator,
        id: ?jsonrpc.Id,
        out: *std.Io.Writer,
    ) !void {
        var list = json_array(arena);
        var iterator = server.snapshots.iterator();
        while (iterator.next()) |entry| {
            var resource = json_object();
            try put_string(arena, &resource, "uri", entry.key_ptr.*);
            try put_string(arena, &resource, "name", entry.key_ptr.*[analysis_uri_prefix.len..]);
            try put_string(arena, &resource, "mimeType", "application/json");
            try put_string(arena, &resource, "description", "Last analysis snapshot.");
            try list.array.append(resource);
        }
        var result = json_object();
        try put(arena, &result, "resources", list);
        assert(result.object.count() == 1);
        try jsonrpc.write_result(out, id, result);
    }

    fn resources_read(
        server: *Server,
        arena: std.mem.Allocator,
        id: ?jsonrpc.Id,
        params: std.json.Value,
        out: *std.Io.Writer,
    ) !void {
        const uri = try required_string(params, "uri");
        const text = try server.snapshot(arena, uri);
        var contents = json_array(arena);
        var item = json_object();
        try put_string(arena, &item, "uri", uri);
        try put_string(arena, &item, "mimeType", "application/json");
        try put_string(arena, &item, "text", text);
        try contents.array.append(item);
        var result = json_object();
        try put(arena, &result, "contents", contents);
        assert(contents.array.items.len == 1);
        try jsonrpc.write_result(out, id, result);
    }

    /// Returns the cached snapshot, or analyzes the path now and caches it.
    fn snapshot(server: *Server, arena: std.mem.Allocator, uri: []const u8) ![]const u8 {
        // A URI outside the scheme is `error.ResourceNotFound`, never a panic.
        if (server.snapshots.get(uri)) |text| return text;
        const path = try analysis_path(arena, uri);
        const reply = server.engine.handle(arena, .{
            .diagnostics = .{ .path = path },
        }) catch return error.EngineUnavailable;
        try server.remember(reply.files);
        if (reply.status != 0) return error.EngineUnavailable;
        return server.snapshots.get(uri) orelse reply.text;
    }

    fn write_parse_failure(server: *Server, out: *std.Io.Writer, err: jsonrpc.ParseError) !void {
        _ = server;
        assert(err != error.OutOfMemory);
        switch (err) {
            error.OutOfMemory => return error.OutOfMemory,
            error.SyntaxError => try jsonrpc.write_error(out, null, .{
                .code = .parse_error,
                .message = "Parse error: the message is not valid JSON",
            }),
            error.InvalidRequest => try jsonrpc.write_error(out, null, .{
                .code = .invalid_request,
                .message = "Invalid Request: expected a JSON-RPC 2.0 object",
            }),
        }
    }

    fn write_failure(server: *Server, out: *std.Io.Writer, id: ?jsonrpc.Id, err: anyerror) !void {
        _ = server;
        const failure: jsonrpc.Error = switch (err) {
            error.MethodNotFound => .{ .code = .method_not_found, .message = "Method not found" },
            error.UnknownTool => .{ .code = .invalid_params, .message = "Unknown tool" },
            error.InvalidParams => .{ .code = .invalid_params, .message = "Invalid params" },
            error.ResourceNotFound => .{
                .code = .resource_not_found,
                .message = "Resource not found",
            },
            error.EngineUnavailable => .{
                .code = .internal_error,
                .message = "The analysis engine is unavailable",
            },
            else => .{ .code = .internal_error, .message = @errorName(err) },
        };
        assert(failure.message.len > 0);
        try jsonrpc.write_error(out, id, failure);
    }
};

fn supported_protocol(version_text: []const u8) bool {
    assert(version_text.len > 0);
    assert(protocol_versions.len > 0);
    for (protocol_versions) |candidate| {
        if (std.mem.eql(u8, candidate, version_text)) return true;
    }
    return false;
}

fn outcome(arena: std.mem.Allocator, reply: engine.Reply) !ToolOutcome {
    const body = if (reply.text.len > 0) reply.text else "No findings.";
    if (reply.status == 0 and reply.diagnostic.len == 0) return .{ .text = body };
    const separator = if (reply.diagnostic.len > 0) "\nengine stderr:\n" else "";
    const text = try std.fmt.allocPrint(arena, "exit status {d}\n{s}{s}{s}", .{
        reply.status, body, separator, reply.diagnostic,
    });
    assert(text.len >= body.len);
    return .{ .text = text, .is_error = reply.status != 0 };
}

fn failure_text(arena: std.mem.Allocator, engine_path: []const u8, err: anyerror) ![]const u8 {
    assert(engine_path.len > 0);
    assert(err != error.OutOfMemory);
    return switch (err) {
        error.EngineNotFound => std.fmt.allocPrint(
            arena,
            "The analysis engine was not found at '{s}'. Run `zig build` or pass --engine PATH.",
            .{engine_path},
        ),
        error.EngineOutputTooLong => std.fmt.allocPrint(
            arena,
            "The engine produced more than 8 MiB of output; narrow the analysis.",
            .{},
        ),
        error.CallGraphRootDirectory => std.fmt.allocPrint(
            arena,
            "The engine reads source files, not directories: its `fcg` and `context` " ++
                "commands read no tokens from a directory. Pass a source file as `root`.",
            .{},
        ),
        error.CallGraphTooLarge => std.fmt.allocPrint(
            arena,
            "The engine's `fcg` command prints a call graph only above 32 functions, and " ++
                "its `context` command costs one second per function, so this input is " ++
                "above the 32-function limit for that fallback. Pass fewer source files.",
            .{},
        ),
        error.CallGraphUnavailable => std.fmt.allocPrint(
            arena,
            "The engine's `context` command could not report callers for this input.",
            .{},
        ),
        error.CallGraphUnreadable => std.fmt.allocPrint(
            arena,
            "The engine's `fcg` command reported a Graphviz file that could not be read.",
            .{},
        ),
        error.UnknownLanguage => std.fmt.allocPrint(
            arena,
            "Unknown language identifier; see the list_languages tool.",
            .{},
        ),
        error.InvalidPath => std.fmt.allocPrint(
            arena,
            "A path may not be empty or start with '-'; it would be read as an engine option.",
            .{},
        ),
        error.InvalidExpression => std.fmt.allocPrint(
            arena,
            "A pattern expression may not start with '-'; it would be read as an engine option.",
            .{},
        ),
        error.RulesNotFound => std.fmt.allocPrint(arena, "The rules script was not found.", .{}),
        else => std.fmt.allocPrint(arena, "Analysis failed: {s}", .{@errorName(err)}),
    };
}

fn list_languages(arena: std.mem.Allocator) !ToolOutcome {
    assert(engine.languages().len > 0);
    var list = json_array(arena);
    for (engine.languages()) |language| {
        var item = json_object();
        try put_string(arena, &item, "name", language.name);
        const flag = if (engine.language_flag(language)) |value| jsonrpc_value(value) else .null;
        try put(arena, &item, "engine_flag", flag);
        var extensions = json_array(arena);
        for (language.extensions) |extension| try extensions.array.append(jsonrpc_value(extension));
        try put(arena, &item, "extensions", extensions);
        var caveats = json_array(arena);
        for (language.advisories) |advisory| {
            var caveat = json_object();
            try put_string(arena, &caveat, "label", advisory.label);
            try put_string(arena, &caveat, "detail", advisory.detail);
            try caveats.array.append(caveat);
        }
        try put(arena, &item, "advisories", caveats);
        try list.array.append(item);
    }
    var result = json_object();
    try put(arena, &result, "languages", list);
    assert(list.array.items.len == engine.languages().len);
    const text = try std.json.Stringify.valueAlloc(arena, result, .{});
    return .{ .text = text };
}

fn content_value(arena: std.mem.Allocator, tool_outcome: ToolOutcome) !std.json.Value {
    var content = json_array(arena);
    var block = json_object();
    try put_string(arena, &block, "type", "text");
    try put_string(arena, &block, "text", tool_outcome.text);
    try content.array.append(block);
    assert(block.object.count() == 2);
    assert(content.array.items.len == 1);
    return content;
}

const Property = struct {
    name: []const u8,
    description: []const u8,
    type_name: []const u8 = "string",
    item_type: ?[]const u8 = null,
    lists_languages: bool = false,
};

const Tool = struct {
    name: []const u8,
    description: []const u8,
    properties: []const Property,
    required: []const []const u8 = &.{},
};

const path_property: Property = .{ .name = "path", .description = "Source file to analyze" };
const language_property: Property = .{
    .name = "language",
    .description = "Language identifier; defaults from the file extension. One of",
    .lists_languages = true,
};
const paths_property: Property = .{
    .name = "paths",
    .type_name = "array",
    .item_type = "string",
    .description = "Source files to analyze",
};

const tools = [_]Tool{
    .{
        .name = "analyze",
        .description = "Run Zibra's review rules on one source file and return JSON findings.",
        .properties = &.{
            path_property,
            language_property,
            .{ .name = "rules", .description = "Cobra rule script path; default is built in" },
        },
        .required = &.{"path"},
    },
    .{
        .name = "query",
        .description = "Run a Cobra token-pattern query over one or more files.",
        .properties = &.{
            .{ .name = "expression", .description = "Cobra pattern expression (-pe)" },
            paths_property,
            language_property,
        },
        .required = &.{ "expression", "paths" },
    },
    .{
        .name = "symbols",
        .description = "List the definitions the engine reports for one file as JSON: " ++
            "functions (engine command `fcts`) and struct, union, enum and variable " ++
            "declarations (engine command `declarations`), each with name, kind, file " ++
            "and line. The engine reports no macros or typedefs; it names them in " ++
            "`not_reported` instead of omitting them silently.",
        .properties = &.{path_property},
        .required = &.{"path"},
    },
    .{
        .name = "call_graph",
        .description = "Report the call graph the engine produces for one source file as " ++
            "JSON: `functions` (definitions) and `edges` of caller to callee, with the call " ++
            "site when the engine's `context` command supplied it. The engine's `fcg` " ++
            "command is used above 32 functions; a directory cannot be analyzed.",
        .properties = &.{.{
            .name = "root",
            .description = "Source file to analyze; must be a file, not a directory " ++
                "(the schema default '.' is a directory and is rejected with an explanation)",
        }},
    },
    .{
        .name = "diagnostics",
        .description = "Return the review findings for one file with rule and line.",
        .properties = &.{ path_property, language_property },
        .required = &.{"path"},
    },
    .{
        .name = "review",
        .description = "Run Zibra's review over several files and return combined findings.",
        .properties = &.{ paths_property, language_property },
        .required = &.{"paths"},
    },
    .{
        .name = "list_languages",
        .description = "List the language identifiers, engine flags and extensions Zibra supports.",
        .properties = &.{},
    },
};

/// `tools/list` builds its schemas from `tools` and the language registry, so a
/// language added to the registry appears here without editing the schema.
fn tools_value(arena: std.mem.Allocator) !std.json.Value {
    const language_list = try engine.join_language_names(arena);
    var list = json_array(arena);
    for (tools) |tool| {
        var value = json_object();
        try put_string(arena, &value, "name", tool.name);
        try put_string(arena, &value, "description", tool.description);
        try put(arena, &value, "inputSchema", try schema_value(arena, tool, language_list));
        try list.array.append(value);
    }
    var result = json_object();
    try put(arena, &result, "tools", list);
    assert(result.object.count() == 1);
    assert(list.array.items.len == tools.len);
    return result;
}

fn schema_value(
    arena: std.mem.Allocator,
    tool: Tool,
    language_list: []const u8,
) !std.json.Value {
    var properties = json_object();
    for (tool.properties) |property| {
        var schema_property = json_object();
        try put_string(arena, &schema_property, "type", property.type_name);
        const description = if (property.lists_languages)
            try std.fmt.allocPrint(arena, "{s}: {s}.", .{ property.description, language_list })
        else
            property.description;
        try put_string(arena, &schema_property, "description", description);
        if (property.item_type) |item_type| {
            var items = json_object();
            try put_string(arena, &items, "type", item_type);
            try put(arena, &schema_property, "items", items);
        }
        try put(arena, &properties, property.name, schema_property);
    }
    var schema = json_object();
    try put_string(arena, &schema, "type", "object");
    try put(arena, &schema, "properties", properties);
    if (tool.required.len > 0) {
        var required = json_array(arena);
        for (tool.required) |required_name| {
            try required.array.append(jsonrpc_value(required_name));
        }
        try put(arena, &schema, "required", required);
    }
    assert(schema.object.count() >= 2);
    assert(properties.object.count() == tool.properties.len);
    return schema;
}

fn json_object() std.json.Value {
    return .{ .object = .empty };
}

fn json_array(arena: std.mem.Allocator) std.json.Value {
    return .{ .array = std.json.Array.init(arena) };
}

fn jsonrpc_value(text: []const u8) std.json.Value {
    return .{ .string = text };
}

fn put(
    arena: std.mem.Allocator,
    object: *std.json.Value,
    key: []const u8,
    value: std.json.Value,
) !void {
    assert(object.* == .object);
    assert(key.len > 0);
    try object.object.put(arena, key, value);
}

fn put_string(
    arena: std.mem.Allocator,
    object: *std.json.Value,
    key: []const u8,
    value: []const u8,
) !void {
    assert(key.len > 0);
    assert(object.* == .object);
    try put(arena, object, key, jsonrpc_value(value));
}

fn string_argument(params: std.json.Value, key: []const u8) !?[]const u8 {
    assert(key.len > 0);
    if (params == .null) return null;
    if (params != .object) return error.InvalidParams;
    const value = params.object.get(key) orelse return null;
    if (value != .string or value.string.len == 0) return error.InvalidParams;
    assert(value.string.len > 0);
    return value.string;
}

fn required_string(params: std.json.Value, key: []const u8) ![]const u8 {
    assert(key.len > 0);
    return (try string_argument(params, key)) orelse error.InvalidParams;
}

fn string_array_argument(
    arena: std.mem.Allocator,
    params: std.json.Value,
    key: []const u8,
) ![]const []const u8 {
    if (params == .null) return &.{};
    if (params != .object) return error.InvalidParams;
    const value = params.object.get(key) orelse return &.{};
    if (value != .array) return error.InvalidParams;
    assert(value == .array);
    var paths: std.ArrayList([]const u8) = .empty;
    for (value.array.items) |item| {
        if (item != .string or item.string.len == 0) return error.InvalidParams;
        try paths.append(arena, item.string);
    }
    assert(paths.items.len == value.array.items.len);
    return paths.items;
}

/// Percent-encodes everything outside RFC 3986's unreserved set and `/`, so a
/// path with spaces or non-ASCII bytes still names a valid resource URI.
pub fn analysis_uri(allocator: std.mem.Allocator, path: []const u8) ![]u8 {
    assert(path.len > 0);
    var uri: std.ArrayList(u8) = .empty;
    try uri.appendSlice(allocator, analysis_uri_prefix);
    for (path) |byte| {
        if (std.ascii.isAlphanumeric(byte) or std.mem.indexOfScalar(u8, "-._~/", byte) != null) {
            try uri.append(allocator, byte);
        } else {
            try uri.print(allocator, "%{X:0>2}", .{byte});
        }
    }
    assert(uri.items.len > analysis_uri_prefix.len);
    return uri.toOwnedSlice(allocator);
}

pub fn analysis_path(arena: std.mem.Allocator, uri: []const u8) ![]const u8 {
    assert(uri.len > 0);
    if (!std.mem.startsWith(u8, uri, analysis_uri_prefix)) return error.ResourceNotFound;
    const encoded = uri[analysis_uri_prefix.len..];
    if (encoded.len == 0) return error.ResourceNotFound;
    var path: std.ArrayList(u8) = .empty;
    var index: usize = 0;
    while (index < encoded.len) : (index += 1) {
        const byte = encoded[index];
        if (byte != '%') {
            try path.append(arena, byte);
            continue;
        }
        if (index + 2 >= encoded.len) return error.ResourceNotFound;
        const high = std.fmt.charToDigit(encoded[index + 1], 16) catch
            return error.ResourceNotFound;
        const low = std.fmt.charToDigit(encoded[index + 2], 16) catch
            return error.ResourceNotFound;
        try path.append(arena, high * 16 + low);
        index += 2;
    }
    assert(path.items.len > 0);
    return path.toOwnedSlice(arena);
}
