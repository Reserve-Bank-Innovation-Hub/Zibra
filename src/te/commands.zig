// SPDX-License-Identifier: Apache-2.0

//! The pattern-set command surface: `json_convert`, `undo_matches`,
//! `patterns_create`, `patterns_json`, `patterns_list`, `patterns_rename`,
//! `patterns_delete`, `setname`, `set_operation`, `is_pset`, `cp_pset` and
//! `pe_help`.
//!
//! These are the C functions the command dispatcher calls. They translate
//! straight from `cobra_te.c`; the `dp` display interpreter lives in
//! `display.zig` so each module stays under the Tiger Style line limit.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const match_list = @import("match_list.zig");
const patterns = @import("patterns.zig");
const sets = @import("sets.zig");

/// The C's `SetName` as a mutable C string.
pub fn set_name() [*c]u8 {
    return abi.set_name[0..].ptr;
}

/// The C's `json_convert`: mark every match in the named set, return the count.
pub export fn json_convert(s: [*c]const u8) c_int {
    assert(s != null);
    var n: c_int = 0;
    const ns = abi.findset(s, 1);
    if (ns != null and ns.*.m != null) {
        const saved = abi.matches;
        abi.matches = ns.*.m;
        _ = abi.do_markups(s);
        n = match_list.matches2marks(0);
        abi.matches = saved;
    }
    return n;
}

/// The C's `undo_matches`: swap the current and previous match lists.
pub export fn undo_matches() void {
    const tmp = abi.matches;
    abi.matches = abi.old_matches;
    abi.old_matches = tmp;
}

/// The C's `patterns_create`: turn the marked prims into named-set matches.
pub export fn patterns_create() void {
    const saved = abi.matches;
    var p_cnt: c_int = 0;
    var m_cnt: c_int = 0;
    abi.matches = null;
    var w = abi.prim;
    while (w != null) {
        if (w.*.mark == 0) {
            w = w.*.nxt;
            continue;
        }
        m_cnt += 1;
        const m = abi.emalloc_obj(abi.Match, 100);
        m.*.from = w;
        while (w != null and w.*.mark != 0) {
            m_cnt += 1;
            w = w.*.nxt;
        }
        m.*.upto = if (w != null and w.*.prv != null) w.*.prv else abi.plst;
        m.*.nxt = abi.matches;
        abi.matches = m;
        p_cnt += 1;
    }
    if (p_cnt > 0) abi.new_named_set(set_name());
    abi.matches = saved;
    if (abi.gui != 0) {
        _ = abi.printf("%d matches stored in %s (patterns_create)\n", p_cnt, set_name());
    } else if (abi.verbose != 0 or
        (abi.json_format == 0 and abi.no_match == 0 and abi.no_display == 0))
    {
        _ = abi.printf("%d marks -> %d patterns stored in %s\n", m_cnt, p_cnt, set_name());
    }
}

/// The C's `patterns_json`: emit one JSON record per match in the named set.
pub export fn patterns_json(s: [*c]u8) void {
    assert(s != null);
    const q = abi.findset(s, 0);
    if (q == null) {
        if (abi.json_format == 0 and abi.no_display == 0 and abi.no_match == 0) {
            _ = abi.fprintf(abi.stderr(), "pattern set '%s' not found\n", s);
        }
        return;
    }
    var first: c_int = 1;
    var m = patterns.matchp(q.*.m);
    while (m != null) : (m = patterns.matchp(m.*.nxt)) {
        if (abi.has_suppress_tags != 0 and abi.matches_suppress(m.*.from, m.*.msg) != 0) {
            if (abi.verbose != 0) {
                _ = abi.fprintf(
                    abi.stderr(),
                    "%s:%d: warning suppressed by tag match\n",
                    m.*.from.?.fnm,
                    m.*.from.?.lnr,
                );
            }
            continue;
        }
        if (m.*.msg != null) {
            _ = abi.strncpy(abi.json_msg[0..].ptr, m.*.msg, abi.json_msg.len - 1);
        } else if (abi.streq(m.*.from.?.fnm, m.*.upto.?.fnm)) {
            _ = abi.sprintf(
                abi.json_msg[0..].ptr,
                abi.cstr("lines %d..%d"),
                m.*.from.?.lnr,
                m.*.upto.?.lnr,
            );
        } else {
            _ = abi.sprintf(
                abi.json_msg[0..].ptr,
                abi.cstr("%s:%d..%s:%d"),
                m.*.from.?.fnm,
                m.*.from.?.lnr,
                m.*.upto.?.fnm,
                m.*.upto.?.lnr,
            );
        }
        const title = if (q.*.msg != null) q.*.msg else q.*.nm;
        abi.json_match(s, title, abi.json_msg[0..].ptr, m.*.from, m.*.upto, first);
        first = 0;
    }
}

