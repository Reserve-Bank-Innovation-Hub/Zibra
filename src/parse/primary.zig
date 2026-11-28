// SPDX-License-Identifier: Apache-2.0

//! Primary-expression parsing for the inline-program grammar.
//!
//! The C grammar's `expr` alternatives that do not take an operator are the
//! primary forms. Each action keeps the leading token as the node and attaches
//! its arguments to the same fields the Bison action uses. The parenthesised
//! form returns the inner expression; the call form builds a fresh `CALL` node.

const std = @import("std");
const assert = std.debug.assert;
const context = @import("context.zig");
const c = context;
const state = @import("state.zig");
const tree = @import("tree.zig");
const lexer = @import("lexer.zig");
const lvalue = @import("lvalue.zig");
const calls = @import("calls.zig");
const errors = @import("errors.zig");
const expression = @import("expression.zig");

pub const Parser = state.Parser;
pub const Lexptr = c.Lexptr;

/// Dispatch on the first token of a primary expression.
pub fn parse_primary(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const tp = p.tok;
    switch (tp) {
        '(' => return parse_paren(p),
        c.STRING => return parse_string_literal(p),
        c.NAME => return parse_name_primary(p),
        '.' => return lvalue.parse_dot_primary(p),
        c.BEGIN, c.END, c.FIRST_T, c.LAST_T => return lvalue.parse_p_ref(p),
        c.CP_PSET => return parse_cp_pset(p),
        c.HASH => return parse_hash(p),
        c.HASHARRAY => return parse_hash_array(p),
        c.IS_PATTERN => return parse_is_pattern(p),
        c.SUBSTR => return parse_substr(p),
        c.OPEN => return parse_open(p),
        c.SPLIT => return parse_split(p),
        c.GSUB => return parse_gsub(p),
        c.STRSTR, c.STRRSTR => return parse_str_str(p),
        c.STRCMP => return parse_str_cmp(p),
        c.INT, c.FLOAT, c.ITOSTR, c.ATOI, c.MARKS, c.STRLEN => return parse_one_arg(p),
        c.LLENGTH, c.TOP, c.BOT => return parse_one_name(p),
        c.OBTAIN_EL => return parse_obtain_el(p),
        c.SIZE => return parse_size(p),
        c.SUM => return parse_sum(p),
        c.RETRIEVE => return parse_retrieve(p),
        c.RE_MATCH => return parse_re_match(p),
        c.DISAMBIGUATE => return parse_disambiguate(p),
        '@' => return parse_at(p),
        '#' => return parse_hash_name(p),
        c.CPU, c.TERSE, c.VERBOSE, c.N_CORE, c.NR, c.TRUE, c.FALSE => return parse_bare(p),
        else => {
            errors.unexpected(0);
            return null;
        },
    }
}

fn parse_paren(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    _ = p.expect('(');
    const inner = expression.parse_expr(p, 0);
    _ = p.expect(')');
    return inner;
}

fn parse_string_literal(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.lval;
    p.advance();
    lexer.fixstr(node);
    return node;
}

fn parse_name_primary(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    if (p.peek() == '(') return calls.parse_call(p);
    const base = lvalue.parse_b_name(p);
    if (base == null) return null;
    if (p.at('@')) {
        _ = p.expect('@');
        const rhs = expression.parse_expr(p, 14);
        base.*.core = rhs;
        return base;
    }
    const dot = lvalue.parse_opt_dot(p);
    if (dot == null) return base;
    if (dot.*.lft == null) return tree.new_lex('.', base, dot.*.rgt);
    return tree.new_lex('.', base, dot);
}

fn parse_cp_pset(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.lval;
    p.advance();
    _ = p.expect('(');
    const s = lvalue.parse_s_ref(p);
    _ = p.expect(')');
    const cond = expression.parse_opt_cond(p);
    node.*.lft = s;
    node.*.rgt = cond;
    return node;
}

fn parse_hash(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.lval;
    p.advance();
    _ = p.expect('(');
    const e = expression.parse_expr(p, 0);
    _ = p.expect(')');
    node.*.lft = e;
    return node;
}

fn parse_hash_array(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.lval;
    p.advance();
    _ = p.expect('(');
    const a = expression.parse_expr(p, 0);
    _ = p.expect(',');
    const b = expression.parse_expr(p, 0);
    _ = p.expect(')');
    node.*.lft = a;
    node.*.rgt = b;
    return node;
}

fn parse_is_pattern(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.lval;
    p.advance();
    _ = p.expect('(');
    const s = lvalue.parse_s_ref(p);
    _ = p.expect(')');
    node.*.lft = s;
    return node;
}

