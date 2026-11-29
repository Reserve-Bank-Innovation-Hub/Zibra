// SPDX-License-Identifier: Apache-2.0

//! Named-set display and the small pattern helpers: `set_report`,
//! `patterns_show`, `patterns_reversed`, `reverse_delete`, `dp_usage`,
//! `modify_match`, `preserve_matches`, `tp_desc` and `show_curstate`.
//!
//! The C's `patterns_reversed` and `reverse_delete` recurse down the named-set
//! list. This port reverses the links, walks the list, and restores the order,
//! so neither function needs a call stack. The reporting routines live in
//! `report.zig` and `matched.zig`; this unit only calls them.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const match_list = @import("match_list.zig");

/// The help printer lives in the command unit; the display unit only calls it.
extern fn dp_help() void;

/// A C pointer to a `Prim` from an optional field. The pattern ABI stores the
/// links as `?*prim`; the engine walks them as C pointers.
pub fn primp(value: ?*abi.Prim) [*c]abi.Prim {
    assert(@sizeOf(?*abi.Prim) == @sizeOf([*c]abi.Prim));
    return @ptrCast(value);
}

/// A C pointer to a `Match` from an optional field.
pub fn matchp(value: ?*abi.Match) [*c]abi.Match {
    assert(@sizeOf(?*abi.Match) == @sizeOf([*c]abi.Match));
    return @ptrCast(value);
}

/// A C pointer to a `Bound` from an optional field.
pub fn boundp(value: ?*abi.Bound) [*c]abi.Bound {
    assert(@sizeOf(?*abi.Bound) == @sizeOf([*c]abi.Bound));
    return @ptrCast(value);
}

/// A C pointer to a `Named` from an optional field.
pub fn namedp(value: ?*abi.Named) [*c]abi.Named {
    assert(@sizeOf(?*abi.Named) == @sizeOf([*c]abi.Named));
    return @ptrCast(value);
}

/// The C's `tp_desc`: the type text, or a single space when it is empty.
pub fn tp_desc(t: [*c]u8) [*c]u8 {
    assert(t == null or @intFromPtr(t) != 0);
    if (t != null and t[0] != 0) return t;
    return abi.cstr(" ");
}

/// The C's `set_report`.
pub fn set_report(fd: [*c]abi.FILE, n: c_int, s: [*c]const u8) void {
    assert(fd != null);
    assert(n >= 0);
    assert(s == null or @intFromPtr(s) != 0);
    _ = abi.fprintf(
        fd,
        "%d pattern%s stored in set %s\n",
        n,
        if (n == 1) abi.cstr("") else abi.cstr("s"),
        s,
    );
}

/// The C's `patterns_show`: print one named set and its title.
pub fn patterns_show(q: [*c]abi.Named, cnt: c_int) void {
    assert(q == null or @intFromPtr(q) != 0);
    assert(cnt >= -1);
    const fd = if (abi.track_fd != null) abi.track_fd else abi.stdout();
    if (q == null) return;
    var size: c_int = 0;
    var m = matchp(q.*.m);
    while (m != null) : (m = m.*.nxt) size += 1;
    if (abi.gui == 0) {
        if (cnt >= 0) _ = abi.fprintf(fd, "%3d: ", cnt);
        _ = abi.fprintf(fd, "%s, %d patterns", q.*.nm, size);
    }
    if (q.*.msg != null and q.*.msg.?[0] != 0) {
        if (abi.gui != 0) {
            _ = abi.fprintf(fd, "%d title %s = %s", cnt, q.*.nm, q.*.msg);
        } else {
            _ = abi.fprintf(fd, " :: %s", q.*.msg);
        }
    }
    _ = abi.fprintf(fd, "\n");
}

/// Reverses a named-set list in place and returns the new head. The C's
/// `patterns_reversed` recurses to print the list back to front; this port
/// reverses the links, prints, and reverses them back.
fn reverse_names(head: [*c]abi.Named) [*c]abi.Named {
    var prev: [*c]abi.Named = null;
    var cur = head;
    while (cur != null) {
        const next = namedp(cur.*.nxt);
        cur.*.nxt = prev;
        prev = cur;
        cur = next;
    }
    return prev;
}

