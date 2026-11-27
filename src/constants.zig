// SPDX-License-Identifier: Apache-2.0

//! Every limit in Zibra, in one place.
//!
//! Tiger Style requires a bounded loop, queue and buffer everywhere, and the
//! bound must be stated rather than implied. Keeping the numbers here means a
//! capacity can be reasoned about, asserted and tested without hunting through
//! modules. Each constant carries a compile-time assertion documenting the
//! invariant it participates in.
const std = @import("std");
const assert = std.debug.assert;

/// Worker threads on one machine. The command line selects the actual number
/// at runtime (`-N<n>`); this is the hard ceiling Zibra documents and enforces.
pub const core_count_max: u32 = 1024;

/// Tokens a single worker may hold at once. Cobra's own arrays are sized by the
/// source, so this bounds the largest file that can be tokenized without
/// exhausting the pool; exhaustion is a handled error, never a crash.
pub const token_count_max: usize = 1 << 22;

/// Patterns (expression nodes) alive at once, across all workers.
pub const pattern_count_max: usize = 1 << 21;

/// Match and bound records, per worker.
pub const match_count_max: usize = 1 << 18;
pub const bound_count_max: usize = 1 << 18;

/// Call-stack depth for the interpreter. Cobra's MAX_STACK.
pub const call_depth_max: u32 = 14_000;

/// Nested array/scope depth.
pub const scope_depth_max: usize = 512;

/// Bracket nesting one opener stack records, Cobra's `NDEPTH`
/// (`cobra_pre.h`): the height of each `Pre.lex_range` column. The C keeps
/// counting past this point and silently stops recording openers; the rewrite
/// returns `error.NestingTooDeep` instead (`src/pattern/pattern.zig`).
pub const nesting_depth_max: usize = 256;

/// Longest single source token, Cobra's 2048-byte yytext bound.
pub const token_text_max: usize = 2048;

/// Longest path accepted for `-f`, `-seed`, or a list file.
pub const path_max: usize = 4096;

/// Names interned at once (variables, sets, functions, types).
pub const name_count_max: usize = 1 << 16;
pub const name_length_max: usize = 256;

/// Bytes of interned token classes and file names. Every open file's full path
/// plus every class must fit, with room for the same path spelled twice; the
/// arena is one buffer so a long path cannot starve short class names.
pub const name_bytes_max: usize = 1 << 20;

/// Regex slots Cobra exposes (MAX_RE).
pub const regex_slot_count: usize = 16;

/// Automaton states for the regex engine.
pub const te_state_count_max: usize = 1 << 16;

/// Concurrent open files, matching Cobra's descriptor budget.
pub const file_count_max: usize = 64;

comptime {
    // The runtime ceiling must fit in the worker table indices.
    assert(core_count_max > 0);
    assert(core_count_max <= 4096);
    // A token must fit inside a source line buffer.
    assert(token_text_max >= 256);
    // The call depth must be representable in the u32 counter.
    assert(call_depth_max >= 1024);
    // Pools are indexed by u32; ensure every capacity fits.
    assert(token_count_max <= std.math.maxInt(u32));
    assert(pattern_count_max <= std.math.maxInt(u32));
    assert(match_count_max <= std.math.maxInt(u32));
    assert(bound_count_max <= std.math.maxInt(u32));
    assert(te_state_count_max <= std.math.maxInt(u32));
    // Cobra's regex slot count is a small fixed table.
    assert(regex_slot_count == 16);
    // A nesting level is stored in an `i16` field on every token, and the
    // opener stack indexes its columns by level.
    assert(nesting_depth_max > 0);
    assert(nesting_depth_max <= std.math.maxInt(i16));
    assert(nesting_depth_max <= scope_depth_max);
    // The interned-name arena must hold the paths of every open file at full
    // length, plus the class names interned beside them.
    assert(name_bytes_max >= file_count_max * path_max);
    assert(name_bytes_max <= std.math.maxInt(u32));
    assert(name_count_max > file_count_max);
}
