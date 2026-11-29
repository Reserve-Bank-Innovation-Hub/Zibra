// SPDX-License-Identifier: Apache-2.0

//! Giving spent tokens back: the `-stream 1` recycle pass.
//!
//! When a stream reads a file it can drop the tokens of the previous one, but
//! not all of them: a script's variables may still point at the most recent
//! `stream_margin` records, so those are kept. Everything before that is
//! cleared and pushed onto the length-bucketed free lists `builder.zig` pops
//! from, with its text buffer kept so the next token of the same size costs no
//! allocation.
//!
//! Two rules make this safe and are why the code looks the way it does:
//!
//!   * the margin walk starts at the *stop* token and walks backwards, so the
//!     kept window is the tail of the discarded run, not its head;
//!   * a cleared record is `memset` to zero before its `txt` and `len` come
//!     back, so a recycled token cannot carry a stale `nxt`, `prv`, `jmp`,
//!     `mark` or match slot into the next file.
//!
//! The bucket choice is the C's: a text of 1..127 bytes has its own bucket, and
//! empty or longer texts share bucket 0 (whose records may still hold a large
//! buffer). Nothing here allocates.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const builder = @import("builder.zig");

const Prim = abi.Prim;

/// C `recycle_token`: clear and recycle every token from `from` up to `stopat`,
/// keeping the last `stream_margin` records of the run alive.
pub export fn recycle_token(arg_from: ?*Prim, arg_stopat: ?*Prim) void {
    assert(arg_from == null or arg_from.?.seq >= 0);
    assert(arg_stopat == null or arg_stopat.?.seq >= 0);
    const from = arg_from orelse return;
    var stopat = arg_stopat;
    if (within_margin(from, stopat)) |kept| {
        if (kept.seq > from.seq) stopat = kept;
    }
    var cursor: ?*Prim = from;
    while (cursor) |token| {
        if (token == stopat) return;
        const next = token.nxt;
        retire(token);
        cursor = next;
    }
}

/// The C's margin walk: the oldest record that must stay alive, or null when
/// the whole run is older than `stream_margin`.
fn within_margin(from: *Prim, stopat_in: ?*Prim) ?*Prim {
    assert(from.seq >= 0);
    var stopat = stopat_in;
    var count: c_int = 0;
    while (stopat) |token| : (stopat = token.prv) {
        if (token == from) break;
        const before = count;
        count += 1;
        if (before >= abi.stream_margin) break;
    }
    // The walk counts the token it stopped on, so a margin of `m` keeps at
    // most `m + 1` records (and a negative margin stops after one).
    assert(count <= 1 + @max(abi.stream_margin, 0));
    return stopat;
}

/// Clears one record and pushes it onto the bucket its text length names.
fn retire(token: *Prim) void {
    assert(token.len >= 0);
    assert(@sizeOf(Prim) == 120);
    const length = token.len;
    const text = token.txt;
    _ = abi.memset(@ptrCast(token), 0, @sizeOf(Prim));
    token.txt = text;
    token.len = length;
    const bucket: usize = if (length > 0 and length < abi.bucket_count)
        @intCast(length)
    else
        0;
    token.nxt = builder.free_tokens[bucket];
    builder.free_tokens[bucket] = token;
    assert(builder.free_tokens[bucket] == token);
}

comptime {
    // The record `memset` clears is the whole `Prim`, text pointer included.
    assert(@sizeOf(Prim) == 120);
    assert(@offsetOf(Prim, "txt") == 16);
    assert(@offsetOf(Prim, "nxt") == 48);
    assert(abi.bucket_count == 128);
}
