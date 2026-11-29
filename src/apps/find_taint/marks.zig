// SPDX-License-Identifier: Apache-2.0

//! `find_taint.c`'s printing: the mark names, the traceback, the details.
//!
//! Every warning the checker prints goes through this file. `what_mark` turns
//! a token's mark bits into the C's own names, in the C's order, because that
//! text is part of the output; `trace_back` follows `mbnd` links up to ten
//! steps back (`cnt = 10` in the C) and prints what it finds; `add_details`
//! pairs the taint side with the external side; `issue_warning` and
//! `add_markings` print the "dangerous assignments" block.
//!
//! Two C habits are kept on purpose. The traceback's `f` remembers only the
//! *first entry that printed* and skips a later repeat of it, and the walk is
//! bounded by a counter, not by the links. And the JSON-plus paths build their
//! extra text in a `tmpfile` that `multi_line_from_file` reads back, so the
//! `hmalloc` accounting and the `<nl>` escaping are the C's.
//!
//! One thing is bounded that the C left to luck, and it is not here: see
//! `taints.zig` on the C's `char lbuf[2048]`.

const std = @import("std");
const assert = std.debug.assert;
const engine = @import("engine.zig");
const state = @import("state.zig");

const Prim = engine.Prim;
const token = engine.token;

/// The size of the statement buffer `find_taints` builds (the C's `lbuf`).
pub const statement_max = 2048;
/// The size of the JSON record buffer `find_taints` builds (the C's `nbuf`).
pub const record_max = 4096;

/// `what_mark(fd, prefix, t)`: print the names of the set mark bits.
pub fn what_mark(fd: [*c]engine.File, prefix: [*c]const u8, marked: c_uint) void {
    assert(fd != null);
    assert(prefix != null);
    const t: c_int = @bitCast(marked);
    var i: usize = 1;
    var j: c_int = 1;
    var cnt: c_int = 0;
    while (j < state.stop) : ({
        i += 1;
        j *= 2;
    }) {
        if ((t & j) == 0) continue;
        const separator: [*c]const u8 = if (cnt != 0) ", " else prefix;
        _ = engine.fprintf(fd, "%s%s", separator, state.mark_names[i]);
        cnt += 1;
    }
    assert(j >= state.stop);
}

/// `trace_back(fd, prefix, p, a)`: follow up to ten `mbnd` links and print
/// each step that is not the first one again.
pub fn trace_back(fd: [*c]engine.File, prefix: [*c]const u8, p_in: ?*const Prim, a: c_int) void {
    assert(fd != null);
    assert(a >= 0 and a < 4);
    const p = p_in orelse return;
    if (engine.json_format != 0) return;
    const slot_index: usize = @intCast(a);
    var previous: ?*Prim = null;
    var first = true;
    var cnt: c_int = 10;
    var at = state.mbnd(p, slot_index);
    while (cnt > 0) : (cnt -= 1) {
        const e = at orelse break;
        if (e != previous and (state.mset(e, slot_index) != state.target or engine.verbose != 0)) {
            if (first) {
                first = false;
                _ = engine.fprintf(fd, "%s\n", prefix);
            }
            _ = engine.fprintf(fd, "\t\t>%s:%d: %s (", e.fnm, e.lnr, e.txt);
            what_mark(fd, "", @bitCast(state.mset(e, slot_index)));
            what_mark(fd, "\t", @bitCast(state.mset(e, if (a == 3) 1 else 3)));
            _ = engine.fprintf(fd, ")\n");
            if (previous == null) previous = e;
        }
        at = state.mbnd(e, slot_index);
    }
    assert(cnt >= 0);
}

/// `add_details(fd, p, a, q, b)`: the taint and external marks, then the
/// tracebacks on both sides.
pub fn add_details(
    fd: [*c]engine.File,
    p_in: ?*const Prim,
    a: c_int,
    q_in: ?*const Prim,
    b: c_int,
) void {
    assert(fd != null);
    assert(a >= 0 and a < 4 and b >= 0 and b < 4);
    const p = p_in orelse token.die_like_c();
    const q = q_in orelse token.die_like_c();
    const left: usize = @intCast(a);
    const right: usize = @intCast(b);
    if (engine.json_format != 0) return;
    if (state.mset(p, left) != 0) what_mark(fd, "\tT:", @bitCast(state.mset(p, left)));
    if (state.mset(q, right) != 0) what_mark(fd, "\tE:", @bitCast(state.mset(q, right)));
    _ = engine.fprintf(fd, "\n");
    trace_back(fd, "\t  (taints)", p, a);
    trace_back(fd, "\t  (external)", q, b);
}

