// SPDX-License-Identifier: Apache-2.0
const std = @import("std");
const assert = std.debug.assert;
const model = @import("model.zig");
const protocol = @import("protocol.zig");
const Backend = @import("backend.zig").Backend;
const Value = std.json.Value;
const get = protocol.get;
const text = protocol.text;
const integer = protocol.integer;

pub fn main(init: std.process.Init) !void {
    const allocator = init.arena.allocator();
    const args = try init.minimal.args.toSlice(allocator);
    var options: Options = .{};
    try options.parse(args[1..]);
    if (options.help) {
        try std.Io.File.stdout().writeStreamingAll(
            init.io,
            "zibra-lsp [--stdio] [--mode human|agentic] [--engine PATH]\n" ++
                "zibra-lsp --review FILE [FILE ...] [--mode human|agentic]\n",
        );
        return;
    }
    const server = try allocator.create(Server);
    server.* = .{
        .io = init.io,
        .store = try allocator.create(model.Store),
        .backend = try Backend.init(init, options.engine),
        .json_memory = try allocator.alloc(u8, 64 * 1024 * 1024),
        .review_memory = try allocator.alloc(u8, 64 * 1024 * 1024),
    };
    server.store.* = .{};
    server.store.mode = options.mode;
    defer server.backend.deinit();
    if (options.file_count > 0)
        return review_files(server, init, options.files[0..options.file_count]);
    try server.serve();
}

const Options = struct {
    mode: model.Mode = .human,
    engine: ?[]const u8 = null,
    help: bool = false,
    files: [model.document_max][]const u8 = undefined,
    file_count: u16 = 0,

    fn parse(options: *Options, args: []const []const u8) !void {
        var index: usize = 0;
        var reviewing = false;
        for (0..args.len) |_| {
            if (index == args.len) break;
            const argument = args[index];
            index += 1;
            if (std.mem.eql(u8, argument, "--mode") or std.mem.eql(u8, argument, "--engine")) {
                if (index == args.len) return error.MissingOptionValue;
                if (std.mem.eql(u8, argument, "--mode")) {
                    options.mode = std.meta.stringToEnum(model.Mode, args[index]) orelse
                        return error.InvalidMode;
                } else options.engine = args[index];
                index += 1;
            } else if (std.mem.eql(u8, argument, "--stdio")) {
                continue;
            } else if (std.mem.eql(u8, argument, "--help")) {
                options.help = true;
            } else if (std.mem.eql(u8, argument, "--review")) {
                reviewing = true;
            } else if (reviewing) {
                if (options.file_count == options.files.len) return error.DocumentCapacityExceeded;
                options.files[options.file_count] = argument;
                options.file_count += 1;
            } else return error.UnknownOption;
        }
        if (reviewing and options.file_count == 0) return error.MissingReviewFile;
    }
};

const Position = struct { line: u32, character: u32 = 0 };
const Diagnostic = struct {
    range: struct { start: Position, end: Position },
    severity: u8 = 2,
    code: []const u8,
    source: []const u8 = "zibra",
    message: []const u8,
    data: struct { category: []const u8, priority: u8 },
};
const ReviewItem = struct { uri: []const u8, diagnostic: Diagnostic };

/// One advisory as the `--review` JSON reports it, next to the unchanged
/// `findings` list. `tests.zig` and the live transcript check this shape.
pub const AdvisoryItem = struct {
    uri: []const u8,
    language: []const u8,
    label: []const u8,
    detail: []const u8,
};

