// SPDX-License-Identifier: Apache-2.0

//! Position constraints and the `@n(...)` clause parser.
//!
//! A pattern can carry constraints such as `@1(...)` that are evaluated when
//! the matcher reaches the state the constraint belongs to. The C keeps the
//! parsed expressions in one 256-entry table and strips the clauses out of the
//! pattern text before it builds the automaton. This unit owns that table's
//! access and the clause scanner; the expression parser itself is the shared
//! `prep_eval` callback.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");

/// The C's `MAX_CONSTRAINT`: the number of constraint slots.
pub const max_constraint: c_int = 256;

/// The C's `is_blank`: a space or a tab.
fn is_blank(c: u8) bool {
    return c == ' ' or c == '\t';
}

/// The C's `strip_escapes`: replace each backslash with a space and neutralise
/// the `\|` sequence that the parser would otherwise read as an operator.
pub fn strip_escapes(c: [*c]u8) void {
    assert(c != null);
    var p = c;
    while (p[0] != 0) {
        if (p[0] == '\\') {
            p[0] = ' ';
            if (p[1] == '|' and p[2] == '\\' and p[3] == '|') {
                p[1] = '|';
                p[2] = '|';
                p[3] = ' ';
            }
        }
        p += 1;
    }
}

/// The C's `is_brace`.
pub fn is_brace(t: u8) bool {
    assert(t <= 255);
    return t == '{' or t == '}' or t == '(' or t == ')' or t == '[' or t == ']';
}

/// The C's `store_constraint`.
pub fn store_constraint(n: c_int, p: [*c]abi.Lextok) void {
    assert(p == null or @intFromPtr(p) != 0);
    if (n < 0 or n >= max_constraint) {
        _ = abi.fprintf(
            abi.stderr(),
            "error: constraint %d out of range (max %d)\n",
            n,
            max_constraint,
        );
        return;
    }
    const slot = &abi.constraints[@intCast(n)];
    if (slot.* != null and p != slot.* and abi.verbose != 0 and
        abi.json_format == 0 and abi.no_match == 0 and abi.no_display == 0)
    {
        _ = abi.fprintf(abi.stderr(), "warning: constraint %d redefined\n", n);
    }
    slot.* = p;
}

/// The C's `parse_constraint`: strip escapes, then hand the text to the
/// expression parser. The parser reads `b_cmd` and `yytext`, so the C saves and
/// restores both around the call.
pub fn parse_constraint(c: [*c]u8) [*c]abi.Lextok {
    assert(c != null);
    const old_b_cmd = abi.b_cmd;
    const old_yytext = abi.yytext;
    strip_escapes(c);
    abi.b_cmd = c;
    abi.yytext = c;
    const result = abi.prep_eval();
    abi.b_cmd = old_b_cmd;
    abi.yytext = old_yytext;
    return result;
}

/// The C's `get_positions`.
pub fn get_positions(t: [*c]u8) c_int {
    assert(t != null);
    var p = t;
    while (p[0] != 0) {
        if ((p[0] == '<' or p[0] == '@') and abi.isdigit(p[1]) != 0) {
            if (p[0] == '@' and is_brace((p - 1)[0])) {
                p += 1;
                continue;
            }
            const n = abi.atoi(p + 1);
            if (n >= max_constraint or n < 0) {
                _ = abi.printf("error: bad position or constraint nr %d\n", n);
                return -1;
            }
            break;
        }
        p += 1;
    }
    return if (p[0] == '<') 1 else 0;
}

/// The C's `get_constraints`. Returns a freshly allocated copy of the pattern
/// with the `@n(...)` clauses removed, or null on a malformed clause.
pub fn get_constraints(t: [*c]u8) [*c]u8 {
    assert(t != null);
    var s = t;
    while (s[0] != 0) : (s += 1) {
        if (s[0] == '@' and abi.isdigit(s[1]) != 0 and !is_brace((s - 1)[0])) break;
    }
    if (s[0] == 0) {
        var nr: usize = 0;
        while (nr < 256) : (nr += 1) abi.constraints[nr] = null;
        return t;
    }
    const len = abi.strlen(t);
    const out = abi.emalloc_array(u8, len + 1, 110);
    var v = out;
    s = t;
    while (s[0] != 0) : (s += 1) {
        if (s[0] != '@' or is_brace((s - 1)[0]) or abi.isdigit(s[1]) == 0) {
            v[0] = s[0];
            v += 1;
            continue;
        }
        s += 1;
        const nr = abi.atoi(s);
        while (abi.isdigit(s[0]) != 0 or is_blank(s[0])) s += 1;
        if (s[0] == '\\') s += 1;
        if (s[0] != '(' or abi.strchr(s, ')') == null) {
            _ = abi.fprintf(
                abi.stderr(),
                "error: missing '(...)' after @%d, saw '%c'\n",
                nr,
                @as(c_int, s[0]),
            );
            return null;
        }
        const c = abi.emalloc_array(u8, abi.strlen(s) + 1, 110);
        var d = c;
        var nest: c_int = 0;
        while (s[0] != 0 and (s[0] != ')' or nest > 1)) {
            if (s[0] == '(') nest += 1 else if (s[0] == ')') nest -= 1;
            d[0] = s[0];
            d += 1;
            s += 1;
        }
        if ((d - 1)[0] == '\\') {
            (d - 1)[0] = ')';
        } else {
            d[0] = ')';
            d += 1;
        }
        d[0] = 0;
        _ = abi.fflush(abi.stdout());
        (d - 1)[0] = 0;
        const p = parse_constraint(c + 1);
        if (p != null) {
            store_constraint(nr, p);
            if (abi.verbose > 1) {
                _ = abi.printf("constraint %d = '%s' -- parses: %p\n", nr, c + 1, p);
            }
        } else {
            if (abi.verbose != 0) {
                _ = abi.fprintf(abi.stderr(), "constraint %d (%s) fails to parse\n", nr, c + 1);
            }
            return null;
        }
    }
    return out;
}