/// `add_markings(fd, q, a, b)`: the marked arguments of the call at `cur`.
pub fn add_markings(fd: [*c]engine.File, q_in: ?*const Prim, a: c_int, b: c_int) void {
    assert(fd != null);
    assert(a >= 0 and a < 4 and b >= 0 and b < 4);
    const q = q_in orelse token.die_like_c();
    const left: usize = @intCast(a);
    const right: usize = @intCast(b);
    const current = token.at() orelse token.die_like_c();
    var none = true;
    _ = engine.fprintf(
        fd,
        " %3d: %s:%d: in call to '%s'",
        state.warnings,
        current.fnm,
        current.lnr,
        current.txt,
    );
    _ = engine.fprintf(fd, " marked arguments:");
    var p = q.nxt;
    while (p) |at| : (p = at.nxt) {
        if (@as(c_int, at.round) <= @as(c_int, current.round)) break;
        if (state.is_text(at, ",")) continue;
        if (state.mset(at, left) + state.mset(at, right) == 0) continue;
        if (none) {
            _ = engine.fprintf(fd, "\n");
            none = false;
        }
        _ = engine.fprintf(fd, "\t%s", at.txt);
        add_details(fd, at, a, at, b);
    }
    if (none) _ = engine.fprintf(fd, "\n");
}

/// `issue_warning(q, a, b, cid)`: the dangerous-assignment block, plain or
/// JSON, for the call the cursor is on.
pub fn issue_warning(q_in: ?*const Prim, a: c_int, b: c_int, cid: c_int) void {
    assert(a >= 0 and a < 4 and b >= 0 and b < 4);
    assert(cid >= 0);
    const q = q_in orelse token.die_like_c();
    const current = token.at() orelse token.die_like_c();
    state.warnings += 1;
    if (engine.json_format == 0) {
        if (state.banner == 0) {
            _ = engine.printf("=== Potentially dangerous assignments:\n");
            state.banner = 1;
        }
        add_markings(engine.stdout(), q, a, b);
        return;
    }
    _ = engine.sprintf(&engine.json_msg, "potentially dangerous asgn in call to '%s'", current.txt);
    var message: [*c]const u8 = @ptrCast(&engine.json_msg);
    if (engine.json_plus != 0) {
        const fd = engine.tmpfile();
        if (fd != null) {
            add_markings(fd, q, a, b);
            message = multi_line_from_file(fd, cid);
            _ = engine.fclose(fd);
        }
    }
    engine.json_match("", "find_taint", message, current, null, state.first_e);
    state.first_e = 0;
}

/// `show_bindings(s, a, b, cid)`: the `-v` trace of one mark.
pub fn show_bindings(tag: [*c]const u8, a: ?*const Prim, b: ?*const Prim, cid: c_int) void {
    assert(tag != null);
    assert(cid >= 0);
    engine.do_lock(cid, 12);
    if (a) |left| {
        _ = engine.fprintf(
            engine.stderr(),
            "Bind <%s>\t%s:%d: %s (%d)\tto ",
            tag,
            left.fnm,
            left.lnr,
            left.txt,
            left.mark,
        );
    }
    if (b) |right| {
        _ = engine.fprintf(engine.stderr(), "%s:%d: %s ::", right.fnm, right.lnr, right.txt);
        what_mark(engine.stderr(), " ", @bitCast(right.mark));
        _ = engine.fprintf(engine.stderr(), "\n");
    } else {
        _ = engine.fprintf(engine.stderr(), "--\n");
    }
    if (a) |left| {
        if (left.bound) |bound| {
            if (bound != b) {
                _ = engine.fprintf(
                    engine.stderr(),
                    "\t\t[already bound to %s:%d: %s]\n",
                    bound.fnm,
                    bound.lnr,
                    bound.txt,
                );
            }
        }
    }
    engine.do_unlock(cid, 12);
}

/// `multi_line_from_file(fd, cid)`: the file's text with `<nl>` for newlines,
/// after the JSON message it is appended to.
pub fn multi_line_from_file(fd: [*c]engine.File, cid: c_int) [*c]u8 {
    assert(fd != null);
    assert(cid >= 0);
    _ = engine.fseek(fd, 0, engine.seek_set);
    var size: usize = 0;
    while (true) {
        const byte = engine.fgetc(fd);
        if (byte == engine.eof) break;
        size += 1;
        if (byte == '\n' or byte == '\r') size += 3;
    }
    if (size == 0) return @constCast(" ");
    size += engine.strlen(&engine.json_msg) + 5;
    const raw = engine.hmalloc(size, cid, 12) orelse return @constCast(" ");
    const buffer: [*c]u8 = @ptrCast(@alignCast(raw));
    _ = engine.fseek(fd, 0, engine.seek_set);
    _ = engine.strcpy(buffer, &engine.json_msg);
    _ = engine.strcat(buffer, "<nl>");
    var one = [_:0]u8{ 0, 0 };
    while (true) {
        const byte = engine.fgetc(fd);
        if (byte == engine.eof) break;
        if (byte == '\n' or byte == '\r') {
            _ = engine.strcat(buffer, "<nl>");
            continue;
        }
        one[0] = @truncate(@as(c_uint, @bitCast(byte)));
        _ = engine.strcat(buffer, &one);
    }
    return buffer;
}

/// `error_overflow()`: the JSON record buffer did not fit the details.
pub fn error_overflow() void {
    assert(@sizeOf(c_int) == 4);
    assert(record_max == 4096);
    const current = token.at() orelse token.die_like_c();
    _ = engine.fprintf(
        engine.stderr(),
        "%s:%d: find_taint: internal error, nbuf too small\n",
        current.fnm,
        current.lnr,
    );
}
