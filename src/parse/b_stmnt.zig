// SPDX-License-Identifier: Apache-2.0

//! The `b_stmnt` productions: the statements that end in `;`.
//!
//! Every action here follows the C grammar exactly: the leading keyword token
//! becomes the statement node and its children are the arguments. The one
//! exception is `NAME '(' actuals ')'`, which builds a fresh `CALL` node.

const std = @import("std");
const assert = std.debug.assert;
const context = @import("context.zig");
const c = context;
const state = @import("state.zig");
const tree = @import("tree.zig");
const expression = @import("expression.zig");
const lvalue = @import("lvalue.zig");
const calls = @import("calls.zig");
const declaration = @import("declaration.zig");
const errors = @import("errors.zig");

pub const Parser = state.Parser;
pub const Lexptr = c.Lexptr;

/// Dispatch on the first token of a `b_stmnt`.
pub fn parse_b_stmnt(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (c.parse_failed or p.failed) return null;
    switch (p.tok) {
        c.NAME => {
            if (p.peek() == '(') return calls.parse_call(p);
            return parse_assign_or_incr(p);
        },
        '.' => return parse_assign_or_incr(p),
        c.ASSERT => return parse_assert(p),
        c.SRC_LN, c.SRC_NM => return parse_src_ln(p),
        c.GLOBAL => return declaration.parse_global(p),
        c.GOTO => return parse_goto(p),
        c.PRINT => return parse_print(p),
        c.UNSET => return parse_unset(p),
        c.LIST2SET => return parse_list2_set(p),
        c.FCTS => return parse_no_args(p),
        c.RESET => return parse_no_args(p),
        c.SAVE => return parse_two_args(p),
        c.RESTORE => return parse_two_args(p),
        c.LOCK => return parse_no_args(p),
        c.UNLOCK => return parse_no_args(p),
        c.SET_RANGES => return parse_two_args(p),
        c.A_UNIFY => return parse_a_unify(p),
        c.ADD_PATTERN, c.DEL_PATTERN => return parse_add_del_pattern(p),
        c.RELEASE_EL => return parse_one_expr(p),
        c.POP_TOP, c.POP_BOT, c.UNLIST => return parse_one_name(p),
        c.ADD_TOP, c.ADD_BOT => return parse_name_expr(p),
        c.PUTS => return parse_puts(p),
        c.GETS => return parse_gets(p),
        c.CLOSE => return parse_close(p),
        c.UNLINK => return parse_expr_stmnt(p),
        c.EXEC => return parse_expr_stmnt(p),
        c.RETURN => return parse_return(p),
        c.BREAK, c.CONTINUE, c.NEXT_T, c.STOP => return parse_bare(p),
        else => {
            errors.unexpected(0);
            return null;
        },
    }
}

fn parse_assign_or_incr(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const lhs = lvalue.parse_p_lhs(p);
    if (p.at('=')) {
        const eq = p.expect('=');
        if (p.at(c.NEWTOK)) {
            const newtok = p.expect(c.NEWTOK);
            _ = p.expect('(');
            _ = p.expect(')');
            eq.*.lft = lhs;
            eq.*.rgt = newtok;
            return eq;
        }
        const rhs = expression.parse_expr(p, 0);
        eq.*.lft = lhs;
        eq.*.rgt = rhs;
        return eq;
    }
    if (p.at(c.INCR)) {
        const op = p.expect(c.INCR);
        op.*.lft = lhs;
        return op;
    }
    if (p.at(c.DECR)) {
        const op = p.expect(c.DECR);
        op.*.lft = lhs;
        return op;
    }
    errors.unexpected(0);
    return null;
}

fn parse_assert(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.expect(c.ASSERT);
    _ = p.expect('(');
    const e = expression.parse_expr(p, 0);
    _ = p.expect(')');
    node.*.lft = e;
    return node;
}

