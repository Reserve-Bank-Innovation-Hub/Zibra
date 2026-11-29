// SPDX-License-Identifier: Apache-2.0

//! Pattern-set operations and the small string helpers the command surface
//! uses. The C's `set_union`, `set_difference`, `copy_set`, the Allen-interval
//! relations, `strip_quotes`, `new_subset`, `set_slice`, `clone_set`,
//! `clone_all` and `map_to_lowercase`.
//!
//! A set operation builds a new named set in `namedset` and leaves the old
//! `matches` list untouched. The C's `goto L` in `set_union` is a two-list
//! loop here; the order of the copied matches is preserved.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const match_list = @import("match_list.zig");
const patterns = @import("patterns.zig");
const constraints = @import("constraints.zig");

/// Copies one match chain into the new named set. The C's inner loop in
/// `set_union` and the bodies of the set operations.
fn append_matches(n: [*c]abi.Named, source: [*c]abi.Match) c_int {
    var count: c_int = 0;
    var m = source;
    while (m != null) : (m = m.*.nxt) {
        const p = abi.emalloc_obj(abi.Match, 100);
        p.*.from = m.*.from;
        p.*.upto = m.*.upto;
        p.*.bind = match_list.clone_bound(m.*.bind);
        p.*.nxt = n.*.m;
        n.*.m = p;
        count += 1;
    }
    return count;
}

/// The C's `set_union`.
pub fn set_union(a: [*c]abi.Match, b: [*c]abi.Match) void {
    assert(a == null or @intFromPtr(a) != 0);
    assert(b == null or @intFromPtr(b) != 0);
    const old = abi.matches;
    abi.matches = null;
    abi.new_named_set(abi.set_name[0..].ptr);
    const n = abi.namedset;
    var count = append_matches(n, a);
    count += append_matches(n, b);
    abi.matches = old;
    if (abi.gui != 0) {
        _ = abi.printf("%d matches stored in %s\n", count, abi.set_name[0..].ptr);
    } else if (abi.json_format == 0 and abi.no_match == 0 and abi.no_display == 0) {
        patterns.set_report(abi.stdout(), count, abi.set_name[0..].ptr);
    }
}

/// The C's `has_element`.
fn has_element(b: [*c]abi.Match, m: [*c]abi.Match) bool {
    var n = b;
    while (n != null) : (n = n.*.nxt) {
        if (n.*.from == m.*.from and n.*.upto == m.*.upto) return true;
    }
    return false;
}

/// The C's `set_difference`: `how == 1` is `a - b`, `how == 0` is `a & b`.
pub fn set_difference(a: [*c]abi.Match, b: [*c]abi.Match, how: c_int) void {
    assert(a == null or @intFromPtr(a) != 0);
    assert(how == 0 or how == 1);
    const old = abi.matches;
    abi.matches = null;
    abi.new_named_set(abi.set_name[0..].ptr);
    const n = abi.namedset;
    var count: c_int = 0;
    var m = a;
    while (m != null) : (m = m.*.nxt) {
        if (has_element(b, m) == (how != 0)) continue;
        const p = abi.emalloc_obj(abi.Match, 100);
        p.*.from = m.*.from;
        p.*.upto = m.*.upto;
        p.*.bind = match_list.clone_bound(m.*.bind);
        p.*.nxt = n.*.m;
        n.*.m = p;
        count += 1;
    }
    abi.matches = old;
    if (abi.gui != 0) {
        _ = abi.printf("%d matches stored in %s\n", count, abi.set_name[0..].ptr);
    } else if (abi.json_format == 0 and abi.no_match == 0 and abi.no_display == 0) {
        patterns.set_report(abi.stderr(), count, abi.set_name[0..].ptr);
    }
}

/// The C's `copy_set`.
pub fn copy_set(s: [*c]const u8) void {
    const x = abi.findset(s, 0);
    assert(x != null);
    const old = abi.matches;
    abi.matches = null;
    abi.new_named_set(abi.set_name[0..].ptr);
    abi.matches = old;
    const n = abi.namedset;
    n.*.msg = x.*.msg;
    const count = append_matches(n, x.*.m);
    if (abi.gui != 0) {
        _ = abi.printf("%d patterns stored in %s\n", count, abi.set_name[0..].ptr);
    } else if (abi.json_format == 0 and abi.no_match == 0 and abi.no_display == 0) {
        patterns.set_report(abi.stderr(), count, abi.set_name[0..].ptr);
    }
}

