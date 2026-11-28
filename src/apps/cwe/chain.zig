// SPDX-License-Identifier: Apache-2.0

//! `cwe_119_3`'s use chain: the C's list of `Prim` copies on a token's `bound`.
//!
//! For an untested parameter use, the C copied one `Prim` per declaration line
//! of that parameter — `lnr` and `jmp` set, the rest as the heap's zero — and
//! *prepended* each to the token's `bound` field, so the chain reads oldest
//! first. The report walks it and warns once per declaration, which makes the
//! order and the length observable; it also reads `w->jmp->mark` to know which
//! declarations it has already warned about.
//!
//! The chain therefore stays on `bound`, as `Prim` nodes, rather than in a
//! separate table: `cwe_119_2` leaves a `bound` behind on some of the tokens
//! `cwe_119_3` marks (it clears it only for the marks it prints), and the C's
//! chain build prepends onto whatever is there. On
//! `reference/upstream/src/cobra_prog.c` that stale value makes the C's chain
//! walk continue into the token list and drive its `-terse` count to zero where
//! a clean chain counts nine (deviation 31, measured); a port that started from
//! an empty chain would print nine. Keeping the field keeps the answer.
//!
//! The nodes come from the rule's arena, zeroed first, and are never freed.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const pool = @import("pool.zig");

/// A `Prim` copy holding `lnr` and `jmp`, linked in front of `rest`.
pub fn push(lnr: c_int, jmp: *abi.Prim, rest: ?*abi.Prim) *abi.Prim {
    assert(lnr >= 0);
    assert(@intFromPtr(jmp) != 0);
    const node = pool.new(abi.Prim);
    // `hmalloc` handed the C zeroed memory; every field the walk does not set
    // is zero there too.
    node.* = std.mem.zeroes(abi.Prim);
    node.lnr = lnr;
    node.jmp = jmp;
    node.nxt = rest;
    return node;
}
