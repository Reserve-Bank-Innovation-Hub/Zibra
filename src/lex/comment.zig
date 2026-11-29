// SPDX-License-Identifier: Apache-2.0

//! Comments: one token per comment, with the text the C kept.
//!
//! The pinned lexer emits every comment as a single `cmnt` token: a block
//! comment from its opener to its closer, and a line comment from its marker up
//! to (but not including) the newline. The newline is pushed back, so the line
//! record that follows is still emitted once, by the main loop.
//!
//! Two of the C's details are load-bearing and are kept:
//!
//!   * A block comment that runs to end of input emits nothing at all: the loop
//!     ends, the text is NUL-terminated, and the caller's `show2` never runs
//!     because it is outside the loop. The comment is lost, and so is every
//!     token after it, because the input is spent.
//!   * A line comment that runs to end of input is *also* dropped, and the line
//!     counter is left one lower than the comment's line. Both are what the C
//!     does (`p_comment` decrements, then returns before emitting).
//!
//! Truncation is the C's: a line comment keeps at most `text_max - 8` bytes of
//! body and prints `warning: truncating comment longer than 2048 chars` once
//! per process, on the first comment that overflows. A block comment is
//! truncated silently by `source.append`, which is where the C truncated it too.
//!
//! Which markers open a comment is descriptor data: `//` always (every engine
//! map has it), `--` in Ada's map, `#` in Python's, and the block form the
//! baseline descriptor declares. See `profile_mod.zig` for why the baseline applies
//! in every map.

const std = @import("std");
const assert = std.debug.assert;
const character = @import("character.zig");
const engine = @import("engine.zig");
const emit = @import("emit.zig");
const source = @import("source.zig");
const profile_mod = @import("zibra_profile");

/// Longest close sequence a block comment can have, and the window this module
/// keeps to spot it.
const close_max: usize = 4;

/// Set once, on the first over-long line comment, exactly like the C's
/// function-local `static int lwarned`.
var truncated_warning_given: bool = false;

/// Reads a line comment whose marker `marker` was just consumed.
pub fn scan_line(cid: c_int, marker: []const u8) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    assert(marker.len >= 1 and marker.len <= close_max);
    source.set_text(marker, cid);
    const state = engine.at(cid);
    var body: [engine.text_max]u8 = undefined;
    var used: usize = 0;
    var n: c_int = 0;
    while (true) {
        n = source.nextchar(cid);
        if (used < engine.text_max - 8) {
            body[used] = @truncate(@as(c_uint, @bitCast(n)));
            used += 1;
        } else if (!truncated_warning_given) {
            truncated_warning_given = true;
            engine.report(
                engine.stderr(),
                "warning: truncating comment longer than {d} chars\n",
                .{engine.text_max},
            );
        }
        if (n == '\n' or n == engine.eof) break;
    }
    // The C undoes the line break it read, whether or not it will emit.
    state.lex_lineno -= 1;
    if (n == engine.eof) {
        source.pushback(engine.eof, cid);
        return;
    }
    assert(used < engine.text_max);
    // Everything after the first carriage return or newline is dropped: the
    // body cannot contain one, but the C's `strchr` says so explicitly.
    var length = used;
    var index: usize = 0;
    while (index < used) : (index += 1) {
        if (body[index] == '\r' or body[index] == '\n') {
            length = index;
            break;
        }
    }
    source.pushback('\n', cid);
    source.append_text(body[0..length], engine.text_max, cid);
    if (engine.no_cpp != 0) state.lex_lineno += 1;
    emit.emit(.cmnt, source.text(cid), cid);
    emit.line(cid);
    assert(state.lex_lineno >= 0);
}

/// Reads a block comment whose opener `opener` was just consumed.
pub fn scan_block(cid: c_int, opener: []const u8) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    assert(opener.len >= 2 and opener.len <= close_max);
    const profile = profile_mod.for_run();
    const close = profile_mod.block_closing(profile) orelse "*/";
    assert(close.len <= close_max);
    const nests = profile_mod.block_nests(profile);
    source.set_text(opener, cid);
    var depth: usize = 1;
    var recent: [close_max]u8 = @splat(0);
    var recent_len: usize = 0;
    var m: c_int = @intCast(opener.len);
    while (true) {
        const n = source.nextchar(cid);
        if (n == engine.eof) break;
        m = source.append(n, m, cid);
        recent_len = remember(&recent, recent_len, @truncate(@as(c_uint, @bitCast(n))));
        if (nests and matches(&recent, recent_len, opener) and !std.mem.eql(u8, opener, close)) {
            // Bounded nesting: past the engine's depth the counter stops
            // growing, so an unterminated nest still ends at end of input.
            if (depth < engine.depth_max) depth += 1;
        }
        if (!matches(&recent, recent_len, close)) continue;
        assert(depth >= 1);
        depth -= 1;
        if (depth == 0) {
            source.terminate(m, cid);
            emit.emit(.cmnt, source.text(cid), cid);
            return;
        }
    }
    source.terminate(m, cid);
}

/// Adds `byte` to the rolling window of the last `close_max` bytes read.
fn remember(recent: *[close_max]u8, length: usize, byte: u8) usize {
    assert(length <= close_max);
    var moved = if (length < close_max) length else close_max - 1;
    while (moved > 0) : (moved -= 1) {
        recent[moved] = recent[moved - 1];
    }
    recent[0] = byte;
    const grown = @min(length + 1, close_max);
    assert(grown <= close_max);
    return grown;
}

/// True when the window ends with `tail`.
fn matches(recent: *const [close_max]u8, length: usize, tail: []const u8) bool {
    assert(length <= close_max);
    assert(tail.len >= 1 and tail.len <= close_max);
    if (length < tail.len) return false;
    // The window is newest first, so the window's first byte is the tail's
    // last byte.
    var index: usize = 0;
    while (index < tail.len) : (index += 1) {
        if (recent[index] != tail[tail.len - 1 - index]) return false;
    }
    return true;
}

/// The one-byte line-comment marker `byte` is, if any.
pub fn starts_single(cid: c_int, byte: c_int) ?[]const u8 {
    assert(cid >= 0);
    assert(byte >= -128 and byte <= 127);
    if (byte < 0) return null;
    return profile_mod.single_line_marker(profile_mod.for_run(), @intCast(byte));
}

/// The marker starting with `byte`, when one of the mode's line markers does
/// and it is longer than one byte; the driver reads the rest and calls
/// `scan_line` only if it matches.
pub fn starts_long(cid: c_int, byte: c_int) ?[]const u8 {
    assert(cid >= 0);
    assert(byte >= -128 and byte <= 127);
    if (byte < 0) return null;
    return profile_mod.line_marker_starting(profile_mod.for_run(), @intCast(byte));
}

/// The block-comment opener starting with `byte`, if any.
pub fn starts_block(cid: c_int, byte: c_int) ?[]const u8 {
    assert(cid >= 0);
    assert(byte >= -128 and byte <= 127);
    if (byte < 0) return null;
    return profile_mod.block_starting(profile_mod.for_run(), @intCast(byte));
}
