// SPDX-License-Identifier: Apache-2.0

//! Minimal HTTP/1.1 for the local web UI, implemented in-house so Zibra keeps
//! its zero-dependency rule. It parses exactly what the UI emits — origin-form
//! request line, `name: value` headers, an optional body — and answers anything
//! else with a status code rather than guessing. Keep-alive is off: one
//! request per connection, `Connection: close` on every response.
//!
//! Parsing borrows the input: `Request` fields are slices of the bytes handed
//! to `parse`, and `Storage` holds the header array, so nothing allocates and
//! nothing outlives the request buffer. Every bound is explicit:
//!
//! * `bytes_max` — the whole header block, matching `net.request_bytes_max`;
//! * `headers_max` — header count;
//! * `target_max` — request-target length.
//!
//! Exceeding a bound is a status the client understands (`413`, `414`, `431`),
//! never a truncation.

const std = @import("std");
const assert = std.debug.assert;

/// Request-target and header-block ceiling. The net layer reads no more than
/// this before handing the bytes to `parse`, so the parser and the connection
/// agree on one number.
pub const bytes_max: usize = 64 * 1024;

/// Headers accepted per request. The web UI sends a handful; the bound exists
/// so a hostile client cannot make the header array grow.
pub const headers_max: usize = 32;

/// Longest accepted request-target, matching `constants.path_max` / 2.
pub const target_max: usize = 2048;

pub const Status = enum(u16) {
    ok = 200,
    no_content = 204,
    bad_request = 400,
    not_found = 404,
    method_not_allowed = 405,
    request_timeout = 408,
    payload_too_large = 413,
    uri_too_long = 414,
    headers_too_large = 431,
    internal_server_error = 500,
    not_implemented = 501,
    service_unavailable = 503,
    version_not_supported = 505,

    pub fn code(status: Status) u16 {
        assert(@backingInt(status) >= @backingInt(Status.ok));
        assert(@backingInt(status) <= @backingInt(Status.version_not_supported));
        return @backingInt(status);
    }

    /// The reason phrase sent on the status line. Fixed strings only: the
    /// response bytes a test compares must not depend on locale or input.
    pub fn reason(status: Status) []const u8 {
        assert(@backingInt(status) >= @backingInt(Status.ok));
        assert(@backingInt(status) <= @backingInt(Status.version_not_supported));
        return switch (status) {
            .ok => "OK",
            .no_content => "No Content",
            .bad_request => "Bad Request",
            .not_found => "Not Found",
            .method_not_allowed => "Method Not Allowed",
            .request_timeout => "Request Timeout",
            .payload_too_large => "Payload Too Large",
            .uri_too_long => "URI Too Long",
            .headers_too_large => "Request Header Fields Too Large",
            .internal_server_error => "Internal Server Error",
            .not_implemented => "Not Implemented",
            .service_unavailable => "Service Unavailable",
            .version_not_supported => "HTTP Version Not Supported",
        };
    }
};

pub const Method = enum { get, head, post };

pub const Version = enum { http_1_0, http_1_1 };

pub const Header = struct {
    /// As sent, so matching is the caller's choice (`Request.header` folds
    /// case, per RFC 9110, field names being case-insensitive).
    name: []const u8,
    value: []const u8,
};

pub const Request = struct {
    method: Method,
    target: []const u8,
    version: Version,
    headers: []const Header,
    /// Body bytes after the header block; empty unless `Content-Length` says
    /// otherwise, which `parse` has already validated.
    body: []const u8,

    /// Case-insensitive field lookup; the first match wins.
    pub fn header(request: Request, name: []const u8) ?[]const u8 {
        assert(name.len > 0);
        for (request.headers) |field| {
            if (std.ascii.eqlIgnoreCase(field.name, name)) return field.value;
        }
        return null;
    }
};

/// Caller-owned storage for the parsed headers. Reused across requests.
pub const Storage = struct {
    headers: [headers_max]Header = undefined,
    count: usize = 0,

    pub fn reset(storage: *Storage) void {
        assert(storage.count <= headers_max);
        assert(storage.count <= storage.headers.len);
        storage.count = 0;
    }
};

pub const Result = union(enum) {
    request: Request,
    /// The request is malformed; answer with this status and close.
    rejected: Status,
};

const head_end_marker = "\r\n\r\n";

