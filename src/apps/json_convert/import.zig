// SPDX-License-Identifier: Apache-2.0

//! `json_import`: one Cobra JSON report file, read into `report.zig`'s lists.
//!
//! The C reads the file twice. The first pass (`phase == 0`) only counts the
//! `"type"`, `"file"` and `"line"` fields and creates a report where the record
//! is closed by a `"cobra"` field; if no record had one, it reopens the file and
//! runs the same body again with `phase == 1`, where a report is created as soon
//! as the type, file and line are all known. The port keeps both passes, the
//! same `strstr`-and-quote scanning, the same field buffers, and the same
//! bookkeeping of which field is cleared after a report — including that the
//! type branch clears the type and the line, and the line and file branches
//! clear the file and the line.
//!
//! `goto again` is the outer loop here. A record whose field values exceed the
//! 512-byte buffer is truncated and terminated (the C's `strncpy` leaves no
//! terminator for a longer value and the next `strlen` runs past the buffer);
//! that is the one place the port is deliberately bounded.

const std = @import("std");
const assert = std.debug.assert;
const report = @import("report.zig");
const c_stdio = @import("zibra_compat").stdio;

extern fn fopen(path: [*c]const u8, mode: [*c]const u8) ?*anyopaque;
extern fn fgets(buffer: [*c]u8, size: c_int, stream: ?*anyopaque) [*c]u8;
extern fn fclose(stream: ?*anyopaque) c_int;
extern fn fprintf(stream: ?*anyopaque, format: [*c]const u8, ...) c_int;
extern fn atoi(text: [*c]const u8) c_int;

/// The three 512-byte field buffers and the `int` they build up.
const Fields = struct {
    fnm: [report.field_bytes]u8 = @splat(0),
    kind: [report.field_bytes]u8 = @splat(0),
    msg: [report.field_bytes]u8 = @splat(0),
    line: c_int = -1,
};

/// `json_import(f)`: returns `ntp`, the number of `"type"` fields read.
///
/// `counts` is the counting pass `count_fields` made, or null when the file
/// could not be opened (the caller has printed the C's message). The C reads
/// the file twice; so does the port: once to count, then once more in the phase
/// the counts select — phase 0 when a record carried a `"cobra"` field (its
/// reports are created there), phase 1 otherwise.
pub fn json_import(path: [*c]const u8, counts: ?[4]c_int) c_int {
    assert(path != null);
    assert(report.line_bytes > report.field_bytes);
    const survey = counts orelse return 0;
    if (survey[3] != 0) return recording_pass(path, 0);
    if (survey[0] == 0 or survey[1] == 0 or survey[2] == 0) {
        _ = fprintf(c_stdio.stderr(), "warning: no useable records found " ++
            "(file, line, or cobra fields missing)\n");
        return survey[0];
    }
    if (survey[2] != survey[1] or survey[0] != survey[2]) {
        _ = fprintf(c_stdio.stderr(), "warning: not all records have type, file and line fields\n");
    }
    return recording_pass(path, 1);
}

/// A phase-0 or phase-1 pass that creates reports; returns its `ntp`.
fn recording_pass(path: [*c]const u8, phase: c_int) c_int {
    assert(phase == 0 or phase == 1);
    var counters: [5]c_int = .{ 0, 0, 0, 0, 0 };
    const read = pass(path, phase, &counters);
    assert(read);
    return counters[0];
}

/// Counts the four field names in `path`, for `report.reserve`'s bounds; null
/// when the file cannot be opened.
///
/// The scan is the parser's own, with `counting` set: the same lines and the
/// same fields, but no report is created, because the tables it would go into
/// have not been reserved yet.
pub fn count_fields(path: [*c]const u8) ?[4]c_int {
    assert(path != null);
    var counters: [5]c_int = .{ 0, 0, 0, 0, 0 };
    counting = true;
    defer counting = false;
    if (!pass(path, 0, &counters)) return null;
    assert(counters[4] >= 0);
    return .{ counters[0], counters[1], counters[2], counters[4] };
}

/// True while `count_fields` is scanning: `emit` then does nothing.
var counting: bool = false;

/// One pass over the file. `counters` is `{ntp, nln, nfl, 0, ncb}`.
/// Returns false when the file could not be opened again.
fn pass(path: [*c]const u8, phase: c_int, counters: *[5]c_int) bool {
    assert(path != null);
    assert(phase == 0 or phase == 1);
    const handle = fopen(path, "r") orelse return false;
    var fields = Fields{};
    var buffer: [report.line_bytes]u8 = @splat(0);
    while (fgets(&buffer, @intCast(buffer.len), handle) != null) {
        record_line(&fields, &buffer, phase, counters);
    }
    if (phase == 1 and fields.kind[0] != 0 and fields.fnm[0] != 0 and fields.line >= 0) {
        emit(&fields);
    }
    _ = fclose(handle);
    return true;
}

/// The four `strstr` arms of the C's loop, in its order, then `"cobra"`.
fn record_line(
    fields: *Fields,
    buffer: *[report.line_bytes]u8,
    phase: c_int, //
    counters: *[5]c_int,
) void {
    assert(buffer.len == report.line_bytes);
    assert(phase == 0 or phase == 1);
    if (quoted(buffer, "\"type\"")) |value| {
        put(&fields.kind, value);
        counters[0] += 1;
        if (phase == 1 and fields.fnm[0] != 0 and fields.line >= 0) {
            emit(fields);
            fields.kind[0] = 0;
            fields.line = -1;
        }
        return;
    }
    if (index_of(buffer, "\"line\"")) |at| {
        line_field(fields, buffer, at, phase, counters);
        return;
    }
    if (quoted(buffer, "\"file\"")) |value| {
        put(&fields.fnm, value);
        counters[2] += 1;
        if (phase == 1 and fields.kind[0] != 0 and fields.line >= 0) {
            emit(fields);
            fields.fnm[0] = 0;
            fields.line = -1;
        }
        return;
    }
    if (quoted(buffer, "\"message\"")) |value| {
        put(&fields.msg, value);
        return;
    }
    cobra_field(fields, buffer, phase, counters);
}

