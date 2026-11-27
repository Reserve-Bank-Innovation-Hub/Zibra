// SPDX-License-Identifier: Apache-2.0
const std = @import("std");
const assert = std.debug.assert;

pub const message_bytes_max = 8 * 1024 * 1024;

pub fn receive(reader: *std.Io.Reader, buffer: []u8) !?[]const u8 {
    assert(buffer.len > 0);
    assert(reader.seek <= reader.end);
    assert(reader.end <= reader.buffer.len);
    var length: ?usize = null;
    var header_bytes: usize = 0;
    for (0..64) |_| {
        const raw = (try reader.takeDelimiter('\n')) orelse {
            if (header_bytes == 0) return null;
            return error.TruncatedHeader;
        };
        header_bytes += raw.len + 1;
        if (header_bytes > 8192) return error.HeaderTooLarge;
        const line = std.mem.trimEnd(u8, raw, "\r");
        if (line.len == 0) {
            const size = length orelse return error.MissingContentLength;
            if (size == 0 or size > buffer.len) return error.InvalidContentLength;
            try reader.readSliceAll(buffer[0..size]);
            return buffer[0..size];
        }
        const colon = std.mem.indexOfScalar(u8, line, ':') orelse return error.InvalidHeader;
        if (!std.ascii.eqlIgnoreCase(line[0..colon], "Content-Length")) continue;
        if (length != null) return error.DuplicateContentLength;
        length = try std.fmt.parseInt(usize, std.mem.trim(u8, line[colon + 1 ..], " \t"), 10);
    }
    return error.TooManyHeaders;
}

pub fn send(io: std.Io, buffer: []u8, value: anytype) !void {
    assert(buffer.len > 0);
    var writer = std.Io.Writer.fixed(buffer);
    try std.json.Stringify.value(value, .{}, &writer);
    var header: [64]u8 = undefined;
    const prefix = try std.fmt.bufPrint(&header, "Content-Length: {d}\r\n\r\n", .{writer.end});
    try std.Io.File.stdout().writeStreamingAll(io, prefix);
    try std.Io.File.stdout().writeStreamingAll(io, writer.buffered());
}

pub fn check_depth(bytes: []const u8) !void {
    assert(bytes.len <= message_bytes_max);
    var depth: u16 = 0;
    var quoted = false;
    var escaped = false;
    for (bytes) |byte| {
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
            '{', '[' => {
                depth += 1;
                if (depth > 64) return error.JsonTooDeep;
            },
            '}', ']' => {
                if (depth == 0) return error.InvalidJson;
                depth -= 1;
            },
            else => {},
        }
    }
    if (depth != 0 or quoted) return error.InvalidJson;
}

pub fn get(value: std.json.Value, key: []const u8) !std.json.Value {
    assert(key.len > 0);
    if (value != .object) return error.InvalidParams;
    assert(value == .object);
    return value.object.get(key) orelse error.InvalidParams;
}

pub fn text(value: std.json.Value) ![]const u8 {
    if (value != .string) return error.InvalidParams;
    assert(value == .string);
    return value.string;
}

pub fn integer(value: std.json.Value) !i64 {
    if (value != .integer) return error.InvalidParams;
    assert(value == .integer);
    return value.integer;
}
