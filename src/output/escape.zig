// SPDX-License-Identifier: Apache-2.0

//! JSON escaping, the `cobra` trailer and bound-variable collection.
//!
//! These are the three helpers `cobra_json.c` keeps private.  `cleaned_up`
//! writes a C string with the escaping the JSON writer needs; `cobra_export`
//! writes the `cobra` field that closes a record; `check_bvar` collects the
//! bound-variable names for the `bindings` field.
//!
//! The C helpers are deliberately byte-oriented: they write one character at a
//! time through `fprintf`, so the output is identical even for bytes that are
//! not valid UTF-8.  Reproducing that byte-for-byte is the whole point.

const std = @import("std");
const assert = std.debug.assert;
const engine = @import("engine.zig");
const state = @import("state.zig");

/// Writes `tp` with the C's JSON escaping.
///
/// A backslash becomes a space; a double quote or apostrophe is preceded by a
/// backslash; every other byte is written unchanged.  The C tests `p` for null
/// and stops at the terminator, so a null argument writes nothing.
pub fn cleaned_up(fd: [*c]engine.FILE, tp: [*c]const u8) void {
    assert(fd != null);
    assert(@sizeOf(engine.FILE) >= 1);
    assert(@alignOf(engine.FILE) >= 1);
    var p = tp;
    while (p != null and p[0] != 0) {
        switch (p[0]) {
            '\\' => _ = engine.fprintf(fd, " "),
            '"', '\'' => {
                _ = engine.fprintf(fd, "\\");
                _ = engine.fprintf(fd, "%c", @as(c_int, p[0]));
            },
            else => _ = engine.fprintf(fd, "%c", @as(c_int, p[0])),
        }
        p += 1;
    }
}

/// Writes the `cobra` field: the preprocessing state, the number of tokens
/// from the start of the line, and the number of tokens in the match.
///
/// The C walks backwards from `from` while the line number is unchanged, and
/// forwards from `from` while the sequence number is below `upto`'s.  The
/// second walk only runs when `upto` is present and its sequence number is
/// greater than `from`'s.
pub fn cobra_export(from: [*c]const engine.Prim, upto: [*c]const engine.Prim) void {
    assert(@sizeOf(engine.Prim) > 0);
    assert(@alignOf(engine.Prim) >= 1);
    assert(@sizeOf(engine.Prim) >= @sizeOf(c_int));
    var n: c_int = 0;
    var m: c_int = 0;
    var q: [*c]engine.Prim = @constCast(from);
    const fd = if (engine.track_fd != null) engine.track_fd else engine.stdout();
    if (q == null) return;

    while (q != null and q.*.lnr == from.*.lnr) {
        n += 1;
        q = q.*.prv;
    }
    if (upto != null and upto.*.seq > from.*.seq) {
        q = @constCast(from);
        while (q != null and q.*.seq < upto.*.seq) {
            m += 1;
            q = q.*.nxt;
        }
    }
    _ = engine.fprintf(fd, "    \"cobra\"\t:\t\"%d %d %d\"\n", engine.no_cpp, n, m);
}

/// Appends the name of a marked token to `state.bvars`, unless it is already
/// there or the buffer is too small.
///
/// The C uses `strlen(c->txt)` without a null check.  A token without text is
/// not a valid token, so the null dereference is reproduced rather than
/// papered over; the assertion documents the precondition instead.
pub fn check_bvar(c: [*c]engine.Prim) void {
    assert(c != null);
    assert(@sizeOf(engine.Prim) >= @sizeOf(c_int));
    assert(@alignOf(engine.Prim) >= 1);
    var buf: [512]u8 = undefined;
    const mark = c.*.mark;
    if ((mark & (4 | 16)) == 0) return;
    if (engine.strlen(engine.c_text(c.*.txt)) + 16 >= buf.len - 1) return;

    if ((mark & 4) != 0) {
        _ = engine.sprintf(@ptrCast(&buf), "->%d", c.*.lnr);
    } else {
        _ = engine.snprintf(@ptrCast(&buf), buf.len, "%s %d", engine.c_text(c.*.txt), c.*.lnr);
    }
    if (engine.strstr(@ptrCast(&state.bvars), @ptrCast(&buf)) != null) return;
    if (engine.strlen(engine.c_text(c.*.txt)) + engine.strlen(@ptrCast(&state.bvars)) + 3 <
        state.bvars.len)
    {
        if (state.bvars[0] != 0 and (mark & 16) != 0) {
            _ = engine.strcat(@ptrCast(&state.bvars), ", ");
        }
        _ = engine.strcat(@ptrCast(&state.bvars), @ptrCast(&buf));
    }
}