/// The `"line"` arm: the first digit after the field name is the line number.
fn line_field(
    fields: *Fields,
    buffer: *[report.line_bytes]u8,
    at: usize,
    phase: c_int, //
    counters: *[5]c_int,
) void {
    assert(at + 6 < buffer.len);
    assert(buffer[at] == '"');
    var scan = at + 6;
    while (scan < buffer.len and buffer[scan] != 0 and !is_digit(buffer[scan])) scan += 1;
    if (scan >= buffer.len or !is_digit(buffer[scan])) return;
    fields.line = atoi(@ptrCast(buffer[scan..].ptr));
    counters[1] += 1;
    if (phase == 1 and fields.kind[0] != 0 and fields.fnm[0] != 0) {
        emit(fields);
        fields.fnm[0] = 0;
        fields.line = -1;
    }
}

/// The `"cobra"` arm: a phase-0 record that carries `"a b c"` after the name.
fn cobra_field(
    fields: *Fields,
    buffer: *[report.line_bytes]u8,
    phase: c_int, //
    counters: *[5]c_int,
) void {
    assert(buffer.len == report.line_bytes);
    assert(counters[4] >= 0);
    if (phase != 0) return;
    const at = index_of(buffer, "\"cobra\"") orelse return;
    var scan = at + 7;
    while (scan < buffer.len and buffer[scan] != '"') scan += 1;
    if (scan >= buffer.len) return;
    if (fields.kind[0] == 0 or fields.fnm[0] == 0 or fields.line < 0) return;
    if (parse_cobra(buffer[scan..]) != 3) return;
    emit(fields);
    counters[4] += 1;
    fields.fnm[0] = 0;
    fields.line = -1;
}

/// `sscanf(q, "\"%d %d %d\"", &a, &b, &c) == 3`.
fn parse_cobra(text: []const u8) usize {
    assert(text.len > 0);
    assert(text.len <= report.line_bytes);
    var at: usize = 0;
    if (text.len == 0 or text[0] != '"') return 0;
    at += 1;
    var converted: usize = 0;
    while (converted < 3) : (converted += 1) {
        while (at < text.len and is_space(text[at])) at += 1;
        const start = at;
        if (at < text.len and (text[at] == '-' or text[at] == '+')) at += 1;
        while (at < text.len and is_digit(text[at])) at += 1;
        if (at == start or (at == start + 1 and !is_digit(text[at - 1]))) return converted;
    }
    return converted;
}

/// `strstr(buf, name)` then the quoted value after it, or null.
fn quoted(buffer: *[report.line_bytes]u8, name: []const u8) ?[]u8 {
    assert(name.len > 2);
    assert(name[0] == '"');
    const at = index_of(buffer, name) orelse return null;
    var scan = at + name.len;
    while (scan < buffer.len and buffer[scan] != 0 and buffer[scan] != '"') scan += 1;
    if (scan >= buffer.len or buffer[scan] != '"') return null;
    const start = scan + 1;
    scan = start;
    while (scan < buffer.len and buffer[scan] != 0 and buffer[scan] != '"') scan += 1;
    if (scan >= buffer.len) return null;
    return buffer[start..scan];
}

/// `strstr` over a NUL-terminated line.
///
/// Measured: musl's `strstr` (two-way search) is slower than Zig's
/// `std.mem.indexOf` for these short needles in a 1024-byte buffer, so this is
/// the Zig search; the C's glibc `strstr` is SSE2 and three times cheaper per
/// call (`docs/apps.md` records the ratio).
fn index_of(buffer: *[report.line_bytes]u8, needle: []const u8) ?usize {
    assert(needle.len > 0);
    assert(buffer.len == report.line_bytes);
    const text = std.mem.sliceTo(buffer, 0);
    return std.mem.indexOf(u8, text, needle);
}

/// `strcpy(dst, "")` then `strncpy(dst, value, sizeof(dst) - 1)`.
fn put(dst: *[report.field_bytes]u8, value: []const u8) void {
    assert(dst.len == report.field_bytes);
    assert(value.len <= report.line_bytes);
    const length = @min(value.len, dst.len - 1);
    @memcpy(dst[0..length], value[0..length]);
    dst[length] = 0;
}

/// `add_report(Type, Msg, fnm, lnr)` over the current field buffers.
fn emit(fields: *Fields) void {
    if (counting) return;
    assert(fields.kind[0] != 0);
    assert(fields.fnm[0] != 0);
    report.add_report(ptr(&fields.kind), ptr(&fields.msg), ptr(&fields.fnm), fields.line);
}

fn ptr(buffer: *[report.field_bytes]u8) [*:0]const u8 {
    assert(report.field_bytes == 512);
    assert(buffer.len == report.field_bytes);
    return @ptrCast(buffer);
}

fn is_digit(byte: u8) bool {
    assert(@sizeOf(u8) == 1);
    assert(byte <= 0xff);
    return byte >= '0' and byte <= '9';
}

fn is_space(byte: u8) bool {
    assert(@sizeOf(u8) == 1);
    assert(byte <= 0xff);
    return byte == ' ' or byte == '\t' or byte == '\n' or byte == '\r';
}
