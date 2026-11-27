// SPDX-License-Identifier: Apache-2.0

//! Behaviour tests for `list.zig`, derived from `cobra_list.c`.
//!
//! The C is the specification: these tests replay its cases — an empty list, a
//! single element, both insertion ends, both removal ends, every element
//! removed while a scan is holding the chain, recycling, the double-free
//! report and the `-vv` statistics — and assert the state the C leaves behind,
//! not just the return values. They run against `engine_stubs.zig`, so the
//! records really are allocated, zeroed by `emalloc` or left as garbage by
//! `hmalloc`, by the allocator the C used.
//!
//! Two rules keep the tests honest:
//!
//! * Each test owns a worker index. The free chains and the statistics are
//!   module state that outlives a test — the C has the same statics — so
//!   isolation comes from the worker number rather than from a reset hook in
//!   production code.
//! * A token that will be popped or unlisted is obtained from the engine
//!   (`obtain_el`), never taken from the test's stack: `pop_*` and `unlist`
//!   put tokens on that worker's free chain, and a stack address there would be
//!   a dangling pointer the next test on that worker could pick up.

const std = @import("std");
const assert = std.debug.assert;
const list = @import("list.zig");
const types = @import("types.zig");
const stubs = @import("engine_stubs.zig");

const prim = types.prim;

fn text_of(literal: [:0]const u8) [*:0]u8 {
    return @constCast(literal.ptr);
}

fn token_of(text: [:0]const u8) prim {
    var token = std.mem.zeroes(prim);
    token.txt = text_of(text);
    token.typ = text_of(text);
    token.fnm = text_of("test.c");
    return token;
}

fn element(list_ptr: [*c]prim) ?*prim {
    return @ptrCast(list_ptr);
}

/// `count` tokens from the worker's engine, which is what the search does.
fn obtain(ix: c_int, count: usize, into: []*prim) void {
    assert(into.len >= count);
    for (into[0..count]) |*slot| slot.* = @ptrCast(list.obtain_el(ix));
}

/// The tokens of a list in list order, so a test can compare the whole chain.
fn collect(name: [*c]const u8, ix: c_int, into: *[8]*prim) []*prim {
    var count: usize = 0;
    var current = element(list.top(name, ix));
    while (current) |token| : (current = token.nxt) {
        assert(count < into.len);
        into[count] = token;
        count += 1;
    }
    assert(count == @as(usize, @intCast(list.llength(name, ix))));
    return into[0..count];
}

/// True when `list` still holds exactly `expected`, in order.
fn expect_order(name: [*c]const u8, ix: c_int, expected: []const *prim) !void {
    var seen: [8]*prim = undefined;
    const actual = collect(name, ix, &seen);
    try std.testing.expectEqual(expected.len, actual.len);
    for (expected, actual) |want, got| try std.testing.expectEqual(want, got);
}

test "empty: a list that was never opened answers empty" {
    stubs.reset();
    list.ini_lists();
    const ix = 0;
    const base = stubs.allocations().len;
    try std.testing.expectEqual(@as(?*prim, null), element(list.top("absent", ix)));
    try std.testing.expectEqual(@as(?*prim, null), element(list.bot("absent", ix)));
    try std.testing.expectEqual(@as(c_int, 0), list.llength("absent", ix));
    // Removing from a list that does not exist is a no-op, and so is removing
    // the list itself.
    list.pop_top("absent", ix);
    list.pop_bot("absent", ix);
    list.unlist("absent", ix);
    // A lookup, a removal and a dropped list never allocate.
    try std.testing.expectEqual(base, stubs.allocations().len);
    try std.testing.expectEqualStrings("", stubs.stdout_text());
    try std.testing.expectEqualStrings("", stubs.stderr_text());
}

