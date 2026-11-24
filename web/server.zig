// SPDX-License-Identifier: Apache-2.0
const std = @import("std");
const builtin = @import("builtin");
const http = std.http;
const net = std.Io.net;
const Backend = @import("backend").Backend;
const model = @import("backend").Model;

const index_html = @embedFile("static/index.html");
const style_css = @embedFile("static/style.css");
const app_js = @embedFile("static/app.js");

const json_bytes_max = 8 * 1024 * 1024;
const body_bytes_max = 8 * 1024 * 1024;

pub fn main(init: std.process.Init) !void {
    const allocator = init.arena.allocator();
    const args = try init.minimal.args.toSlice(allocator);
    var port: u16 = 8390;
    var host: []const u8 = "127.0.0.1";
    var engine_override: ?[]const u8 = null;
    var index: usize = 1;
    while (index < args.len) : (index += 1) {
        const argument = args[index];
        if (std.mem.eql(u8, argument, "--port")) {
            index += 1;
            if (index == args.len) return error.MissingPort;
            port = std.fmt.parseInt(u16, args[index], 10) catch return error.InvalidPort;
        } else if (std.mem.eql(u8, argument, "--host")) {
            index += 1;
            if (index == args.len) return error.MissingHost;
            host = args[index];
        } else if (std.mem.eql(u8, argument, "--engine")) {
            index += 1;
            if (index == args.len) return error.MissingEngine;
            engine_override = args[index];
        } else if (std.mem.eql(u8, argument, "--help") or std.mem.eql(u8, argument, "-h")) {
            try notice(init, "zibra-web [--host ADDR] [--port PORT] [--engine PATH]\n", .{});
            return;
        } else return error.UnknownOption;
    }

    // One long-lived review backend, like zibra-lsp. This component is optional
    // and ships separately from the CLI-only install.
    var backend = try Backend.init(init, engine_override);
    defer backend.deinit();

    const bound = try net.IpAddress.resolve(init.io, host, port);
    var server = try bound.listen(init.io, .{ .reuse_address = true });
    defer server.deinit(init.io);

    try notice(init, "zibra-web listening on http://{s}:{d}\n", .{ host, port });
    var loop: usize = 0;
    while (loop < std.math.maxInt(u32)) : (loop += 1) {
        var connection = try server.accept(init.io);
        // Close each accepted connection at the end of its own scope; a defer in
        // the loop body would otherwise hold them open until the server exits.
        serve_one(init, &connection, &backend) catch {
            continue;
        };
    }
    return error.ServerLifetimeExceeded;
}

fn serve_one(
    init: std.process.Init,
    connection: *net.Stream,
    backend: *Backend,
) !void {
    defer connection.close(init.io);
    handle_connection(init, connection, backend) catch |err| {
        var buffer: [256]u8 = undefined;
        var writer = std.Io.Writer.fixed(&buffer);
        writer.print("request failed: {s}\n", .{@errorName(err)}) catch {};
        std.Io.File.stderr().writeStreamingAll(init.io, writer.buffered()) catch {};
        return err;
    };
}

fn handle_connection(
    init: std.process.Init,
    connection: *net.Stream,
    backend: *Backend,
) !void {
    var read_buffer: [8192]u8 = undefined;
    var write_buffer: [32 * 1024]u8 = undefined;
    var net_in = connection.reader(init.io, &read_buffer);
    var net_out = connection.writer(init.io, &write_buffer);
    var http_server = http.Server.init(&net_in.interface, &net_out.interface);
    // Serve multiple requests on one connection (HTTP/1.1 keep-alive). The
    // browser and tools reuse a socket; respond() closes when keep_alive is
    // false, and the next receiveHead then returns EndOfStream.
    for (0..64) |_| {
        var request = http_server.receiveHead() catch |err| switch (err) {
            error.HttpRequestTruncated, error.HttpConnectionClosing => return,
            else => return err,
        };
        try service(init, &request, backend);
        // respond() already re-buffered for the next request on keep-alive.
    }
}

fn service(init: std.process.Init, request: *http.Server.Request, backend: *Backend) !void {
    switch (request.head.method) {
        .GET => try handle_get(init, request, backend),
        .POST => try handle_post(init, request, backend),
        else => _ = try request.respond("method not allowed", .{ .status = .method_not_allowed, .keep_alive = request.head.keep_alive }),
    }
}

