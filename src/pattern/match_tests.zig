// SPDX-License-Identifier: Apache-2.0

//! Behaviour tests for `match.zig`, derived from `cobra_match.c`.
//!
//! The C is the specification: these tests replay its cases — a match with and
//! without bindings, the per-worker chain of a parallel search, releasing a
//! match back to the free chain, the bounds of the tokens it holds, the
//! self-linked binding the C reports as an internal error, the named-set
//! deduplication of `add_pattern`, and both streaming output formats — and
//! assert the records and the bytes the C leaves behind.
//!
//! Worker indices start at 16 so the list tests (which own 0..14 and their
//! per-worker free chains) never meet these tests.

const std = @import("std");
const assert = std.debug.assert;
// The module is `matcher` because `match` is also the record type below.
const matcher = @import("match.zig");
const types = @import("types.zig");
const stubs = @import("engine_stubs.zig");

const prim = types.prim;
const match_record = types.match;
const bound = types.bound;
const store = types.store;

fn token_of(text: [:0]const u8, file: [:0]const u8, line: c_int) prim {
    var token = std.mem.zeroes(prim);
    token.txt = @constCast(text.ptr);
    token.fnm = @constCast(file.ptr);
    token.lnr = line;
    return token;
}

fn store_of(reference: *prim) store {
    var entry = std.mem.zeroes(store);
    entry.bdef = reference;
    entry.ref = reference;
    entry.aref = reference;
    return entry;
}

fn recorded() *match_record {
    return stubs.matches orelse @panic("no match recorded");
}

fn binding_count(record: *match_record) usize {
    var count: usize = 0;
    var entry = record.bind;
    while (entry) |binding| : (entry = binding.nxt) {
        count += 1;
        assert(count <= 8);
    }
    return count;
}

test "add_match: one binding per store, pushed in reverse store order" {
    stubs.reset();
    const ix = 16;
    var from = token_of("a", "t.c", 3);
    var upto = token_of("b", "t.c", 4);
    var stores = [2]store{ store_of(&from), store_of(&upto) };
    stores[0].nxt = &stores[1];
    const counter = stubs.p_matched;
    const base = stubs.allocations().len;
    matcher.add_match(&from, &upto, &stores, 0, ix);
    try std.testing.expectEqual(counter + 1, stubs.p_matched);
    const record = recorded();
    try std.testing.expectEqual(@as(?*prim, &from), record.from);
    try std.testing.expectEqual(@as(?*prim, &upto), record.upto);
    try std.testing.expectEqual(@as(usize, 2), binding_count(record));
    // `add_match` pushes each binding onto the head of the chain, so the last
    // store is the first binding.
    try std.testing.expectEqual(@as(?*prim, &upto), record.bind.?.ref);
    try std.testing.expectEqual(@as(?*prim, &from), record.bind.?.nxt.?.ref);
    try std.testing.expectEqual(@as(?*prim, &upto), record.bind.?.aref);
    try std.testing.expectEqual(@as(?*prim, &upto), record.bind.?.bdef);
    try std.testing.expectEqual(@as(?*prim, &from), record.bind.?.nxt.?.aref);
    try std.testing.expectEqual(@as(usize, 2), stubs.bounds_acquired);
    try std.testing.expectEqual(@as(usize, 0), stubs.bounds_released);
    // The record came from the worker heap with the C's caller tag.
    const allocated = stubs.allocations();
    try std.testing.expectEqual(base + 1, allocated.len);
    try std.testing.expectEqual(@as(usize, @sizeOf(match_record)), allocated[base].size);
    try std.testing.expectEqual(@as(c_int, 105), allocated[base].caller);
    try std.testing.expectEqual(@as(?*match_record, null), record.nxt);
    try std.testing.expectEqualStrings("", stubs.stdout_text());
}

test "add_match: no stores leaves an empty binding chain" {
    stubs.reset();
    const ix = 17;
    var from = token_of("a", "t.c", 1);
    var upto = token_of("b", "t.c", 2);
    matcher.add_match(&from, &upto, null, 0, ix);
    const record = recorded();
    try std.testing.expectEqual(@as(?*bound, null), record.bind);
    try std.testing.expectEqual(@as(usize, 0), stubs.bounds_acquired);
    try std.testing.expectEqual(@as(c_int, 1), stubs.p_matched);
}