test "single: one element is both ends and pops back to empty" {
    stubs.reset();
    list.ini_lists();
    const ix = 1;
    var tokens: [1]*prim = undefined;
    obtain(ix, 1, &tokens);
    const only = tokens[0];
    only.txt = text_of("one");
    list.add_top("single", only, ix);
    try std.testing.expectEqual(only, element(list.top("single", ix)));
    try std.testing.expectEqual(only, element(list.bot("single", ix)));
    try std.testing.expectEqual(@as(c_int, 1), list.llength("single", ix));
    try std.testing.expectEqual(@as(?*prim, null), only.nxt);
    try std.testing.expectEqual(@as(?*prim, null), only.prv);
    list.pop_top("single", ix);
    // The header stays on the chain, empty: only `unlist` unlinks it.
    try std.testing.expectEqual(@as(?*prim, null), element(list.top("single", ix)));
    try std.testing.expectEqual(@as(?*prim, null), element(list.bot("single", ix)));
    try std.testing.expectEqual(@as(c_int, 0), list.llength("single", ix));
    // Popping the emptied list again changes nothing.
    list.pop_top("single", ix);
    list.pop_bot("single", ix);
    try std.testing.expectEqual(@as(c_int, 0), list.llength("single", ix));
    // The popped token is the next token handed out for this worker.
    const recycled: *prim = @ptrCast(list.obtain_el(ix));
    try std.testing.expectEqual(only, recycled);
    try std.testing.expectEqual(@as(?*prim, null), recycled.nxt);
    try std.testing.expectEqual(@as(?*prim, null), recycled.prv);
}

test "append: add_bot keeps order, add_top reverses it, links agree" {
    stubs.reset();
    list.ini_lists();
    const ix = 2;
    var tokens: [3]prim = undefined;
    const names = [3][:0]const u8{ "a", "b", "c" };
    for (&tokens, names) |*token, name| {
        token.* = token_of(name);
        list.add_bot("order", token, ix);
    }
    try expect_order("order", ix, &.{ &tokens[0], &tokens[1], &tokens[2] });
    try std.testing.expectEqual(@as(c_int, 3), list.llength("order", ix));
    // Both directions agree along the whole chain.
    var current = element(list.bot("order", ix));
    var back: [8]*prim = undefined;
    var count: usize = 0;
    while (current) |token| : (current = token.prv) {
        back[count] = token;
        count += 1;
    }
    try std.testing.expectEqual(@as(usize, 3), count);
    try std.testing.expectEqual(&tokens[2], back[0]);
    try std.testing.expectEqual(&tokens[0], back[2]);
    // A front insert becomes the new head and does not disturb the tail.
    var front: prim = token_of("z");
    list.add_top("order", &front, ix);
    try std.testing.expectEqual(@as(?*prim, &front), element(list.top("order", ix)));
    try std.testing.expectEqual(@as(?*prim, &tokens[2]), element(list.bot("order", ix)));
    try std.testing.expectEqual(@as(c_int, 4), list.llength("order", ix));
    try expect_order("order", ix, &.{ &front, &tokens[0], &tokens[1], &tokens[2] });
}

test "pop ends: pop_bot peels from the tail, pop_top from the head" {
    stubs.reset();
    list.ini_lists();
    const ix = 3;
    var tokens: [3]*prim = undefined;
    obtain(ix, 3, &tokens);
    for (tokens, 0..) |token, index| {
        token.txt = text_of("p");
        token.seq = @intCast(index);
        list.add_bot("peel", token, ix);
    }
    list.pop_bot("peel", ix);
    try std.testing.expectEqual(@as(?*prim, tokens[1]), element(list.bot("peel", ix)));
    try std.testing.expectEqual(@as(c_int, 2), list.llength("peel", ix));
    try std.testing.expectEqual(@as(?*prim, null), tokens[1].nxt);
    list.pop_top("peel", ix);
    try std.testing.expectEqual(@as(?*prim, tokens[1]), element(list.top("peel", ix)));
    try std.testing.expectEqual(@as(?*prim, null), tokens[1].prv);
    try std.testing.expectEqual(@as(c_int, 1), list.llength("peel", ix));
    list.pop_top("peel", ix);
    try std.testing.expectEqual(@as(c_int, 0), list.llength("peel", ix));
    try std.testing.expectEqual(@as(?*prim, null), element(list.top("peel", ix)));
    try std.testing.expectEqual(@as(?*prim, null), element(list.bot("peel", ix)));
    list.pop_top("peel", ix);
    list.pop_bot("peel", ix);
    try std.testing.expectEqual(@as(c_int, 0), list.llength("peel", ix));
}