/// The C's `patterns_reversed`: print each set in reverse list order.
pub fn patterns_reversed(q: [*c]abi.Named, cnt_in: c_int) c_int {
    assert(q == null or @intFromPtr(q) != 0);
    assert(cnt_in >= 0);
    var cnt = cnt_in;
    const reversed = reverse_names(q);
    var cur = reversed;
    while (cur != null) : (cur = namedp(cur.*.nxt)) {
        patterns_show(cur, cnt);
        cnt += 1;
    }
    _ = reverse_names(reversed);
    return cnt;
}

/// The C's `reverse_delete`: recycle every match in every set. The C recurses
/// down the list; the port walks it iteratively.
pub fn reverse_delete(q: [*c]abi.Named) void {
    assert(q == null or @intFromPtr(q) != 0);
    var cur = q;
    while (cur != null) : (cur = namedp(cur.*.nxt)) {
        var m = matchp(cur.*.m);
        while (m != null) m = match_list.free_m(m);
        cur.*.m = null;
    }
}

/// The C's `dp_usage`.
pub fn dp_usage(name: [*c]const u8, nr: c_int) void {
    assert(name != null);
    assert(nr >= 0);
    _ = abi.printf("dp: unrecognized option '%s'", name);
    if (nr != 0) _ = abi.printf(" (nr=%d)", nr);
    _ = abi.printf("\n");
    dp_help();
}

/// The C's `modify_match`: drop matches whose start token is not marked. The
/// C restarts the whole scan after each drop; the labelled loop reproduces it.
pub fn modify_match() void {
    restart: while (true) {
        var prv: [*c]abi.Match = null;
        var m = matchp(abi.matches);
        while (m != null) {
            const next = matchp(m.*.nxt);
            if (m.*.from == null or m.*.upto == null) {
                prv = m;
                m = next;
                continue;
            }
            var q = primp(m.*.from);
            var drop = false;
            while (q != null and q.*.seq <= m.*.upto.?.*.seq) : (q = primp(q.*.nxt)) {
                if (q.*.mark != 0) continue;
                drop = true;
                break;
            }
            if (drop) {
                if (prv == null) {
                    abi.matches = match_list.free_m(m);
                } else {
                    prv.*.nxt = match_list.free_m(m);
                }
                continue :restart;
            }
            prv = m;
            m = next;
        }
        break;
    }
}

/// The C's `preserve_matches`.
pub fn preserve_matches() c_int {
    if (abi.matches == null) return 0;
    const p = abi.do_markups(abi.set_name[0..].ptr);
    if (abi.strlen(abi.set_name[0..].ptr) > 0 and p > 0) {
        abi.new_named_set(abi.set_name[0..].ptr);
        abi.matches = null;
        if (abi.gui != 0) {
            // do_markups already reported the matches
        } else if (abi.json_format == 0 and abi.no_match == 0 and abi.no_display == 0) {
            set_report(abi.stdout(), p, abi.set_name[0..].ptr);
        }
        return p;
    }
    return match_list.matches2marks(1);
}

/// The C's `show_curstate`: verbose dump of one worker's active set.
pub fn show_curstate(rx: c_int, ix: c_int) void {
    assert(rx >= 0);
    assert(ix >= 0 and ix < abi.Ncore);
    const worker = abi.worker(ix);
    _ = abi.printf(
        "%d/%d %d :: %s :: %s :: ",
        worker.*.tcur.*.lnr,
        worker.*.q_now.*.lnr,
        rx,
        worker.*.tcur.*.txt,
        worker.*.q_now.*.txt,
    );
    var c = worker.*.curstates[@intCast(worker.*.current)];
    while (c != null) : (c = c.*.nxt) {
        const s = c.*.s;
        _ = abi.printf(
            "S%d%s | ",
            s.*.seq,
            if (s.*.accept != 0) abi.cstr("*") else abi.cstr(""),
        );
        var b = s.*.bindings[@intCast(ix)];
        while (b != null) : (b = b.*.nxt) {
            _ = abi.printf("<%s::%s> ", b.*.name, b.*.text);
        }
    }
    var p = worker.*.prim_stack;
    while (p != null) : (p = p.*.nxt) {
        _ = abi.printf("%s... ", if (p.*.t != null) p.*.t.*.txt else abi.cstr("?..."));
    }
    _ = abi.printf("\n");
}
