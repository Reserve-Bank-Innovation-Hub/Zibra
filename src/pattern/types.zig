// SPDX-License-Identifier: Apache-2.0

//! The engine records the pattern units have to agree on, in one place.
//!
//! The engine is still translated, and it passes pointers to these records
//! across module boundaries, so every field, offset and size here is an ABI.
//! The rewrite plan calls for one owner of the shared types ("types live in a
//! single root file"); `src/zibra.zig` cannot hold them yet because it is
//! compiled without the C ABI these records describe, so the pattern directory
//! owns them until the token and pattern units move the definitions up.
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

comptime {
    assert(@sizeOf(prim) == 120);
    assert(@offsetOf(prim, "txt") == 16);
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

    assert(@sizeOf(thread_local) == 120);
    assert(@offsetOf(thread_local, "t_matches") == 112);
}
