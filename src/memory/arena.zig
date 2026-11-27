// SPDX-License-Identifier: Apache-2.0

//! A fixed bump arena for the hand-written heap.
//!
//! The translated heap allocated from the process allocator for the whole run.
//! This arena is the replacement: one range reserved at start-up, then only
//! sub-ranges handed out. Nothing here grows, frees or consults an allocator.
//!
//! The C heap's accounting is preserved by the heap module on top: the arena
//! only answers "where is the next aligned slice?" and "is there room?".

const std = @import("std");
const assert = std.debug.assert;

pub const Arena = struct {
    bytes: []u8,
    used: usize = 0,

    /// Binds the arena to an already-reserved range. The caller owns the range
    /// and promises it outlives every allocation; no allocation happens here.
    pub fn init(bytes: []u8) Arena {
        assert(bytes.len > 0);
        assert(bytes.len <= std.math.maxInt(usize));
        return .{ .bytes = bytes, .used = 0 };
    }

    /// Hands out `size` bytes aligned to `alignment`, or null when the arena is
    /// exhausted. Exhaustion is an ordinary answer, never a silent growth.
    pub fn alloc(self: *Arena, size: usize, alignment: usize) ?[]u8 {
        assert(size > 0);
        assert(alignment > 0);
        assert(std.math.isPowerOfTwo(alignment));
        assert(self.used <= self.bytes.len);
        return self.alloc_unchecked(size, alignment);
    }

    /// Hot-path variant for callers that already validated `alignment` and the
    /// arena cursor. The heap's `e_malloc` uses this after checking `size > 0`
    /// and the cursor; the two asserts below keep the range safe.
    pub fn alloc_unchecked(self: *Arena, size: usize, alignment: usize) ?[]u8 {
        assert(size > 0);
        assert(self.used <= self.bytes.len);
        const start = std.mem.alignForward(usize, self.used, alignment);
        if (start > self.bytes.len) return null;
        if (size > self.bytes.len - start) return null;
        const end = start + size;
        assert(end <= self.bytes.len);
        self.used = end;
        return self.bytes[start..end];
    }

    /// Bytes still unclaimed. Used by the heap's accounting and tests.
    pub fn remaining(self: *const Arena) usize {
        assert(self.bytes.len > 0);
        assert(self.used <= self.bytes.len);
        return self.bytes.len - self.used;
    }

    /// Returns every byte to the arena. The heap never calls this in the
    /// engine; tests use it to prove the range is reused without allocating.
    pub fn reset(self: *Arena) void {
        assert(self.bytes.len > 0);
        assert(self.used <= self.bytes.len);
        self.used = 0;
    }
};

test "the arena hands out aligned, non-overlapping slices" {
    var storage: [128]u8 = @splat(0);
    var arena = Arena.init(storage[0..]);
    const first = arena.alloc(3, 16).?;
    const second = arena.alloc(5, 16).?;
    try std.testing.expectEqual(@as(usize, 0), @intFromPtr(first.ptr) % 16);
    try std.testing.expectEqual(@as(usize, 0), @intFromPtr(second.ptr) % 16);
    try std.testing.expect(@intFromPtr(first.ptr) + first.len <= @intFromPtr(second.ptr));
    try std.testing.expectEqual(@as(usize, 128 - 16 - 5), arena.remaining());
}

test "the arena reports exhaustion instead of growing" {
    var storage: [32]u8 = @splat(0);
    var arena = Arena.init(storage[0..]);
    _ = arena.alloc(24, 8).?;
    try std.testing.expectEqual(@as(?[]u8, null), arena.alloc(16, 8));
    arena.reset();
    try std.testing.expectEqual(@as(usize, 32), arena.remaining());
    try std.testing.expect(arena.alloc(16, 8) != null);
}