const Server = struct {
    io: std.Io,
    store: *model.Store,
    backend: Backend,
    json_memory: []u8,
    review_memory: []u8,
    input: [protocol.message_bytes_max]u8 = undefined,
    output: [protocol.message_bytes_max]u8 = undefined,
    backup: [model.finding_max]model.Finding = undefined,
    diagnostics: [model.finding_max]Diagnostic = undefined,
    review_items: [model.finding_max]ReviewItem = undefined,
    review_advisories: [model.document_max * model.advisories_max]AdvisoryItem = undefined,
    initialized: bool = false,
    shutdown: bool = false,
    exit_requested: bool = false,

    fn serve(server: *Server) !void {
        var read_buffer: [8192]u8 = undefined;
        var input = std.Io.File.stdin().readerStreaming(server.io, &read_buffer);
        // A bound on lifetime requests; each request has its own size and work limits.
        for (0..std.math.maxInt(u32)) |_| {
            const bytes = (try protocol.receive(&input.interface, &server.input)) orelse return;
            server.handle_message(bytes) catch |err| {
                try server.failure(.null, -32700, @errorName(err));
            };
            if (server.exit_requested) {
                if (!server.shutdown) return error.ExitBeforeShutdown;
                return;
            }
        }
        return error.RequestLifetimeExceeded;
    }

    fn handle_message(server: *Server, bytes: []const u8) !void {
        try protocol.check_depth(bytes);
        var memory = std.heap.FixedBufferAllocator.init(server.json_memory);
        const parsed = try std.json.parseFromSlice(Value, memory.allocator(), bytes, .{});
        defer parsed.deinit();
        const message = parsed.value;
        if (message != .object) return server.failure(.null, -32600, "Invalid request");
        const id = message.object.get("id");
        if (id) |value| {
            if (value != .integer and value != .string and value != .null)
                return server.failure(.null, -32600, "Invalid request id");
        }
        const version = message.object.get("jsonrpc") orelse .null;
        if (version != .string or !std.mem.eql(u8, version.string, "2.0"))
            return server.failure(id orelse .null, -32600, "Expected JSON-RPC 2.0");
        const method_value = message.object.get("method") orelse return;
        if (method_value != .string)
            return server.failure(id orelse .null, -32600, "Invalid method");
        const method = method_value.string;
        const params = message.object.get("params") orelse .null;
        if (std.mem.eql(u8, method, "exit")) {
            server.exit_requested = true;
            return;
        }
        if (std.mem.eql(u8, method, "initialize")) {
            return server.initialize(id, params) catch |err|
                server.failure(id orelse .null, -32602, @errorName(err));
        }
        if (!server.initialized) {
            if (id) |request_id| try server.failure(request_id, -32002, "Server not initialized");
            return;
        }
        if (server.shutdown) {
            if (id) |request_id| try server.failure(request_id, -32600, "Server is shut down");
            return;
        }
        server.dispatch(method, params, id) catch |err| {
            if (id) |request_id| {
                try server.failure(request_id, -32602, @errorName(err));
            } else {
                try server.notify("window/logMessage", .{ .type = 1, .message = @errorName(err) });
                try server.notify("zibra/status", server.status());
            }
        };
    }

    fn initialize(server: *Server, id: ?Value, params: Value) !void {
        const request_id = id orelse return error.InvalidRequest;
        if (server.initialized) return server.failure(request_id, -32600, "Already initialized");
        if (params == .object) {
            if (params.object.get("initializationOptions")) |options| try server.configure(options);
        }
        server.initialized = true;
        try server.result(request_id, .{
            .capabilities = .{
                .positionEncoding = "utf-16",
                .textDocumentSync = .{
                    .openClose = true,
                    .change = 1,
                    .save = .{ .includeText = true },
                },
                .executeCommandProvider = .{ .commands = .{ "zibra.setMode", "zibra.review" } },
            },
            .serverInfo = .{ .name = "zibra-lsp", .version = "0.1.0" },
        });
    }

    fn dispatch(server: *Server, method: []const u8, params: Value, id: ?Value) !void {
        if (std.mem.eql(u8, method, "shutdown")) {
            server.shutdown = true;
            if (id) |request_id| try server.result(request_id, null);
        } else if (std.mem.eql(u8, method, "textDocument/didOpen")) {
            try server.open_document(params);
        } else if (std.mem.eql(u8, method, "textDocument/didChange")) {
            try server.change_document(params);
        } else if (std.mem.eql(u8, method, "textDocument/didSave")) {
            try server.save_document(params);
        } else if (std.mem.eql(u8, method, "textDocument/didClose")) {
            const uri = try text(try get(try get(params, "textDocument"), "uri"));
            const index = server.store.find_document(uri) orelse return;
            server.store.documents[index].open = false;
            // Closing a tab does not pretend that its outstanding violations were fixed.
            try server.publish_all();
        } else if (std.mem.eql(u8, method, "workspace/didChangeConfiguration")) {
            try server.configure(try get(params, "settings"));
            try server.publish_all();
        } else if (std.mem.eql(u8, method, "workspace/executeCommand")) {
            try server.execute(params, id);
        } else if (std.mem.eql(u8, method, "zibra/status")) {
            if (id) |request_id| try server.result(request_id, server.status());
        } else if (std.mem.eql(u8, method, "zibra/languages")) {
            // The registry's own list, advisories included: an editor can build
            // its document selector from this instead of hard-coding languages.
            if (id) |request_id| try server.result(request_id, model.languages());
        } else if (std.mem.eql(u8, method, "zibra/setMode")) {
            try server.configure(params);
            try server.publish_all();
            if (id) |request_id| try server.result(request_id, server.status());
        } else if (id) |request_id| try server.failure(request_id, -32601, "Method not found");
    }

    fn configure(server: *Server, settings: Value) !void {
        if (settings == .null) return;
        if (settings != .object) return error.InvalidParams;
        const options = settings.object.get("zibra") orelse settings;
        if (options != .object) return error.InvalidParams;
        const mode_value = options.object.get("mode") orelse return;
        const mode = std.meta.stringToEnum(model.Mode, try text(mode_value)) orelse
            return error.InvalidMode;
        if (mode != server.store.mode) server.store.batch_len = 0;
        server.store.mode = mode;
    }

    fn execute(server: *Server, params: Value, id: ?Value) !void {
        const command = try text(try get(params, "command"));
        if (std.mem.eql(u8, command, "zibra.setMode")) {
            const arguments = try get(params, "arguments");
            if (arguments != .array or arguments.array.items.len != 1) return error.InvalidParams;
            const name = try text(arguments.array.items[0]);
            const mode = std.meta.stringToEnum(model.Mode, name) orelse return error.InvalidMode;
            if (mode != server.store.mode) server.store.batch_len = 0;
            server.store.mode = mode;
        } else if (std.mem.eql(u8, command, "zibra.review")) {
            for (&server.store.documents, 0..) |*document, index| {
                if (document.used) try server.analyze(@intCast(index));
            }
        } else return error.UnknownCommand;
        try server.publish_all();
        if (id) |request_id| try server.result(request_id, server.status());
    }

    fn open_document(server: *Server, params: Value) !void {
        const value = try get(params, "textDocument");
        const uri = try text(try get(value, "uri"));
        const language_id = try text(try get(value, "languageId"));
        // An editor spelling the registry does not describe is an error the
        // client sees (`window/logMessage` plus `zibra/status`): the language is
        // never guessed and never a panic.
        const reviewed = try model.language_from_id(language_id);
        const source = try text(try get(value, "text"));
        const version = try integer(try get(value, "version"));
        const index = try server.store.document_index(uri);
        const document = &server.store.documents[index];
        document.open = true;
        document.language = reviewed;
        document.advisory_reported = false;
        try server.set_text(document, source, version);
        try server.analyze(index);
        try server.publish_all();
    }

    fn change_document(server: *Server, params: Value) !void {
        const value = try get(params, "textDocument");
        const uri = try text(try get(value, "uri"));
        const index = server.store.find_document(uri) orelse return error.DocumentNotOpen;
        const document = &server.store.documents[index];
        const version = try integer(try get(value, "version"));
        if (!document.open or version <= document.version) return;
        const changes = try get(params, "contentChanges");
        if (changes != .array or changes.array.items.len != 1) return error.FullSyncRequired;
        const change = changes.array.items[0];
        if (change != .object or change.object.contains("range")) return error.FullSyncRequired;
        try server.set_text(document, try text(try get(change, "text")), version);
        try server.analyze(index);
        try server.publish_all();
    }

    fn save_document(server: *Server, params: Value) !void {
        const uri = try text(try get(try get(params, "textDocument"), "uri"));
        const index = server.store.find_document(uri) orelse return error.DocumentNotOpen;
        const document = &server.store.documents[index];
        if (!document.open) return;
        if (params.object.get("text")) |source|
            try server.set_text(document, try text(source), document.version);
        try server.analyze(index);
        try server.publish_all();
    }

    fn analyze(server: *Server, index: u16) !void {
        const document = &server.store.documents[index];
        const count = server.store.count;
        @memcpy(server.backup[0..count], server.store.findings[0..count]);
        errdefer {
            document.analysis_error = "AnalysisFailed";
            @memcpy(server.store.findings[0..count], server.backup[0..count]);
            server.store.count = count;
        }
        server.store.clear_document(index);
        var memory = std.heap.FixedBufferAllocator.init(server.review_memory);
        try server.backend.review(server.store, index, memory.allocator());
        try server.store.review_line_width(index);
        document.analysis_error = null;
        document.analyzed_version = document.version;
    }

    fn set_text(_: *Server, document: *model.Document, source: []const u8, version: i64) !void {
        document.set_text(source, version) catch |err| {
            document.analysis_error = @errorName(err);
            return err;
        };
    }

    fn publish_all(server: *Server) !void {
        server.store.select_batch();
        for (&server.store.documents, 0..) |*document, index| {
            if (!document.used) continue;
            var count: u32 = 0;
            for (server.store.findings[0..server.store.count]) |finding| {
                if (finding.document != index or !server.store.visible(finding)) continue;
                server.diagnostics[count] = diagnostic(document, finding);
                count += 1;
            }
            try server.notify("textDocument/publishDiagnostics", .{
                .uri = document.uri_slice(),
                .version = document.analyzed_version,
                .diagnostics = server.diagnostics[0..count],
            });
            try server.report_advisories(document);
        }
        try server.notify("zibra/status", server.status());
    }

    /// Advisories are *reported*, never acted on: the findings above are
    /// published first and unchanged, then each caveat for this document's
    /// language is shown once per session at the lowest severity,
    /// `window/showMessage` type 3 (Info). The diagnostic list keeps its shape
    /// and its count, so clients that count or index diagnostics are unaffected.
    fn report_advisories(server: *Server, document: *model.Document) !void {
        assert(document.used);
        if (document.advisory_reported) return;
        const advisories = document.language.advisories;
        if (advisories.len == 0) return;
        document.advisory_reported = true;
        for (advisories) |advisory| {
            var buffer: [512]u8 = undefined;
            try server.notify("window/showMessage", .{
                .type = 3,
                .message = advisory_message(&buffer, document.language, advisory),
            });
        }
    }

    fn status(server: *const Server) struct {
        mode: []const u8,
        total: u32,
        visible: u32,
        complete: bool,
    } {
        var complete = true;
        for (&server.store.documents) |*document| {
            if (document.used and document.analysis_error != null) complete = false;
        }
        return .{
            .mode = @tagName(server.store.mode),
            .total = server.store.count,
            .visible = if (server.store.mode == .agentic)
                server.store.count
            else
                server.store.batch_len,
            .complete = complete,
        };
    }

    fn result(server: *Server, id: Value, value: anytype) !void {
        try protocol.send(server.io, &server.output, .{
            .jsonrpc = "2.0",
            .id = id,
            .result = value,
        });
    }

    fn failure(server: *Server, id: Value, code: i32, message: []const u8) !void {
        try protocol.send(server.io, &server.output, .{
            .jsonrpc = "2.0",
            .id = id,
            .@"error" = .{ .code = code, .message = message },
        });
    }

    fn notify(server: *Server, method: []const u8, params: anytype) !void {
        try protocol.send(server.io, &server.output, .{
            .jsonrpc = "2.0",
            .method = method,
            .params = params,
        });
    }
};

