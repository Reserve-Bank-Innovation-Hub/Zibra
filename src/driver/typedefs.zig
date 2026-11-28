// SPDX-License-Identifier: Apache-2.0

//! Typedef name recognition: the single-core pass behind `-type` checks.
//!
//! The C keeps one hash table per worker (`Px.lex_tps`, 512 slots) of scoped
//! typedef names. `typedefs` walks the worker's tokens, closes scopes at `}`,
//! marks identifiers that are already known type names as `"type"`, and
//! records the name of every completed `typedef … ;` declaration.
//! `record_typename`, `is_typename` and `scope_up` are its three operations.
//!
//! The hash (`s_hash`) and the bucket (`na & (NAHASH-1)`) are the C's, so the
//! same names collide the same way; the tables themselves are allocated
//! through `hmalloc` with the C's caller ids 125/126.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const lex = @import("zibra_lex");
const pattern = @import("zibra_pattern").abi;

/// A source token: `struct Prim` from cobra_prim.h.
const Prim = pattern.prim;

/// `struct Stack` (cobra_fe.h): one recorded typedef name in a scope.
const Stack = extern struct {
    nm: [*c]const u8,
    na: c_int,
    sa: [8][*c]u8,
    nxt: [*c]Stack,
};

/// `struct Typedef` (cobra_fe.h): the names seen at one curly-brace level.
const Typedef = extern struct {
    level: c_int,
    lst: [*c]Stack,
    up: [*c]Typedef,
};

/// `#define NAHASH 512` from cobra_fe.h.
const NAHASH: c_int = 512;

/// `s_hash`: the C's one-byte-at-a-time shift/xor hash.
pub fn s_hash(p: [*c]const u8) c_int {
    assert(p != null);
    var h: c_int = 0;
    var cursor = p;
    while (true) {
        h = (h << 1) ^ cursor[0];
        cursor += 1;
        if (cursor[0] == 0) break;
    }
    return h;
}

/// `record_typename`: remember `c`'s text at its curly level for `cid`.
pub fn record_typename(c: ?*anyopaque, cid: c_int) void {
    assert(cid >= 0);
    assert(cid < abi.Ncore);
    assert(c != null);
    const token: *Prim = @ptrCast(@alignCast(c.?));
    assert(token.txt != null);
    const name: [*c]const u8 = token.txt;
    const level: c_int = token.curly;
    const node: [*c]Stack = @ptrCast(@alignCast(abi.hmalloc(@sizeOf(Stack), cid, 125).?));
    node.*.nm = name;
    node.*.na = s_hash(name);
    const bucket: usize = @intCast(node.*.na & (NAHASH - 1));
    const worker = lex.engine.at(cid);
    const table: [*c][*c]u8 = @ptrCast(&worker.lex_tps);
    const head: [*c]Typedef = @ptrCast(@alignCast(table[bucket]));
    if (head != null and head.*.level == level) {
        node.*.nxt = head.*.lst;
        head.*.lst = node;
        return;
    }
    const entry: [*c]Typedef = @ptrCast(@alignCast(abi.hmalloc(
        @sizeOf(Typedef),
        cid,
        126,
    ).?));
    entry.*.level = level;
    entry.*.lst = node;
    entry.*.up = head;
    table[bucket] = @ptrCast(entry);
}

/// `is_typename`: is `c`'s text a typedef name, or one of the `u<int>` cases?
pub fn is_typename(c: ?*anyopaque, cid: c_int) c_int {
    assert(cid >= 0);
    assert(cid < abi.Ncore);
    assert(c != null);
    const token: *Prim = @ptrCast(@alignCast(c.?));
    assert(token.txt != null);
    const h = s_hash(token.txt);
    const bucket: usize = @intCast(h & (NAHASH - 1));
    const worker = lex.engine.at(cid);
    const table: [*c][*c]u8 = @ptrCast(&worker.lex_tps);
    var entry: [*c]Typedef = @ptrCast(@alignCast(table[bucket]));
    while (entry != null) : (entry = entry.*.up) {
        var name: [*c]Stack = entry.*.lst;
        while (name != null) : (name = name.*.nxt) {
            if (name.*.na == h and abi.strcmp(name.*.nm, token.txt) == 0) return 1;
        }
    }
    return @intFromBool(known_width(token.txt));
}

/// The C's `#if 1` fallback: `u8`, `u16`, `u32`, `u64` are type names even when
/// the declaration was not seen (a multi-core split can hide it).
fn known_width(text: [*c]const u8) bool {
    assert(text != null);
    if (text[0] != 'u') return false;
    const suffix = text + 1;
    return abi.strcmp(suffix, "8") == 0 or abi.strcmp(suffix, "16") == 0 or
        abi.strcmp(suffix, "32") == 0 or abi.strcmp(suffix, "64") == 0;
}

/// `scope_up`: drop every recorded name above `level` for `cid`.
pub fn scope_up(level: c_int, cid: c_int) void {
    assert(cid >= 0);
    assert(cid < abi.Ncore);
    const worker = lex.engine.at(cid);
    const table: [*c][*c]u8 = @ptrCast(&worker.lex_tps);
    var bucket: usize = 0;
    while (bucket < @as(usize, @intCast(NAHASH))) : (bucket += 1) {
        var entry: [*c]Typedef = @ptrCast(@alignCast(table[bucket]));
        while (entry != null and entry.*.level > level) entry = entry.*.up;
        table[bucket] = @ptrCast(entry);
    }
}

/// `typedefs`: the single-core typedef pass over worker `cid`'s tokens.
pub fn typedefs(cid: c_int) void {
    assert(cid >= 0);
    assert(cid < abi.Ncore);
    const worker = lex.engine.at(cid);
    const last: ?*Prim = if (worker.lex_plst == null)
        null
    else
        @ptrCast(@alignCast(worker.lex_plst));
    var c: ?*Prim = @ptrCast(@alignCast(worker.lex_prim));
    while (c != null and c != last) : (c = c.?.nxt) {
        const token = c.?;
        if (abi.strcmp(token.txt, "}") == 0) {
            scope_up(token.curly, cid);
            continue;
        }
        if (abi.strcmp(token.typ, "ident") == 0 and is_typename(token, cid) != 0) {
            token.typ = @constCast("type");
        }
        if (abi.strcmp(token.txt, "typedef") != 0) continue;
        c = token.nxt;
        if (c == null) continue;
        const declaration = c.?;
        var scan: ?*Prim = c;
        while (scan) |field| : (scan = field.nxt) {
            if (field.curly > declaration.curly) continue;
            if (abi.strcmp(field.txt, ";") == 0 or
                abi.strcmp(field.txt, ",") == 0 or
                abi.strcmp(field.txt, "[") == 0) break;
        }
        const end = scan orelse continue;
        if (abi.strcmp(end.txt, ";") != 0) continue;
        const name = end.prv orelse continue;
        if (abi.strcmp(name.typ, "ident") != 0) continue;
        record_typename(name, cid);
    }
}

/// `do_typedefs`: the pass, unless `-text`/`taint` turned typedef tracking off.
pub fn do_typedefs(cid: c_int) void {
    assert(cid >= 0);
    assert(cid < abi.Ncore);
    if (abi.handle_typedefs != 0) typedefs(cid);
}