test "unlist: every member goes back to the free chain" {
    stubs.reset();
    list.ini_lists();
    const ix = 4;
    const base = stubs.allocations().len;
    var tokens: [3]*prim = undefined;
    obtain(ix, 3, &tokens);
    for (tokens) |token| list.add_bot("gone", token, ix);
    // Three tokens plus the header and its name copy.
    try std.testing.expectEqual(base + 5, stubs.allocations().len);
    list.unlist("gone", ix);
    try std.testing.expectEqual(@as(c_int, 0), list.llength("gone", ix));
    try std.testing.expectEqual(@as(?*prim, null), element(list.top("gone", ix)));
    // The free chain holds the three tokens, last first, so the next three
    // hand-outs are exactly those tokens and allocate nothing.
    var recycled: [3]*prim = undefined;
    obtain(ix, 3, &recycled);
    try std.testing.expectEqual(base + 5, stubs.allocations().len);
    for (recycled, 0..) |token, index| {
        try std.testing.expectEqual(tokens[2 - index], token);
        try std.testing.expectEqual(@as(?*prim, null), token.prv);
        try std.testing.expectEqual(@as(?*prim, null), token.nxt);
    }
}

test "removal during scan: the follower survives pop_top" {
    stubs.reset();
    list.ini_lists();
    const ix = 5;
    var tokens: [5]*prim = undefined;
    obtain(ix, 5, &tokens);
    for (tokens) |token| list.add_bot("scan", token, ix);
    // The classic pattern: remember `nxt` before the removal, because the
    // removal rewrites the token it takes off the list.
    var visited: [5]*prim = undefined;
    var count: usize = 0;
    var current = element(list.top("scan", ix));
    while (current) |token| {
        const next = token.nxt;
        list.pop_top("scan", ix);
        visited[count] = token;
        count += 1;
        current = next;
    }
    // Every token is visited once, in list order, and nothing is visited twice.
    try std.testing.expectEqual(@as(usize, 5), count);
    for (visited, tokens) |seen, expected| try std.testing.expectEqual(expected, seen);
    try std.testing.expectEqual(@as(c_int, 0), list.llength("scan", ix));
    // The same from the tail, following `prv`. A popped-out list still exists,
    // and `add_bot` on it is the reference defect documented in `list.zig`, so
    // the empty list is dropped before it is reopened.
    list.unlist("scan", ix);
    var recycled: [5]*prim = undefined;
    obtain(ix, 5, &recycled);
    for (recycled) |token| list.add_bot("scan", token, ix);
    var backwards: [5]*prim = undefined;
    count = 0;
    var tail = element(list.bot("scan", ix));
    while (tail) |token| {
        const previous = token.prv;
        list.pop_bot("scan", ix);
        backwards[count] = token;
        count += 1;
        tail = previous;
    }
    try std.testing.expectEqual(@as(usize, 5), count);
    // `recycled` arrived last-in-first-out from the free chain, so the reopened
    // list runs `t4..t0` and peels from the tail back to `t0..t4`.
    for (backwards, tokens) |seen, expected| try std.testing.expectEqual(expected, seen);
    try std.testing.expectEqual(@as(c_int, 0), list.llength("scan", ix));
    // A popped-out list can be reopened from the head, which the C guards.
    list.unlist("scan", ix);
    var reopened: prim = token_of("again");
    list.add_top("scan", &reopened, ix);
    try std.testing.expectEqual(@as(?*prim, &reopened), element(list.top("scan", ix)));
    try std.testing.expectEqual(@as(c_int, 1), list.llength("scan", ix));
    list.pop_top("scan", ix);
    list.unlist("scan", ix);
}

test "obtain_el: a fresh token is zeroed, mark included" {
    stubs.reset();
    list.ini_lists();
    const ix = 6;
    const base = stubs.allocations().len;
    const fresh: *prim = @ptrCast(list.obtain_el(ix));
    try std.testing.expectEqual(@as(c_int, 0), fresh.mark);
    try std.testing.expectEqual(@as(c_int, 0), fresh.lnr);
    try std.testing.expectEqual(@as(c_int, 0), fresh.seq);
    try std.testing.expectEqual(@as(c_short, 0), fresh.curly);
    const no_marks = std.mem.zeroes([4]c_short);
    try std.testing.expectEqualSlices(c_short, &no_marks, &fresh.mset);
    try std.testing.expectEqual(@as(?*prim, null), fresh.mbnd[0]);
    try std.testing.expectEqualStrings("", std.mem.span(fresh.txt.?));
    try std.testing.expectEqualStrings("", std.mem.span(fresh.typ.?));
    try std.testing.expectEqualStrings("", std.mem.span(fresh.fnm.?));
    // The three empty strings are one shared literal, as the C's assignment
    // chain produces.
    try std.testing.expectEqual(fresh.txt, fresh.typ);
    try std.testing.expectEqual(fresh.txt, fresh.fnm);
    // The fresh record came from `hmalloc` (which does not zero) and was
    // cleared here, through the caller tag the C used.
    const allocated = stubs.allocations();
    try std.testing.expectEqual(base + 1, allocated.len);
    try std.testing.expectEqual(@as(usize, @sizeOf(prim)), allocated[base].size);
    try std.testing.expectEqual(@as(c_int, 121), allocated[base].caller);
    try std.testing.expectEqual(@as(c_int, ix), allocated[base].worker);
}

