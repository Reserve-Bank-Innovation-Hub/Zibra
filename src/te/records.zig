// SPDX-License-Identifier: Apache-2.0
//! Record layouts owned by the Thompson-NFA unit.
//!
//! `cobra_te.c` walks the automaton through C structs that the rest of the
//! engine does not own. They live here, next to their size assertions, so the
//! shared ABI file stays a set of declarations. `abi.zig` re-exports every
//! name below, so callers keep writing `abi.Trans`.

const std = @import("std");
const assert = std.debug.assert;
const pattern = @import("zibra_pattern").abi;

/// The pattern records the engine only passes through. The pattern ABI
/// belongs to the `zibra_pattern` module.
const Prim = pattern.prim;
const Store = pattern.store;
const Lextok = pattern.lextok;
const Match = pattern.match;

/// The C `FILE`. The unit only passes it to libc; it never dereferences it.
pub const FILE = extern struct { __x: u8 };

/// The C `regex_t` as musl declares it. `regcomp`/`regexec` are libc calls.
pub const Regex = extern struct {
    re_nsub: usize,
    __opaque: ?*anyopaque,
    __padding: [4]?*anyopaque,
    __nsub2: usize,
    __padding2: u8,
};

/// One node of the regular-expression syntax tree. `tok` is null for an
/// epsilon node; `succ` is the successor state the node leads to.
pub const Node = extern struct {
    type: c_int,
    tok: [*c]u8,
    nxt: [*c]Node,
    succ: [*c]NdStack,
};

/// One element of the NFA construction stack. `cond` is the position
/// constraint attached to the node; `pend` links the expansion worklist.
pub const NdStack = extern struct {
    seq: c_int,
    cloned: c_int,
    visited: c_int,
    n: [*c]Node,
    cond: c_int,
    lft: [*c]NdStack,
    rgt: [*c]NdStack,
    nxt: [*c]NdStack,
    pend: [*c]NdStack,
};

/// One operator on the shunting-yard stack.
pub const OpStack = extern struct {
    op: c_int,
    lst: [*c]OpStack,
};

/// One compiled regular expression in the per-run cache.
pub const Rlist = extern struct {
    s: [*c]u8,
    trex: [*c]Regex,
    nxt: [*c]Rlist,
};

/// A per-file match count used by `tgrep`.
pub const Fnm = extern struct {
    s: [*c]u8,
    n: c_int,
};

/// One alternative in a pattern's `|` range.
pub const Range = extern struct {
    pat: [*c]u8,
    or_: [*c]Range,
};

/// One transition of the automaton. `pat` is null for an epsilon transition.
pub const Trans = extern struct {
    match: c_int,
    dest: c_int,
    cond: c_int,
    pat: [*c]u8,
    saveas: [*c]u8,
    recall: [*c]u8,
    or_: [*c]Range,
    t: [*c]Regex,
    nxt: [*c]Trans,
};

/// One automaton state. `bindings` is an array of `Ncore` binding chains.
pub const State = extern struct {
    seq: c_int,
    accept: c_int,
    bindings: [*c][*c]Store,
    trans: [*c]Trans,
    nxt: [*c]State,
};

/// One active state in a worker's set.
pub const List = extern struct {
    s: [*c]State,
    nxt: [*c]List,
};

/// One saved brace/bracket stack entry.
pub const PrimStack = extern struct {
    t: [*c]Prim,
    type: c_uint,
    i_state: c_uint,
    nxt: [*c]PrimStack,
};

/// The snapshot saved for each active state during a step.
pub const Snapshot = extern struct {
    n: c_int,
    p: [*c]PrimStack,
};

/// The per-worker engine block. The generated unit's declaration has the same
/// fields; the comptime assertions below check size and offsets.
pub const ThreadLocal = extern struct {
    fullmatch: c_int,
    current: c_int,
    curstates: [3][*c]List,
    freelist: [*c]List,
    free_state: [*c]State,
    free_stored: [*c]Store,
    e_bindings: [*c]Store,
    prim_free: [*c]PrimStack,
    prim_stack: [*c]PrimStack,
    snap_pop: [*c][*c]Snapshot,
    snapshot: [*c][*c]Snapshot,
    tcur: [*c]Prim,
    q_now: [*c]Prim,
    t_matches: [*c]Match,
};

/// A token range for the parallel worker handoff.
pub const TokRange = extern struct {
    seq: c_int,
    param: c_int,
    from: [*c]Prim,
    upto: [*c]Prim,
};

/// The C `Files` record. The unit only reads `first_token`/`last_token`.
pub const Files = extern struct {
    imbalance: c_int,
    s: [*c]u8,
    pp: [*c]u8,
    first_token: [*c]Prim,
    last_token: [*c]Prim,
    nxt: [*c]Files,
};

/// The C `FList` record used by `find_match_str`.
pub const FList = extern struct {
    visited: c_int,
    marked: c_int,
    nm: [*c]u8,
    ns: [*c]u8,
    detail: [*c]u8,
    p: [*c]Prim,
    q: [*c]const Prim,
    matched: [*c]FList,
    calls: [*c]FList,
    nxt: [*c]FList,
};

comptime {
    assert(@sizeOf(ThreadLocal) == 120);
    assert(@offsetOf(ThreadLocal, "curstates") == 8);
    assert(@offsetOf(ThreadLocal, "t_matches") == 112);
    assert(@sizeOf(Regex) == 64);
    assert(@sizeOf(State) == 32);
    assert(@sizeOf(Trans) == 64);
    assert(@sizeOf(NdStack) == 64);
    assert(@sizeOf(PrimStack) == 24);
    assert(@sizeOf(Snapshot) == 16);
    assert(@sizeOf(Range) == 16);
    assert(@sizeOf(Rlist) == 24);
    assert(@sizeOf(Fnm) == 16);
}
