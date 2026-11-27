// SPDX-License-Identifier: Apache-2.0

//! The C ABI records the hand-written pattern units have to agree on.
//!
//! The engine is still translated, and it passes pointers to these records
//! across module boundaries, so every field, offset and size here is an ABI.
//! They are deliberately *not* `src/types.zig`'s `Token`/`Pattern`: those are
//! the rewrite's own records, with slices and Zig field names, and the two must
//! not be confused. This file holds the C spelling (`Prim`, `TList`, `Bound`,
//! `Match`, `Store`, `Named`, `ThreadLocal_te`) for as long as the translated
//! units are linked in; when the last of them is hand-written, the file goes.
//! It was called `src/pattern/types.zig` in stream 1b; stream 0.5's
//! `src/types.zig` is the shared rewrite type, so the ABI file was renamed to
//! keep one `types.zig` in the tree (`docs/merge05.md`).
//!
//! Each record is followed by its size and offset from `gcc` on x86_64-linux
//! against the pinned headers; the comptime block below makes a drift a build
//! failure instead of a silently misread field. Nothing here is exported or
//! allocates: the file is declarations only, so importing it costs no symbols.
//!
//! Pointer members are written `?*T` / `?[*:0]u8` rather than `[*c]`: both are
//! one word wide with the same alignment, so the layout is the C's, and the
//! nullable form lets the code say `if (member) |value|` instead of comparing
//! against null. Fields that C treats as `FILE *` or as an opaque engine
//! pointer (`State *`, `PrimStack *`, ...) are `?*anyopaque`: this directory
//! never dereferences them.

const std = @import("std");
const assert = std.debug.assert;

/// A source token: `struct Prim` from `cobra_prim.h`, field for field.
///
/// `txt`, `typ` and `fnm` are NUL-terminated C strings owned by the lexer; the
/// three empty strings are shared literals, never written through.
pub const prim = extern struct {
    fnm: ?[*:0]u8,
    typ: ?[*:0]u8,
    txt: ?[*:0]u8,
    lnr: c_int,
    seq: c_int,
    mark: c_int,
    curly: c_short,
    round: c_short,
    bracket: c_short,
    len: c_short,
    nxt: ?*prim,
    prv: ?*prim,
    mset: [4]c_short,
    mbnd: [4]?*prim,
    bound: ?*prim,
    jmp: ?*prim,
};

/// A worker's token range: `struct TokRange` from `cobra_prim.h`.
pub const tok_range = extern struct {
    seq: c_int,
    param: c_int,
    from: ?*prim,
    upto: ?*prim,
};

/// One function definition in the call graph: `struct FList` from `cobra.h`.
pub const f_list = extern struct {
    visited: c_int,
    marked: c_int,
    nm: ?[*:0]u8,
    ns: ?[*:0]u8,
    detail: ?[*:0]u8,
    p: ?*prim,
    q: ?*const prim,
    matched: ?*f_list,
    calls: ?*f_list,
    nxt: ?*f_list,
};

/// The call graph's hash table: `struct FHtab` from `cobra.h`.
pub const f_htab = extern struct {
    fht: ?[*]?*f_list,
};

/// One named list of tokens: `struct TList` from `cobra_list.h`.
pub const node = extern struct {
    nm: ?[*:0]u8,
    head: ?*prim,
    tail: ?*prim,
    len: c_int,
    nxt: ?*node,
};

/// A variable binding of one match: `struct Bound` from `cobra_fe.h`.
pub const bound = extern struct {
    bdef: ?*prim,
    ref: ?*prim,
    aref: ?*prim,
    nxt: ?*bound,
};

/// One accepted pattern: `struct Match` from `cobra_fe.h`.
pub const match = extern struct {
    msg: ?[*:0]u8,
    from: ?*prim,
    upto: ?*prim,
    bind: ?*bound,
    nxt: ?*match,
};

/// A binding store: `struct Store` from `cobra_fe.h`.
pub const store = extern struct {
    name: ?[*:0]u8,
    text: ?[*:0]u8,
    bdef: ?*prim,
    ref: ?*prim,
    aref: ?*prim,
    nxt: ?*store,
};

/// A named set of matches: `struct Named` from `cobra_fe.h`.
pub const named = extern struct {
    nm: ?[*:0]u8,
    msg: ?[*:0]u8,
    cloned: ?*prim,
    m: ?*match,
    nxt: ?*named,
    constraint: c_int,
};