test "recycling: mark and text survive, the links do not" {
    stubs.reset();
    list.ini_lists();
    const ix = 7;
    const base = stubs.allocations().len;
    const first: *prim = @ptrCast(list.obtain_el(ix));
    first.txt = text_of("kept");
    first.mark = 7;
    first.lnr = 42;
    list.release_el(first, ix);
    const again: *prim = @ptrCast(list.obtain_el(ix));
    try std.testing.expectEqual(first, again);
    // The C clears only `nxt`/`prv` on the recycle path: a caller that forgets
    // to overwrite `mark` keeps the old marking, and the port preserves that.
    try std.testing.expectEqual(@as(c_int, 7), again.mark);
    try std.testing.expectEqual(@as(c_int, 42), again.lnr);
    try std.testing.expectEqualStrings("kept", std.mem.span(again.txt.?));
    try std.testing.expectEqual(@as(?*prim, null), again.nxt);
    try std.testing.expectEqual(@as(?*prim, null), again.prv);
    // Recycling allocates nothing.
    try std.testing.expectEqual(base + 1, stubs.allocations().len);
}

test "double free: reported on stderr and dropped" {
    stubs.reset();
    list.ini_lists();
    const ix = 8;
    const base = stubs.allocations().len;
    const token: *prim = @ptrCast(list.obtain_el(ix));
    list.release_el(token, ix);
    list.release_el(token, ix);
    try std.testing.expectEqualStrings("list: double free of token\n", stubs.stderr_text());
    // The token is on the free chain once, so it is handed out once ...
    const once: *prim = @ptrCast(list.obtain_el(ix));
    try std.testing.expectEqual(token, once);
    // ... and the next hand-out is a new record from the heap.
    const second: *prim = @ptrCast(list.obtain_el(ix));
    try std.testing.expect(second != token);
    try std.testing.expectEqual(base + 2, stubs.allocations().len);
    list.release_el(once, ix);
    list.release_el(second, ix);
}

test "double free: a token pop_top already freed is reported" {
    stubs.reset();
    list.ini_lists();
    const ix = 9;
    var tokens: [1]*prim = undefined;
    obtain(ix, 1, &tokens);
    list.add_top("popped", tokens[0], ix);
    list.pop_top("popped", ix);
    // `release_el` on a token that `pop_top` already freed is the C's "double
    // free of token" case: the token is the head of the free chain.
    list.release_el(tokens[0], ix);
    try std.testing.expectEqualStrings("list: double free of token\n", stubs.stderr_text());
    try std.testing.expectEqual(@as(c_int, 0), list.llength("popped", ix));
}

test "workers: the same list name is per worker" {
    stubs.reset();
    list.ini_lists();
    const left_ix = 10;
    const right_ix = 11;
    var left: prim = token_of("l");
    var right: prim = token_of("r");
    list.add_bot("shared", &left, left_ix);
    list.add_bot("shared", &right, left_ix);
    list.add_bot("shared", &right, right_ix);
    try std.testing.expectEqual(@as(c_int, 2), list.llength("shared", left_ix));
    try std.testing.expectEqual(@as(c_int, 1), list.llength("shared", right_ix));
    try std.testing.expectEqual(@as(?*prim, &left), element(list.top("shared", left_ix)));
    try std.testing.expectEqual(@as(?*prim, &right), element(list.top("shared", right_ix)));
    list.unlist("shared", right_ix);
    try std.testing.expectEqual(@as(c_int, 0), list.llength("shared", right_ix));
    try std.testing.expectEqual(@as(c_int, 2), list.llength("shared", left_ix));
}