fn handle_get(init: std.process.Init, request: *http.Server.Request, backend: *Backend) !void {
    const target = request.head.target;
    if (std.mem.eql(u8, target, "/") or std.mem.eql(u8, target, "/index.html")) {
        try request.respond(index_html, .{ .keep_alive = request.head.keep_alive, .extra_headers = &.{ .{ .name = "content-type", .value = "text/html; charset=utf-8" } } });
    } else if (std.mem.eql(u8, target, "/static/style.css")) {
        try request.respond(style_css, .{ .keep_alive = request.head.keep_alive, .extra_headers = &.{ .{ .name = "content-type", .value = "text/css" } } });
    } else if (std.mem.eql(u8, target, "/static/app.js")) {
        try request.respond(app_js, .{ .keep_alive = request.head.keep_alive, .extra_headers = &.{ .{ .name = "content-type", .value = "application/javascript" } } });
    } else if (std.mem.startsWith(u8, target, "/api/load")) {
        try handle_load(init, request, backend);
    } else if (std.mem.eql(u8, target, "/api/status")) {
        _ = try request.respond("{\"ok\":true}\n", .{ .keep_alive = request.head.keep_alive, .extra_headers = &.{ .{ .name = "content-type", .value = "application/json" } } });
    } else {
        _ = try request.respond("not found\n", .{ .status = .not_found, .keep_alive = request.head.keep_alive });
    }
}

fn handle_load(
    init: std.process.Init,
    request: *http.Server.Request,
    backend: *Backend,
) !void {
    const allocator = init.arena.allocator();
    const target = request.head.target;
    const query = std.mem.indexOfScalar(u8, target, '?') orelse {
        _ = try request.respond("{\"error\":\"missing path\"}\n", .{ .status = .bad_request, .keep_alive = request.head.keep_alive });
        return;
    };
    const raw = target[query + 1 ..];
    if (!std.mem.startsWith(u8, raw, "path=")) {
        _ = try request.respond("{\"error\":\"missing path\"}\n", .{ .status = .bad_request, .keep_alive = request.head.keep_alive });
        return;
    }
    const escaped = raw["path=".len..];
    const path = try percent_decode(allocator, escaped);
    const source = std.Io.Dir.cwd().readFileAlloc(
        init.io,
        path,
        allocator,
        .limited(model.source_bytes_max),
    ) catch |err| {
        var buffer: [512]u8 = undefined;
        var writer = std.Io.Writer.fixed(&buffer);
        writer.print("{{\"error\":\"could not read {s}: {s}\"}}\n", .{ path, @errorName(err) }) catch {};
        _ = try request.respond(writer.buffered(), .{ .status = .bad_request, .keep_alive = request.head.keep_alive });
        return;
    };
    const language = model.Language.from_path(path);
    var buffer: [json_bytes_max]u8 = undefined;
    var writer = std.Io.Writer.fixed(&buffer);
    try writer.print("{{ \"language\": \"{s}\", \"source\": ", .{@tagName(language)});
    try std.json.Stringify.value(source, .{}, &writer);
    try writer.writeAll(" }\n");
    _ = try request.respond(writer.buffered(), .{ .keep_alive = request.head.keep_alive, .extra_headers = &.{ .{ .name = "content-type", .value = "application/json" } } });
    _ = &backend;
}

fn handle_post(
    init: std.process.Init,
    request: *http.Server.Request,
    backend: *Backend,
) !void {
    if (!std.mem.eql(u8, request.head.target, "/api/review")) {
        _ = try request.respond("not found\n", .{ .status = .not_found, .keep_alive = request.head.keep_alive });
        return;
    }
    const allocator = init.arena.allocator();
    const content_length = request.head.content_length orelse return error.MissingContentLength;
    if (content_length == 0 or content_length > body_bytes_max) return error.InvalidContentLength;
    var body_buffer: [8 * 1024]u8 = undefined;
    const body = request.readerExpectNone(&body_buffer);
    const bytes = try body.readAllocAll(allocator, @intCast(content_length));
    if (bytes.len == 0) return error.EmptyReviewBody;

    // Malformed input or an engine failure is an error to the client, not a
    // dropped connection. Report the exact reason as a JSON error and return.
    run_review(init, request, backend, bytes, allocator) catch |err| {
        var buffer: [512]u8 = undefined;
        var writer = std.Io.Writer.fixed(&buffer);
        writer.print("{{\"error\":\"{s}\"}}\n", .{@errorName(err)}) catch {};
        _ = try request.respond(writer.buffered(), .{ .status = .bad_request, .keep_alive = request.head.keep_alive, .extra_headers = &.{ .{ .name = "content-type", .value = "application/json" } } });
        return;
    };
}

