// SPDX-License-Identifier: Apache-2.0

//! The lexer's byte stream: read, pushback, and the token text under
//! construction.
//!
//! The pinned lexer is a streaming scanner over a file descriptor. It reads
//! `NIN` bytes at a time into `Pre.lex_in`, keeps a pushback stack of at most
//! seven characters, and builds each token in `Pre.lex_yytext`, silently
//! dropping what does not fit before the closing NUL. Every one of those
//! details is observable — a pushback decides where a two-byte operator ends,
//! and the buffer bound decides what a 3,000-byte comment reports — so this
//! module reproduces them rather than replacing them with a buffered design.
//!
//! Why keep streaming: reading a whole file would need a buffer sized by an
//! input we do not bound, which Tiger Style refuses; the C's design is bounded
//! by construction (`input_max` bytes live at any moment). The bound and its
//! exhaustion behaviour: `nextchar` returns `engine.eof` when a read returns
//! zero or fails, and `append` stops growing the text at `text_max - 2`, which
//! is what the C's `append_char` does. Neither is an error, because the pinned
//! lexer treats both as normal end conditions.
//!
//! Two byte-level details are the C's, not ours:
//!
//!   * A byte is sign-extended on the way out, exactly as `char` to `int` is on
//!     x86-64 and as the translated unit sign-extends it, so `0xff` in the input
//!     reaches the scanner as `-1` and ends the file early. That looks like a
//!     bug and is; it is pinned by `-tok` output for every byte.
//!   * `pushback` stores into a `char` array, so a pushed-back byte wider than
//!     the array's own signedness is truncated before it is read again.
//!
//! The byte source is a function pointer, not a compile-time parameter: it is
//! called once per `input_max` bytes, so the indirection costs one indirect call
//! per 8 KiB. The tests install a memory source; the engine uses the worker's
//! descriptor and no indirection at all.

const std = @import("std");
const assert = std.debug.assert;
const engine = @import("engine.zig");

/// Reads up to `into.len` bytes; 0 or a negative return means end of input.
/// `context` is whatever the installer passed to `source.begin`.
pub const Filler = *const fn (context: ?*anyopaque, into: []u8) isize;

/// Most workers whose byte source this module can replace. Sized by the
/// engine's own ceiling (`constants.core_count_max`, 1024).
const workers_max: usize = 1024;

/// Test sources, one per worker; null selects the worker's descriptor.
var fillers: [workers_max]?Filler = @splat(null);
/// The context each installed `Filler` receives.
var contexts: [workers_max]?*anyopaque = @splat(null);

/// Installs `filler` as worker `cid`'s byte source. Called before the first
/// token and never during one; the engine itself never calls it.
pub fn begin(cid: c_int, filler: Filler, context: ?*anyopaque) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    const worker: usize = @intCast(cid);
    assert(worker < workers_max);
    fillers[worker] = filler;
    contexts[worker] = context;
}

/// Restores worker `cid` to its descriptor. Symmetric with `begin`.
pub fn end(cid: c_int) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    const worker: usize = @intCast(cid);
    assert(worker < workers_max);
    fillers[worker] = null;
    contexts[worker] = null;
}

/// Fills `into` from the installed source, or from the worker's descriptor.
/// Returns the byte count; 0 is end of input, including a failed read, which is
/// what the C's `read` check collapses to.
fn fill(cid: c_int, into: []u8) usize {
    assert(into.len == engine.input_max);
    const worker: usize = @intCast(cid);
    if (fillers[worker]) |filler| {
        const got = filler(contexts[worker], into);
        assert(got <= @as(isize, @intCast(into.len)));
        return if (got > 0) @intCast(got) else 0;
    }
    const got = engine.read(engine.at(cid).lex_yyin, into.ptr, into.len);
    return if (got > 0) @intCast(got) else 0;
}

/// The next byte, `pushback` undone first, or `engine.eof`. Newlines advance
/// the line counter on the way out, so the counter tracks what was handed to
/// the scanner and not what was eventually emitted.
pub fn nextchar(cid: c_int) c_int {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    const state = engine.at(cid);
    var n: c_int = 0;
    if (state.lex_pcnt > 0) {
        assert(state.lex_pcnt < engine.pushback_max);
        state.lex_pcnt -= 1;
        n = @as(i8, @bitCast(state.lex_pback[state.lex_pcnt]));
    } else {
        if (state.lex_put >= state.lex_got) {
            state.lex_put = 0;
            state.lex_got = @intCast(fill(cid, &state.lex_in));
            if (state.lex_got <= 0) return engine.eof;
        }
        const put: usize = @intCast(state.lex_put);
        assert(put < engine.input_max);
        state.lex_put += 1;
        n = @as(i8, @bitCast(state.lex_in[put]));
    }
    if (n == '\n') state.lex_lineno += 1;
    // A byte is sign-extended on the way out, as `char` to `int` is.
    assert(n >= -128 and n <= 127);
    return n;
}

