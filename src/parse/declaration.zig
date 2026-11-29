// SPDX-License-Identifier: Apache-2.0

//! Function definitions and global declarations.
//!
//! The `FUNCTION` production has a mid-rule action (`check_global`) that runs
//! after the parameter list and before the body. The hand-written parser makes
//! that ordering explicit: parse the signature, set `in_fct_def`, parse the
//! body, clear `in_fct_def`, then build the function node. The `GLOBAL`
//! production is a pure side effect: the glob list is walked and discarded, and
//! the `GLOBAL` token itself is the statement node.

const std = @import("std");
const assert = std.debug.assert;
const context = @import("context.zig");
const c = context;
const state = @import("state.zig");
const tree = @import("tree.zig");
const vars = @import("vars.zig");
const calls = @import("calls.zig");
const block = @import("block.zig");
const pattern = @import("zibra_pattern");
const c_stdio = @import("zibra_compat").stdio;

pub const Parser = state.Parser;
pub const Lexptr = c.Lexptr;

extern var Ncore: c_int;
extern fn fprintf(stream: ?*anyopaque, format: [*c]const u8, ...) c_int;

/// `FUNCTION NAME '(' params ')' { check_global } c_prog`.
pub fn parse_function(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const fct = p.expect(c.FUNCTION);
    const name = p.expect(c.NAME);
    _ = p.expect('(');
    const params = calls.parse_params(p);
    _ = p.expect(')');
    if (p.stopped()) return null;
    tree.check_global(name);
    const body = block.parse_c_prog(p);
    if (p.stopped()) return null;
    c.in_fct_def = null;
    fct.*.lft = tree.new_lex(0, name, params);
    if ((body.*.rgt == null or body.*.rgt.*.typ == 0) and body.*.typ != c.RETURN) {
        fct.*.rgt = tree.new_lex(';', body, tree.new_lex(c.RETURN, null, null));
    } else if (body.*.typ != c.WHILE) {
        fct.*.rgt = tree.add_return(body);
    } else {
        fct.*.rgt = body;
    }
    tree.add_fct(fct);
    c.n_blocks += 1;
    return fct;
}

/// `GLOBAL glob_list`: walk the list for its side effects and return the
/// `GLOBAL` token as the statement node.
pub fn parse_global(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const global = p.expect(c.GLOBAL);
    const list = parse_glob_list(p);
    if (p.stopped()) return null;
    handle_global(list);
    return global;
}

/// `glob_nm`: `NAME` or `NAME '[' ']'`. In the indexed form the name token is
/// returned and its `rgt` points at the `[` token, which is what `new_global`
/// tests for.
pub fn parse_glob_name(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    const name = p.expect(c.NAME);
    if (p.at('[')) {
        const bracket = p.expect('[');
        _ = p.expect(']');
        if (p.stopped()) return null;
        name.*.rgt = bracket;
    }
    return name;
}

/// `glob_list`: a comma-separated list of global names. The comma token becomes
/// the list node.
pub fn parse_glob_list(p: *Parser) Lexptr {
    assert(@intFromPtr(p) != 0);
    if (p.stopped()) return null;
    var list = parse_glob_name(p);
    while (p.at(',')) {
        if (p.stopped()) break;
        const comma = p.expect(',');
        const name = parse_glob_name(p);
        comma.*.lft = list;
        comma.*.rgt = name;
        list = comma;
    }
    return list;
}

/// C `handle_global`: walk the left spine of the glob list and declare each
/// name in the right slot.
pub fn handle_global(t: Lexptr) void {
    assert(t == null or @intFromPtr(t) != 0);
    if (t == null) return;
    handle_global(t.*.lft);
    if (t.*.typ == ',') {
        new_global(t.*.rgt);
    } else if (t.*.typ == c.NAME) {
        new_global(t);
    }
}

/// C `new_global`: declare a scalar or an array in every worker's table.
fn new_global(q: Lexptr) void {
    if (q == null) return;
    if (q.*.typ != c.NAME) {
        _ = fprintf(c_stdio.stderr(), "new_global: unexpected type\n");
        return;
    }
    var ix: c_int = 0;
    while (ix < Ncore) : (ix += 1) {
        if (q.*.rgt != null and q.*.rgt.*.typ == '[') {
            pattern.array.new_array(q.*.s, ix);
        } else {
            new_scalar(q.*.s, ix);
        }
    }
}

/// C `new_scalar`: create the variable and mark it global.
fn new_scalar(name: [*c]u8, ix: c_int) void {
    const g = vars.mk_var(name, 0, ix);
    if (g != null) {
        g.*.cdepth = 0;
    } else {
        _ = fprintf(c_stdio.stderr(), "error: global decl of %s failed, cpu %d\n", name, ix);
    }
}