/// The C's `a_contains_b`.
fn a_contains_b(a: [*c]abi.Match, b: [*c]abi.Match) bool {
    var n = b;
    while (n != null) : (n = n.*.nxt) {
        if (n.*.from != null and a.*.from != null and n.*.upto != null and a.*.upto != null) {
            if (@intFromPtr(n.*.from.?) >= @intFromPtr(a.*.from.?) and
                @intFromPtr(n.*.upto.?) <= @intFromPtr(a.*.upto.?))
            {
                return true;
            }
        }
    }
    return false;
}

/// The C's `a_meets_b`.
fn a_meets_b(a: [*c]abi.Match, b: [*c]abi.Match) bool {
    if (a.*.upto == null) return false;
    const p = a.*.upto.?.*.nxt;
    var n = b;
    while (n != null) : (n = n.*.nxt) {
        if (n.*.from == p) return true;
    }
    return false;
}

/// The C's `a_precedes_b`.
fn a_precedes_b(a: [*c]abi.Match, b: [*c]abi.Match) bool {
    var n = b;
    while (n != null) : (n = n.*.nxt) {
        if (n.*.upto != null and a.*.from != null and
            @intFromPtr(n.*.upto.?) < @intFromPtr(a.*.from.?))
        {
            return true;
        }
    }
    return false;
}

/// The C's `a_overlaps_b`.
fn a_overlaps_b(a: [*c]abi.Match, b: [*c]abi.Match) bool {
    var n = b;
    while (n != null) : (n = n.*.nxt) {
        if (a.*.from != null and n.*.from != null and a.*.upto != null and n.*.upto != null) {
            if (@intFromPtr(a.*.from.?) < @intFromPtr(n.*.from.?) and
                @intFromPtr(a.*.upto.?) >= @intFromPtr(n.*.from.?) and
                @intFromPtr(a.*.upto.?) <= @intFromPtr(n.*.upto.?))
            {
                return true;
            }
        }
    }
    return false;
}

/// The common body of the four interval-set operations.
fn interval_set(
    a: [*c]abi.Match,
    b: [*c]abi.Match,
    comptime relation: fn ([*c]abi.Match, [*c]abi.Match) bool,
) void {
    const old = abi.matches;
    abi.matches = null;
    abi.new_named_set(abi.set_name[0..].ptr);
    const n = abi.namedset;
    var count: c_int = 0;
    var m = a;
    while (m != null) : (m = m.*.nxt) {
        if (!relation(m, b)) continue;
        const p = abi.emalloc_obj(abi.Match, 100);
        p.*.from = m.*.from;
        p.*.upto = m.*.upto;
        p.*.bind = match_list.clone_bound(m.*.bind);
        p.*.nxt = n.*.m;
        n.*.m = p;
        count += 1;
    }
    abi.matches = old;
    if (abi.gui != 0) {
        _ = abi.printf("%d patterns stored in %s\n", count, abi.set_name[0..].ptr);
    } else if (abi.json_format == 0 and abi.no_match == 0 and abi.no_display == 0) {
        patterns.set_report(abi.stderr(), count, abi.set_name[0..].ptr);
    }
}

/// The C's `set_during`.
pub fn set_during(a: [*c]abi.Match, b: [*c]abi.Match) void {
    assert(a == null or @intFromPtr(a) != 0);
    assert(b == null or @intFromPtr(b) != 0);
    interval_set(a, b, a_contains_b);
}

/// The C's `set_meets`.
pub fn set_meets(a: [*c]abi.Match, b: [*c]abi.Match) void {
    assert(a == null or @intFromPtr(a) != 0);
    assert(b == null or @intFromPtr(b) != 0);
    interval_set(a, b, a_meets_b);
}

/// The C's `set_precedes`.
pub fn set_precedes(a: [*c]abi.Match, b: [*c]abi.Match) void {
    assert(a == null or @intFromPtr(a) != 0);
    assert(b == null or @intFromPtr(b) != 0);
    interval_set(a, b, a_precedes_b);
}

/// The C's `set_overlaps`.
pub fn set_overlaps(a: [*c]abi.Match, b: [*c]abi.Match) void {
    assert(a == null or @intFromPtr(a) != 0);
    assert(b == null or @intFromPtr(b) != 0);
    interval_set(a, b, a_overlaps_b);
}

