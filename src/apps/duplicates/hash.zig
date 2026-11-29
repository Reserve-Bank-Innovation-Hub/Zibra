// SPDX-License-Identifier: Apache-2.0

//! Pass 1 of `zibra-duplicates`: the rolling hash of `N`-token windows.
//!
//! `collect_matches` keeps the last `N` token texts in a ring and, once the
//! ring is full, hashes it backwards from the newest token into one `u64` and
//! records the window's end token under that value. `setref` looks the value up
//! in the fragment table; a second, third, … window with the same value is a
//! candidate duplicate. `extend_matches` then grows every candidate as far as
//! the tokens agree and leaves the match length in the ending token's `mark`
//! and the start of the other copy in its `bound`.
//!
//! The two hash routines carry C static state (`h` and the saved first
//! character `t`), which is why they are one context here: `hash2_cum` is
//! called `N` times per window, in order, and only the call with `seq == 0`
//! resets the accumulator. The bit split into bucket index and remainder is
//! `limits.fragment_bucket_bits`, the C's own 26.

const std = @import("std");
const assert = std.debug.assert;
const token = @import("zibra_checkers").token;
const limits = @import("zibra_checkers").limits;
const state = @import("state.zig");
const c_stdio = @import("zibra_compat").stdio;

extern fn emalloc(size: usize, caller: c_int) ?*anyopaque;
extern fn fprintf(stream: ?*anyopaque, format: [*c]const u8, ...) c_int;
extern var verbose: c_int;

/// `hash2_cum`'s statics: the accumulator and the window's first character.
var cumulative: u64 = 0;
var first_char: u8 = 0;

/// Reserves `word[N]` and `frag[H_SIZE]` with the C's own sizes and caller ids,
/// so a refused request is refused from the same call with the same message.
pub fn reserve_tables() void {
    assert(limits.fragment_buckets > 0);
    assert(@sizeOf(state.NodeIndex) == 8);
    // The C's `emalloc(N * sizeof(char *))` converts its `int` to `size_t`: a
    // zero request is the heap's "zero size requested" exit and a negative one
    // is a huge request the heap refuses. Both leave `words` null, and the
    // first write into it is the C's crash.
    const n: usize = @bitCast(@as(isize, state.min_length));
    state.words = @ptrCast(@alignCast(emalloc(n *% @sizeOf([*c]u8), 12)));
    const bucket_bytes = limits.fragment_buckets * @sizeOf(state.NodeIndex);
    // `emalloc` clears the block and the empty bucket is zero (`no_node`), so
    // the table needs no second pass — the C's `memset` in `emalloc` is the
    // same one.
    const buckets: ?[*]u8 = @ptrCast(emalloc(bucket_bytes, 13));
    state.fragments = @ptrCast(@alignCast(buckets));
}

/// Reserves the three node pools, one node per token.
pub fn reserve_nodes() void {
    assert(state.ref_pool == null);
    assert(state.fragment_pool == null);
    const capacity: usize = state.pool_capacity() + 1;
    const refs: ?[*]u8 = @ptrCast(emalloc(capacity * @sizeOf(state.RefList), 9));
    state.ref_pool = @ptrCast(@alignCast(refs));
    const fragment_bytes = capacity * @sizeOf(state.Fragment);
    const nodes: ?[*]u8 = @ptrCast(emalloc(fragment_bytes, 10));
    state.fragment_pool = @ptrCast(@alignCast(nodes));
    const cref_bytes = capacity * @sizeOf(state.CRef);
    const found: ?[*]u8 = @ptrCast(emalloc(cref_bytes, 8));
    state.cref_pool = @ptrCast(@alignCast(found));
}

/// `collect_matches`: hash every `N`-token window and record its end token.
pub fn collect_matches() void {
    // `dup_init` has already exited for a non-positive length.
    assert(state.min_length > 0);
    assert(c_stdio.stderr() != null);
    if (verbose != 0) _ = fprintf(c_stdio.stderr(), "Step 1\n");
    const n: usize = @intCast(state.min_length);
    const words = state.words orelse token.die_like_c();
    var index: usize = 0;
    var startup: c_int = 0;
    token.cur = token.prim;
    while (token.step()) {
        words[index] = token.text();
        index = (index + 1) % n;
        if (startup < state.min_length) {
            startup += 1;
            continue;
        }
        setref(hashword(index, words, n), token.at() orelse token.die_like_c());
    }
}

