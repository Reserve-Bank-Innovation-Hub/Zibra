// SPDX-License-Identifier: Apache-2.0

//! Tests for the hand-written heap.
//!
//! The heap is the unit every other unit calls, so its proof is deliberately
//! blunt: lock the engine's `StaticAllocator`, then run the heap's start-up and
//! allocation paths. The heap may only move its arena cursor; if it touches the
//! engine allocator, the lock panics. The test also checks the accounting and
//! the per-worker slicing against the C unit's rules.

const std = @import("std");
const assert = std.debug.assert;
const heap_mod = @import("memory/heap.zig");
const Heap = heap_mod.Heap;
const static_allocator = @import("static_allocator.zig");
const constants = @import("constants.zig");

/// The engine globals the heap reads. The engine build gets them from
/// `cobra_prep.zig`; the test binary defines its own copies so the module can
/// be linked without the generated engine.
pub export var MaxMemory: c_ulong = 0;
pub export var Ncore: c_int = 1;
pub export var runtimes: c_int = 0;
pub export var verbose: c_int = 0;

/// A parent allocator that records calls. The heap must never reach it after
/// the static allocator is locked.
const Counting = struct {
    allocations: usize = 0,
    frees: usize = 0,

    fn allocator(self: *Counting) std.mem.Allocator {
        assert(@sizeOf(Counting) > 0);
        assert(@alignOf(Counting) > 0);
        return .{ .ptr = self, .vtable = &vtable };
    }

    fn alloc(
        context: *anyopaque,
        len: usize,
        alignment: std.mem.Alignment,
        ret_addr: usize,
    ) ?[*]u8 {
        _ = ret_addr;
        assert(len > 0);
        assert(@intFromPtr(context) != 0);
        const self: *Counting = @ptrCast(@alignCast(context));
        self.allocations += 1;
        return std.heap.page_allocator.rawAlloc(len, alignment, 0);
    }

    fn resize(
        context: *anyopaque,
        memory: []u8,
        alignment: std.mem.Alignment,
        new_len: usize,
        ret_addr: usize,
    ) bool {
        _ = ret_addr;
        assert(memory.len > 0);
        assert(new_len > 0);
        const self: *Counting = @ptrCast(@alignCast(context));
        _ = self;
        return std.heap.page_allocator.rawResize(memory, alignment, new_len, 0);
    }

    fn remap(
        context: *anyopaque,
        memory: []u8,
        alignment: std.mem.Alignment,
        new_len: usize,
        ret_addr: usize,
    ) ?[*]u8 {
        _ = ret_addr;
        assert(memory.len > 0);
        assert(new_len > 0);
        const self: *Counting = @ptrCast(@alignCast(context));
        _ = self;
        return std.heap.page_allocator.rawRemap(memory, alignment, new_len, 0);
    }

    fn free(context: *anyopaque, memory: []u8, alignment: std.mem.Alignment, ret_addr: usize) void {
        _ = ret_addr;
        assert(memory.len > 0);
        assert(@intFromPtr(context) != 0);
        const self: *Counting = @ptrCast(@alignCast(context));
        self.frees += 1;
        std.heap.page_allocator.rawFree(memory, alignment, 0);
    }

    const vtable = std.mem.Allocator.VTable{
        .alloc = alloc,
        .resize = resize,
        .remap = remap,
        .free = free,
    };
};

test "the heap does not allocate after the static allocator locks" {
    var counting: Counting = .{};
    var static = static_allocator.init(counting.allocator());
    static.lock();
    try std.testing.expect(static.is_static());

    var storage: [128 * 1024]u8 align(16) = undefined;
    var heap: Heap = .{
        .arena = .{ .bytes = storage[0..], .used = 0 },
        .chunk = 4096,
        .heap_size = 4096,
    };
    Ncore = 1;
    MaxMemory = 0;
    runtimes = 0;
    verbose = 0;

    heap.ini_heap();
    const first = heap.emalloc(64, 1).?;
    const second = heap.emalloc(17, 2).?;
    const worker = heap.hmalloc(32, 0, 3);
    try std.testing.expect(first != second);
    try std.testing.expect(worker != null);
    try std.testing.expectEqual(@as(usize, 0), counting.allocations);
    try std.testing.expectEqual(@as(usize, 0), counting.frees);
    try std.testing.expect(heap.arena.used > 0);
    try std.testing.expect(heap.arena.used <= heap.arena.bytes.len);
}

test "emalloc rounds to words and zeroes the block" {
    var storage: [4096]u8 align(16) = undefined;
    var heap: Heap = .{ .arena = .{ .bytes = storage[0..], .used = 0 }, .chunk = 4096 };
    Ncore = 1;
    MaxMemory = 0;
    const block = heap.emalloc(17, 1).?;
    const bytes: [*]u8 = @ptrCast(block);
    for (bytes[0..24]) |byte| try std.testing.expectEqual(@as(u8, 0), byte);
    try std.testing.expectEqual(@as(c_ulong, 24), heap.total_used);
}

test "hmalloc slices one worker heap and advances its cursor" {
    var storage: [128 * 1024]u8 align(16) = undefined;
    var heap: Heap = .{
        .arena = .{ .bytes = storage[0..], .used = 0 },
        .chunk = 4096,
        .heap_size = 4096,
    };
    Ncore = 1;
    MaxMemory = 0;
    heap.ini_heap();
    const first = heap.hmalloc(16, 0, 1);
    const second = heap.hmalloc(16, 0, 2);
    try std.testing.expect(first != second);
    try std.testing.expectEqual(@as(usize, 16), @intFromPtr(second) -% @intFromPtr(first));
}

test "the arena reports exhaustion instead of growing" {
    var storage: [64]u8 align(16) = undefined;
    var heap: Heap = .{ .arena = .{ .bytes = storage[0..], .used = 0 }, .chunk = 64 };
    Ncore = 1;
    MaxMemory = 0;
    try std.testing.expect(heap.e_malloc(48) != null);
    try std.testing.expect(heap.e_malloc(48) == null);
}

test "the heap arena size matches the shared constant" {
    try std.testing.expect(heap_mod.heap_arena_bytes_max > 0);
    try std.testing.expectEqual(constants.heap_arena_bytes_max, heap_mod.heap_arena_bytes_max);
}