fn run_review(
    init: std.process.Init,
    request: *http.Server.Request,
    backend: *Backend,
    bytes: []const u8,
    allocator: std.mem.Allocator,
) !void {
    var parsed = try std.json.parseFromSlice(std.json.Value, allocator, bytes, .{});
    defer parsed.deinit();
    const value = parsed.value;
    if (value != .object) return error.InvalidReviewBody;
    const language_name = value.object.get("language") orelse return error.MissingLanguage;
    if (language_name != .string) return error.InvalidLanguage;
    const language = std.meta.stringToEnum(model.Language, language_name.string) orelse
        return error.InvalidLanguage;
    const source_value = value.object.get("source") orelse return error.MissingSource;
    if (source_value != .string) return error.InvalidSource;
    if (source_value.string.len == 0 or source_value.string.len > model.source_bytes_max)
        return error.InvalidSource;
    const mode_value = value.object.get("mode");
    const agentic = if (mode_value) |mv|
        mv == .string and std.mem.eql(u8, mv.string, "agentic")
    else
        false;

    var store = try allocator.create(model.Store);
    store.* = .{};
    const menu: u16 = try store.document_index("memory://review");
    const document = &store.documents[menu];
    document.language = language;
    try document.set_text(source_value.string, 0);
    var memory = std.heap.ArenaAllocator.init(allocator);
    defer memory.deinit();
    try backend.review(store, menu, memory.allocator());
    try store.review_line_width(menu);
    store.select_batch();

    var buffer: [json_bytes_max]u8 = undefined;
    var writer = std.Io.Writer.fixed(&buffer);
    try writer.writeAll("{\"findings\":[");
    var emitted: usize = 0;
    for (store.findings[0..store.count]) |finding| {
        if (finding.document != menu) continue;
        if (!agentic and !store.visible(finding)) continue;
        if (emitted > 0) try writer.writeByte(',');
        try writer.print("{{\"line\":{d},\"rule\":\"{s}\",\"category\":\"{s}\",\"message\":",
            .{ finding.line, @tagName(finding.rule), @tagName(finding.rule.category()) });
        try std.json.Stringify.value(finding.rule.message(), .{}, &writer);
        try writer.writeAll("}");
        emitted += 1;
    }
    try writer.writeAll("]}\n");
    try notice(init, "reviewed {d} finding(s) for {s}\n", .{ emitted, @tagName(language) });
    _ = try request.respond(writer.buffered(), .{ .keep_alive = request.head.keep_alive, .extra_headers = &.{ .{ .name = "content-type", .value = "application/json" } } });
}

fn notice(init: std.process.Init, comptime format: []const u8, args: anytype) !void {
    var buffer: [512]u8 = undefined;
    var writer = std.Io.Writer.fixed(&buffer);
    try writer.print(format, args);
    try std.Io.File.stdout().writeStreamingAll(init.io, writer.buffered());
}

fn percent_decode(allocator: std.mem.Allocator, input: []const u8) ![]const u8 {
    var out = std.Io.Writer.fixed(try allocator.alloc(u8, input.len));
    var index: usize = 0;
    while (index < input.len) {
        if (input[index] == '%') {
            if (index + 2 < input.len) {
                const hi = hex_value(input[index + 1]) orelse return error.InvalidEscape;
                const lo = hex_value(input[index + 2]) orelse return error.InvalidEscape;
                try out.writeByte(hi * 16 + lo);
                index += 3;
                continue;
            }
            return error.InvalidEscape;
        }
        if (input[index] == '+') {
            try out.writeByte(' ');
        } else {
            try out.writeByte(input[index]);
        }
        index += 1;
    }
    return out.buffered();
}

fn hex_value(c: u8) ?u8 {
    return switch (c) {
        '0'...'9' => c - '0',
        'a'...'f' => c - 'a' + 10,
        'A'...'F' => c - 'A' + 10,
        else => null,
    };
}