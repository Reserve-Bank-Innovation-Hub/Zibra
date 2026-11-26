// SPDX-License-Identifier: Apache-2.0
//! In-process tests for the MCP server. Each test feeds one JSON-RPC line to
//! `Server.handle_message` and inspects the single response line, so no pipe,
//! subprocess or engine binary is needed. `analyze` against a real engine is
//! skipped when `zig-out/bin/zibra` is absent, keeping the suite hermetic.

const std = @import("std");
const assert = std.debug.assert;
const server_module = @import("main.zig");
const engine = @import("engine.zig");
const jsonrpc = @import("../stdx/jsonrpc.zig");
const Server = server_module.Server;

const response_bytes_max = 64 * 1024;

/// A server whose engine path does not exist: every engine tool must degrade to
/// an `isError` result rather than crash.
fn fixture() !Server {
    const path = "/nonexistent/zibra-engine";
    try std.testing.expect(path.len > 0);
    return Server.init(std.testing.allocator, std.testing.io, .{ .engine_path = path });
}

/// Builds one request line. Parameters are written verbatim, so a test can also
/// send malformed JSON deliberately.
fn request_line(
    buffer: []u8,
    id: i64,
    method: []const u8,
    params: []const u8,
) ![]const u8 {
    return std.fmt.bufPrint(
        buffer,
        "{{\"jsonrpc\":\"2.0\",\"id\":{d},\"method\":\"{s}\",\"params\":{s}}}",
        .{ id, method, params },
    );
}

fn send(server: *Server, buffer: []u8, request: []const u8) !std.json.Parsed(std.json.Value) {
    var writer = std.Io.Writer.fixed(buffer);
    try server.handle_message(request, &writer);
    const text = writer.buffered();
    try std.testing.expect(text.len > 1);
    try std.testing.expectEqual(@as(u8, '\n'), text[text.len - 1]);
    return std.json.parseFromSlice(std.json.Value, std.testing.allocator, text, .{});
}

fn result_of(response: std.json.Value) std.json.Value {
    return response.object.get("result") orelse std.json.Value.null;
}

fn error_code(response: std.json.Value) i64 {
    const failure = response.object.get("error") orelse return 0;
    return failure.object.get("code").?.integer;
}

fn call(
    server: *Server,
    buffer: []u8,
    id: i64,
    tool_name: []const u8,
    arguments: []const u8,
) !std.json.Parsed(std.json.Value) {
    var request_buffer: [4096]u8 = undefined;
    var arguments_buffer: [4096]u8 = undefined;
    const params = try std.fmt.bufPrint(
        &arguments_buffer,
        "{{\"name\":\"{s}\",\"arguments\":{s}}}",
        .{ tool_name, arguments },
    );
    const line = try request_line(&request_buffer, id, "tools/call", params);
    return send(server, buffer, line);
}

test "initialize reports the server name and both capabilities" {
    var server = try fixture();
    defer server.deinit();
    var buffer: [response_bytes_max]u8 = undefined;
    var request_buffer: [4096]u8 = undefined;
    const params = "{\"protocolVersion\":\"2025-06-18\",\"capabilities\":{}," ++
        "\"clientInfo\":{\"name\":\"test\",\"version\":\"0\"}}";
    const line = try request_line(&request_buffer, 1, "initialize", params);
    const response = try send(&server, &buffer, line);
    defer response.deinit();
    const result = result_of(response.value);
    const info = result.object.get("serverInfo").?.object;
    try std.testing.expectEqualStrings("zibra", info.get("name").?.string);
    try std.testing.expect(info.get("version").?.string.len > 0);
    const capabilities = result.object.get("capabilities").?.object;
    try std.testing.expect(capabilities.get("tools") != null);
    try std.testing.expect(capabilities.get("resources") != null);
    try std.testing.expect(capabilities.get("tools").? == .object);
}

test "initialize answers with a protocol version it supports" {
    var server = try fixture();
    defer server.deinit();
    var buffer: [response_bytes_max]u8 = undefined;
    var writer = std.Io.Writer.fixed(&buffer);
    try server.handle_message(
        "{\"jsonrpc\":\"2.0\",\"id\":\"a\",\"method\":\"initialize\",\"params\":{}}",
        &writer,
    );
    const response = try std.json.parseFromSlice(
        std.json.Value,
        std.testing.allocator,
        writer.buffered(),
        .{},
    );
    defer response.deinit();
    const protocol = result_of(response.value).object.get("protocolVersion").?.string;
    try std.testing.expectEqualStrings(server_module.latest_protocol_version, protocol);
    try std.testing.expect(response.value.object.get("id").? == .string);
}