fn diagnostic(document: *const model.Document, finding: model.Finding) Diagnostic {
    return .{
        .range = .{
            .start = .{ .line = finding.line },
            .end = .{
                .line = finding.line,
                .character = model.utf16_length(document.line(finding.line)),
            },
        },
        .code = @tagName(finding.rule),
        .message = finding.rule.message(),
        .data = .{
            .category = @tagName(finding.rule.category()),
            .priority = @backingInt(finding.rule.category()),
        },
    };
}

/// The one-line text of an advisory message. Public so `tests.zig` can check
/// the wording a client sees without a live connection.
pub fn advisory_message(
    buffer: []u8,
    language: *const model.Language,
    advisory: model.Advisory,
) []const u8 {
    assert(language.name.len > 0);
    assert(advisory.label.len > 0);
    assert(advisory.detail.len > 0);
    // A registry detail longer than the buffer still surfaces the label: the
    // caveat is reported, not dropped because it did not fit.
    return std.fmt.bufPrint(buffer, "zibra advisory ({s}): {s} -- {s}", .{
        language.name, advisory.label, advisory.detail,
    }) catch advisory.label;
}

/// Every advisory for every reviewed document, in document order. The
/// `--review` JSON carries this list; the findings list keeps its shape.
pub fn collect_advisories(
    store: *model.Store,
    items: []AdvisoryItem,
) []const AdvisoryItem {
    assert(items.len >= model.document_max * model.advisories_max);
    var count: usize = 0;
    for (&store.documents) |*document| {
        if (!document.used) continue;
        for (document.language.advisories) |advisory| {
            assert(count < items.len);
            items[count] = .{
                .uri = document.uri_slice(),
                .language = document.language.name,
                .label = advisory.label,
                .detail = advisory.detail,
            };
            count += 1;
        }
    }
    return items[0..count];
}