fn parse_src_ln(p: *Parser) Lexptr {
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

fn parse_goto(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.expect(c.GOTO);
    const name = p.expect(c.NAME);
    node.*.lft = name;
    return node;
}

fn parse_print(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.expect(c.PRINT);
    node.*.lft = calls.parse_args(p);
    return node;
}

fn parse_unset(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.expect(c.UNSET);
    const name = p.expect(c.NAME);
    if (p.at('[')) {
        _ = p.expect('[');
        const list = expression.parse_e_list(p);
        _ = p.expect(']');
        node.*.lft = name;
        node.*.rgt = list;
    } else {
        node.*.lft = name;
    }
    return node;
}

fn parse_list2_set(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.expect(c.LIST2SET);
    _ = p.expect('(');
    const e = expression.parse_expr(p, 0);
    _ = p.expect(',');
    const s = p.expect(c.STRING);
    _ = p.expect(')');
    node.*.lft = e;
    node.*.rgt = s;
    return node;
}

fn parse_no_args(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.lval;
    p.advance();
    _ = p.expect('(');
    _ = p.expect(')');
    return node;
}

fn parse_two_args(p: *Parser) Lexptr {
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

fn parse_a_unify(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.expect(c.A_UNIFY);
    _ = p.expect('(');
    if (p.at(')')) {
        _ = p.expect(')');
        node.*.lft = null;
        node.*.rgt = null;
        return node;
    }
    if (p.at(c.NAME)) {
        if (p.peek() == ',') {
            const name = p.expect(c.NAME);
            _ = p.expect(',');
            const e = expression.parse_expr(p, 0);
            _ = p.expect(')');
            node.*.lft = e;
            node.*.rgt = name;
            return node;
        }
        if (p.peek() == ')') {
            const name = p.expect(c.NAME);
            _ = p.expect(')');
            node.*.lft = null;
            node.*.rgt = name;
            return node;
        }
    }
    const e = expression.parse_expr(p, 0);
    _ = p.expect(')');
    node.*.lft = e;
    node.*.rgt = null;
    return node;
}

fn parse_add_del_pattern(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.lval;
    p.advance();
    _ = p.expect('(');
    const s = lvalue.parse_s_ref(p);
    _ = p.expect(',');
    const a = lvalue.parse_t_ref(p);
    _ = p.expect(',');
    const b = lvalue.parse_t_ref(p);
    _ = p.expect(')');
    node.*.lft = s;
    node.*.rgt = tree.new_lex(0, a, b);
    return node;
}

/// `UNLINK expr` and `EXEC expr`: the expression follows the keyword with no
/// parentheses (unlike `RELEASE_EL '(' expr ')'`).
fn parse_expr_stmnt(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.lval;
    p.advance();
    node.*.lft = expression.parse_expr(p, 0);
    return node;
}

fn parse_one_expr(p: *Parser) Lexptr {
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

fn parse_name_expr(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.lval;
    p.advance();
    _ = p.expect('(');
    const name = p.expect(c.NAME);
    _ = p.expect(',');
    const e = expression.parse_expr(p, 0);
    _ = p.expect(')');
    node.*.lft = name;
    node.*.rgt = e;
    return node;
}

fn parse_puts(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.expect(c.PUTS);
    const name = p.expect(c.NAME);
    const args = calls.parse_args(p);
    node.*.rgt = name;
    node.*.lft = args;
    return node;
}

fn parse_gets(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.expect(c.GETS);
    const a = p.expect(c.NAME);
    const b = p.expect(c.NAME);
    node.*.rgt = a;
    node.*.lft = b;
    return node;
}

fn parse_close(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.expect(c.CLOSE);
    const name = p.expect(c.NAME);
    node.*.rgt = name;
    return node;
}

fn parse_return(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.expect(c.RETURN);
    if (state.starts_primary(p.tok)) {
        node.*.lft = expression.parse_expr(p, 0);
    }
    return node;
}

fn parse_bare(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const node = p.lval;
    p.advance();
    return node;
}
