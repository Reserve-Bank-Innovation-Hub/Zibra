// SPDX-License-Identifier: Apache-2.0

//! Bracket nesting: the opener stacks and the `{}`/`()`/`[]` links.
//!
//! Every token records the nesting level it sits at (`curly`, `round`,
//! `bracket`), and an opener and its closer point at each other through `jmp`.
//! The lexer's line formatter hands tokens over one at a time, so the state is
//! a stack per family inside the worker's `Pre`: `lex_curly`, `lex_roundb` and
//! `lex_bracket` are the depths, and `lex_range[family][level]` is the last
//! opener seen at that level.
//!
//! The C keeps this in two macros, `Put` and `Lnk`, and their exact quirks are
//! what the rest of the engine depends on:
//!
//!   * `Put` records the opener *before* incrementing the depth, and silently
//!     drops levels beyond `NDEPTH` (256) — the depth still grows, so a deeper
//!     file simply has no opener recorded there;
//!   * `Lnk` decrements first, then links with the opener recorded at the new
//!     level; a slot left behind by an earlier deeper nesting is still there
//!     and is what gets linked. `-fix` (`imbalance.zig`) repairs the result.
//!
//! `sanitycheck` is the per-file reset: it turns any non-zero depth into one
//! bit of the imbalance mask the caller records on the `Files` entry.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const builder = @import("builder.zig");

const Prim = abi.Prim;
const Pre = abi.Pre;

/// C `Put(a,b)`: record the current token as the opener at the current level.
fn put(record: *Pre, family: usize) void {
    assert(family < abi.operator_count);
    assert(record.lex_count > 0);
    const level = depth(record, family);
    if (level >= 0 and level < abi.depth_max) {
        abi.set_opener(record, family, @intCast(level), abi.tail(record));
    }
    set_depth(record, family, level + 1);
    assert(depth(record, family) == level + 1);
}

/// C `Lnk(a,b)`: link the current token with the opener at the level below.
fn link(record: *Pre, family: usize) void {
    assert(family < abi.operator_count);
    assert(record.lex_count > 0);
    const above = depth(record, family);
    const level = if (above > 0) above - 1 else above;
    set_depth(record, family, level);
    if (level < 0 or level >= abi.depth_max) return;
    const opener = abi.opener(record, family, @intCast(level)) orelse return;
    const token = abi.tail(record) orelse return;
    opener.jmp = token;
    token.jmp = opener;
    assert(token.jmp == opener);
}

/// The C's `if (Px.lex_plst->curly > 0) Px.lex_plst->curly--;` after `Lnk`:
/// the closer's own level is one below the depth it was built at.
fn lower_token(record: *Pre, family: usize) void {
    assert(family < abi.operator_count);
    const token = abi.tail(record) orelse return;
    const level = token_depth(token, family);
    if (level > 0) set_token_depth(token, family, level - 1);
    assert(token_depth(token, family) >= 0);
}

/// One family's depth counter in the worker record.
fn depth(record: *Pre, family: usize) c_short {
    assert(family < abi.operator_count);
    return switch (family) {
        abi.curly_index => record.lex_curly,
        abi.round_index => record.lex_roundb,
        abi.bracket_index => record.lex_bracket,
        else => unreachable,
    };
}

fn set_depth(record: *Pre, family: usize, level: c_short) void {
    assert(family < abi.operator_count);
    assert(level >= 0);
    switch (family) {
        abi.curly_index => record.lex_curly = level,
        abi.round_index => record.lex_roundb = level,
        abi.bracket_index => record.lex_bracket = level,
        else => unreachable,
    }
}

/// One token's recorded level for a family.
fn token_depth(token: *Prim, family: usize) c_short {
    assert(family < abi.operator_count);
    return switch (family) {
        abi.curly_index => token.curly,
        abi.round_index => token.round,
        abi.bracket_index => token.bracket,
        else => unreachable,
    };
}

fn set_token_depth(token: *Prim, family: usize, level: c_short) void {
    assert(family < abi.operator_count);
    switch (family) {
        abi.curly_index => token.curly = level,
        abi.round_index => token.round = level,
        abi.bracket_index => token.bracket = level,
        else => unreachable,
    }
}

/// C `single`: a one-word line, with its bracket bookkeeping.
pub fn single(arg_buf: [*c]const u8, cid: c_int) void {
    abi.c_assert(cid >= 0 and cid < abi.Ncore, "cid >= 0 && cid < Ncore", 587, "single");
    assert(arg_buf != null);
    assert(cid >= 0);
    if (builder.new_prim(arg_buf, null, cid) == 0) return;
    const record = abi.worker(cid);
    const first = arg_buf[0];
    switch (first) {
        '{' => put(record, abi.curly_index),
        '}' => {
            link(record, abi.curly_index);
            lower_token(record, abi.curly_index);
        },
        '(' => put(record, abi.round_index),
        ')' => {
            link(record, abi.round_index);
            lower_token(record, abi.round_index);
        },
        '[' => put(record, abi.bracket_index),
        ']' => {
            link(record, abi.bracket_index);
            lower_token(record, abi.bracket_index);
        },
        else => {},
    }
    assert(record.lex_count > 0);
}

/// C `sanitycheck`: the imbalance bits of worker `cid`, and the reset.
pub export fn sanitycheck(arg_cid: c_int) c_int {
    abi.c_assert(
        arg_cid >= 0 and arg_cid < abi.Ncore,
        "cid >= 0 && cid < Ncore",
        703,
        "sanitycheck",
    );
    assert(arg_cid >= 0);
    assert(arg_cid < abi.Ncore);
    const record = abi.worker(arg_cid);
    var imbalance: c_int = 0;
    var family: usize = 0;
    while (family < abi.operator_count) : (family += 1) {
        if (depth(record, family) != 0) {
            imbalance |= @as(c_int, 1) << @intCast(family);
            set_depth(record, family, 0);
        }
        var level: usize = 0;
        while (level < abi.depth_max) : (level += 1) {
            abi.set_opener(record, family, level, null);
        }
    }
    assert(imbalance >= 0);
    assert(imbalance < @as(c_int, 1) << @intCast(abi.operator_count));
    return imbalance;
}

comptime {
    // The families are the C's `CURLY_b`, `ROUND_b`, `BRACKET_b`.
    assert(abi.curly_index == 0);
    assert(abi.round_index == 1);
    assert(abi.bracket_index == 2);
    assert(abi.depth_max == 256);
    assert(@sizeOf(c_short) == 2);
}
