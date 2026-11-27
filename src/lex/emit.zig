// SPDX-License-Identifier: Apache-2.0

//! Formatting a token for the engine: one line, then `process_line`.
//!
//! The lexer's whole output is the sequence of lines it hands to
//! `cobra_prim.c:process_line`, which splits them into class, length and text
//! and builds the token records. Three shapes exist in `cobra_lex.c`:
//!
//!   * `show2`: `class<TAB>length<TAB>text`, for every classified token;
//!   * `show1`: the text alone, for a character that stands for itself
//!     (`token()`), which `process_line` handles as a one-byte token;
//!   * `line`: `line<TAB>number<TAB>file`, which carries the position and is
//!     what `process_line` checks its own counters against.
//!
//! `printf("%s\t%d\t%s", ...)` is replaced by a direct copy into
//! `Pre.lex_out`: for these three shapes the bytes are identical, the length
//! field is a decimal `int`, and the truncation rule is `snprintf`'s (at most
//! `output_max - 1` bytes, then a NUL). No formatted output is lost: a token's
//! text is at most `text_max` and the class at most a dozen bytes, both far
//! below `output_max`.
//!
//! Bounds: every write stops at `output_max - 1` bytes, which is the C's
//! `snprintf` bound; only an absurdly long file name in a `line` record can
//! reach it.

const std = @import("std");
const assert = std.debug.assert;
const token_class = @import("zibra_token_class");
const engine = @import("engine.zig");

/// A bounded writer over one `Pre.lex_out`-sized buffer.
const Writer = struct {
    dest: []u8,
    used: usize = 0,

    fn text(writer: *Writer, bytes: []const u8) void {
        assert(writer.used < writer.dest.len);
        assert(writer.dest.len >= 1);
        const room = writer.dest.len - 1 - writer.used;
        const count = @min(room, bytes.len);
        @memcpy(writer.dest[writer.used..][0..count], bytes[0..count]);
        writer.used += count;
    }

    fn byte(writer: *Writer, value: u8) void {
        assert(writer.used < writer.dest.len);
        assert(writer.dest.len >= 1);
        if (writer.used + 1 > writer.dest.len - 1) return;
        writer.dest[writer.used] = value;
        writer.used += 1;
    }

    fn integer(writer: *Writer, value: i64) void {
        assert(value >= -999_999_999_999);
        var buffer: [20]u8 = undefined;
        const printed = std.fmt.bufPrint(&buffer, "{d}", .{value}) catch unreachable;
        assert(printed.len >= 1);
        writer.text(printed);
    }

    fn finish(writer: *Writer) []const u8 {
        assert(writer.used < writer.dest.len);
        assert(writer.dest.len >= 1);
        writer.dest[writer.used] = 0;
        return writer.dest[0..writer.used];
    }
};

/// `show2`: emits `class`, `text` and the text's length, then `process_line`.
pub fn emit(class: token_class.TokenClass, text: []const u8, cid: c_int) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    assert(text.len <= engine.text_max);
    var writer = Writer{ .dest = engine.at(cid).lex_out[0..] };
    writer.text(token_class.text(class));
    writer.byte('\t');
    writer.integer(@intCast(text.len));
    writer.byte('\t');
    writer.text(text);
    deliver(writer.finish(), cid);
    assert(writer.used <= engine.output_max - 1);
}

/// `show2` with the text assembled from parts: the C's `snprintf("#%s", word)`.
pub fn emit_joined(class: token_class.TokenClass, parts: []const []const u8, cid: c_int) void {
    assert(cid >= 0);
    assert(parts.len >= 1);
    var length: usize = 0;
    for (parts) |part| length += part.len;
    assert(length <= engine.text_max);
    var writer = Writer{ .dest = engine.at(cid).lex_out[0..] };
    writer.text(token_class.text(class));
    writer.byte('\t');
    writer.integer(@intCast(length));
    writer.byte('\t');
    for (parts) |part| writer.text(part);
    deliver(writer.finish(), cid);
    assert(writer.used <= engine.output_max - 1);
}

/// `show1`: a character that stands for itself.
pub fn emit_single(text: []const u8, cid: c_int) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    assert(text.len <= engine.text_max);
    var writer = Writer{ .dest = engine.at(cid).lex_out[0..] };
    writer.text(text);
    deliver(writer.finish(), cid);
    assert(writer.used <= engine.output_max - 1);
}

/// The `line` record: current number and file, which is how the engine learns
/// where the tokens that follow came from.
pub fn line(cid: c_int) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    const state = engine.at(cid);
    assert(state.lex_lineno >= 0);
    var writer = Writer{ .dest = state.lex_out[0..] };
    writer.text("line");
    writer.byte('\t');
    writer.integer(state.lex_lineno);
    writer.byte('\t');
    writer.text(c_string(state.lex_fname));
    deliver(writer.finish(), cid);
    assert(writer.used <= engine.output_max - 1);
}

/// The `cpp EOF` record the engine asks for when `-eof` is on.
pub fn add_eof(cid: c_int) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    emit(.cpp, "EOF", cid);
    assert(engine.at(cid).lex_out[0] == 'c');
}

/// Formats `# <line> <text>` the way the C's `snprintf` did, into `dest`, and
/// returns the bytes. Used for the marker line a `#` line with a quoted file
/// name becomes.
pub fn marker(line_number: i32, text: []const u8, dest: []u8, cid: c_int) []const u8 {
    assert(cid >= 0);
    assert(dest.len >= engine.output_max);
    assert(line_number >= 0);
    var writer = Writer{ .dest = dest };
    writer.text("# ");
    writer.integer(line_number);
    writer.byte(' ');
    writer.text(text);
    return writer.finish();
}

/// Hands one formatted line to the engine's token builder.
fn deliver(formatted: []const u8, cid: c_int) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    assert(formatted.len <= engine.output_max - 1);
    const state = engine.at(cid);
    assert(@intFromPtr(formatted.ptr) == @intFromPtr(&state.lex_out[0]));
    engine.process_line(@ptrCast(@constCast(formatted.ptr)), cid);
}

/// The bytes of a NUL-terminated name the engine owns.
fn c_string(name: [*c]const u8) []const u8 {
    assert(name != null);
    var length: usize = 0;
    while (name[length] != 0) : (length += 1) {
        assert(length < engine.text_max);
    }
    return name[0..length];
}
