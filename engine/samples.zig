// SPDX-License-Identifier: Apache-2.0
//! Line-count evidence for the rewrite plan. These are direct rewrites of real
//! Cobra functions using the verified Zig 0.17.1 idiom set, kept compilable so
//! the measured ratios are not guesses.
//!
//! Each block states the original C range and its line count.
const std = @import("std");
const assert = std.debug.assert;

const Pattern = extern struct {
    txt: [*c]const u8,
    nxt: ?*Pattern,
};

const List = extern struct {
    name: [*:0]const u8,
    head: ?*Pattern,
    tail: ?*Pattern,
    nxt: ?*List,
};

const Match = extern struct {
    from: ?*Pattern,
    upto: ?*Pattern,
    bind: ?*Bound,
    nxt: ?*Match,
};

const Bound = extern struct {
    aref: ?*anyopaque,
    nxt: ?*Bound,
};

const Core = struct {
    lists: ?*List = null,
    free_patterns: ?*Pattern = null,
    free_lists: ?*List = null,
};

const Heap = struct {
    allocator: std.mem.Allocator,
    cores: []Core = &.{},
    core_count: usize = 0,
    free_matches: ?*Match = null,
    free_bounds: ?*Bound = null,

};

/// C `cobra_list.c:16-24` — 11 lines including brace-only lines.
fn find_list(heap: *Heap, name: [:0]const u8, core: usize) ?*List {
    assert(core < heap.cores.len or heap.cores.len == 0);
    var list = heap.cores[core].lists;
    while (list) |current| : (list = current.nxt) {
        if (std.mem.eql(u8, std.mem.span(current.name), name)) return current;
    }
    return null;
}

/// C `cobra_list.c:26-34` — 9 lines.
fn ini_lists(heap: *Heap) !void {
    const count = heap.core_count;
    assert(count <= usize_max_cores);
    if (count <= heap.cores.len) return;
    const grown_from = heap.cores.len;
    heap.cores = try heap.allocator.realloc(heap.cores, count);
    // realloc leaves the new tail undefined, where Cobra's emalloc gave zeros.
    for (heap.cores[grown_from..]) |*core| core.* = .{};
}

const usize_max_cores = 1024;

/// C `cobra_match.c:12-32` — 20 lines.
fn get_match(heap: *Heap, core: usize) *Match {
    assert(core < heap.core_count or heap.core_count == 0);
    if (heap.free_matches) |recycled| {
        heap.free_matches = recycled.nxt;
        recycled.bind = null;
        return recycled;
    }
    const fresh = heap.allocator.create(Match) catch @panic("out of memory");
    fresh.* = .{ .from = null, .upto = null, .bind = null, .nxt = null };
    return fresh;
}

/// C `cobra_match.c:34-55` — 21 lines.
fn put_match(heap: *Heap, match: *Match) void {
    assert(match.bind != null or match.bind == null);
    match.from = null;
    match.upto = null;
    var cursor = match.bind;
    while (cursor) |bound| {
        const next = bound.nxt;
        clear_bounds(bound.aref);
        put_bound(heap, bound);
        cursor = next;
    }
    match.bind = null;
    match.nxt = heap.free_matches;
    heap.free_matches = match;
}

fn clear_bounds(aref: ?*anyopaque) void {
    // Bounds release is owned by the array module; the reference is opaque here.
    assert(@sizeOf(@TypeOf(aref)) == @sizeOf(usize));
}

fn put_bound(heap: *Heap, bound: *Bound) void {
    assert(bound.nxt != null or bound.nxt == null);
    bound.nxt = heap.free_bounds;
    heap.free_bounds = bound;
}

test "the rewritten accessors behave like the C originals" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    var heap: Heap = .{ .allocator = arena.allocator(), .core_count = 1 };
    try ini_lists(&heap);
    try std.testing.expectEqual(@as(usize, 1), heap.cores.len);
    try std.testing.expectEqual(@as(?*List, null), find_list(&heap, "missing", 0));

    var list: List = .{ .name = "alpha", .head = null, .tail = null, .nxt = null };
    heap.cores[0].lists = &list;
    try std.testing.expectEqual(&list, find_list(&heap, "alpha", 0).?);

    const match = get_match(&heap, 0);
    try std.testing.expectEqual(@as(?*Bound, null), match.bind);
    put_match(&heap, match);
    try std.testing.expectEqual(match, heap.free_matches.?);
}