fn parse_substr(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.lval;
    p.advance();
    _ = p.expect('(');
    const a = expression.parse_expr(p, 0);
    _ = p.expect(',');
    const b = expression.parse_expr(p, 0);
    _ = p.expect(',');
    const d = expression.parse_expr(p, 0);
    _ = p.expect(')');
    node.*.lft = a;
    node.*.rgt = tree.new_lex(0, b, d);
    return node;
}

fn parse_open(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.lval;
    p.advance();
    const e = expression.parse_expr(p, 0);
    const n = expression.parse_n_or_s(p);
    node.*.rgt = e;
    node.*.lft = n;
    return node;
}

fn parse_split(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.lval;
    p.advance();
    _ = p.expect('(');
    const e = expression.parse_expr(p, 0);
    _ = p.expect(',');
    if (p.at(c.STRING)) {
        const sep = p.lval;
        p.advance();
        _ = p.expect(',');
        const name = p.expect(c.NAME);
        _ = p.expect(')');
        node.*.lft = e;
        node.*.rgt = name;
        node.*.s = sep.*.s;
    } else {
        const name = p.expect(c.NAME);
        _ = p.expect(')');
        node.*.lft = e;
        node.*.rgt = name;
        node.*.s = @ptrCast(@constCast(","));
    }
    return node;
}

fn parse_gsub(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.lval;
    p.advance();
    _ = p.expect('(');
    const a = expression.parse_expr(p, 0);
    _ = p.expect(',');
    const b = expression.parse_expr(p, 0);
    _ = p.expect(',');
    const d = expression.parse_expr(p, 0);
    _ = p.expect(')');
    node.*.lft = tree.new_lex(0, a, b);
    node.*.rgt = d;
    return node;
}

fn parse_str_str(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.lval;
    p.advance();
    _ = p.expect('(');
    const e = expression.parse_expr(p, 0);
    _ = p.expect(',');
    const s = p.expect(c.STRING);
    _ = p.expect(')');
    node.*.lft = e;
    node.*.rgt = null;
    node.*.s = s.*.s;
    return node;
}

fn parse_str_cmp(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.lval;
    p.advance();
    _ = p.expect('(');
    const a = expression.parse_expr(p, 0);
    _ = p.expect(',');
    const b = expression.parse_expr(p, 0);
    _ = p.expect(')');
    node.*.lft = a;
    node.*.rgt = b;
    return node;
}

fn parse_one_arg(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.lval;
    p.advance();
    _ = p.expect('(');
    const e = expression.parse_expr(p, 0);
    _ = p.expect(')');
    node.*.lft = e;
    return node;
}

fn parse_one_name(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.lval;
    p.advance();
    _ = p.expect('(');
    const name = p.expect(c.NAME);
    _ = p.expect(')');
    node.*.lft = name;
    return node;
}

fn parse_obtain_el(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.lval;
    p.advance();
    _ = p.expect('(');
    _ = p.expect(')');
    return node;
}

fn parse_size(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.lval;
    p.advance();
    _ = p.expect('(');
    const name = p.expect(c.NAME);
    _ = p.expect(')');
    node.*.rgt = name;
    return node;
}

fn parse_sum(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.lval;
    p.advance();
    _ = p.expect('(');
    const lhs = lvalue.parse_p_lhs(p);
    _ = p.expect(')');
    node.*.rgt = lhs;
    return node;
}

fn parse_retrieve(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.lval;
    p.advance();
    _ = p.expect('(');
    const name = p.expect(c.NAME);
    _ = p.expect(',');
    const e = expression.parse_expr(p, 0);
    _ = p.expect(')');
    node.*.rgt = name;
    node.*.lft = e;
    return node;
}

fn parse_re_match(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.lval;
    p.advance();
    _ = p.expect('(');
    if (p.at(c.STRING)) {
        const s = p.lval;
        p.advance();
        _ = p.expect(')');
        node.*.lft = null;
        node.*.rgt = s;
    } else {
        const lhs = lvalue.parse_p_lhs(p);
        _ = p.expect(',');
        const e = expression.parse_expr(p, 0);
        _ = p.expect(')');
        node.*.lft = lhs;
        node.*.rgt = e;
    }
    return node;
}

fn parse_disambiguate(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.lval;
    p.advance();
    _ = p.expect('(');
    const name = p.expect(c.NAME);
    _ = p.expect(')');
    node.*.rgt = name;
    return node;
}

fn parse_at(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.lval;
    p.advance();
    if (p.at(c.NAME) or p.at(c.TYP)) {
        const arg = p.lval;
        p.advance();
        node.*.rgt = arg;
        return node;
    }
    errors.unexpected(0);
    return null;
}

fn parse_hash_name(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.lval;
    p.advance();
    const name = p.expect(c.NAME);
    node.*.rgt = name;
    return node;
}

fn parse_bare(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.lval;
    p.advance();
    return node;
}
