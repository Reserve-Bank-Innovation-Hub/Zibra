// SPDX-License-Identifier: Apache-2.0

//! The declaration marker, hand-written replacement for `cobra_sym.c`.
//!
//! Cobra's `declarations` walks every worker's token range and prints the
//! declarations it recognises, then records the declared name on the token so
//! later analyses can find it. The C walks the raw `Prim` chain; the same walk
//! is kept here because the printed text and the `mark`/`bound` fields are the
//! engine's contract. No allocation happens in this unit.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("zibra_pattern").abi;

extern var tokrange: [*c][*c]abi.tok_range;
extern fn run_threads(f: ?*const fn (?*anyopaque) callconv(.c) ?*anyopaque) void;
extern fn printf(format: [*c]const u8, ...) c_int;
extern fn strcmp(a: [*c]const u8, b: [*c]const u8) c_int;

/// The C's `R_MATCH`: compare the token text against a literal.
fn text_is(token: ?*const abi.prim, text: []const u8) bool {
    assert(text.len > 0);
    assert(token != null);
    const token_text: [*c]const u8 = if (token.?.txt) |value| @ptrCast(value) else null;
    return strcmp(token_text, text.ptr) == 0;
}

/// The C's `R_TYPE`: compare the token type against a literal.
fn type_is(token: ?*const abi.prim, text: []const u8) bool {
    assert(text.len > 0);
    assert(token != null);
    const token_type: [*c]const u8 = if (token.?.typ) |value| @ptrCast(value) else null;
    return strcmp(token_type, text.ptr) == 0;
}

/// Skips a `typedef` to the `;` that ends it.
fn skip_typedef(token: *?*abi.prim) void {
    assert(token.* != null);
    assert(text_is(token.*, "typedef"));
    while (true) {
        token.* = token.*.?.nxt;
        if (text_is(token.*, ";")) break;
    }
}

/// Marks a statement-leading modifier, leaving `token` where the C's first pass
/// leaves it: on a type continuation the C steps back so the loop's advance
/// lands on that type, otherwise the modifier itself is marked.
fn mark_modifier(token: *?*abi.prim) void {
    assert(token.* != null);
    assert(type_is(token.*, "modifier"));
    const modifier = token.*;
    token.* = token.*.?.nxt;
    while (type_is(token.*, "qualifier")) token.* = token.*.?.nxt;
    if (type_is(token.*, "type")) {
        token.* = token.*.?.prv;
        return;
    }
    modifier.?.mark = 3;
}

/// The first pass: marks each `typedef` skip, type, aggregate keyword and
/// statement-leading modifier in one worker's range.
fn mark_declarations(from: ?*abi.prim, upto: ?*abi.prim) void {
    assert(from != null);
    assert(upto != null);
    var token = from;
    while (token != null and token.?.seq <= upto.?.seq) : (token = token.?.nxt) {
        if (text_is(token, "typedef")) {
            skip_typedef(&token);
            continue;
        }
        if (type_is(token, "type") and !text_is(token, "void")) {
            token.?.mark = 1;
            continue;
        }
        if (text_is(token, "struct") or text_is(token, "union") or
            text_is(token, "enum"))
        {
            token.?.mark = 2;
            continue;
        }
        if (!type_is(token, "modifier")) continue;
        mark_modifier(&token);
    }
}

/// Prints `file:line: type name` for every name one marked declaration
/// introduces, marks each name and advances `token` past the declaration.
/// Returns how many names were printed.
fn declare_names(declaration: ?*abi.prim, token: *?*abi.prim) c_int {
    assert(declaration != null);
    assert(token.* != null);
    if (text_is(token.*, "{")) return 0;
    while (text_is(token.*, "*") or text_is(token.*, "&") or
        type_is(token.*, "qualifier"))
    {
        token.* = token.*.?.nxt;
    }
    var found: c_int = 0;
    more: while (true) {
        if (type_is(token.*, "ident") and !text_is(token.*.?.nxt, "(")) {
            _ = printf("%s:%d: %s %s\n", declaration.?.fnm, declaration.?.lnr,
                declaration.?.txt, token.*.?.txt);
            token.*.?.bound = declaration;
            token.*.?.mark = 1;
            found += 1;
        }
        token.* = token.*.?.nxt;
        if (text_is(token.*, "(") or text_is(token.*, "{")) {
            token.* = token.*.?.jmp;
            break;
        }
        while (!text_is(token.*, ",") and !text_is(token.*, ";") and
            token.*.?.round >= declaration.?.round)
        {
            token.* = token.*.?.nxt;
        }
        if (text_is(token.*, ",")) {
            token.* = token.*.?.nxt;
            continue :more;
        }
        break;
    }
    return found;
}

/// The second pass: prints every marked declaration in one worker's range and
/// returns how many names it declared.
fn print_declarations(from: ?*abi.prim, upto: ?*abi.prim) c_int {
    assert(from != null);
    assert(upto != null);
    var local_count: c_int = 0;
    var token = from;
    while (token != null and token.?.seq <= upto.?.seq) : (token = token.?.nxt) {
        if (token.?.mark == 0) continue;
        token.?.mark = 0;
        const declaration = token;
        token = token.?.nxt;
        local_count += declare_names(declaration, &token);
    }
    return local_count;
}

/// Marks the first token of each declaration in one worker's range.
///
/// The C's `declarations_range` prints `file:line: type name` for each
/// declaration, sets `bound` on the name and counts the declarations in
/// `tokrange[cid].param`. The walk order and the two-token look-ahead are the
/// C's; the function is the exported worker body, so it keeps the C signature.
pub fn declarations_range(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    assert(arg != null);
    const cid: *c_int = @ptrCast(@alignCast(arg.?));
    assert(cid.* >= 0);
    const range = tokrange[@intCast(cid.*)];
    const from = range.*.from;
    const upto = range.*.upto;
    assert(from != null and upto != null);
    mark_declarations(from, upto);
    range.*.param = print_declarations(from, upto);
    return null;
}

/// Exported C entry: start one declaration walk per worker.
pub export fn declarations() void {
    run_threads(declarations_range);
}