/// `hashword(ix)`: the cumulative hash of the `N` words that end at `ix`.
fn hashword(start: usize, words: [*][*c]const u8, n: usize) u64 {
    assert(n > 0);
    assert(start < n);
    var value: u64 = 0;
    var index = start;
    var round: usize = 0;
    while (round < n) : (round += 1) {
        value = hash2_cum(words[index], @intFromBool(round != 0));
        index = (index + n - 1) % n;
    }
    return value;
}

/// `hash2_cum(s, seq)`: `seq == 0` starts a new window, anything else continues
/// it with a space separator.
fn hash2_cum(text: [*c]const u8, seq: c_int) u64 {
    assert(text != null);
    assert(seq == 0 or seq == 1);
    var at = text;
    if (seq == 0) {
        first_char = at[0];
        at += 1;
        cumulative = 0x88888EEF ^ (0x88888EEF << 31);
    } else {
        cumulative ^= ((cumulative << 7) ^ (cumulative >> 57)) +% ' ';
    }
    while (at[0] != 0) : (at += 1) {
        cumulative ^= ((cumulative << 7) ^ (cumulative >> 57)) +% at[0];
    }
    return ((cumulative << 7) ^ (cumulative >> 57)) ^ first_char;
}

/// `setref(val, r)`: add the window ending at `end` to its bucket.
fn setref(value: u64, end: *token.Prim) void {
    assert(@intFromPtr(end) != 0);
    assert(limits.fragment_mask == limits.fragment_buckets - 1);
    const buckets = state.fragments orelse token.die_like_c();
    const head: usize = @intCast(value & limits.fragment_mask);
    const remainder = value >> limits.fragment_bucket_bits;
    const pool = state.fragment_pool orelse token.die_like_c();
    const refs = state.ref_pool orelse token.die_like_c();
    var index = buckets[head];
    while (index != state.no_node) : (index = pool[index].next) {
        if (pool[index].remainder != remainder) continue;
        const node = state.new_ref();
        refs[@intCast(node)] = .{ .at = end, .next = pool[index].refs };
        pool[index].refs = node;
        pool[index].count += 1;
        if (pool[index].count > state.max_refs) state.max_refs = pool[index].count;
        return;
    }
    const base = state.new_fragment();
    const node = state.new_ref();
    refs[@intCast(node)] = .{ .at = end, .next = state.no_node };
    pool[@intCast(base)] = .{
        .count = 0,
        .remainder = remainder,
        .refs = node,
        .next = buckets[head],
    };
    buckets[head] = base;
}

/// `extend_matches`: grow every candidate while the tokens agree.
pub fn extend_matches() void {
    assert(limits.fragment_buckets > 0);
    assert(state.min_length > 0);
    if (verbose != 0) _ = fprintf(c_stdio.stderr(), "Step 2\n");
    const buckets = state.fragments orelse token.die_like_c();
    const pool = state.fragment_pool orelse token.die_like_c();
    const refs = state.ref_pool orelse token.die_like_c();
    var head: usize = 0;
    while (head < limits.fragment_buckets) : (head += 1) {
        const index = buckets[head];
        if (index == state.no_node) continue;
        const fragment = &pool[@intCast(index)];
        if (fragment.count == 0) continue;
        extend_one(fragment, refs);
    }
}

/// One fragment: compare forward from each reference against the base one.
fn extend_one(fragment: *state.Fragment, refs: [*]state.RefList) void {
    assert(fragment.count > 0);
    assert(fragment.refs != state.no_node);
    if (fragment.refs == state.no_node) return;
    const base_node = refs[@intCast(fragment.refs)];
    const base = base_node.at orelse token.die_like_c();
    var node = base_node.next;
    while (node != state.no_node) : (node = refs[@intCast(node)].next) {
        const other = refs[@intCast(node)].at orelse token.die_like_c();
        var left = base;
        var right = other;
        var count: c_int = state.min_length;
        while (token.eql(token.string(left.txt) orelse "", token.string(right.txt) orelse "")) {
            right = right.nxt orelse token.die_like_c();
            left = left.nxt orelse token.die_like_c();
            count += 1;
        }
        right = right.prv orelse token.die_like_c();
        right.bound = left.prv;
        right.mark = count;
    }
}
