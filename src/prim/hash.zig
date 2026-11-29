// SPDX-License-Identifier: Apache-2.0

//! C `fhash`, the one hash the preprocessor layer uses.
//!
//! A file name is hashed once to choose its bucket, both in a worker's
//! `Pre.lex_files` and in the post-parse table, and the bucket decides the order
//! `get_file` walks the files in — so the hash is observable, not an internal
//! detail. It is reproduced exactly:
//!
//!   * the accumulator is an `unsigned long` seeded with `0x88888EEF`;
//!   * each byte is sign-extended (the C's `char` is signed) and added to the
//!     shifted-and-folded accumulator with wrapping arithmetic;
//!   * the result is folded once more and truncated to `int`, and the bucket is
//!     that value masked with `NHASH - 1` (which keeps it non-negative).
//!
//! No input is rejected: any NUL-terminated name hashes to one of the 256
//! buckets, and the table holds every name it is given.

const std = @import("std");
const assert = std.debug.assert;
const limits = @import("limits.zig");

/// C `fhash`: the fold over the name, in the C's unsigned arithmetic.
pub fn fhash(name: [*c]const u8) c_ulong {
    assert(name != null);
    var accumulator: c_ulong = 0x88888EEF;
    var cursor: [*]const u8 = @ptrCast(name);
    while (cursor[0] != 0) : (cursor += 1) {
        // The C's `+ *v++` where `char` is signed: sign-extend, then widen.
        const byte: i8 = @bitCast(cursor[0]);
        const widened: c_ulong = @bitCast(@as(c_long, @as(c_int, byte)));
        accumulator ^= (accumulator << 4 ^ accumulator >> 28) +% widened;
    }
    assert(cursor[0] == 0);
    return accumulator ^ accumulator >> 12;
}

/// C `fhash(s)&(NHASH-1)`: the bucket a file name lands in.
pub fn bucket_of(name: [*c]const u8) usize {
    assert(name != null);
    const mixed: c_int = @bitCast(@as(c_uint, @truncate(fhash(name))));
    const index = mixed & @as(c_int, @intCast(limits.hash_max - 1));
    assert(index >= 0);
    assert(@as(usize, @intCast(index)) < limits.hash_max);
    return @intCast(index);
}

comptime {
    // The mask is `NHASH - 1`, so `NHASH` must be a power of two.
    assert(limits.hash_max == 256);
    assert(limits.hash_max & (limits.hash_max - 1) == 0);
}
