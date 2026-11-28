// SPDX-License-Identifier: Apache-2.0

//! Expression parsing for the inline-program grammar.
//!
//! The C grammar parses expressions with Bison's precedence declarations. This
//! module replaces the table with precedence climbing over the same levels and
//! the same associativity. The operator token itself becomes the tree node, as
//! in the C actions, so the tag sequence and line numbers stay identical.

const std = @import("std");
const assert = std.debug.assert;
const context = @import("context.zig");
const c = context;
const state = @import("state.zig");
const errors = @import("errors.zig");
const primary = @import("primary.zig");

pub const Parser = state.Parser;
pub const Lexptr = c.Lexptr;

const BinInfo = struct {
    prec: u8,
    right: bool,
};

/// Precedence and associativity of the binary operators. The levels are the
/// order of the `%left`/`%right` declarations in `cobra_prog.y`, lowest first.
fn bin_info(tp: c_int) ?BinInfo {
    return switch (tp) {
        c.OR => .{ .prec = 2, .right = false },
        c.AND => .{ .prec = 3, .right = false },
        c.B_OR, c.B_AND => .{ .prec = 4, .right = false },
        c.B_XOR => .{ .prec = 5, .right = false },
        c.EQ, c.NE => .{ .prec = 6, .right = false },
        c.GT, c.LT, c.GE, c.LE => .{ .prec = 7, .right = false },
        c.LSH, c.RSH => .{ .prec = 8, .right = false },
        c.EXP => .{ .prec = 9, .right = false },
        '+', '-' => .{ .prec = 10, .right = false },
        '*', '/', '%' => .{ .prec = 11, .right = false },
        '^' => .{ .prec = 12, .right = true },
        else => null,
    };
}

const unary_prec: u8 = 13;

pub fn parse_expr(p: *Parser, min_prec: u8) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    var lhs = parse_unary(p);
    while (true) {
        // A syntax error ends the parse; without this the loop would consume
        // no token and re-read the same one forever.
        if (p.stopped()) break;
        const info = bin_info(p.tok) orelse break;
        if (info.prec < min_prec) break;
        const tp = p.tok;
        const op = p.lval;
        p.advance();
        const rhs = parse_expr(p, if (info.right) info.prec else info.prec + 1);
        op.*.lft = lhs;
        op.*.rgt = rhs;
        if (tp == '^') op.*.typ = c.B_XOR;
        lhs = op;
    }
    return lhs;
}

fn parse_unary(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const tp = p.tok;
    if (tp == '!' or tp == '-' or tp == '~' or tp == '^') {
        const op = p.lval;
        p.advance();
        const rhs = parse_expr(p, unary_prec);
        if (tp == '-') op.*.typ = c.UMIN;
        op.*.rgt = rhs;
        return op;
    }
    return primary.parse_primary(p);
}

pub fn parse_e_list(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    var list = parse_expr(p, 0);
    while (p.at(',')) {
        if (p.stopped()) break;
        const comma = p.expect(',');
        const rhs = parse_expr(p, 0);
        comma.*.lft = list;
        comma.*.rgt = rhs;
        list = comma;
    }
    return list;
}

/// `optcond`: empty, `WITH '(' expr ')'`, or `WITH STRING`.
pub fn parse_opt_cond(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    if (!p.at(c.WITH)) return null;
    p.advance();
    if (p.at('(')) {
        p.advance();
        const e = parse_expr(p, 0);
        _ = p.expect(')');
        return e;
    }
    if (p.at(c.STRING)) {
        const s = p.lval;
        p.advance();
        return s;
    }
    errors.unexpected(0);
    return null;
}

/// `n_or_s`: `NAME` or `STRING`.
pub fn parse_n_or_s(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    if (p.at(c.NAME) or p.at(c.STRING)) {
        const node = p.lval;
        p.advance();
        return node;
    }
    errors.unexpected(0);
    return null;
}
