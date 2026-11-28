// SPDX-License-Identifier: Apache-2.0

//! Blocks and the two compound statements.
//!
//! `c_prog` is the braced block; `prog` is the right-recursive statement
//! sequence. The C action for `prog : stmnt prog` builds a fresh `;` node and
//! records the statement's continuation in `c` when the statement is a call or
//! a function definition. The hand-written parser keeps that exact shape.

const std = @import("std");
const assert = std.debug.assert;
const context = @import("context.zig");
const c = context;
const state = @import("state.zig");
const tree = @import("tree.zig");
const expression = @import("expression.zig");
const statement = @import("statement.zig");
const errors = @import("errors.zig");

pub const Parser = state.Parser;
pub const Lexptr = c.Lexptr;

/// `c_prog: '{' prog '}'`.
pub fn parse_c_prog(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    return parse_block(p, false);
}

/// The whole inline program: `all: c_prog`. The closing `}` is not followed by
/// a lookahead, because the C `all` action returns before Bison asks for one.
pub fn parse_top_block(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    return parse_block(p, true);
}

fn parse_block(p: *Parser, is_top: bool) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    _ = p.expect('{');
    if (c.parse_failed or p.failed) return null;
    const prog = parse_prog(p);
    if (c.parse_failed or p.failed) return prog;
    if (is_top and p.at('}')) {
        p.finish();
        return prog;
    }
    _ = p.expect('}');
    return prog;
}

/// `prog: stmnt | stmnt prog`.
pub fn parse_prog(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const first = statement.parse_stmnt(p);
    // The hand-written parser has no error-recovery productions. Stop at the
    // first error instead of recursing on the same token forever.
    if (c.parse_failed or p.failed) return first;
    if (p.at('}')) return first;
    const rest = parse_prog(p);
    const sep = tree.new_lex(';', first, rest);
    c.n_blocks += 1;
    if (first.*.typ == c.CALL or first.*.typ == c.FUNCTION) {
        first.*.c = rest;
    }
    return sep;
}

/// `optelse: empty | ELSE c_prog | ELSE cmpnd_stmnt`.
pub fn parse_opt_else(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    if (!p.at(c.ELSE)) return null;
    const els = p.expect(c.ELSE);
    if (p.at('{')) {
        els.*.rgt = parse_c_prog(p);
        return els;
    }
    if (p.at(c.IF) or p.at(c.WHILE)) {
        els.*.rgt = parse_cmpnd_stmnt(p);
        return els;
    }
    errors.unexpected(0);
    return els;
}

/// `cmpnd_stmnt: IF '(' expr ')' c_prog optelse | WHILE '(' expr ')' c_prog`.
pub fn parse_cmpnd_stmnt(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    if (p.at(c.IF)) {
        const if_tok = p.expect(c.IF);
        _ = p.expect('(');
        const cond = expression.parse_expr(p, 0);
        _ = p.expect(')');
        const body = parse_c_prog(p);
        const els = parse_opt_else(p);
        if_tok.*.lft = cond;
        if_tok.*.rgt = tree.new_lex(0, body, els);
        if_tok.*.lnr = c.p_lnr;
        return if_tok;
    }
    if (p.at(c.WHILE)) {
        const while_tok = p.expect(c.WHILE);
        _ = p.expect('(');
        const cond = expression.parse_expr(p, 0);
        _ = p.expect(')');
        const body = parse_c_prog(p);
        while_tok.*.lft = cond;
        while_tok.*.rgt = body;
        c.n_blocks += 1;
        return while_tok;
    }
    errors.unexpected(0);
    return null;
}