/// Parses one HTTP/1.1 request from `bytes`, which must hold the whole head
/// (the net layer reads until `\r\n\r\n` or `bytes_max`, whichever first).
pub fn parse(bytes: []const u8, storage: *Storage) Result {
    storage.reset();
    const end = std.mem.indexOf(u8, bytes, head_end_marker);
    if (end == null) {
        // Nothing ended the head: oversized if we filled the ceiling, else
        // truncated or not HTTP at all.
        return .{ .rejected = if (bytes.len >= bytes_max) .headers_too_large else .bad_request };
    }
    const head = bytes[0..end.?];
    const body = bytes[end.? + head_end_marker.len ..];
    if (head.len == 0) return .{ .rejected = .bad_request };

    var lines = std.mem.splitSequence(u8, head, "\r\n");
    const request_line = lines.next() orelse return .{ .rejected = .bad_request };
    const start = parse_request_line(request_line) catch |err| {
        return .{ .rejected = status_of(err) };
    };
    var result = start;

    while (lines.next()) |line| {
        if (line.len == 0) return .{ .rejected = .bad_request };
        if (std.mem.indexOfAny(u8, line, "\r\n") != null) return .{ .rejected = .bad_request };
        const field = parse_header(line) orelse return .{ .rejected = .bad_request };
        if (storage.count >= headers_max) return .{ .rejected = .headers_too_large };
        storage.headers[storage.count] = field;
        storage.count += 1;
    }

    // A declared length must match the bytes that arrived: a short body is a
    // protocol error, and extra bytes are not ours to ignore.
    const declared = content_length(storage.headers[0..storage.count]) catch |err|
        return .{ .rejected = status_of(err) };
    const expected = declared orelse 0;
    if (body.len != expected) return .{ .rejected = .bad_request };
    assert(expected == body.len);

    result.body = body;
    result.headers = storage.headers[0..storage.count];
    assert(result.headers.len <= headers_max);
    return .{ .request = result };
}

/// Every parse failure names the status the client should see, so a rejection
/// is never a generic 400 when a more specific one is true.
const LineError = error{
    BadRequest,
    NotImplemented,
    VersionNotSupported,
    UriTooLong,
    PayloadTooLarge,
};

fn status_of(err: LineError) Status {
    return switch (err) {
        error.BadRequest => .bad_request,
        error.NotImplemented => .not_implemented,
        error.VersionNotSupported => .version_not_supported,
        error.UriTooLong => .uri_too_long,
        error.PayloadTooLarge => .payload_too_large,
    };
}

fn parse_request_line(line: []const u8) LineError!Request {
    assert(line.len > 0);
    var tokens = std.mem.splitScalar(u8, line, ' ');
    const method_text = tokens.next() orelse return error.BadRequest;
    const target = tokens.next() orelse return error.BadRequest;
    const version_text = tokens.next() orelse return error.BadRequest;
    if (tokens.next() != null) return error.BadRequest;
    if (method_text.len == 0) return error.BadRequest;
    for (method_text) |byte| {
        if (!is_token_byte(byte)) return error.BadRequest;
    }
    const request = Request{
        .method = try parse_method(method_text),
        .target = try check_target(target),
        .version = try parse_version(version_text),
        .headers = &.{},
        .body = "",
    };
    assert(request.target.len > 0);
    return request;
}

/// A syntactically valid but unknown method is `501`, not `400`: the request
/// is well formed, this server just does not implement it.
fn parse_method(text: []const u8) LineError!Method {
    if (std.mem.eql(u8, text, "GET")) return .get;
    if (std.mem.eql(u8, text, "HEAD")) return .head;
    if (std.mem.eql(u8, text, "POST")) return .post;
    return error.NotImplemented;
}

fn check_target(target: []const u8) LineError![]const u8 {
    if (target.len == 0) return error.BadRequest;
    if (target[0] != '/') return error.BadRequest;
    if (target.len > target_max) return error.UriTooLong;
    for (target) |byte| {
        // Control characters and spaces cannot appear in a request-target.
        if (byte <= 0x20 or byte == 0x7f) return error.BadRequest;
    }
    return target;
}

fn parse_version(text: []const u8) LineError!Version {
    if (std.mem.eql(u8, text, "HTTP/1.1")) return .http_1_1;
    if (std.mem.eql(u8, text, "HTTP/1.0")) return .http_1_0;
    if (std.mem.startsWith(u8, text, "HTTP/")) return error.VersionNotSupported;
    return error.BadRequest;
}

fn parse_header(line: []const u8) ?Header {
    assert(line.len > 0);
    const colon = std.mem.indexOfScalar(u8, line, ':') orelse return null;
    const name = line[0..colon];
    if (name.len == 0) return null;
    for (name) |byte| {
        // Field-name tokens may not contain separators or whitespace.
        if (!is_token_byte(byte)) return null;
    }
    const value = std.mem.trim(u8, line[colon + 1 ..], " \t");
    if (value.len + name.len > bytes_max) return null;
    return .{ .name = name, .value = value };
}

fn is_token_byte(byte: u8) bool {
    return switch (byte) {
        'a'...'z', 'A'...'Z', '0'...'9' => true,
        '!', '#', '$', '%', '&', '\'', '*', '+', '-', '.', '^', '_', '`', '|', '~' => true,
        else => false,
    };
}