/// The C's `patterns_list`: show one named set or every set in reverse order.
pub export fn patterns_list(s: [*c]u8) void {
    assert(s != null);
    if (abi.strlen(s) > 0) {
        patterns.patterns_show(abi.findset(s, 1), -1);
    } else {
        _ = patterns.patterns_reversed(abi.namedset, 1);
    }
}

/// The C's `patterns_rename`: rename a set, truncating the old name in place.
pub export fn patterns_rename(s: [*c]u8) void {
    if (s == null) {
        _ = abi.fprintf(abi.stderr(), "usage: ps rename A B\n");
        return;
    }
    var p = s;
    while (p[0] != ' ' and p[0] != 0) p += 1;
    if (p[0] != ' ') {
        _ = abi.fprintf(abi.stderr(), "usage: ps rename A B\n");
        return;
    }
    p[0] = 0;
    p += 1;
    const q = abi.findset(s, 1);
    if (q != null) {
        if (abi.strlen(p) > abi.strlen(s)) {
            q.*.nm = @ptrCast(abi.emalloc(abi.strlen(p) + 1, 145).?);
        }
        _ = abi.strcpy(@ptrCast(q.*.nm.?), p);
    }
}

/// The C's `patterns_delete`: recycle every match in the named set.
pub export fn patterns_delete() void {
    const name = set_name();
    if (abi.streq(name, abi.cstr("*")) or abi.streq(name, abi.cstr("all"))) {
        patterns.reverse_delete(abi.namedset);
        abi.namedset = null;
        return;
    }
    var q = abi.namedset;
    var prev: [*c]abi.Named = null;
    while (q != null) : (q = patterns.namedp(q.*.nxt)) {
        if (abi.streq(q.*.nm, name) and abi.strlen(name) == abi.strlen(q.*.nm)) {
            if (prev == null) {
                abi.namedset = patterns.namedp(q.*.nxt);
            } else {
                prev.*.nxt = q.*.nxt;
            }
            q.*.nxt = null;
            var m = patterns.matchp(q.*.m);
            while (m != null) m = match_list.free_m(m);
            if (abi.json_format == 0 and abi.no_match == 0 and abi.no_display == 0) {
                _ = abi.printf("pattern set '%s' deleted\n", name);
            }
            return;
        }
        prev = q;
    }
    if (abi.json_format == 0 and abi.no_match == 0 and abi.no_display == 0) {
        _ = abi.fprintf(abi.stderr(), "pattern set '%s' not found\n", name);
    }
}

/// The C's `setname`: copy the set name into the global buffer.
pub export fn setname(s: [*c]u8) void {
    _ = abi.strncpy(set_name(), s, abi.set_name.len - 1);
}

/// The C's `set_operation`: evaluate a set expression.
pub export fn set_operation(s_in: [*c]u8) void {
    if (abi.strlen(set_name()) == 0) {
        _ = abi.printf("no target set name define\n");
        return;
    }
    var s = s_in;
    var name2: [512]u8 = undefined;
    const x = abi.strchr(s, '(');
    if (x != null) _ = abi.strcpy(&name2, x);
    sets.strip_quotes(set_name());
    sets.strip_quotes(s);
    while (abi.isspace(s[0]) != 0) s += 1;
    if (abi.isalpha(s[0]) == 0) {
        _ = abi.printf("bad setname '%s'\n", s);
        return;
    }
    if (abi.strstr(s, abi.cstr(" with ")) != null) {
        var name1: [512]u8 = undefined;
        var nr: c_int = 0;
        if (x != null) {
            nr = abi.sscanf(s, abi.cstr("%s with"), &name1);
            nr += 1;
        } else {
            nr = abi.sscanf(s, abi.cstr("%s with %s"), &name1, &name2);
        }
        if (nr != 2) {
            _ = abi.printf("error: usage: ps A = B with [\"string\" or (expr)]\n");
            return;
        }
        sets.set_slice(set_name(), &name1, &name2);
        return;
    }
    var name1: [512]u8 = undefined;
    var op: u8 = 0;
    const nr = abi.sscanf(s, abi.cstr("%s %c %s"), &name1, &op, &name2);
    if (nr != 3 or abi.isalpha(name1[0]) == 0 or abi.isalpha(name2[0]) == 0) {
        _ = abi.printf("error: undefined set operation '%s'\n", s);
        return;
    }
    apply_operation(op, &name1, &name2);
}