test "tools/list contains all seven tools with name, description and schema" {
    var server = try fixture();
    defer server.deinit();
    var buffer: [response_bytes_max]u8 = undefined;
    const response = try send(&server, &buffer,
        \\{"jsonrpc":"2.0","id":2,"method":"tools/list","params":{}}
    );
    defer response.deinit();
    const tools = result_of(response.value).object.get("tools").?.array.items;
    try std.testing.expectEqual(@as(usize, 7), tools.len);
    const expected = [_][]const u8{
        "analyze", "query",       "symbols",        "call_graph",
        "review",  "diagnostics", "list_languages",
    };
    for (expected) |tool_name| try std.testing.expect(has_tool(tools, tool_name));
    for (tools) |tool| {
        const object = tool.object;
        try std.testing.expect(object.get("name").?.string.len > 0);
        try std.testing.expect(object.get("description").?.string.len > 0);
        const schema = object.get("inputSchema").?.object;
        try std.testing.expectEqualStrings("object", schema.get("type").?.string);
        try std.testing.expect(schema.get("properties") != null);
    }
}

fn has_tool(tools: []std.json.Value, tool_name: []const u8) bool {
    assert(tools.len > 0);
    for (tools) |tool| {
        if (std.mem.eql(u8, tool.object.get("name").?.string, tool_name)) return true;
    }
    return false;
}

test "tools/call with an unknown tool is a JSON-RPC error, not a crash" {
    var server = try fixture();
    defer server.deinit();
    var buffer: [response_bytes_max]u8 = undefined;
    const response = try call(&server, &buffer, 3, "nope", "{}");
    defer response.deinit();
    try std.testing.expectEqual(@as(i64, -32602), error_code(response.value));
    try std.testing.expect(response.value.object.get("result") == null);
    try std.testing.expectEqual(@as(i64, 3), response.value.object.get("id").?.integer);
}

test "malformed JSON returns the parse error code" {
    var server = try fixture();
    defer server.deinit();
    var buffer: [response_bytes_max]u8 = undefined;
    const response = try send(&server, &buffer, "{\"jsonrpc\":\"2.0\",\"id\":4,\"method\":");
    defer response.deinit();
    try std.testing.expectEqual(@as(i64, -32700), error_code(response.value));
    try std.testing.expect(response.value.object.get("id").? == .null);
}

test "list_languages names java and python" {
    var server = try fixture();
    defer server.deinit();
    var buffer: [response_bytes_max]u8 = undefined;
    const response = try call(&server, &buffer, 5, "list_languages", "{}");
    defer response.deinit();
    const content = result_of(response.value).object.get("content").?.array.items;
    const text = content[0].object.get("text").?.string;
    try std.testing.expect(std.mem.indexOf(u8, text, "\"java\"") != null);
    try std.testing.expect(std.mem.indexOf(u8, text, "\"python\"") != null);
    try std.testing.expect(std.mem.indexOf(u8, text, "\"rust\"") != null);
}

test "an unavailable engine is a tool error, not a protocol error" {
    var server = try fixture();
    defer server.deinit();
    var buffer: [response_bytes_max]u8 = undefined;
    const response = try call(&server, &buffer, 6, "analyze", "{\"path\":\"x.c\"}");
    defer response.deinit();
    const result = result_of(response.value);
    try std.testing.expect(result.object.get("isError").?.bool);
    try std.testing.expectEqual(@as(i64, 0), error_code(response.value));
    const content = result.object.get("content").?.array.items;
    try std.testing.expect(content[0].object.get("text").?.string.len > 0);
}

test "ping answers an empty object and unknown methods are -32601" {
    var server = try fixture();
    defer server.deinit();
    var buffer: [response_bytes_max]u8 = undefined;
    const ping = try send(&server, &buffer, "{\"jsonrpc\":\"2.0\",\"id\":7,\"method\":\"ping\"}");
    defer ping.deinit();
    try std.testing.expect(result_of(ping.value) == .object);
    const unknown = try send(
        &server,
        &buffer,
        "{\"jsonrpc\":\"2.0\",\"id\":8,\"method\":\"sampling/createMessage\"}",
    );
    defer unknown.deinit();
    try std.testing.expectEqual(@as(i64, -32601), error_code(unknown.value));
    try std.testing.expectEqual(@as(i64, 8), unknown.value.object.get("id").?.integer);
}