test "put_match: releases every binding and recycles the record" {
    stubs.reset();
    const ix = 18;
    var from = token_of("a", "t.c", 1);
    var upto = token_of("b", "t.c", 2);
    var stores = [2]store{ store_of(&from), store_of(&upto) };
    stores[0].nxt = &stores[1];
    matcher.add_match(&from, &upto, &stores, 0, ix);
    const record = recorded();
    const first_binding = record.bind.?;
    const second_binding = first_binding.nxt.?;
    matcher.put_match(@ptrCast(record));
    try std.testing.expectEqual(@as(usize, 2), stubs.bounds_released);
    try std.testing.expectEqual(@as(?*prim, null), record.from);
    try std.testing.expectEqual(@as(?*prim, null), record.upto);
    try std.testing.expectEqual(@as(?*bound, null), record.bind);
    try std.testing.expectEqual(@as(?*match_record, null), record.nxt);
    // The next match reuses the record and both bindings: no allocation.
    const base = stubs.allocations().len;
    matcher.add_match(&from, &upto, &stores, 0, ix);
    try std.testing.expectEqual(record, recorded());
    const reused_head = recorded().bind.?;
    const reused_tail = reused_head.nxt.?;
    const same_pair = (reused_head == first_binding and reused_tail == second_binding) or
        (reused_head == second_binding and reused_tail == first_binding);
    try std.testing.expect(same_pair);
    try std.testing.expectEqual(base, stubs.allocations().len);
    // The reused record has to be filled in again, which `add_match` does.
    try std.testing.expectEqual(@as(?*prim, &from), recorded().from);
    try std.testing.expectEqual(@as(?*prim, &upto), recorded().upto);
}

test "put_match: clears the bound chain of every aref token" {
    stubs.reset();
    const ix = 19;
    var from = token_of("a", "t.c", 1);
    var upto = token_of("b", "t.c", 2);
    var deeper = token_of("c", "t.c", 3);
    from.bound = &deeper;
    deeper.bound = null;
    var stores = [1]store{store_of(&from)};
    matcher.add_match(&from, &upto, &stores, 0, ix);
    const record = recorded();
    const cleared_before = stubs.bounds_cleared;
    matcher.put_match(@ptrCast(record));
    try std.testing.expectEqual(@as(?*prim, null), from.bound);
    try std.testing.expectEqual(cleared_before + 2, stubs.bounds_cleared);
}

test "put_match: a self-linked binding is reported and the walk stops" {
    stubs.reset();
    const ix = 20;
    var from = token_of("a", "t.c", 1);
    var upto = token_of("b", "t.c", 2);
    var stores = [1]store{store_of(&from)};
    matcher.add_match(&from, &upto, &stores, 0, ix);
    const record = recorded();
    const binding = record.bind.?;
    binding.nxt = binding;
    matcher.put_match(@ptrCast(record));
    try std.testing.expectEqualStrings("internal error: put_match\n", stubs.stderr_text());
    try std.testing.expectEqual(@as(usize, 1), stubs.bounds_released);
    try std.testing.expectEqual(@as(?*bound, null), record.bind);
}

test "add_match: parallel results go to the worker's own chain" {
    stubs.reset();
    const ix = 21;
    var workers: [stubs.workers]types.thread_local = undefined;
    for (&workers) |*worker| worker.* = std.mem.zeroes(types.thread_local);
    stubs.thrl = &workers;
    var from = token_of("a", "t.c", 1);
    var upto = token_of("b", "t.c", 2);
    matcher.add_match(&from, &upto, null, 1, ix);
    try std.testing.expectEqual(@as(?*match_record, null), stubs.matches);
    const first: *match_record = @ptrCast(workers[ix].t_matches.?);
    try std.testing.expectEqual(@as(?*prim, &from), first.from);
    matcher.add_match(&from, &upto, null, 1, ix);
    const second: *match_record = @ptrCast(workers[ix].t_matches.?);
    try std.testing.expect(second != first);
    try std.testing.expectEqual(@as(?*match_record, first), second.nxt);
    // The other workers are untouched.
    try std.testing.expectEqual(@as(?*match_record, null), workers[ix - 1].t_matches);
    try std.testing.expectEqual(@as(?*match_record, null), workers[ix + 1].t_matches);
}