/// Applies one set operator after the operands have been parsed.
fn apply_operation(op: u8, name1: [*c]u8, name2: [*c]u8) void {
    const ns1 = abi.findset(name1, 0);
    const ns2 = abi.findset(name2, 0);
    const m1 = if (ns1 != null) patterns.matchp(ns1.*.m) else null;
    const m2 = if (ns2 != null) patterns.matchp(ns2.*.m) else null;
    switch (op) {
        '+', '|' => {
            if (m1 == null or m2 == null) {
                if (m1 != null) {
                    sets.copy_set(name1);
                } else if (m2 != null) {
                    sets.copy_set(name2);
                }
            } else {
                sets.set_union(m1, m2);
            }
        },
        '\\', '-', '^' => {
            if (m1 == null) return;
            if (m2 == null) {
                sets.copy_set(name1);
            } else {
                sets.set_difference(m1, m2, 1);
            }
        },
        '&' => {
            if (m1 != null and m2 != null) sets.set_difference(m1, m2, 0);
        },
        'd', '*' => {
            if (m1 != null and m2 != null) sets.set_during(m1, m2);
        },
        'm' => {
            if (m1 != null and m2 != null) sets.set_meets(m1, m2);
        },
        '<' => {
            if (m1 != null and m2 != null) sets.set_precedes(m1, m2);
        },
        '>' => {
            if (m1 != null and m2 != null) sets.set_precedes(m2, m1);
        },
        '(' => {
            if (m1 != null and m2 != null) sets.set_overlaps(m1, m2);
        },
        ')' => {
            if (m1 != null and m2 != null) sets.set_overlaps(m2, m1);
        },
        else => _ = abi.printf("unrecognized set operation '%c'\n", @as(c_int, op)),
    }
}

/// The C's `is_pset`: true when the name resolves to a named set.
pub export fn is_pset(s: [*c]const u8) c_int {
    return if (abi.findset(s, 0) != null) 1 else 0;
}

/// The C's `cp_pset`: clone a set into a fresh named set.
pub export fn cp_pset(s: [*c]u8, constraint: [*c]abi.Lextok, ix: c_int) [*c]abi.Prim {
    if (s == null) {
        if (abi.verbose != 0) _ = abi.fprintf(abi.stderr(), "no set reference given\n");
        return null;
    }
    if (abi.streq(s, abi.cstr("*"))) return sets.clone_all(constraint, ix);
    const x = abi.findset(s, 0);
    if (x == null or x.*.m == null) {
        if (abi.verbose != 0) {
            _ = abi.fprintf(abi.stderr(), "warning: cp_pset: no such (or empty) set '%s'\n", s);
        }
        return null;
    }
    sets.clone_set(x, constraint);
    _ = abi.slice_set(x, constraint, 0);
    return x.*.cloned;
}

/// The C's `pe_help`.
pub export fn pe_help() void {
    _ = abi.printf("pe [&] [setname:] pattern_expr [constraint]*\n");
    _ = abi.printf(" where pattern_expr is a regex on token names, optionally\n");
    _ = abi.printf(" containing name bindings and/or position references\n");
    _ = abi.printf(" position_reference: < [0-9]+ >\n");
    _ = abi.printf(" constraint        : @ [0-9]+ ( token_expr )\n");
    _ = abi.printf(" the token_expr in a constraint is as defined in the query language\n");
    _ = abi.printf(" but it can also contain bound variable references\n");
}
