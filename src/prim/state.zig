// SPDX-License-Identifier: Apache-2.0

//! The token chain's ends and the module's private tables.
//!
//! `cobra_prim.c` keeps the chain in four exported globals: `prim` (first
//! token), `plst` (last token), `cur` (the walk cursor every checker moves) and
//! `count` (tokens in the chain). They are exported here, not merely declared,
//! because the lexer, the driver, the analysis units, the evaluator and the
//! translated copies all read them through the same C symbols; a second copy
//! would be a second owner.
//!
//! The rest of the unit's file-scope state is private and stays here because
//! exactly one file in `src/prim/` writes it: the recycle lists belong to
//! `builder.zig`, the opener chain to `imbalance.zig` and the file table to
//! `table.zig`. A table's capacity is a compile-time constant from `abi.zig`,
//! and its exhaustion behaviour is the C's: a bucket that is full simply holds
//! more entries in its chain, and the chain is bounded by the tokens the run
//! allocated, which the arena already bounds.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");

const Prim = abi.Prim;
const Pre = abi.Pre;

/// The worker records, C `Pre *pre`; `ini_par` allocates one per worker.
pub export var pre: [*c]Pre = null;
/// The last token of the chain, C `Prim *plst`.
pub export var plst: ?*Prim = null;
/// The walk cursor, C `Prim *cur`.
pub export var cur: ?*Prim = null;
/// The first token of the chain, C `Prim *prim`.
pub export var prim: ?*Prim = null;
/// Tokens in the chain, C `int count`.
pub export var count: c_int = 0;
/// Tokens taken from a recycle list, C `int tfree` (a `-vv` counter).
pub export var tfree: c_int = 0;
/// Tokens allocated fresh, C `int tnew` (a `-vv` counter).
pub export var tnew: c_int = 0;

comptime {
    // Every global above is one word or one `int`, as the C declares it.
    assert(@sizeOf(Prim) == 120);
    assert(@sizeOf(usize) == @sizeOf(*anyopaque));
}