test "add_match: takes the worker lock only when the caller holds none" {
    stubs.reset();
    const ix = 22;
    var from = token_of("a", "t.c", 1);
    var upto = token_of("b", "t.c", 2);
    matcher.add_match(&from, &upto, null, 0, ix);
    try std.testing.expectEqual(@as(usize, 1), stubs.locks_taken);
    try std.testing.expectEqual(@as(usize, 1), stubs.unlocks_taken);
    try std.testing.expect(!stubs.worker_held(ix));
    // A caller that already holds the lock must not be locked twice: the fake
    // turns a nested lock into a failure, as the C semaphore would deadlock.
    stubs.do_lock(ix, 0);
    matcher.add_match(&from, &upto, null, 0, ix);
    try std.testing.expectEqual(@as(usize, 2), stubs.locks_taken);
    try std.testing.expectEqual(@as(usize, 1), stubs.unlocks_taken);
    stubs.do_unlock(ix, 0);
}

test "add_match: Ncore 1 takes the global heap, as Emalloc did" {
    stubs.reset();
    const original = stubs.Ncore;
    stubs.Ncore = 1;
    defer stubs.Ncore = original;
    var from = token_of("a", "t.c", 1);
    var upto = token_of("b", "t.c", 2);
    const base = stubs.allocations().len;
    matcher.add_match(&from, &upto, null, 0, 0);
    const allocated = stubs.allocations();
    try std.testing.expectEqual(base + 1, allocated.len);
    try std.testing.expectEqual(@as(c_int, 105), allocated[base].caller);
    try std.testing.expectEqual(@as(c_int, -1), allocated[base].worker);
}

test "add_pattern: opens the set, copies the message, restores the chain" {
    stubs.reset();
    const ix = 23;
    var from = token_of("a", "t.c", 1);
    var upto = token_of("b", "t.c", 2);
    const counter = stubs.p_matched;
    const base = stubs.allocations().len;
    matcher.add_pattern("SET", "the message", &from, &upto, ix);
    // `add_pattern` counts the match itself and the `add_match` it calls counts
    // it again, exactly as the C does.
    try std.testing.expectEqual(counter + 2, stubs.p_matched);
    try std.testing.expect(stubs.namedset != null);
    const set = stubs.namedset.?;
    try std.testing.expectEqualStrings("SET", std.mem.span(set.nm.?));
    try std.testing.expect(set.m != null);
    const entry = set.m.?;
    try std.testing.expectEqual(@as(?*prim, &from), entry.from);
    try std.testing.expectEqual(@as(?*prim, &upto), entry.upto);
    try std.testing.expectEqualStrings("the message", std.mem.span(entry.msg.?));
    try std.testing.expectEqual(@as(?*match_record, null), entry.nxt);
    try std.testing.expectEqual(@as(?*prim, null), set.cloned);
    // The C saves and restores `matches` around the call.
    try std.testing.expectEqual(@as(?*match_record, null), stubs.matches);
    // The message is a fresh copy with the C's caller tag.
    const allocated = stubs.allocations();
    try std.testing.expectEqual(base + 2, allocated.len);
    try std.testing.expectEqual(@as(c_int, 105), allocated[base].caller);
    try std.testing.expectEqual(@as(usize, "the message".len + 1), allocated[base + 1].size);
    try std.testing.expectEqual(@as(c_int, 107), allocated[base + 1].caller);
    try std.testing.expectEqual(@as(usize, 1), stubs.locks_taken);
    try std.testing.expectEqual(@as(usize, 1), stubs.unlocks_taken);
}

test "add_pattern: the same token range is recorded once" {
    stubs.reset();
    const ix = 24;
    var from = token_of("a", "t.c", 1);
    var upto = token_of("b", "t.c", 2);
    matcher.add_pattern("SET", "first", &from, &upto, ix);
    const set = stubs.namedset.?;
    const first = set.m.?;
    const counter = stubs.p_matched;
    const base = stubs.allocations().len;
    matcher.add_pattern("SET", "second", &from, &upto, ix);
    try std.testing.expectEqual(first, set.m.?);
    try std.testing.expectEqual(@as(?*match_record, null), first.nxt);
    try std.testing.expectEqualStrings("first", std.mem.span(first.msg.?));
    try std.testing.expectEqual(counter, stubs.p_matched);
    try std.testing.expectEqual(base, stubs.allocations().len);
    try std.testing.expectEqual(@as(usize, 2), stubs.locks_taken);
    try std.testing.expectEqual(@as(usize, 2), stubs.unlocks_taken);
}