/// The C's `strip_quotes`.
pub fn strip_quotes(s: [*c]u8) void {
    assert(s != null);
    assert(s[0] == 0 or @intFromPtr(s) != 0);
    if (s[0] == '"' or s[0] == '\'') {
        _ = abi.memcpy(s, s + 1, abi.strlen(s));
    }
    var p = s;
    while (p[0] != 0) {
        if (p[0] == '"' or p[0] == '\'') {
            if (p[1] == 0) {
                p[0] = 0;
                break;
            }
            p[0] = ' ';
        }
        p += 1;
    }
}

/// The C's `new_subset`.
pub fn new_subset(s: [*c]const u8, list: [*c]abi.Prim) void {
    assert(s != null);
    assert(list == null or @intFromPtr(list) != 0);
    var nm = list;
    while (nm != null) : (nm = nm.*.nxt) {
        abi.add_pattern(s, "subset", nm.*.jmp, nm.*.bound, 0);
    }
}

/// The C's `clone_set`. The cloned prims are linked newest-first through
/// `prv`, exactly as the C leaves them.
pub fn clone_set(x: [*c]abi.Named, constraint: [*c]abi.Lextok) void {
    assert(x != null);
    assert(constraint == null or @intFromPtr(constraint) != 0);
    var q: [*c]abi.Prim = null;
    var y = patterns.matchp(x.*.m);
    while (y != null) : (y = patterns.matchp(y.*.nxt)) {
        const r = abi.emalloc_obj(abi.Prim, 144);
        r.*.txt = abi.cstr("Pattern");
        r.*.typ = x.*.nm;
        r.*.fnm = if (y.*.from) |f| f.*.fnm else abi.cstr("fnm");
        r.*.lnr = if (y.*.from) |f| f.*.lnr else 0;
        r.*.seq = abi.seq;
        abi.seq += 1;
        r.*.jmp = y.*.from;
        r.*.bound = y.*.upto;
        if (y.*.bind) |_| {
            var n: c_int = 0;
            var b = y.*.bind;
            while (b != null and n < 4) : (b = b.?.nxt) {
                r.*.mbnd[@intCast(n)] = b.?.bdef;
                n += 1;
            }
        }
        r.*.nxt = q;
        if (q != null) q.*.prv = r;
        q = r;
    }
    x.*.cloned = q;
    x.*.constraint = if (constraint != null) 1 else 0;
}

/// The C's `clone_all`. Returns a sentinel prim when there are no sets.
pub fn clone_all(constraint: [*c]abi.Lextok, ix: c_int) [*c]abi.Prim {
    assert(constraint == null or @intFromPtr(constraint) != 0);
    assert(ix >= 0 and ix < abi.Ncore);
    var head: [*c]abi.Prim = null;
    var x = abi.namedset;
    while (x != null) : (x = x.*.nxt) {
        clone_set(x, constraint);
        if (x.*.cloned != null) {
            if (head == null) {
                head = x.*.cloned;
            } else {
                var tail = head;
                while (tail.*.nxt != null) tail = tail.*.nxt;
                tail.*.nxt = x.*.cloned;
            }
            x.*.cloned = null;
        }
    }
    if (head == null) {
        const empty = abi.alloc_obj(abi.Prim, ix, 143);
        empty.*.seq = 0;
        head = empty;
    }
    return head;
}

/// The C's `set_slice`. The source set is cloned, then the inline slice
/// callback replaces the selected elements.
pub fn set_slice(target: [*c]const u8, source: [*c]const u8, constraint_in: [*c]u8) void {
    assert(target != null);
    assert(source != null);
    assert(constraint_in != null);
    const x = abi.findset(source, 1);
    if (x == null) return;
    var constraint = constraint_in;
    while (constraint[0] == ' ' or constraint[0] == '\t') constraint += 1;
    var d: [*c]abi.Lextok = undefined;
    if (constraint[0] == '(') {
        d = constraints.parse_constraint(constraint);
    } else {
        var c: abi.Lextok = undefined;
        abi.set_string_type(&c, constraint);
        d = &c;
    }
    clone_set(x, d);
    abi.slice_set(x, d, 1);
    new_subset(target, x.*.cloned);
}

/// The C's `map_to_lowercase`.
pub fn map_to_lowercase() void {
    var r = abi.prim;
    while (r != null and r != abi.plst) : (r = r.*.nxt) {
        if (r.*.txt) |text| {
            var p = text;
            while (p[0] != 0) {
                p[0] = @intCast(abi.tolower(p[0]));
                p += 1;
            }
        }
    }
}
