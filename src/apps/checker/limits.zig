// SPDX-License-Identifier: Apache-2.0

//! One checker's limits, in one file.
//!
//! Tiger Style keeps every capacity in a single place per area. The checkers
//! are their own area: their modules are rooted in `src/apps/` and may not
//! reach `src/constants.zig` (a module root cannot import outside its own
//! directory), so their limits live here, beside them, and each one states the
//! C bound it reproduces.
//!
//! Exhaustion is always a named panic or the C's own termination, never a
//! silent truncation. A capacity that came from the C's source is marked with
//! the C name, because a "nicer" smaller number would be a compatibility
//! change: it would report fewer duplicates or accept a shorter name.

const std = @import("std");
const assert = std.debug.assert;

/// `duplicates.c`'s `H_BITS`: the fragment table has `1 << 26` buckets.
/// The table is the C's own size (512 MiB of pointers, reserved from the engine
/// heap) rather than a smaller one, because the allocation is what `-MaxMem`
/// measures: a smaller table would let a run succeed where the C refuses.
pub const fragment_bucket_bits: u6 = 26;
/// `1 << fragment_bucket_bits`, the bucket count.
pub const fragment_buckets: usize = 1 << fragment_bucket_bits;
/// `H_MASK`: the bucket index bits.
pub const fragment_mask: u64 = fragment_buckets - 1;

comptime {
    if (fragment_buckets == 0) @compileError("duplicates needs at least one bucket");
}