/// Hands `n` back to `nextchar`. A newline decrements the line counter, so the
/// counter follows only bytes the scanner accepted. At most seven bytes may be
/// pending; the C asserts the same bound.
pub fn pushback(n: c_int, cid: c_int) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    const state = engine.at(cid);
    assert(state.lex_pcnt < engine.pushback_max - 1);
    state.lex_pback[state.lex_pcnt] = @truncate(@as(c_uint, @bitCast(n)));
    state.lex_pcnt += 1;
    if (n == '\n') {
        assert(state.lex_lineno > 0);
        state.lex_lineno -= 1;
    }
}

/// Appends `n` to the token text at `m` and returns the new length. A read
/// error, a full buffer or a negative position leaves the text alone, which is
/// how the C's `append_char` truncates a long token without reporting it.
pub fn append(n: c_int, m: c_int, cid: c_int) c_int {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    assert(m >= -1);
    if (n == engine.eof) return m;
    if (m >= @as(c_int, engine.text_max - 2)) return m;
    if (m < 0) return m;
    const state = engine.at(cid);
    const at: usize = @intCast(m);
    assert(at < engine.text_max);
    state.lex_yytext[at] = @truncate(@as(c_uint, @bitCast(n)));
    assert(m + 1 <= engine.text_max - 1);
    return m + 1;
}

/// NUL-terminates the text built at `m`, as the C does before every use.
pub fn terminate(m: c_int, cid: c_int) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    assert(m >= 0);
    assert(m < @as(c_int, engine.text_max));
    const state = engine.at(cid);
    state.lex_yytext[@intCast(m)] = 0;
}

/// The bytes of the NUL-terminated `s`, up to `limit`. Every name the engine
/// stores is bounded by the text limit, so the assertion is the contract the
/// C's `%s` cannot state.
pub fn c_text(s: [*c]const u8, limit: usize) []const u8 {
    assert(s != null);
    assert(limit >= 1 and limit <= engine.text_max);
    var len: usize = 0;
    while (len < limit) : (len += 1) {
        if (s[len] == 0) return s[0..len];
    }
    assert(len < limit);
    return s[0..len];
}

/// Writes `n`'s byte at `index` in the token text, without moving the NUL.
/// Used by the directive reader, whose C loop writes `lex_yytext[i]` directly.
pub fn write_at(index: usize, n: c_int, cid: c_int) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    assert(index < engine.text_max - 1);
    const state = engine.at(cid);
    state.lex_yytext[index] = @truncate(@as(c_uint, @bitCast(n)));
}

/// NUL-terminates the text after `index` bytes written by `write_at`.
pub fn terminate_at(index: usize, cid: c_int) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    assert(index < engine.text_max);
    const state = engine.at(cid);
    state.lex_yytext[index] = 0;
    assert(text(cid).len == index);
}

/// The token text as the engine sees it: bytes up to the first NUL. A source
/// that contains a NUL therefore ends the token there, which is what the C's
/// `%s` and `strlen` do.
pub fn text(cid: c_int) []const u8 {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    const state = engine.at(cid);
    return std.mem.sliceTo(&state.lex_yytext, 0);
}

/// Replaces the token text with `bytes`, NUL-terminated, truncated at
/// `text_max - 1` like the C's `strcpy` into `lex_yytext`.
pub fn set_text(bytes: []const u8, cid: c_int) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    assert(bytes.len <= text_max_limit);
    const state = engine.at(cid);
    const count = @min(bytes.len, text_max_limit - 1);
    @memcpy(state.lex_yytext[0..count], bytes[0..count]);
    state.lex_yytext[count] = 0;
    assert(text(cid).len == count);
}

/// Appends `bytes` to the token text, keeping the total below `limit` bytes.
/// The C's `strncat`/`strcat` equivalent; the bound is the caller's, because
/// the C used three different ones.
pub fn append_text(bytes: []const u8, limit: usize, cid: c_int) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    assert(limit >= 1 and limit <= engine.text_max);
    const state = engine.at(cid);
    var used = text(cid).len;
    assert(used < limit);
    var index: usize = 0;
    while (index < bytes.len and used + 1 < limit) : (index += 1) {
        state.lex_yytext[used] = bytes[index];
        used += 1;
    }
    state.lex_yytext[used] = 0;
    assert(text(cid).len <= limit - 1);
}

/// Longest text `set_text` stores, C's `MAXYYTEXT`.
pub const text_max_limit: usize = engine.text_max;
