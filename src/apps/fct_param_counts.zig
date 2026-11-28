// SPDX-License-Identifier: Apache-2.0

//! Module root for `zibra-fct_param_counts`: the parameter count of every
//! function definition.
//!
//! The C (`src_app/fct_param_counts.c`, 44 lines) takes a function definition
//! to be an `ident` at brace depth 0 followed by `( … )` and then `{`, and
//! counts the commas at round depth 1 inside the parentheses. The printed
//! number is 0 for an empty list and `commas + 1` otherwise, so `(void)` counts
//! as one parameter.
//!
//! As in `nr_cases`, the walk starts at the head and a candidate that does not
//! continue with `( … ) {` resumes at the identifier, so a name inside a
//! parameter list is itself examined (it is at brace depth 0 in the C's model,
//! and the `{` test rejects it).

const std = @import("std");
const assert = std.debug.assert;
const token = @import("zibra_checkers").token;

extern fn printf(format: [*c]const u8, ...) c_int;

/// `cobra_main`: one line per function definition.
pub fn run() void {
    assert(@sizeOf(token.Prim) == 120);
    token.rewind();
    while (token.at()) |current| : (token.next()) {
        if (current.curly != 0) continue;
        if (!token.of_type("ident")) continue;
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
        count_parameters(current);
        token.cur = current;
    }
    assert(token.at() == null);
}

/// `count_param(f)`: count the top-level commas of `f`'s parameter list.
fn count_parameters(function: *const token.Prim) void {
    assert(token.at() != null);
    assert(@offsetOf(token.Prim, "round") == 38);
    const open_paren = function.nxt orelse token.die_like_c();
    var commas: c_int = 0;
    var scan = open_paren.nxt;
    while (scan) |current| : (scan = current.nxt) {
        // `q->round == 0` is the matching `)`: the list ended.
        if (current.round == 0) break;
        if (current.round != 1) continue;
        if (token.string(current.txt)) |bytes| {
            if (std.mem.eql(u8, std.mem.span(bytes), ",")) commas += 1;
        }
    }
    const count: c_int = if (commas == 0) 0 else commas + 1;
    _ = printf("%2d\t%s\n", count, token.string(function.txt));
}
