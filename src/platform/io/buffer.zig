// SPDX-License-Identifier: Apache-2.0

//! Fixed-capacity byte buffers.
//!
//! Tiger Style forbids allocation after startup, so a read buffer is an array
//! sized at compile time, owned by its caller, and reused for the life of the
//! process. The capacity is named `bytes_max` at the type and is re-checked at
//! every boundary: an append that does not fit fails with `error.Overflow` and
//! leaves the contents untouched, rather than truncating or growing.
//!
//! The buffer holds no allocator and no file descriptor; `io.zig` performs the
//! syscalls and hands bytes back through `set_len`.

const std = @import("std");
const assert = std.debug.assert;

/// Capacity of the read buffer the I/O layer uses by default: large enough to
/// hold a web request header block or one page-aligned read chunk, small
/// enough that a few per worker stay cached.
pub const bytes_default: usize = 64 * 1024;

/// Upper bound on any buffer type, so a capacity typo cannot reserve gigabytes
/// in a static initializer.
pub const bytes_max_limit: usize = 1 << 30;

/// A fixed-capacity byte buffer holding at most `capacity_max` bytes.
///
/// Ownership: the caller owns the value; no method allocates, frees, or keeps
/// a pointer past the call. Exhaustion: `append` returns `error.Overflow`.
pub fn buffer_type(comptime capacity_max: usize) type {
    assert(capacity_max > 0);
    assert(capacity_max <= bytes_max_limit);
    return storage_type(capacity_max);
}

/// The generated struct, kept as its own declaration so the type constructor
/// above stays a bound check. Every method is bounded by `bytes_max`.
fn storage_type(comptime capacity_max: usize) type {
    return struct {
        const Self = @This();
        /// The capacity this type enforces, named wherever a length is checked.
        pub const bytes_max: usize = capacity_max;
        storage: [capacity_max]u8 = undefined,
        len: usize = 0,

        pub fn init() Self {
            const empty: Self = .{ .len = 0 };
            assert(empty.capacity() == bytes_max);
            return empty;
        }

        pub fn capacity(self: *const Self) usize {
            assert(self.len <= bytes_max);
            return bytes_max;
        }

        pub fn len_bytes(self: *const Self) usize {
            assert(self.len <= bytes_max);
            return self.len;
        }

        pub fn bytes(self: *const Self) []const u8 {
            assert(self.len <= bytes_max);
            return self.storage[0..self.len];
        }

        /// The unused tail, where a read may write directly.
        pub fn bytes_free(self: *Self) []u8 {
            assert(self.len <= bytes_max);
            return self.storage[self.len..bytes_max];
        }

        pub fn is_full(self: *const Self) bool {
            assert(self.len <= bytes_max);
            return self.len == bytes_max;
        }

        /// Declares that `len` bytes were written into `bytes_free`.
        pub fn set_len(self: *Self, len: usize) void {
            assert(len <= bytes_max);
            self.len = len;
        }

        /// Adds a byte count on top of `bytes_free`, after a partial read.
        pub fn advance(self: *Self, count: usize) void {
            assert(self.len <= bytes_max);
            assert(count <= bytes_max - self.len);
            self.len += count;
            assert(self.len <= bytes_max);
        }

        pub fn reset(self: *Self) void {
            assert(self.len <= bytes_max);
            self.len = 0;
        }

        /// Copies `data` after the current contents, or fails without changing
        /// the buffer. Never truncates.
        pub fn append(self: *Self, data: []const u8) error{Overflow}!void {
            assert(self.len <= bytes_max);
            if (data.len > bytes_max - self.len) return error.Overflow;
            @memcpy(self.storage[self.len..][0..data.len], data);
            self.len += data.len;
            assert(self.len <= bytes_max);
        }
    };
}

/// The default read buffer: `bytes_default` bytes, no allocation.
pub const Buffer = buffer_type(bytes_default);

test "a buffer has an explicit capacity and starts empty" {
    var buffer = Buffer.init();
    try std.testing.expectEqual(bytes_default, buffer.capacity());
    try std.testing.expectEqual(bytes_default, Buffer.bytes_max);
    try std.testing.expectEqual(@as(usize, 0), buffer.len_bytes());
    try std.testing.expectEqual(@as(usize, 0), buffer.len_bytes());
    try std.testing.expect(!buffer.is_full());
    try std.testing.expectEqual(bytes_default, buffer.bytes_free().len);
    try std.testing.expectEqualStrings("", buffer.bytes());
}

test "append keeps the bytes in order and refuses overflow atomically" {
    const Small = buffer_type(8);
    var buffer = Small.init();
    try buffer.append("abc");
    try buffer.append("de");
    try std.testing.expectEqualStrings("abcde", buffer.bytes());
    try std.testing.expectEqual(@as(usize, 3), buffer.bytes_free().len);
    // Four more bytes do not fit in three; the contents are unchanged.
    try std.testing.expectError(error.Overflow, buffer.append("fghi"));
    try std.testing.expectEqualStrings("abcde", buffer.bytes());
    try buffer.append("fgh");
    try std.testing.expectEqualStrings("abcdefgh", buffer.bytes());
    try std.testing.expect(buffer.is_full());
    // A full buffer still accepts the empty append; the bound is `bytes_max`.
    try buffer.append("");
    try std.testing.expectEqualStrings("abcdefgh", buffer.bytes());
}

test "set_len, advance and reset bound the length" {
    const Small = buffer_type(4);
    var buffer = Small.init();
    // A read fills the free tail and reports how much it wrote.
    const free = buffer.bytes_free();
    @memcpy(free[0..2], "hi");
    buffer.advance(2);
    try std.testing.expectEqualStrings("hi", buffer.bytes());
    buffer.set_len(1);
    try std.testing.expectEqualStrings("h", buffer.bytes());
    buffer.set_len(4);
    try std.testing.expectEqual(@as(usize, 4), buffer.len_bytes());
    buffer.reset();
    try std.testing.expectEqual(@as(usize, 0), buffer.len_bytes());
}

test "buffers of different capacities are distinct types with distinct bounds" {
    const One = buffer_type(1);
    const Big = buffer_type(1024);
    try std.testing.expectEqual(@as(usize, 1), One.bytes_max);
    try std.testing.expectEqual(@as(usize, 1024), Big.bytes_max);
    var one = One.init();
    try one.append("x");
    try std.testing.expect(one.is_full());
    try std.testing.expectError(error.Overflow, one.append("y"));
    // The default buffer is one the I/O layer can hand out without allocating.
    try std.testing.expect(@sizeOf(Buffer) >= bytes_default);
}