/// One source file's token list: `struct Files` from `cobra_fe.h`.
///
/// The JSON importer walks `first_token` to `last_token` to mark the tokens a
/// record names. The output unit only reads the two token pointers and the
/// link, so the rest is here for the checked size and offsets.
pub const files = extern struct {
    imbalance: c_int,
    s: ?[*:0]u8,
    pp: ?[*:0]u8,
    first_token: ?*prim,
    last_token: ?*prim,
    nxt: ?*files,
};

/// The per-worker engine block: `struct ThreadLocal_te` from `cobra_te.h`. Only
/// `t_matches` is readable by the pattern units; the rest is here so the offset
/// is a checked fact rather than a guess.
pub const thread_local = extern struct {
    fullmatch: c_int,
    current: c_int,
    curstates: [3]?*anyopaque,
    freelist: ?*anyopaque,
    free_state: ?*anyopaque,
    free_stored: ?*anyopaque,
    e_bindings: ?*store,
    prim_free: ?*anyopaque,
    prim_stack: ?*anyopaque,
    snap_pop: ?*anyopaque,
    snapshot: ?*anyopaque,
    tcur: ?*prim,
    q_now: ?*prim,
    t_matches: ?*match,
};

/// The parser's expression node: `struct Lextok` from `cobra.h`. The array unit
/// reads `typ`, `s`, `val`, `core`, `lft` and `rgt`; the rest is here so the
/// offsets are checked rather than guessed. `f` is a `Function *`, opaque to
/// this directory.
pub const lextok = extern struct {
    typ: c_int,
    val: c_int,
    lnr: c_int,
    tag: c_ushort,
    visit: c_ushort,
    s: [*c]u8,
    a: [*c]lextok,
    b: [*c]lextok,
    c: [*c]lextok,
    core: [*c]lextok,
    f: ?*anyopaque,
    lft: [*c]lextok,
    rgt: [*c]lextok,
};

/// A value and its type: `struct Rtype` from `cobra.h`. `val` is `float` in the
/// pinned build (`C_FLOAT` under `#ifndef NOFLOAT`), not `int`.
pub const rtype = extern struct {
    rtyp: c_uint,
    val: f32,
    s: [*c]u8,
    ptr: [*c]prim,
};

comptime {
    assert(@sizeOf(prim) == 120);
    assert(@offsetOf(prim, "txt") == 16);

    assert(@sizeOf(tok_range) == 24);
    assert(@offsetOf(tok_range, "from") == 8);

    assert(@sizeOf(f_list) == 72);
    assert(@offsetOf(f_list, "nm") == 8);
    assert(@offsetOf(f_list, "nxt") == 64);

    assert(@sizeOf(f_htab) == 8);
    assert(@offsetOf(prim, "mark") == 32);
    assert(@offsetOf(prim, "nxt") == 48);
    assert(@offsetOf(prim, "mset") == 64);
    assert(@offsetOf(prim, "jmp") == 112);

    assert(@sizeOf(node) == 40);
    assert(@offsetOf(node, "nxt") == 32);

    assert(@sizeOf(bound) == 32);
    assert(@offsetOf(bound, "nxt") == 24);

    assert(@sizeOf(match) == 40);
    assert(@offsetOf(match, "bind") == 24);

    assert(@sizeOf(store) == 48);
    assert(@offsetOf(store, "aref") == 32);

    assert(@sizeOf(named) == 48);
    assert(@offsetOf(named, "m") == 24);

    assert(@sizeOf(files) == 48);
    assert(@offsetOf(files, "first_token") == 24);
    assert(@offsetOf(files, "last_token") == 32);
    assert(@offsetOf(files, "nxt") == 40);

    assert(@sizeOf(thread_local) == 120);
    assert(@offsetOf(thread_local, "t_matches") == 112);

    assert(@sizeOf(lextok) == 80);
    assert(@offsetOf(lextok, "s") == 16);
    assert(@offsetOf(lextok, "core") == 48);
    assert(@offsetOf(lextok, "lft") == 64);
    assert(@offsetOf(lextok, "rgt") == 72);

    assert(@sizeOf(rtype) == 24);
    assert(@offsetOf(rtype, "val") == 4);
    assert(@offsetOf(rtype, "s") == 8);
    assert(@offsetOf(rtype, "ptr") == 16);
}