fn review_files(server: *Server, init: std.process.Init, files: []const []const u8) !void {
    for (files) |file| {
        var memory = std.heap.FixedBufferAllocator.init(server.json_memory);
        const path = try std.Io.Dir.cwd().realPathFileAlloc(init.io, file, memory.allocator());
        // JSON CLI URIs are encoded, so spaces, percent signs and non-ASCII paths remain valid.
        var uri_writer = std.Io.Writer.fixed(&server.output);
        try uri_writer.writeAll("file://");
        for (path) |byte| {
            if (std.ascii.isAlphanumeric(byte) or std.mem.indexOfScalar(u8, "/-._~:", byte) != null)
                try uri_writer.writeByte(byte)
            else
                try uri_writer.print("%{X:0>2}", .{byte});
        }
        const index = try server.store.document_index(uri_writer.buffered());
        const document = &server.store.documents[index];
        document.language = model.language_from_path(file);
        const source = try std.Io.Dir.cwd().readFileAlloc(
            init.io,
            file,
            memory.allocator(),
            .limited(model.source_bytes_max),
        );
        try document.set_text(source, 0);
        try server.analyze(index);
    }
    server.store.select_batch();
    var count: usize = 0;
    for (server.store.findings[0..server.store.count]) |finding| {
        if (!server.store.visible(finding)) continue;
        const document = &server.store.documents[finding.document];
        server.review_items[count] = .{
            .uri = document.uri_slice(),
            .diagnostic = diagnostic(document, finding),
        };
        count += 1;
    }
    var writer = std.Io.Writer.fixed(&server.output);
    const advisories = collect_advisories(server.store, &server.review_advisories);
    try std.json.Stringify.value(.{
        .mode = @tagName(server.store.mode),
        .total = server.store.count,
        .visible = count,
        .complete = true,
        .findings = server.review_items[0..count],
        // Reported beside the findings, never in place of them.
        .advisories = advisories,
    }, .{}, &writer);
    try writer.writeByte('\n');
    try std.Io.File.stdout().writeStreamingAll(init.io, writer.buffered());
}
