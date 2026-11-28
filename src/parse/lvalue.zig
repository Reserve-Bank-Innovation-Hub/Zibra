// SPDX-License-Identifier: Apache-2.0

//! Left-hand-side and reference primaries for the inline-program grammar.
//!
//! These are the `p_lhs`, `b_name`, `opt_dot`, `fld`, `p_ref`, `t_ref` and
//! `s_ref` productions. They share one property: the token that starts the
//! construct is reused as the tree node, so the token's line number and tag
//! stay in the tree exactly as the C actions left them.

const std = @import("std");
const assert = std.debug.assert;
const context = @import("context.zig");
const c = context;
const state = @import("state.zig");
const tree = @import("tree.zig");
const expression = @import("expression.zig");

pub const Parser = state.Parser;
pub const Lexptr = c.Lexptr;

/// The `fld` production: the field names that may follow a `.`.
pub fn is_field(tp: c_int) bool {
    assert(tp >= 0);
    return switch (tp) {
        c.BOUND,
        c.MBND_D,
        c.MBND_R,
        c.BRACKET,
        c.CURLY,
        c.FCT,
        c.FNM,
        c.JMP,
        c.LEN,
        c.LNR,
        c.MARK,
        c.NXT,
        c.PRV,
        c.RANGE,
        c.ROUND,
        c.SEQ,
        c.TXT,
        c.TYP,
        => true,
        else => false,
    };
}

/// Consume one `fld` token. The token itself is the tree node.
pub fn parse_field(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    if (!is_field(p.tok)) {
        errors.unexpected(0);
        return null;
    }
    const node = p.lval;
    p.advance();
    return node;
}

const errors = @import("errors.zig");

/// `b_name`: `NAME` or `NAME '[' e_list ']'`. The indexed form reuses the `[`
/// token as the node and stores the name in `lft` and the list in `rgt`.
pub fn parse_b_name(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const name = p.expect(c.NAME);
    if (name == null) return null;
    if (p.at('[')) {
        const bracket = p.expect('[');
        const list = expression.parse_e_list(p);
        _ = p.expect(']');
        bracket.*.lft = name;
        bracket.*.rgt = list;
        c.a_cnt += 1;
        return bracket;
    }
    c.v_cnt += 1;
    return name;
}

/// `opt_dot`: `'.' fld opt_dot` or empty. Returns the first `.` token, or null.
pub fn parse_opt_dot(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    if (!p.at('.')) return null;
    const dot = p.expect('.');
    if (p.stopped()) return dot;
    const fld = parse_field(p);
    if (p.stopped()) return dot;
    const rest = parse_opt_dot(p);
    if (rest == null) {
        dot.*.lft = null;
        dot.*.rgt = fld;
    } else {
        dot.*.lft = fld;
        dot.*.rgt = rest;
    }
    return dot;
}

/// `p_lhs`: `b_name opt_dot` or one of the two dot forms.
pub fn parse_p_lhs(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    if (p.at('.')) return parse_dot_primary(p);
    const base = parse_b_name(p);
    if (base == null) return null;
    const dot = parse_opt_dot(p);
    if (dot == null) return base;
    if (dot.*.lft == null) return tree.new_lex('.', base, dot.*.rgt);
    return tree.new_lex('.', base, dot);
}

/// The dot forms of `p_lhs`: `'.'` or `'.' fld opt_dot`.
pub fn parse_dot_primary(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const dot = p.expect('.');
    if (dot == null) return null;
    if (is_field(p.tok)) {
        const fld = parse_field(p);
        const rest = parse_opt_dot(p);
        dot.*.lft = null;
        if (rest == null) {
            dot.*.rgt = fld;
        } else {
            dot.*.rgt = tree.new_lex('.', fld, rest);
        }
        return dot;
    }
    return dot;
}

/// `p_ref`: `BEGIN`, `END`, `FIRST_T` or `LAST_T`, optionally followed by a
/// field access.
pub fn parse_p_ref(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const tp = p.tok;
    if (tp != c.BEGIN and tp != c.END and tp != c.FIRST_T and tp != c.LAST_T) {
        errors.unexpected(0);
        return null;
    }
    const ref = p.lval;
    p.advance();
    if (p.at('.')) {
        const dot = p.expect('.');
        const fld = parse_field(p);
        dot.*.lft = ref;
        dot.*.rgt = fld;
        c.v_cnt += 1;
        return dot;
    }
    return ref;
}

/// `t_ref`: `p_ref`, `NAME '.' fld`, `NAME`, or the two dot forms.
///
/// Note that `t_ref`'s `p_ref` alternative is the bare token: unlike the
/// expression production `p_ref '.' fld`, a `t_ref` does not absorb a field
/// access, so this path must not call `parse_p_ref` (which does).
pub fn parse_t_ref(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    if (state.is_prim_ref(p.tok)) {
        const ref = p.lval;
        p.advance();
        return ref;
    }
    if (p.at('.')) return parse_dot_primary(p);
    if (p.at(c.NAME)) {
        const name = p.expect(c.NAME);
        if (p.at('.')) {
            const dot = p.expect('.');
            const fld = parse_field(p);
            dot.*.lft = name;
            dot.*.rgt = fld;
            return dot;
        }
        return name;
    }
    errors.unexpected(0);
    return null;
}

/// `s_ref`: `expr` or `'*'`. The `'*'` form creates a fresh NAME node whose
/// text is the literal `*`; the token itself is consumed and discarded.
pub fn parse_s_ref(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    if (p.at('*')) {
        p.advance();
        const node = tree.new_lex(c.NAME, null, null);
        node.*.s = @ptrCast(@constCast("*"));
        return node;
    }
    return expression.parse_expr(p, 0);
}