test "notifications produce no response and unknown resources are -32002" {
    var server = try fixture();
    defer server.deinit();
    var buffer: [response_bytes_max]u8 = undefined;
    var writer = std.Io.Writer.fixed(&buffer);
    try server.handle_message(
        "{\"jsonrpc\":\"2.0\",\"method\":\"notifications/initialized\"}",
        &writer,
    );
    try std.testing.expectEqual(@as(usize, 0), writer.buffered().len);
    var request_buffer: [4096]u8 = undefined;
    const params = "{\"uri\":\"zibra://not-zibra/nope.c\"}";
    const line = try request_line(&request_buffer, 9, "resources/read", params);
    const response = try send(&server, &buffer, line);
    defer response.deinit();
    try std.testing.expectEqual(@as(i64, -32002), error_code(response.value));
    const short = try request_line(&request_buffer, 10, "resources/read", "{\"uri\":\"x\"}");
    const short_response = try send(&server, &buffer, short);
    defer short_response.deinit();
    try std.testing.expectEqual(@as(i64, -32002), error_code(short_response.value));
}

test "request validation rejects a bad jsonrpc version with -32600" {
    var server = try fixture();
    defer server.deinit();
    var buffer: [response_bytes_max]u8 = undefined;
    const response = try send(
        &server,
        &buffer,
        "{\"jsonrpc\":\"1.0\",\"id\":10,\"method\":\"ping\"}",
    );
    defer response.deinit();
    try std.testing.expectEqual(@as(i64, -32600), error_code(response.value));
    try std.testing.expect(response.value.object.get("id").? == .null);
}

test "analysis URIs round-trip paths with spaces and keep the prefix" {
    const uri = try server_module.analysis_uri(std.testing.allocator, "/src/a file.c");
    defer std.testing.allocator.free(uri);
    try std.testing.expectEqualStrings("zibra://analysis//src/a%20file.c", uri);
    const path = try server_module.analysis_path(std.testing.allocator, uri);
    defer std.testing.allocator.free(path);
    try std.testing.expectEqualStrings("/src/a file.c", path);
}

test "jsonrpc framing reads newline-delimited messages and skips blanks" {
    const bytes = "\r\n{\"jsonrpc\":\"2.0\",\"id\":1,\"method\":\"ping\"}\n";
    var reader = std.Io.Reader.fixed(bytes);
    const first = (try jsonrpc.read_message(&reader)).?;
    try std.testing.expectEqualStrings(
        "{\"jsonrpc\":\"2.0\",\"id\":1,\"method\":\"ping\"}",
        first,
    );
    try std.testing.expect(try jsonrpc.read_message(&reader) == null);
}

test "analyze runs the engine and caches one resource per file" {
    std.Io.Dir.cwd().access(std.testing.io, engine.default_path, .{ .execute = true }) catch
        return error.SkipZigTest;
    var server = try Server.init(std.testing.allocator, std.testing.io, .{
        .engine_path = engine.default_path,
    });
    defer server.deinit();
    const source = "int main(void) {\n    while (1) { }\n    return 0;\n}\n";
    var random: [8]u8 = undefined;
    std.Io.random(std.testing.io, &random);
    const name = try std.fmt.allocPrint(std.testing.allocator, "/tmp/zibra-mcp-test-{x}.c", .{
        std.mem.readInt(u64, &random, .little),
    });
    defer std.testing.allocator.free(name);
    {
        const file = try std.Io.Dir.cwd().createFile(std.testing.io, name, .{});
        defer file.close(std.testing.io);
        try file.writeStreamingAll(std.testing.io, source);
    }
    defer std.Io.Dir.cwd().deleteFile(std.testing.io, name) catch {};
    var buffer: [response_bytes_max]u8 = undefined;
    var arguments: [4096]u8 = undefined;
    const analyzed = try call(
        &server,
        &buffer,
        11,
        "analyze",
        try std.fmt.bufPrint(&arguments, "{{\"path\":\"{s}\"}}", .{name}),
    );
    defer analyzed.deinit();
    const result = result_of(analyzed.value);
    try std.testing.expect(!result.object.get("isError").?.bool);
    const content = result.object.get("content").?.array.items;
    try std.testing.expect(content[0].object.get("text").?.string.len > 0);
    const listed = try send(
        &server,
        &buffer,
        "{\"jsonrpc\":\"2.0\",\"id\":12,\"method\":\"resources/list\"}",
    );
    defer listed.deinit();
    const resources = result_of(listed.value).object.get("resources").?.array.items;
    try std.testing.expectEqual(@as(usize, 1), resources.len);
    try std.testing.expect(std.mem.startsWith(
        u8,
        resources[0].object.get("uri").?.string,
        "zibra://analysis/",
    ));
}