fn content_length(headers: []const Header) LineError!?usize {
    var result: ?usize = null;
    for (headers) |field| {
        if (!std.ascii.eqlIgnoreCase(field.name, "Content-Length")) continue;
        if (field.value.len == 0) return error.BadRequest;
        var value: usize = 0;
        for (field.value) |byte| {
            if (byte < '0' or byte > '9') return error.BadRequest;
            value = std.math.mul(usize, value, 10) catch return error.PayloadTooLarge;
            value = std.math.add(usize, value, byte - '0') catch return error.PayloadTooLarge;
            if (value > bytes_max) return error.PayloadTooLarge;
        }
        if (result) |previous| {
            // Repeated lengths must agree; a disagreement is malformed.
            if (previous != value) return error.BadRequest;
        }
        result = value;
    }
    return result;
}

/// Writes one complete response: status line, caller headers in the given
/// order, `Content-Length`, `Connection: close`, then the body.
pub fn write_response(
    writer: *std.Io.Writer,
    status: Status,
    headers: []const Header,
    body: []const u8,
) !void {
    assert(status.code() >= 100);
    assert(status.code() < 600);
    try writer.print("HTTP/1.1 {d} {s}\r\n", .{ status.code(), status.reason() });
    for (headers) |field| {
        try writer.print("{s}: {s}\r\n", .{ field.name, field.value });
    }
    try writer.print("Content-Length: {d}\r\n", .{body.len});
    try writer.writeAll("Connection: close\r\n\r\n");
    try writer.writeAll(body);
    assert(writer.buffered().len >= body.len);
}

/// `write_response` into a caller buffer, for the socket path which sends one
/// contiguous slice. Fails rather than truncating when the buffer is small.
pub fn render(
    buffer: []u8,
    status: Status,
    headers: []const Header,
    body: []const u8,
) error{NoSpaceLeft}![]const u8 {
    var writer: std.Io.Writer = .fixed(buffer);
    write_response(&writer, status, headers, body) catch |err| switch (err) {
        error.WriteFailed => return error.NoSpaceLeft,
    };
    const written = writer.buffered();
    assert(written.len <= buffer.len);
    return written;
}

test "a valid GET request parses with headers and an empty body" {
    const raw = "GET /status HTTP/1.1\r\nHost: 127.0.0.1\r\nAccept: text/html\r\n\r\n";
    var storage: Storage = .{};
    switch (parse(raw, &storage)) {
        .request => |request| {
            try std.testing.expectEqual(Method.get, request.method);
            try std.testing.expectEqualStrings("/status", request.target);
            try std.testing.expectEqual(Version.http_1_1, request.version);
            try std.testing.expectEqual(@as(usize, 2), request.headers.len);
            try std.testing.expectEqualStrings("127.0.0.1", request.header("host").?);
            try std.testing.expectEqualStrings("text/html", request.header("ACCEPT").?);
            try std.testing.expectEqual(@as(?[]const u8, null), request.header("Content-Length"));
            try std.testing.expectEqual(@as(usize, 0), request.body.len);
        },
        .rejected => |status| {
            std.debug.print("unexpected rejection {d}\n", .{status.code()});
            return error.TestUnexpectedResult;
        },
    }
    // The parse borrows the input; it did not copy the header block.
    try std.testing.expect(@intFromPtr(storage.headers[0].name.ptr) >= @intFromPtr(raw.ptr));
}

test "a POST with a matching body parses, and 1.0 is accepted" {
    const raw = "POST /analyze HTTP/1.0\r\nContent-Length: 5\r\n\r\nhello";
    var storage: Storage = .{};
    switch (parse(raw, &storage)) {
        .request => |request| {
            try std.testing.expectEqual(Method.post, request.method);
            try std.testing.expectEqual(Version.http_1_0, request.version);
            try std.testing.expectEqualStrings("hello", request.body);
        },
        .rejected => return error.TestUnexpectedResult,
    }
    // A body shorter than the declared length is a protocol error.
    const short = "POST /analyze HTTP/1.1\r\nContent-Length: 9\r\n\r\nhello";
    switch (parse(short, &storage)) {
        .request => return error.TestUnexpectedResult,
        .rejected => |status| try std.testing.expectEqual(Status.bad_request, status),
    }
}

test "a request with no request line is rejected as a bad request" {
    var storage: Storage = .{};
    switch (parse("\r\n\r\n", &storage)) {
        .request => return error.TestUnexpectedResult,
        .rejected => |status| try std.testing.expectEqual(Status.bad_request, status),
    }
    switch (parse("", &storage)) {
        .request => return error.TestUnexpectedResult,
        .rejected => |status| try std.testing.expectEqual(Status.bad_request, status),
    }
}

