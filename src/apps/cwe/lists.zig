// SPDX-License-Identifier: Apache-2.0

//! `store_var`, `store_simple`, `is_stored` and `unstore_var` from `c_util.c`.
//!
//! A rule collects what it sees in `TrackVar` lists: one entry per name,
//! ordered by `strcmp` on the name (not by file, not by line), each entry
//! holding its uses newest-first in `Lnrs` records. The four operations keep
//! that order, because the order is observable: `cwe_119_3` walks a list of
//! uses from the oldest to the newest to decide which line it names first, and
//! `-terse` counts depend on how many entries each list holds.
//!
//! Two details of the C are kept deliberately:
//!
//!   * `store_var` stops at the first name greater than the one it is storing
//!     and inserts *there*, so equal names keep the order they were first seen.
//!   * the counts are not plain counters in `cwe_119_3`: a positive `tag` is
//!     OR-ed into `cnt`, which builds a bit set of the comparison kinds seen
//!     (`tested` entries end up with `1|2|3 == 3`), and `is_stored(…, tag)`
//!     matches with `==`. Changing either to a plain counter changes the
//!     answers.
//!
//! The records come from the arena (`pool.zig`), which replaces the per-core
//! heap `c_util.c` allocated them from.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const pool = @import("pool.zig");
const token = @import("zibra_checkers").token;

/// The body of `store_var`: bump the entry for `v`, or insert a new one.
pub fn store(list: *?*abi.TrackVar, v: *abi.Prim, tag: c_int, core: c_int) ?*abi.Lnrs {
    assert(@intFromPtr(v) != 0);
    assert(core >= 0);
    const text = text_of(v);
    var previous: ?*abi.TrackVar = null;
    var here = list.*;
    while (here) |p| : ({
        previous = p;
        here = p.nxt;
    }) {
        // "likely multicore bug": a name with no text stays out of the order.
        const known = p.t orelse continue;
        const c = abi.strcmp(text, text_of(known));
        if (c == 0 and same_file(known, v)) {
            if (tag != 0) {
                p.cnt |= tag;
            } else {
                p.cnt += 1;
            }
            if (v.lnr == known.lnr) return null;
            const line = pool.new_line();
            line.* = .{ .nv = v, .fnr = 0, .nxt = p.lst };
            p.lst = line;
            return line;
        }
        if (c < 0) break;
    }
    const node = pool.new_var();
    const first = pool.new_line();
    first.* = .{ .nv = v, .fnr = 0, .nxt = null };
    node.* = .{
        .lst = first,
        .t = v,
        .cnt = if (tag != 0) tag else 1,
        .nxt = null,
    };
    if (previous) |p| {
        node.nxt = p.nxt;
        p.nxt = node;
    } else {
        node.nxt = list.*;
        list.* = node;
    }
    return first;
}

/// `store_simple(TrackVar **lst, Prim *v, int cid)`: count every `v` on one
/// entry, remembered only as the chain of uses the reports walk.
/// The body of `store_simple`.
pub fn simple(list: *?*abi.TrackVar, v: *abi.Prim, core: c_int) void {
    assert(@intFromPtr(v) != 0);
    assert(core >= 0);
    if (list.*) |p| {
        p.cnt += 1;
        if (abi.no_display != 0) return;
        const line = pool.new_line();
        line.* = .{ .nv = v, .fnr = 0, .nxt = p.lst };
        p.lst = line;
        return;
    }
    const node = pool.new_var();
    const line = pool.new_line();
    line.* = .{ .nv = v, .fnr = 0, .nxt = null };
    node.* = .{ .lst = line, .t = v, .cnt = 1, .nxt = null };
    list.* = node;
}

/// `is_stored(TrackVar *lst, Prim *v, int tag)`: the entry's uses, or null.
///
/// With a `tag`, only an entry whose count equals it matches; `cwe_119_3`
/// stores `1|3` for a parameter tested on both sides of a comparison.
/// The body of `is_stored`; `v` may be null, exactly as the C allowed.
pub fn lookup(head: ?*abi.TrackVar, v: ?*abi.Prim, tag: c_int) ?*abi.Lnrs {
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(head == null or @intFromPtr(head.?) != 0);
    // `char *s = v?v->txt:"--- ---"`: a null `v` compares against a literal,
    // and the C only dereferenced `v` if a name matched it.
    const wanted: [*c]const u8 = if (v) |at| text_of(at) else @ptrCast(placeholder.ptr);
    var here = head;
    while (here) |p| : (here = p.nxt) {
        const known = p.t orelse @panic("cwe: is_stored entry without a token");
        const c = abi.strcmp(wanted, text_of(known));
        if (c == 0) {
            const at = v orelse token.die_like_c();
            if (same_file(known, at)) {
                if (tag != 0) return if (p.cnt == tag) p.lst else null;
                return p.lst;
            }
        }
        if (c < 0) break;
    }
    return null;
}

/// `unstore_var(TrackVar **lst, Prim *v)`: drop `v`'s entry, if there is one.
/// The body of `unstore_var`: unlink the first entry with the same name and
/// file, stopping early once the list has passed the name.
pub fn remove(list: *?*abi.TrackVar, v: *abi.Prim) void {
    assert(@intFromPtr(v) != 0);
    assert(list.* == null or @intFromPtr(list.*.?) != 0);
    const text = text_of(v);
    var previous: ?*abi.TrackVar = null;
    var here = list.*;
    while (here) |p| : ({
        previous = p;
        here = p.nxt;
    }) {
        const known = p.t orelse @panic("cwe: unstore_var entry without a token");
        const c = abi.strcmp(text, text_of(known));
        if (c == 0 and same_file(known, v)) {
            if (previous) |before| {
                before.nxt = p.nxt;
            } else {
                list.* = p.nxt;
            }
            return;
        }
        if (c < 0) return;
    }
}

/// A token's text as a C string; a token without text ends on SIGSEGV, which
/// is what `strcmp` on the C's null `txt` would have done.
fn text_of(which: *abi.Prim) [*c]const u8 {
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(@intFromPtr(which) != 0);
    const text = which.txt orelse token.die_like_c();
    return @ptrCast(text);
}

/// `strcmp(a->fnm, b->fnm) == 0`, with the C's crash on a missing name.
fn same_file(left: *abi.Prim, right: *abi.Prim) bool {
    assert(@intFromPtr(left) != 0);
    assert(@intFromPtr(right) != 0);
    const l = left.fnm orelse token.die_like_c();
    const r = right.fnm orelse token.die_like_c();
    return abi.strcmp(@ptrCast(l), @ptrCast(r)) == 0;
}

/// The literal the C compared against for a null `v`.
const placeholder: [:0]const u8 = "--- ---";
