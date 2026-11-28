// SPDX-License-Identifier: Apache-2.0

//! Function calls, argument lists, actuals and parameter lists.
//!
//! The C grammar has four list productions: `args` (whitespace-separated
//! expressions, used by `PRINT` and `PUTS`), `e_list` (comma-separated
//! expressions), `actuals` (an optional `e_list`) and `params` (an optional
//! comma-separated name list). The comma token becomes the list node in every
//! case, matching the C actions.

const std = @import("std");
const assert = std.debug.assert;
const context = @import("context.zig");
const c = context;
const state = @import("state.zig");
const tree = @import("tree.zig");
const expression = @import("expression.zig");

pub const Parser = state.Parser;
pub const Lexptr = c.Lexptr;

/// `NAME '(' actuals ')'`: a call expression. The call node is fresh; the name
/// and the actuals are its children.
pub fn parse_call(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const name = p.expect(c.NAME);
    _ = p.expect('(');
    const actuals = parse_actuals(p);
    _ = p.expect(')');
    return tree.new_lex(c.CALL, name, actuals);
}

/// `actuals`: empty when the next token is `)`, otherwise an `e_list`.
pub fn parse_actuals(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    if (p.at(')')) return null;
    return expression.parse_e_list(p);
}

/// `args`: one expression followed by as many further expressions as the
/// grammar allows. Each pair becomes an `ARG` node.
pub fn parse_args(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    var args = expression.parse_expr(p, 0);
    while (state.starts_primary(p.tok)) {
        if (p.stopped()) break;
        const rhs = expression.parse_expr(p, 0);
        args = tree.new_lex(c.ARG, args, rhs);
    }
    return args;
}

/// `params`: empty when the next token is `)`, otherwise a comma-separated
/// name list. The comma token becomes the list node.
pub fn parse_params(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    if (p.at(')')) return null;
    var params = p.expect(c.NAME);
    while (p.at(',')) {
        if (p.stopped()) break;
        const comma = p.expect(',');
        const name = p.expect(c.NAME);
        comma.*.lft = params;
        comma.*.rgt = name;
        c.v_cnt += 1;
        params = comma;
    }
    return params;
}
