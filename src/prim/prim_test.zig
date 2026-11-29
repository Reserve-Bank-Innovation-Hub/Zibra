// SPDX-License-Identifier: Apache-2.0

//! Focused tests for the pure parts of the preprocessor layer.
//!
//! The layer's behaviour is verified against the pinned C binary by the
//! differential suite (`zig build test`), which is the authority for the token
//! stream. These tests cover what that suite cannot localise: the hash that
//! chooses every file's bucket, the C's mixed-width reservation arithmetic, the
//! recycle-bucket rule, and the capacities themselves — each checked against a
//! value or a header taken from the pinned C, so a change on either side fails
//! here instead of inside a run.
//!
//! They are a root of their own (`src/build/sources.zig`) because they import
//! none of the engine modules: no engine global, no heap, nothing to link.

const std = @import("std");
const assert = std.debug.assert;
const limits = @import("limits.zig");
const hash = @import("hash.zig");
const sizes = @import("sizes.zig");
const buckets = @import("buckets.zig");

/// `fhash` as the pinned C returns it, for names the file table sees.
const c_hashes = [_]struct { name: [*c]const u8, hash: c_int }{
    .{ .name = "", .hash = -2004875673 },
    .{ .name = "a", .hash = 8413616 },
    .{ .name = "x.c", .hash = -2132674835 },
    .{ .name = "reference/upstream/src/cobra_sym.c", .hash = 844921733 },
    .{ .name = "/usr/include/stdio.h", .hash = -994931915 },
    .{ .name = "\xff\xfe", .hash = 143024256 },
};

/// `fhash(name) & (NHASH - 1)` as the pinned C computes the bucket.
const c_buckets = [_]struct { name: [*c]const u8, bucket: usize }{
    .{ .name = "", .bucket = 103 },
    .{ .name = "a", .bucket = 176 },
    .{ .name = "x.c", .bucket = 237 },
    .{ .name = "reference/upstream/src/cobra_sym.c", .bucket = 133 },
    .{ .name = "/usr/include/stdio.h", .bucket = 53 },
    .{ .name = "\xff\xfe", .bucket = 128 },
};

test "fhash returns the pinned C's value, sign wrap included" {
    for (c_hashes) |row| {
        const folded: c_int = @bitCast(@as(c_uint, @truncate(hash.fhash(row.name))));
        try std.testing.expectEqual(row.hash, folded);
    }
}

test "the bucket is fhash masked, never negative" {
    for (c_buckets) |row| {
        try std.testing.expectEqual(row.bucket, hash.bucket_of(row.name));
        try std.testing.expect(hash.bucket_of(row.name) < limits.hash_max);
    }
}

test "the C's mixed-width arithmetic wraps like the C" {
    // `n += x` on an int with a size_t term.
    try std.testing.expectEqual(@as(c_int, 10), sizes.add_size(10, 0));
    try std.testing.expectEqual(@as(c_int, -4), sizes.add_size(1, ~@as(usize, 4)));
    try std.testing.expectEqual(@as(c_int, -5), sizes.sub_size(0, 5));
    try std.testing.expectEqual(@as(c_int, 0), sizes.add_size(-5, 5));
    // `(ulong) n` sign-extends, which is what fails every capacity assert.
    try std.testing.expectEqual(std.math.maxInt(c_ulong), sizes.as_ulong(-1));
    try std.testing.expectEqual(@as(c_ulong, 7), sizes.as_ulong(7));
}

test "recycle buckets follow the C's length rule" {
    try std.testing.expectEqual(@as(usize, 0), buckets.bucket_for(0));
    try std.testing.expectEqual(@as(usize, 1), buckets.bucket_for(1));
    try std.testing.expectEqual(@as(usize, 127), buckets.bucket_for(127));
    try std.testing.expectEqual(@as(usize, 0), buckets.bucket_for(128));
    try std.testing.expectEqual(@as(usize, 0), buckets.bucket_for(4096));
}

test "the limits are the pinned cobra_pre.h's" {
    const io = std.testing.io;
    const source = try std.Io.Dir.cwd().readFileAlloc(
        io,
        "reference/upstream/src/cobra_pre.h",
        std.testing.allocator,
        .limited(64 * 1024),
    );
    defer std.testing.allocator.free(source);
    try std.testing.expect(define_of(source, "NHASH") == limits.hash_max);
    try std.testing.expect(define_of(source, "NDEPTH") == limits.depth_max);
    try std.testing.expect(define_of(source, "CURLY_b") == limits.curly_index);
    try std.testing.expect(define_of(source, "ROUND_b") == limits.round_index);
    try std.testing.expect(define_of(source, "BRACKET_b") == limits.bracket_index);
    try std.testing.expect(std.mem.indexOf(u8, source, "\"/usr/\"") != null);
}

/// The integer value of `#define NAME <int>` in a header, or a large sentinel
/// when the line is missing so the comparison fails loudly.
fn define_of(source: []const u8, name: []const u8) usize {
    assert(source.len <= 64 * 1024);
    assert(name.len > 0);
    var lines = std.mem.splitScalar(u8, source, '\n');
    while (lines.next()) |line| {
        const trimmed = std.mem.trimStart(u8, line, " \t");
        if (!std.mem.startsWith(u8, trimmed, "#define ")) continue;
        const rest = trimmed["#define ".len..];
        const space = std.mem.indexOfAny(u8, rest, " \t") orelse continue;
        if (!std.mem.eql(u8, rest[0..space], name)) continue;
        const value = std.mem.trim(u8, rest[space..], " \t\r");
        const digits = value[0..(std.mem.indexOfAny(u8, value, " \t//") orelse value.len)];
        return std.fmt.parseInt(usize, digits, 10) catch std.math.maxInt(usize);
    }
    return std.math.maxInt(usize);
}
