// SPDX-License-Identifier: Apache-2.0

//! The `stmnt` production: compound statements, loops, functions, labels and
//! the `b_stmnt ';'` form. The `FOR` and `FOREACH` expansions are delegated to
//! `tree.mk_for` / `tree.mk_foreach`, exactly as the C actions do.

const std = @import("std");
const assert = std.debug.assert;
const context = @import("context.zig");
const c = context;
const state = @import("state.zig");
const tree = @import("tree.zig");
const block = @import("block.zig");
const b_stmnt = @import("b_stmnt.zig");
const declaration = @import("declaration.zig");
const errors = @import("errors.zig");

pub const Parser = state.Parser;
pub const Lexptr = c.Lexptr;

/// Parse one statement.
pub fn parse_stmnt(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (c.parse_failed or p.failed) return null;
    if (p.at(c.IF) or p.at(c.WHILE)) return block.parse_cmpnd_stmnt(p);
    if (p.at(c.FOR)) return parse_for(p);
    if (p.at(c.FOREACH)) return parse_foreach(p);
    if (p.at(c.FUNCTION)) return declaration.parse_function(p);
    if (p.at(c.NAME) and p.peek() == ':') {
        const name = p.expect(c.NAME);
        _ = p.expect(':');
        if (p.stopped()) return null;
        const stmt = parse_stmnt(p);
        c.v_cnt += 1;
        tree.mk_lab(name, stmt);
        return stmt;
    }
    const stmt = b_stmnt.parse_b_stmnt(p);
    if (p.stopped()) return stmt;
    _ = p.expect(';');
    return stmt;
}

/// `FOR '(' NAME IN NAME ')' c_prog`.
fn parse_for(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    _ = p.expect(c.FOR);
    _ = p.expect('(');
    const name = p.expect(c.NAME);
    _ = p.expect(c.IN);
    const array = p.expect(c.NAME);
    _ = p.expect(')');
    if (p.stopped()) return null;
    const body = block.parse_c_prog(p);
    if (p.stopped()) return null;
    c.n_blocks += 1;
    c.v_cnt += 1;
    c.a_cnt += 1;
    tree.set_break();
    const loop = tree.mk_for(name, array, body, c.break_nm);
    return tree.new_lex(';', loop, c.break_out);
}

/// `FOREACH opt_type '(' NAME IN NAME ')' c_prog`.
fn parse_foreach(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    _ = p.expect(c.FOREACH);
    var opt_type: Lexptr = null;
    if (p.at(c.NAME)) opt_type = p.expect(c.NAME);
    _ = p.expect('(');
    const name = p.expect(c.NAME);
    _ = p.expect(c.IN);
    const set = p.expect(c.NAME);
    _ = p.expect(')');
    if (p.stopped()) return null;
    const body = block.parse_c_prog(p);
    if (p.stopped()) return null;
    c.n_blocks += 1;
    c.v_cnt += 1;
    tree.set_break();
    const loop = tree.mk_foreach(opt_type, name, set, body, c.break_nm);
    return tree.new_lex(';', loop, c.break_out);
}
