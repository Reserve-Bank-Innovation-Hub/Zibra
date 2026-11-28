// SPDX-License-Identifier: Apache-2.0

//! The engine's token records and the globals the command layer walks.
//!
//! `Prim` and `TokRange` are owned by `src/pattern/abi.zig` and re-exported
//! here, so the command layer and the pattern units cannot disagree about the
//! layout. This file also declares the engine globals and calls the ported
//! selection commands reach — the token list, the per-core ranges, the
//! pattern-match API and the thread entry point. Nothing here is exported.
//!
//! The C is the authority for every name. `tokrange` is an array of
//! `TokRange *`, one per core, each with a `from`/`upto` window and the
//! `param` slot the worker writes its count into — that slot is how
//! `run_threads` returns a result without a lock.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const pattern = @import("zibra_pattern").abi;

/// The source token: `struct Prim` from cobra_prim.h.
pub const Prim = pattern.prim;

/// One worker's token range: `struct TokRange` from cobra_prim.h.
pub const TokRange = pattern.tok_range;

/// A named pattern set: `struct Named` from cobra_fe.h.
pub const Named = pattern.named;

/// The per-core token ranges, indexed by core id.
pub extern var tokrange: [*c][*c]TokRange;

/// The whole token list, head and tail.
pub extern var prim: [*c]Prim;
pub extern var plst: [*c]Prim;

/// The walk cursor shared with `list`, `reproduce` and the handlers.
pub extern var cur: [*c]Prim;

/// Core count and the stdin flag the engine sets from its options.
pub extern var Ncore: c_int;
pub extern var read_stdin: c_int;

/// The selection flags. `global_n` is the set a save/restore works on and
/// `global_t` the operator (`|`, `&`, `^`) that selects union, intersection
/// or subtraction; `no_match` silences the match counter.
pub extern var global_n: c_int;
pub extern var global_t: [*c]u8;
pub extern var no_match: c_int;
pub extern var verbose: c_int;

/// Token text and position accessors from `cobra_prim.c`.
pub extern fn cobra_txt() [*c]const u8;
pub extern fn cobra_fnm() [*c]const u8;
pub extern fn cobra_lnr() c_int;

/// Evaluates a prepared `(expr)` against one token; 0 when it does not apply.
pub extern fn do_eval(token: [*c]const Prim, depth: c_int) c_int;

/// Spawns `f` over every core's range and sums the `param` slots into `cnt`.
pub extern fn run_threads(f: ?*const fn (?*anyopaque) callconv(.c) ?*anyopaque) void;

/// `run_threads` followed by `regstop` and the optional backup, as the C's
/// `run_bup_threads` does.
pub extern fn run_bup_threads(f: ?*const fn (?*anyopaque) callconv(.c) ?*anyopaque) void;

/// The match-list API the selection commands call.
pub extern fn undo_matches() void;
pub extern fn clr_matches(which: c_int) void;
pub extern fn clear_seen() void;
pub extern fn add_pattern(
    tp: [*c]const u8,
    msg: [*c]const u8,
    from: [*c]Prim,
    upto: [*c]Prim,
    ix: c_int,
) void;

/// `emalloc`, from the hand-written heap.
pub extern fn emalloc(size: usize, caller: c_int) ?*anyopaque;

/// The set name a pattern search stores matches under, when it has one.
pub extern var cobra_target: [*c]u8;

/// The token-range count the engine keeps for `global_n`.
pub extern var cnt: c_int;

comptime {
    assert(@sizeOf(Prim) == 120);
    assert(@sizeOf(TokRange) == 24);
    assert(@offsetOf(TokRange, "from") == 8);
    assert(@sizeOf(abi.Stack) == 88);
}
