// SPDX-License-Identifier: Apache-2.0
//! Transport-free JSON-RPC 2.0 messages and the MCP stdio framing.
//!
//! Framing: MCP's stdio transport (spec section "Transports", stdio) delimits
//! messages with newlines. Every message is one JSON-RPC object on a single
//! line and MUST NOT contain embedded newlines. Content-Length framing belongs
//! to LSP and is deliberately not implemented here; `write_message` produces
//! the newline form and `read_message` consumes it.
//!
//! Allocation: a `ParsedRequest` and the strings it borrows live in the arena
//! passed to `parse_request`. Nothing here allocates from a global allocator,
//! so callers reset one arena per message.

const std = @import("std");
const assert = std.debug.assert;

pub const version = "2.0";

/// Bound on one message; matches the LSP adapter's limit. This is a
/// compatibility limit for stdio, not a semantic one.
pub const message_bytes_max = 8 * 1024 * 1024;

/// JSON-RPC 2.0 error codes plus the MCP resource code.
pub const ErrorCode = enum(i32) {
    parse_error = -32700,
    invalid_request = -32600,
    method_not_found = -32601,
    invalid_params = -32602,
    internal_error = -32603,
    resource_not_found = -32002,
};

/// An empty JSON object. A Zig `struct {}` is a tuple and serializes as `[]`,
/// so empty MCP capability and result objects must use this value.
pub const empty_object: std.json.Value = .{ .object = .empty };

/// A JSON-RPC request id. JSON-RPC allows strings and numbers; MCP clients use
/// both, so integers and strings are accepted and nothing else.
pub const Id = union(enum) {
    integer: i64,
    string: []const u8,

    /// Returns null for a JSON `null` id, which is a request without an id.
    pub fn from_value(value: std.json.Value) error{InvalidRequest}!?Id {
        assert(@backingInt(value) < @typeInfo(std.json.Value).@"union".field_names.len);
        return switch (value) {
            .null => null,
            .integer => |number| .{ .integer = number },
            .string => |text| .{ .string = text },
            else => error.InvalidRequest,
        };
    }

    pub fn jsonStringify(self: Id, jw: anytype) !void {
        assert(switch (self) {
            .integer => true,
            .string => |text| text.len > 0,
        });
        switch (self) {
            .integer => |number| try jw.write(number),
            .string => |text| try jw.write(text),
        }
    }
};

pub const Error = struct {
    code: ErrorCode,
    message: []const u8,
    data: ?std.json.Value = null,

    /// `data` is omitted rather than written as null, as JSON-RPC expects.
    pub fn jsonStringify(self: Error, jw: anytype) !void {
        assert(self.message.len > 0);
        try jw.beginObject();
        try jw.objectField("code");
        try jw.write(@backingInt(self.code));
        try jw.objectField("message");
        try jw.write(self.message);
        if (self.data) |data| {
            try jw.objectField("data");
            try jw.write(data);
        }
        try jw.endObject();
    }
};

/// A JSON-RPC 2.0 request. `params` keeps the parsed tree; MCP requests always
/// carry an object, and `parse_request` rejects arrays and scalars.
pub const Request = struct {
    jsonrpc: []const u8 = version,
    id: ?Id = null,
    method: []const u8,
    params: std.json.Value = .null,
};

/// A JSON-RPC 2.0 response. Exactly one of `result` and `error` is written.
pub const Response = struct {
    id: ?Id = null,
    result: ?std.json.Value = null,
    @"error": ?Error = null,

    pub fn jsonStringify(self: Response, jw: anytype) !void {
        assert(self.result == null or self.@"error" == null);
        try jw.beginObject();
        try jw.objectField("jsonrpc");
        try jw.write(version);
        try jw.objectField("id");
        try jw.write(self.id);
        if (self.@"error") |failure| {
            try jw.objectField("error");
            try jw.write(failure);
        } else {
            try jw.objectField("result");
            try jw.write(self.result orelse std.json.Value.null);
        }
        try jw.endObject();
    }
};

/// A validated request plus whether the client supplied an id; requests
/// without one are notifications and never receive a response.
pub const ParsedRequest = struct {
    request: Request,
    id_present: bool,
};

pub const ParseError = error{ OutOfMemory, SyntaxError, InvalidRequest };