test "add_pattern: a new range is pushed onto the set's chain" {
    stubs.reset();
    const ix = 25;
    var from = token_of("a", "t.c", 1);
    var upto = token_of("b", "t.c", 2);
    var later = token_of("c", "t.c", 5);
    matcher.add_pattern("SET", "first", &from, &upto, ix);
    const set = stubs.namedset.?;
    const first = set.m.?;
    matcher.add_pattern("SET", "second", &from, &later, ix);
    const second = set.m.?;
    try std.testing.expect(second != first);
    try std.testing.expectEqual(@as(?*match_record, first), second.nxt);
    try std.testing.expectEqual(@as(?*prim, &later), second.upto);
    try std.testing.expectEqualStrings("second", std.mem.span(second.msg.?));
    // Both `add_pattern` and the `add_match` it calls count the match, as the
    // C does.
    const counted = stubs.p_matched;
    try std.testing.expectEqual(@as(c_int, 4), counted);
}

test "add_pattern: a null message keeps an unlabelled match" {
    stubs.reset();
    const ix = 26;
    var from = token_of("a", "t.c", 1);
    var upto = token_of("b", "t.c", 2);
    matcher.add_pattern("SET", null, &from, &upto, ix);
    const entry = stubs.namedset.?.m.?;
    try std.testing.expectEqual(@as(?[*:0]u8, null), entry.msg);
    // The ambient chain survives: `matches` is restored, not left as the
    // newly created record.
    stubs.reset();
    var ambient = token_of("x", "t.c", 9);
    var upto_ambient = token_of("y", "t.c", 10);
    matcher.add_match(&ambient, &upto_ambient, null, 0, ix);
    const saved = recorded();
    matcher.add_pattern("OTHER", "m", &from, &upto, ix);
    try std.testing.expectEqual(saved, recorded());
    try std.testing.expectEqual(@as(?*match_record, null), stubs.namedset.?.m.?.nxt);
}

test "streaming: plain output prints the covered tokens with line prefixes" {
    stubs.reset();
    stubs.stream = 1;
    const ix = 27;
    var tokens = [3]prim{
        token_of("int", "t.c", 7),
        token_of("x", "t.c", 7),
        token_of(";", "t.c", 7),
    };
    // A match spans a run of the token stream, so the tokens are linked: the
    // printer follows `nxt` from `from` to `upto`.
    tokens[0].nxt = &tokens[1];
    tokens[1].nxt = &tokens[2];
    matcher.add_match(&tokens[0], &tokens[2], null, 0, ix);
    try std.testing.expectEqualStrings("stdin:7: int x ; \n", stubs.stdout_text());
    // The C prints the token first and then, when the line changed, the prefix
    // of the new line, so a token that starts a line closes the previous one.
    stubs.reset();
    stubs.stream = 1;
    tokens[1].lnr = 8;
    tokens[2].lnr = 8;
    matcher.add_match(&tokens[0], &tokens[2], null, 0, ix);
    try std.testing.expectEqualStrings("stdin:7: int x \nstdin:8: ; \n", stubs.stdout_text());
    // The C compares line numbers for inequality, not for increase, so a token
    // whose line number goes backwards starts a new prefix too.
    stubs.reset();
    stubs.stream = 1;
    tokens[2].lnr = 7;
    matcher.add_match(&tokens[0], &tokens[2], null, 0, ix);
    try std.testing.expectEqualStrings(
        "stdin:7: int x \nstdin:8: ; \nstdin:7: \n",
        stubs.stdout_text(),
    );
    // The record is still kept: streaming prints, it does not suppress.
    try std.testing.expectEqual(@as(c_int, 1), stubs.p_matched);
    try std.testing.expect(stubs.matches != null);
}

test "streaming: without -stream nothing is printed" {
    stubs.reset();
    const ix = 28;
    var from = token_of("a", "t.c", 1);
    var upto = token_of("b", "t.c", 2);
    matcher.add_match(&from, &upto, null, 0, ix);
    try std.testing.expectEqualStrings("", stubs.stdout_text());
    try std.testing.expectEqual(@as(c_int, 0), stubs.nr_json);
}