test "a bad method is not implemented, a bad request line is a bad request" {
    var storage: Storage = .{};
    const unknown = "G3T / HTTP/1.1\r\n\r\n";
    switch (parse(unknown, &storage)) {
        .request => return error.TestUnexpectedResult,
        .rejected => |status| try std.testing.expectEqual(Status.not_implemented, status),
    }
    const two_tokens = "GET /status\r\n\r\n";
    switch (parse(two_tokens, &storage)) {
        .request => return error.TestUnexpectedResult,
        .rejected => |status| try std.testing.expectEqual(Status.bad_request, status),
    }
    const absolute = "GET http://x/ HTTP/1.1\r\n\r\n";
    switch (parse(absolute, &storage)) {
        .request => return error.TestUnexpectedResult,
        .rejected => |status| try std.testing.expectEqual(Status.bad_request, status),
    }
    const bad_version = "GET / HTTP/2.0\r\n\r\n";
    switch (parse(bad_version, &storage)) {
        .request => return error.TestUnexpectedResult,
        .rejected => |status| try std.testing.expectEqual(Status.version_not_supported, status),
    }
}

test "a header without a colon is rejected as a bad request" {
    var storage: Storage = .{};
    const raw = "GET / HTTP/1.1\r\nHost 127.0.0.1\r\n\r\n";
    switch (parse(raw, &storage)) {
        .request => return error.TestUnexpectedResult,
        .rejected => |status| try std.testing.expectEqual(Status.bad_request, status),
    }
    const empty_name = "GET / HTTP/1.1\r\n: value\r\n\r\n";
    switch (parse(empty_name, &storage)) {
        .request => return error.TestUnexpectedResult,
        .rejected => |status| try std.testing.expectEqual(Status.bad_request, status),
    }
}

test "an oversized header block is rejected with 431" {
    const raw = try std.testing.allocator.alloc(u8, bytes_max + 16);
    defer std.testing.allocator.free(raw);
    @memset(raw, 'a');
    @memcpy(raw[0.."GET / HTTP/1.1\r\nX: ".len], "GET / HTTP/1.1\r\nX: ");
    var storage: Storage = .{};
    switch (parse(raw, &storage)) {
        .request => return error.TestUnexpectedResult,
        .rejected => |status| try std.testing.expectEqual(Status.headers_too_large, status),
    }
    // Too many headers inside the byte ceiling is also 431.
    var many: [1024]u8 = undefined;
    var used: usize = 0;
    const head = "GET / HTTP/1.1\r\n";
    @memcpy(many[used..][0..head.len], head);
    used += head.len;
    var index: usize = 0;
    while (index < headers_max + 1) : (index += 1) {
        const line = try std.fmt.bufPrint(many[used..], "X-{d}: v\r\n", .{index});
        used += line.len;
    }
    @memcpy(many[used..][0..2], "\r\n");
    used += 2;
    switch (parse(many[0..used], &storage)) {
        .request => return error.TestUnexpectedResult,
        .rejected => |status| try std.testing.expectEqual(Status.headers_too_large, status),
    }
    // A long target is its own status, so the client knows what to fix.
    var long: [target_max + 32]u8 = undefined;
    @memcpy(long[0.."GET ".len], "GET ");
    @memset(long[4 .. 4 + target_max + 8], '/');
    @memcpy(long[4 + target_max + 8 ..][0.." HTTP/1.1\r\n\r\n".len], " HTTP/1.1\r\n\r\n");
    const request_bytes = long[0 .. 4 + target_max + 8 + " HTTP/1.1\r\n\r\n".len];
    switch (parse(request_bytes, &storage)) {
        .request => return error.TestUnexpectedResult,
        .rejected => |status| try std.testing.expectEqual(Status.uri_too_long, status),
    }
}

test "a known response is written byte for byte" {
    var buffer: [256]u8 = undefined;
    const headers = [_]Header{
        .{ .name = "Content-Type", .value = "text/plain; charset=utf-8" },
    };
    const response = try render(&buffer, .ok, &headers, "ok");
    const expected = "HTTP/1.1 200 OK\r\n" ++
        "Content-Type: text/plain; charset=utf-8\r\n" ++
        "Content-Length: 2\r\n" ++
        "Connection: close\r\n" ++
        "\r\n" ++
        "ok";
    try std.testing.expectEqualStrings(expected, response);

    // A rejection has the same shape and no body.
    const rejected = try render(&buffer, .bad_request, &.{}, "");
    try std.testing.expectEqualStrings(
        "HTTP/1.1 400 Bad Request\r\nContent-Length: 0\r\nConnection: close\r\n\r\n",
        rejected,
    );
    // A buffer too small is an error, never a truncated response.
    var tiny: [8]u8 = undefined;
    try std.testing.expectError(error.NoSpaceLeft, render(&tiny, .ok, &.{}, ""));
}
