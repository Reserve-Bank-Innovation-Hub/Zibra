// SPDX-License-Identifier: Apache-2.0

//! `mark_fcts` and `clear_marks` from `c_util.c`: the function-definition mark.
//!
//! Six of the ten rules work per function: they look for `mark == 1` and read
//! the body between `{` and its `jmp`. `mark_fcts` is what puts that mark on
//! the *name* token of every definition, and it runs at most once per process
//! (`seen_mark_fcts`), because every rule would otherwise rescan the list and
//! because the marks are read by later rules.
//!
//! The C's exceptions are all kept, in the C's order, because each one changes
//! which tokens get marked and therefore which functions the rules see: C++
//! template arguments and `throw(…)` lists, pre-ANSI parameter declarations,
//! comment runs between the parameter list and the body, and macro lines.
//!
//! `clear_marks(from, upto)` clears only mark 57 — the DFS "visited" mark of
//! `cwe_416` and `cwe_457` — so it can run between two depth-first walks of the
//! same function without disturbing the function marks.
//!
//! `reset_fcts` (which cleared every mark) is not ported: no C file calls it,
//! so it is dead code in the C.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const cursor = @import("cursor.zig");
const token = @import("zibra_checkers").token;

/// `seen_mark_fcts`: set once the walk has run, which makes later calls free.
var seen_mark_fcts: c_int = 0;

/// `mark_fcts`: mark the name token of every function definition with 1.
pub fn mark_fcts() void {
    assert(abi.Ncore >= 1);
    assert(abi.prim == null or @intFromPtr(abi.prim.?) != 0);
    if (seen_mark_fcts != 0) return;
    var here = abi.prim;
    while (cursor.step(&here)) {
        const at = here orelse return;
        if (cursor.of_type(at, "cpp")) {
            // Skip over the whole preprocessing line: it is not code.
            while (here) |line| {
                if (cursor.matches(line, "EOL")) break;
                _ = cursor.step(&here);
            }
            continue;
        }
        if (!cursor.of_type(at, "ident")) continue;
        if (!name_candidate(at)) continue;
        consider(at, &here);
    }
}

/// The C's `cplusplus`/`curly` filter on a name candidate.
fn name_candidate(at: *abi.Prim) bool {
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(@intFromPtr(at) != 0);
    if (abi.cplusplus != 0) {
        if (at.round > 0) return false;
        if (at.prv) |before| {
            if (cursor.matches(before, ",")) return false;
            if (before.prv) |first| {
                if (cursor.matches(first, ">")) return false;
            }
        }
        if (cursor.matches(at, "throw")) return false;
    } else if (at.curly > 0) {
        return false;
    }
    return true;
}

/// `ptr`'s look-ahead: `(` with a jump to `)`, then the body's `{`.
///
/// `here` is the C's `mycur`: the C leaves it on the name when the look-ahead
/// fails and on `(` otherwise, so the outer walk resumes from the same token.
fn consider(name: *abi.Prim, here: *?*abi.Prim) void {
    assert(@intFromPtr(name) != 0);
    assert(here.* != null);
    here.* = name;
    if (!cursor.step(here)) return;
    const open = here.* orelse return;
    const looks_like_call = !cursor.matches(open, "(") or open.jmp == null;
    if (looks_like_call) {
        here.* = name;
        return;
    }
    var close = open.jmp.?;
    // `(...) ,` or `(...) ;` is a call or a prototype, not a definition.
    if (close.nxt) |after| {
        if (cursor.matches(after, ",") or cursor.matches(after, ";")) return;
    }
    const preansi = pre_ansi(open, close);
    if (abi.cplusplus != 0 and close.nxt != null) close = skip_throw(close, name);
    if (close.nxt == null or close.curly != name.curly) return;
    var body = close.nxt.?;
    while (cursor.of_type(body, "cmnt")) {
        // The C read `z->typ` through a null `z` when the file ended here.
        if (body.nxt == null and preansi) token.die_like_c();
        body = body.nxt orelse return;
    }
    if (preansi and starts_declaration(body)) {
        while (!cursor.matches(body, "{")) {
            body = body.nxt orelse return;
        }
    }
    if (cursor.matches(body, "{")) {
        name.mark = 1;
        seen_mark_fcts += 1;
    }
}

/// The C's `preansi` scan: identifiers but no type names in the parameter list.
fn pre_ansi(open: *abi.Prim, close: *abi.Prim) bool {
    assert(@intFromPtr(open) != 0);
    assert(@intFromPtr(close) != 0);
    var seen: c_int = 0;
    var at = open.nxt;
    while (at) |piece| {
        if (piece == close) break;
        if (cursor.of_type(piece, "type")) return false;
        if (cursor.of_type(piece, "ident")) seen |= 1;
        at = piece.nxt;
    }
    return seen != 0;
}

/// `z->typ == "type" || z->txt == "struct" || z->txt == "register"`.
fn starts_declaration(at: *abi.Prim) bool {
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(@intFromPtr(at) != 0);
    return cursor.of_type(at, "type") or cursor.matches(at, "struct") or //
        cursor.matches(at, "register");
}

/// The C++ `throw(…)` case: step over qualifiers, then the exception list.
fn skip_throw(close: *abi.Prim, name: *abi.Prim) *abi.Prim {
    assert(@intFromPtr(close) != 0);
    assert(@intFromPtr(name) != 0);
    var q = close;
    while (q.nxt) |after| {
        if (!cursor.of_type(after, "qualifier")) break;
        q = after;
    }
    const next = q.nxt orelse token.die_like_c();
    if (!cursor.matches(next, "throw")) return q;
    q = next;
    if (q.jmp) |end| return end;
    // No parentheses: the C walks at most 50 tokens to the body or the `;`.
    var budget: c_int = 50;
    while (q.nxt) |after| {
        if (q.curly != name.curly) return q;
        if (cursor.matches(after, "{")) return q;
        if (cursor.matches(after, ";")) return q;
        if (budget <= 0) return q;
        budget -= 1;
        q = after;
    }
    return q;
}

/// `clear_marks(from, upto)`: drop the DFS mark 57 between two walks.
pub fn clear(start: *abi.Prim, limit: ?*abi.Prim) void {
    assert(@intFromPtr(start) != 0);
    const last = limit orelse return;
    assert(@intFromPtr(last) != 0);
    var at: ?*abi.Prim = start;
    while (at) |here| : (at = here.nxt) {
        if (here.seq > last.seq) return;
        if (here.mark != 57) continue;
        here.mark = 0;
    }
}
