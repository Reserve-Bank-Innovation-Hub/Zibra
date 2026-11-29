// SPDX-License-Identifier: Apache-2.0

//! Every capacity and sentinel the preprocessor layer uses, in one file.
//!
//! The numbers are `cobra_pre.h`'s and `cobra_fe.h`'s. They are restated here
//! rather than imported from `zibra_lex`'s copy because a Zig file belongs to
//! one module and a limit read from two places can drift; the single-module
//! test tree (`src/prim_test.zig`) binds these to the values that file states,
//! so a change on one side fails the build instead of mis-sizing a table.
//!
//! Exhaustion is the C's everywhere: a nesting level past `depth_max` is simply
//! not recorded (`brackets.zig`), a text longer than `bucket_count` shares the
//! records in bucket 0 (`builder.zig`), a line longer than `field_max` is
//! dropped (`line.zig`), and the file table's chains grow with the files the
//! run recorded. Nothing here bounds the *input*; each bound says what happens
//! when it is reached.

const std = @import("std");
const assert = std.debug.assert;

/// `NHASH`: file buckets per worker and in the post-parse table.
pub const hash_max: usize = 256;
/// `NDEPTH`: opener slots per bracket family.
pub const depth_max: usize = 256;
/// `BRACKET_b + 1`: the bracket families `sanitycheck` clears.
pub const operator_count: usize = 3;
/// `CURLY_b`, `ROUND_b`, `BRACKET_b`: the family indices.
pub const curly_index: usize = 0;
pub const round_index: usize = 1;
pub const bracket_index: usize = 2;
/// `NBUCKETS`: token recycle lists, one per text length.
pub const bucket_count: usize = 128;
/// `MAXYYTEXT`: the `grep` command line `dogrep` formats.
pub const command_max: usize = 2048;
/// `char z[3000]` in `process_line`, larger than the longest comment.
pub const field_max: usize = 3000;
/// `HEADER`: header files named under this prefix are skipped by default.
pub const header_prefix = "/usr/";
/// `sizeof(char)`: the scale factor in `check_args`' allocation.
pub const char_bytes: usize = 1;
/// The C's `-1` for "no bucket": `nfh` starts here.
pub const no_bucket: c_int = -1;

comptime {
    // The relations the C's arrays depend on, restated so a typo fails here.
    assert(hash_max == 256);
    assert(depth_max == 256);
    assert(operator_count == bracket_index + 1);
    assert(round_index == curly_index + 1);
    assert(bucket_count == 128);
    assert(command_max == 2048);
    assert(field_max == 3000);
    assert(char_bytes == 1);
    assert(no_bucket < 0);
}
