// SPDX-License-Identifier: Apache-2.0

//! The token cursor the standalone checkers read the chain through.
//!
//! `cobra_range`, `cobra_tag`, `cobra_nxt` and their siblings are the small
//! exported surface a checker (`src/apps/*`) uses to walk the tokens without
//! knowing the `Prim` layout: move the shared cursor, ask where it is, print
//! the tag of a token. They are exported because the checkers and the
//! translated command layer call them as C `cobra_*` functions.
//!
//! Every function here reads `state.cur`/`state.prim` — the one cursor the
//! whole engine shares, exactly as the C shares it — and none allocates. The
//! empty string is the C's `""` literal: a writable `char *` that no caller
//! writes through. Movement is one link per call, so the walk costs the same
//! and stops where the C stops. `cobra_range` is the one loop: it stops at the
//! last token, and a `b` that is not in the chain dies of `SIGSEGV` the way the
//! C's read through null does (`abi.die_like_c`), so an exit status stays
//! comparable.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const state = @import("state.zig");

const Prim = abi.Prim;

/// C `cobra_nxt`: advance one token, false at the end.
pub export fn cobra_nxt() c_int {
    assert(state.count >= 0);
    assert(state.cur == null or state.count > 0);
    state.cur = if (state.cur) |token| token.nxt else null;
    return @intFromBool(state.cur != null);
}

/// C `cobra_prv`: step back one token, false at the start.
pub export fn cobra_prv() c_int {
    assert(state.count >= 0);
    assert(state.cur == null or state.count > 0);
    state.cur = if (state.cur) |token| token.prv else null;
    return @intFromBool(state.cur != null);
}

/// C `cobra_txt`: the current token's text, `""` when there is no cursor.
pub export fn cobra_txt() [*c]u8 {
    assert(state.cur == null or state.count > 0);
    assert(@sizeOf(?[*:0]u8) == @sizeOf([*c]u8));
    const token = state.cur orelse return abi.empty_string();
    return token.txt orelse abi.empty_string();
}

/// C `cobra_bfnm`: the base name of the current token's file.
pub export fn cobra_bfnm() [*c]u8 {
    assert(abi.read_stdin == 0 or abi.read_stdin == 1);
    if (abi.read_stdin != 0) return @constCast("stdin");
    const token = state.cur orelse return abi.empty_string();
    const name: [*c]u8 = token.fnm orelse return abi.empty_string();
    assert(name != null);
    const slash = abi.strrchr(name, '/');
    if (slash == null) return name;
    const base: [*c]u8 = slash + 1;
    assert(@intFromPtr(base) > @intFromPtr(name));
    return base;
}

/// C `cobra_fnm`: the current token's file, `""` when there is none.
pub export fn cobra_fnm() [*c]u8 {
    assert(state.cur == null or state.count > 0);
    assert(@sizeOf(?[*:0]u8) == @sizeOf([*c]u8));
    const token = state.cur orelse return abi.empty_string();
    return token.fnm orelse abi.empty_string();
}

/// C `cobra_lnr`: the current token's line, 0 without a cursor.
pub export fn cobra_lnr() c_int {
    assert(state.cur == null or state.count > 0);
    const token = state.cur orelse return 0;
    assert(@offsetOf(Prim, "lnr") == 24);
    return token.lnr;
}

/// C `cobra_typ`: the current token's class, `""` when there is none.
pub export fn cobra_typ() [*c]u8 {
    assert(state.cur == null or state.count > 0);
    assert(@sizeOf(?[*:0]u8) == @sizeOf([*c]u8));
    const token = state.cur orelse return abi.empty_string();
    return token.typ orelse abi.empty_string();
}

/// C `cobra_rewind`: put the cursor back on the first token.
pub export fn cobra_rewind() c_int {
    assert(state.prim == null or state.prim.?.prv == null);
    state.cur = state.prim;
    assert(state.cur == null or state.count > 0);
    return @intFromBool(state.cur != null);
}

/// C `cobra_range`: print the text of every token from `a` to `b` inclusive.
pub export fn cobra_range(arg_a: [*c]Prim, arg_b: [*c]Prim) void {
    assert(arg_a != null);
    assert(arg_b != null);
    assert(arg_a.*.seq >= 0 and arg_b.*.seq >= 0);
    var scan: [*c]Prim = arg_a;
    while (scan != null) : (scan = scan.*.nxt) {
        // The C tests `seq <= b->seq` before every iteration, so a `b` behind
        // `a` prints nothing rather than walking the chain.
        if (scan.*.seq > arg_b.*.seq) return;
        _ = abi.printf("%s ", scan.*.txt);
    }
    // `b` was never reached: the C reads through the null link and dies here.
    abi.die_like_c();
}

/// C `cobra_tag`: print the position of `q` as `file:line: `, cursor restored.
pub export fn cobra_tag(arg_q: [*c]Prim) void {
    assert(arg_q != null);
    assert(state.count >= 0);
    assert(state.cur == null or state.cur.?.seq >= 0);
    const saved = state.cur;
    state.cur = @ptrCast(arg_q);
    _ = abi.printf("%s:%d: ", cobra_bfnm(), cobra_lnr());
    state.cur = saved;
    assert(state.cur == saved);
}