test "streaming: JSON mode frames the match and formats the range" {
    stubs.reset();
    stubs.stream = 1;
    stubs.json_format = 1;
    stubs.glob_te = @constCast("te");
    const ix = 29;
    var from = token_of("a", "t.c", 5);
    var upto = token_of("b", "t.c", 5);
    var stores = [2]store{ store_of(&from), store_of(&upto) };
    stores[0].nxt = &stores[1];
    matcher.add_match(&from, &upto, &stores, 0, ix);
    try std.testing.expectEqualStrings("[ {\n}", stubs.stdout_text());
    try std.testing.expectEqual(@as(c_int, 1), stubs.nr_json);
    const calls = stubs.json_calls();
    try std.testing.expectEqual(@as(usize, 1), calls.len);
    try std.testing.expectEqualStrings("Stream", std.mem.sliceTo(&calls[0].name, 0));
    try std.testing.expectEqualStrings("te", std.mem.sliceTo(&calls[0].mode, 0));
    try std.testing.expectEqualStrings("lines 5..5", std.mem.sliceTo(&calls[0].message, 0));
    try std.testing.expectEqual(@as(?*prim, &from), calls[0].from);
    try std.testing.expectEqual(@as(?*prim, &upto), calls[0].upto);
    try std.testing.expectEqual(@as(c_int, 1), calls[0].flag);
    // The bound variables are collected for the JSON writer.
    try std.testing.expectEqualStrings("a, b", std.mem.sliceTo(&stubs.bvars, 0));
    // A second match continues the array.
    matcher.add_match(&from, &upto, null, 0, ix);
    try std.testing.expectEqualStrings("[ {\n}, {\n}", stubs.stdout_text());
}

test "streaming: two files spell both file names in the message" {
    stubs.reset();
    stubs.stream = 1;
    stubs.json_format = 1;
    const ix = 30;
    var from = token_of("a", "a.c", 3);
    var upto = token_of("b", "b.c", 9);
    matcher.add_match(&from, &upto, null, 0, ix);
    const calls = stubs.json_calls();
    try std.testing.expectEqualStrings("lines a.c:3..b.c:9", std.mem.sliceTo(&calls[0].message, 0));
    // A missing start token prints line zero, as the C's ternary does.
    stubs.reset();
    stubs.stream = 1;
    stubs.json_format = 1;
    matcher.add_match(null, &upto, null, 0, ix);
    const null_calls = stubs.json_calls();
    try std.testing.expectEqualStrings("lines 0:9", std.mem.sliceTo(&null_calls[0].message, 0));
    try std.testing.expectEqual(@as(?*prim, null), null_calls[0].from);
}

test "streaming: -verbose prints the bound variables and stops at a gap" {
    stubs.reset();
    stubs.stream = 1;
    stubs.verbose = 1;
    const ix = 31;
    var from = token_of("a", "t.c", 1);
    var upto = token_of("b", "t.c", 1);
    from.nxt = &upto;
    var stores = [2]store{ store_of(&from), store_of(&upto) };
    stores[0].nxt = &stores[1];
    stores[1].ref = null;
    matcher.add_match(&from, &upto, &stores, 0, ix);
    try std.testing.expectEqualStrings(
        "stdin:1: a b \nbound variables matched : a \n",
        stubs.stdout_text(),
    );
    // Without `verbose` the extra line is absent.
    stubs.reset();
    stubs.stream = 1;
    matcher.add_match(&from, &upto, &stores, 0, ix);
    try std.testing.expectEqualStrings("stdin:1: a b \n", stubs.stdout_text());
}

test "streaming: a track file receives the output instead of stdout" {
    stubs.reset();
    stubs.stream = 1;
    const ix = 35;
    var marker: u8 = 0;
    stubs.track_fd = @ptrCast(&marker);
    var from = token_of("a", "t.c", 2);
    var upto = token_of("b", "t.c", 2);
    from.nxt = &upto;
    matcher.add_match(&from, &upto, null, 0, ix);
    try std.testing.expectEqualStrings("", stubs.stdout_text());
    try std.testing.expectEqualStrings("stdin:2: a b \n", stubs.track_text());
    stubs.track_fd = null;
}