/// Parses and validates one JSON-RPC 2.0 request. `SyntaxError` maps to
/// -32700 and `InvalidRequest` to -32600 in the server.
pub fn parse_request(arena: std.mem.Allocator, bytes: []const u8) ParseError!ParsedRequest {
    assert(bytes.len <= message_bytes_max);
    const parsed = std.json.parseFromSlice(std.json.Value, arena, bytes, .{}) catch |err| {
        return switch (err) {
            error.OutOfMemory => error.OutOfMemory,
            else => error.SyntaxError,
        };
    };
    // The arena frees the parsed tree together with everything else.
    if (parsed.value != .object) return error.InvalidRequest;
    const object = parsed.value.object;
    const rpc = object.get("jsonrpc") orelse return error.InvalidRequest;
    if (rpc != .string or !std.mem.eql(u8, rpc.string, version)) return error.InvalidRequest;
    const method = object.get("method") orelse return error.InvalidRequest;
    if (method != .string or method.string.len == 0) return error.InvalidRequest;
    assert(method.string.len > 0);
    const params = object.get("params") orelse std.json.Value.null;
    if (params != .object and params != .null) return error.InvalidRequest;
    var id: ?Id = null;
    var id_present = false;
    if (object.get("id")) |value| {
        id = (Id.from_value(value) catch return error.InvalidRequest);
        id_present = true;
    }
    return .{
        .request = .{ .id = id, .method = method.string, .params = params },
        .id_present = id_present,
    };
}

/// Reads one newline-delimited message and returns it without the newline.
/// Returns null at end of input. Blank lines are keep-alives and are skipped.
/// The reader's buffer bounds a single line; `takeDelimiter` reports
/// `error.StreamTooLong` when a line does not fit.
pub fn read_message(reader: *std.Io.Reader) error{ ReadFailed, StreamTooLong }!?[]const u8 {
    while (true) {
        const raw = (try reader.takeDelimiter('\n')) orelse return null;
        const line = std.mem.trim(u8, raw, " \t\r");
        if (line.len == 0) continue;
        assert(line.len <= message_bytes_max);
        return line;
    }
}

/// Writes one message followed by the framing newline. JSON string escaping
/// guarantees no interior newline, so the writer's output is one line.
pub fn write_message(writer: *std.Io.Writer, value: anytype) !void {
    assert(@TypeOf(value) != void);
    // Stringify escapes interior newlines, so this stays one framed line.
    try std.json.Stringify.value(value, .{}, writer);
    try writer.writeByte('\n');
}

/// Writes `{"jsonrpc":"2.0","id":<id>,"result":<value>}` for any typed value,
/// so handlers do not have to build `std.json.Value` trees for fixed shapes.
pub fn write_result(writer: *std.Io.Writer, id: ?Id, value: anytype) !void {
    assert(@TypeOf(value) != void);
    var stringify: std.json.Stringify = .{ .writer = writer };
    try stringify.beginObject();
    try stringify.objectField("jsonrpc");
    try stringify.write(version);
    try stringify.objectField("id");
    try stringify.write(id);
    try stringify.objectField("result");
    try stringify.write(value);
    try stringify.endObject();
    try writer.writeByte('\n');
}

/// Writes `{"jsonrpc":"2.0","id":<id>,"error":<failure>}`.
pub fn write_error(writer: *std.Io.Writer, id: ?Id, failure: Error) !void {
    assert(failure.message.len > 0);
    var stringify: std.json.Stringify = .{ .writer = writer };
    try stringify.beginObject();
    try stringify.objectField("jsonrpc");
    try stringify.write(version);
    try stringify.objectField("id");
    try stringify.write(id);
    try stringify.objectField("error");
    try stringify.write(failure);
    try stringify.endObject();
    try writer.writeByte('\n');
    assert(failure.code != .parse_error or id == null);
}

test "framing round-trips one message per line" {
    var buffer: [1024]u8 = undefined;
    var writer = std.Io.Writer.fixed(&buffer);
    try write_message(&writer, .{ .jsonrpc = version, .method = "ping", .id = @as(i64, 7) });
    try std.testing.expect(std.mem.indexOfScalar(u8, writer.buffered(), '\n') != null);
}

test "parse_request accepts a request and rejects bad JSON" {
    var arena_state = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena_state.deinit();
    const arena = arena_state.allocator();
    const parsed = try parse_request(arena, "{\"jsonrpc\":\"2.0\",\"id\":1,\"method\":\"ping\"}");
    try std.testing.expect(parsed.id_present);
    try std.testing.expectEqual(@as(i64, 1), parsed.request.id.?.integer);
    try std.testing.expectError(error.SyntaxError, parse_request(arena, "{\"jsonrpc\":"));
    try std.testing.expectError(error.InvalidRequest, parse_request(arena, "[]"));
}
