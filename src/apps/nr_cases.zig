// SPDX-License-Identifier: Apache-2.0

//! Module root for `zibra-nr_cases`: how many `case`/`default` clauses each
//! `switch` has.
//!
//! The C (`src_app/nr_cases.c`, 42 lines) recognises a `switch` only when it
//! is already inside braces (`cur->curly > 0`), follows the condition to its
//! closing `)`, requires `{`, and then counts the `case` and `default` tokens
//! until the brace depth falls below the first clause's depth. The count is
//! printed with the line of the `switch` keyword, not of the first clause.
//!
//! Two C details are load-bearing: the walk starts from the head (`cur =
//! prim`), and a `switch` whose condition is not a linked `( … )` or whose
//! `{` is missing resumes at the `switch` token, so the tokens after it are
//! examined again by the outer walk. The count loop is a plain linked walk: it
//! stops at the first token whose brace depth is lower, which is the closing
//! `}` of the switch (or of an enclosing block, for unbalanced input).

const std = @import("std");
const assert = std.debug.assert;
const token = @import("zibra_checkers").token;

extern fn printf(format: [*c]const u8, ...) c_int;

/// `cobra_main`: one count line per `switch` statement.
pub fn run() void {
    assert(@sizeOf(token.Prim) == 120);
    token.rewind();
    while (token.at()) |current| : (token.next()) {
        if (current.curly <= 0) continue;
        if (!token.matches("switch")) continue;
        token.next();
        if (!token.matches("(")) {
            token.cur = current;
            continue;
        }
        const open_paren = token.at().?;
        const condition = open_paren.jmp orelse {
            token.cur = current;
            continue;
        };
        token.cur = condition;
        token.next();
        if (!token.matches("{")) {
            token.cur = current;
            continue;
        }
        const brace = token.at().?;
        count_clauses(current, brace.nxt);
        // The C resumes at the `switch` token; the walk advances past it.
        token.cur = current;
    }
    assert(token.at() == null);
}

/// `do_count(f, q)`: count `case`/`default` while the cursor stays at or below
/// the clause depth, then print the count with the `switch` token's position.
fn count_clauses(keyword: *const token.Prim, first: ?*token.Prim) void {
    assert(@intFromPtr(keyword) != 0);
    // `const int nest = q->curly;` with no token after the `{` reads through
    // null in the C.
    const clause = first orelse token.die_like_c();
    // The first clause follows the switch's opening brace, so it is inside it.
    assert(clause.curly >= 0);
    const depth = clause.curly;
    var count: c_int = 0;
    var scan: ?*token.Prim = clause;
    while (scan) |current| {
        if (current.curly < depth) break;
        if (is_clause(current)) count += 1;
        scan = current.nxt;
    }
    _ = printf("%3d\t%s:%d\n", count, token.string(keyword.fnm), @as(c_int, keyword.lnr));
}

/// `strcmp(q->txt, "case") == 0 || strcmp(q->txt, "default") == 0`.
fn is_clause(scan: *const token.Prim) bool {
    assert(@intFromPtr(scan) != 0);
    assert(@offsetOf(token.Prim, "txt") == 16);
    const text = token.string(scan.txt) orelse return false;
    const bytes = std.mem.span(text);
    return std.mem.eql(u8, bytes, "case") or std.mem.eql(u8, bytes, "default");
}