test "names: a prefix is a different list" {
    stubs.reset();
    list.ini_lists();
    const ix = 12;
    var tokens: [2]*prim = undefined;
    obtain(ix, 2, &tokens);
    list.add_bot("nm", tokens[0], ix);
    list.add_bot("nmx", tokens[1], ix);
    try std.testing.expectEqual(@as(c_int, 1), list.llength("nm", ix));
    try std.testing.expectEqual(@as(c_int, 1), list.llength("nmx", ix));
    try std.testing.expectEqual(@as(?*prim, tokens[0]), element(list.top("nm", ix)));
    try std.testing.expectEqual(@as(?*prim, tokens[1]), element(list.top("nmx", ix)));
    // Removing one list keeps the other one reachable: the header chain is
    // unlinked in the middle as well as at the head.
    list.unlist("nm", ix);
    try std.testing.expectEqual(@as(c_int, 0), list.llength("nm", ix));
    try std.testing.expectEqual(@as(c_int, 1), list.llength("nmx", ix));
    var third: prim = token_of("3");
    list.add_bot("nm", &third, ix);
    try std.testing.expectEqual(@as(?*prim, &third), element(list.top("nm", ix)));
    try std.testing.expectEqual(@as(?*prim, tokens[1]), element(list.top("nmx", ix)));
}

test "header recycling: a dropped list is reused, name and members replaced" {
    stubs.reset();
    list.ini_lists();
    const ix = 13;
    var tokens: [1]*prim = undefined;
    obtain(ix, 1, &tokens);
    list.add_bot("cycle", tokens[0], ix);
    const before = stubs.allocations().len;
    list.unlist("cycle", ix);
    var second: prim = token_of("second");
    list.add_bot("fresh", &second, ix);
    // One allocation: the name copy. The header came from the free chain.
    const allocated = stubs.allocations();
    try std.testing.expectEqual(before + 1, allocated.len);
    try std.testing.expectEqual(@as(usize, "fresh".len + 1), allocated[before].size);
    try std.testing.expectEqual(@as(c_int, 123), allocated[before].caller);
    try std.testing.expectEqual(@as(?*prim, &second), element(list.top("fresh", ix)));
    try std.testing.expectEqual(@as(?*prim, null), element(list.top("cycle", ix)));
}

/// The three numbers `list_stats` prints.
const statistics = struct { allocated: c_int, freed: c_int, recycled: c_int };

fn read_statistics() statistics {
    var fields = std.mem.tokenizeAny(u8, stubs.stdout_text(), " :,\n");
    var numbers: [3]c_int = undefined;
    var count: usize = 0;
    while (fields.next()) |field| {
        const number = std.fmt.parseInt(c_int, field, 10) catch continue;
        assert(count < numbers.len);
        numbers[count] = number;
        count += 1;
    }
    assert(count == numbers.len);
    return .{ .allocated = numbers[0], .freed = numbers[1], .recycled = numbers[2] };
}

test "statistics: silent below -vv, and the counters move as the C's do" {
    stubs.reset();
    list.ini_lists();
    const ix = 14;
    list.list_stats();
    try std.testing.expectEqualStrings("", stubs.stdout_text());
    stubs.verbose = 1;
    list.list_stats();
    try std.testing.expectEqualStrings("", stubs.stdout_text());
    stubs.verbose = 2;
    list.list_stats();
    const before = read_statistics();
    try std.testing.expect(std.mem.startsWith(u8, stubs.stdout_text(), "nalloc: "));
    // Two fresh tokens, both freed by `unlist`, one of them handed out again.
    stubs.reset();
    stubs.verbose = 2;
    var tokens: [2]*prim = undefined;
    obtain(ix, 2, &tokens);
    list.add_bot("stats", tokens[0], ix);
    list.add_bot("stats", tokens[1], ix);
    list.unlist("stats", ix);
    const recycled: *prim = @ptrCast(list.obtain_el(ix));
    list.release_el(recycled, ix);
    list.list_stats();
    const after = read_statistics();
    try std.testing.expectEqual(@as(c_int, 2), after.allocated - before.allocated);
    try std.testing.expectEqual(@as(c_int, 3), after.freed - before.freed);
    try std.testing.expectEqual(@as(c_int, 1), after.recycled - before.recycled);
}
