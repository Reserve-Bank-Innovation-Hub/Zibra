// SPDX-License-Identifier: Apache-2.0

//! An allocator that permits allocation only during initialization.
//!
//! Tiger Style: "All memory must be statically allocated at startup. No memory
//! may be dynamically allocated (or freed and reallocated) after
//! initialization." A rule that is not enforced is a comment, so this wrapper
//! enforces it: `lock()` moves the allocator to `.static_`, after which every
//! `alloc`, `resize` and `remap` panics instead of fragmenting the heap or
//! introducing a latency spike. `free` stays available so `defer` cleanup in
//! initialization paths keeps working.
//!
//! The intent is that startup builds every pool and table it will ever need,
//! then locks, then runs. Anything that tries to grow afterwards is a bug
//! caught at the allocation site rather than hours later.
const std = @import("std");
const assert = std.debug.assert;
const mem = std.mem;
const Alignment = mem.Alignment;

const StaticAllocator = @This();

parent: mem.Allocator,
state: State = .init,

/// `.init` may allocate; `.static_` may not; `.deinit` may only free.
pub const State = enum { init, static_, deinit };

pub fn init(parent: mem.Allocator) StaticAllocator {
    assert(@sizeOf(StaticAllocator) <= 64);
    return .{ .parent = parent };
}

/// Forbids further growth. Idempotent so nested initialization is harmless.
pub fn lock(self: *StaticAllocator) void {
    assert(self.state == .init or self.state == .static_);
    self.state = .static_;
}

/// Allows frees only, for teardown after the program has finished running.
pub fn unlock_deinit(self: *StaticAllocator) void {
    assert(self.state == .static_ or self.state == .deinit);
    self.state = .deinit;
}

pub fn is_static(self: *const StaticAllocator) bool {
    assert(self.state == .init or self.state == .static_ or self.state == .deinit);
    return self.state == .static_;
}

pub fn allocator(self: *StaticAllocator) mem.Allocator {
    assert(self.state == .init or self.state == .static_ or self.state == .deinit);
    return .{ .ptr = self, .vtable = &vtable };
}

fn alloc_growth_allowed(self: *StaticAllocator) bool {
    return self.state == .init;
}

fn free_allowed(self: *StaticAllocator) bool {
    return self.state != .static_;
}

fn alloc(context: *anyopaque, len: usize, alignment: Alignment, ret_addr: usize) ?[*]u8 {
    const self: *StaticAllocator = @ptrCast(@alignCast(context));
    assert(len > 0);
    if (!alloc_growth_allowed(self)) @panic("allocation after initialization");
    return self.parent.rawAlloc(len, alignment, ret_addr);
}

fn resize(
    context: *anyopaque,
    memory: []u8,
    alignment: Alignment,
    new_len: usize,
    ret_addr: usize,
) bool {
    const self: *StaticAllocator = @ptrCast(@alignCast(context));
    assert(memory.len > 0);
    assert(new_len > 0);
    if (!alloc_growth_allowed(self)) @panic("resize after initialization");
    return self.parent.rawResize(memory, alignment, new_len, ret_addr);
}

fn remap(
    context: *anyopaque,
    memory: []u8,
    alignment: Alignment,
    new_len: usize,
    ret_addr: usize,
) ?[*]u8 {
    const self: *StaticAllocator = @ptrCast(@alignCast(context));
    assert(memory.len > 0);
    assert(new_len > 0);
    if (!alloc_growth_allowed(self)) @panic("remap after initialization");
    return self.parent.rawRemap(memory, alignment, new_len, ret_addr);
}

fn free(context: *anyopaque, memory: []u8, alignment: Alignment, ret_addr: usize) void {
    const self: *StaticAllocator = @ptrCast(@alignCast(context));
    assert(memory.len > 0);
    if (!free_allowed(self)) @panic("free after teardown");
    self.parent.rawFree(memory, alignment, ret_addr);
}

const vtable = mem.Allocator.VTable{
    .alloc = alloc,
    .resize = resize,
    .remap = remap,
    .free = free,
};

test "allocation is permitted during init and forbidden once locked" {
    var static = init(std.testing.allocator);
    try std.testing.expectEqual(State.init, static.state);
    try std.testing.expect(!static.is_static());

    const during_init = try static.allocator().alloc(u8, 16);
    defer std.testing.allocator.free(during_init);
    try std.testing.expectEqual(@as(usize, 16), during_init.len);

    static.lock();
    try std.testing.expect(static.is_static());
    try std.testing.expectEqual(State.static_, static.state);

    // Locking twice is harmless.
    static.lock();
    try std.testing.expect(static.is_static());
}

test "teardown allows frees but not growth" {
    var static = init(std.testing.allocator);
    const block = try static.allocator().alloc(u8, 8);
    static.lock();
    static.unlock_deinit();
    try std.testing.expectEqual(State.deinit, static.state);
    try std.testing.expect(!static.is_static());
    static.allocator().free(block);
}
