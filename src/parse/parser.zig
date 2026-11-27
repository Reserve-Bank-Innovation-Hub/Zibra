// SPDX-License-Identifier: Apache-2.0

//! Top-level entry for the hand-written inline-program parser.
//!
//! The C grammar's start symbol is `all: c_prog`. The hand-written parser
//! performs the same sequence: reset the process-wide parse state, read the
//! first token, parse one braced program, and publish the tree in `p_tree`.

const std = @import("std");
const assert = std.debug.assert;
const context = @import("context.zig");
const c = context;
const state = @import("state.zig");
const block = @import("block.zig");

pub const Parser = state.Parser;
pub const Lexptr = c.Lexptr;

/// Parse one complete inline program. Returns true when the grammar accepted
/// the input and false when a syntax error aborted the parse.
pub fn parse_all(p: *Parser) bool {
    assert(@intFromPtr(p) != 0);
    const prog = block.parse_c_prog(p);
    if (c.parse_failed or p.failed) return false;
    c.p_tree = prog;
    return true;
}

/// Run one parse over the stream already installed in `context.pfd`.
///
/// The C `xxparse` returns 1 from the `all` action on success and 1 from
/// Bison's error path on failure; callers distinguish the two with
/// `sep[0].T_stop`. The hand-written entry point keeps that contract: it
/// returns 1 in both cases and leaves the error signal in `T_stop`.
pub fn run() c_int {
    c.parse_failed = false;
    c.xxnerrs = 0;
    // Bison starts with `yychar = YYEMPTY` (-2); keep the exported lookahead
    // variable in the same state until the first token is read.
    c.xxchar = -2;
    c.xxlval = null;
    var p = Parser{};
    p.advance();
    _ = parse_all(&p);
    return 1;
}
