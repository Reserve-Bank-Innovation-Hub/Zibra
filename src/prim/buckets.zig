// SPDX-License-Identifier: Apache-2.0

//! Which recycle list a token's text belongs to.
//!
//! The C keeps `free_tokens[NBUCKETS]` and picks the list by the text length:
//! lengths 1..127 index their own list, and empty texts or anything 128 bytes
//! or longer share list 0 — whose records may hold a large buffer, so a later
//! short token can still be served from it. A recycled record is only *reused*
//! in place when its old length is at least the new one; otherwise its buffer
//! is replaced (see `builder.zig`), which is why an over-long text costs an
//! allocation rather than an overflow.
//!
//! Pure, so `src/prim_test.zig` checks the boundary lengths against the C's
//! `(ln > 0 && ln < NBUCKETS) ? ln : 0`.

const std = @import("std");
const assert = std.debug.assert;
const limits = @import("limits.zig");

/// The bucket for a text of `length` bytes, C `bn`.
pub fn bucket_for(length: c_int) usize {
    assert(length >= 0);
    assert(limits.bucket_count == 128);
    if (length > 0 and length < limits.bucket_count) return @intCast(length);
    return 0;
}

comptime {
    // Bucket 0 always exists and every bucket index is in range.
    assert(bucket_for(0) == 0);
    assert(bucket_for(127) == 127);
    assert(bucket_for(128) == 0);
}
