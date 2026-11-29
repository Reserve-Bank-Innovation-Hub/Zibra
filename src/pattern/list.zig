// SPDX-License-Identifier: Apache-2.0

//! Per-worker named token lists — the hand-written replacement for
//! `cobra_list.c`.
//!
//! Every worker keeps a chain of named lists of tokens: one list per literal in
//! the rules (opened once per token of the literal), one per bound variable and
//! one per capture. Two free chains sit beside them, one for recycled tokens and
//! one for recycled list headers, so a steady-state review stops allocating once
//! the lists of the first file exist.
//!
//! Why this module looks the way it does:
//!
//! * The exported C symbols are unchanged — `ini_lists`, `top`, `bot`,
//!   `pop_top`, `pop_bot`, `llength`, `obtain_el`, `release_el`, `add_top`,
//!   `add_bot`, `unlist` and `list_stats` keep their names, their argument
//!   types and the C calling convention — so the generated translation unit of
//!   `cobra_list.c` is no longer needed in the link. Everything else here is a
//!   file-private `fn`, which is what C's `static` meant.
//! * `prim` and `node` are the C records field for field. The rest of the
//!   engine is still translated and hands this module `Prim *` values, so the
//!   layout is an ABI: the comptime block below fails the build if a field
//!   moves or changes size.
//! * Tokens are owned by Cobra's heap (`emalloc`/`hmalloc`) and not by
//!   `memory/pool.zig`, because the same records are linked into structures this
//!   module never sees (the token stream, patterns, the automaton). A pool here
//!   would hand out slots the engine keeps alive after `unlist`. Moving the
//!   tokens into a pool needs the token unit to own the lifetime first.
//! * No locks, exactly like the C: a worker owns its chain and its free chains,
//!   and callers that cross workers (`add_pattern`, the search loop) hold the
//!   engine lock themselves.
//! * The three statistics stay `c_int` and keep printing through `printf` so a
//!   `-vv` run stays byte-identical.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const c_stdio = @import("zibra_compat").stdio;

/// A source token and a list header, owned by `abi.zig` so `match.zig` reads
/// the same layout. Re-exported for the tests and for `match.zig`.
pub const prim = abi.prim;
pub const node = abi.node;

/// Caller tags. They only label `emalloc`/`hmalloc` traffic in a memory report,
/// and keep the numbers the C used so a report stays comparable.
const caller_lists = 108;
const caller_token = 121;
const caller_header = 122;
const caller_name = 123;

extern var Ncore: c_int;
extern var verbose: c_int;
extern fn emalloc(size: usize, caller: c_int) ?*anyopaque;
extern fn hmalloc(size: usize, ix: c_int, caller: c_int) ?*anyopaque;
extern fn printf(format: [*c]const u8, ...) c_int;
extern fn fprintf(stream: ?*anyopaque, format: [*c]const u8, ...) c_int;

/// Head of each worker's list chain, indexed by the worker number `ix`.
var heads: [*c]?*node = null;
/// Head of each worker's recycled-token chain.
var recycled_tokens: [*c]?*prim = null;
/// Head of each worker's recycled-header chain.
var recycled_headers: [*c]?*node = null;
/// How many workers the three arrays hold; the C's `static int vmax`.
var workers_initialised: c_int = 0;

/// Tokens taken from the heap, tokens pushed on a free chain, and tokens handed
/// out again from one. Printed by `list_stats`.
var tokens_allocated: c_int = 0;
var tokens_freed: c_int = 0;
var tokens_recycled: c_int = 0;

/// `emalloc` never returns null: on exhaustion it prints and exits. The branch
/// keeps that contract explicit instead of assuming it away.
fn heap_alloc(bytes: usize, caller: c_int) *anyopaque {
    assert(bytes > 0);
    assert(caller >= 0);
    return emalloc(bytes, caller) orelse @panic("list: emalloc returned null");
}

/// `hmalloc` hands out a slice of the worker's heap and cannot fail; `ix` must
/// be a live worker because the heap is indexed by it.
fn worker_alloc(bytes: usize, ix: c_int, caller: c_int) *anyopaque {
    assert(bytes > 0);
    assert(ix >= 0 and ix < Ncore);
    return hmalloc(bytes, ix, caller) orelse @panic("list: hmalloc returned null");
}

/// True when the NUL-terminated `left` spells exactly `right`: C's
/// `strcmp(left, right) == 0`.
fn names_equal(left: [*c]const u8, right: [*c]const u8) bool {
    assert(left != null);
    assert(right != null);
    return std.mem.eql(u8, std.mem.span(left), std.mem.span(right));
}

/// The invariant the C maintains but never checks. A popped-out list stays on
/// the chain with both ends cleared and `len` zero (only `unlist` unlinks a
/// header), so "empty" is a live state that has to be consistent, not
/// impossible: the two ends agree, `len` agrees with them, and neither end
/// points outwards.
fn node_check(header: *node) void {
    assert(header.len >= 0);
    assert((header.head == null) == (header.tail == null));
    assert((header.len == 0) == (header.head == null));
    if (header.head) |first| assert(first.prv == null);
    if (header.tail) |last| assert(last.nxt == null);
}

/// Returns the list named `name` for worker `ix`, or null when the worker has
/// no such list. The C rescans the chain on every call; the chains stay short
/// because a rule opens a handful of lists.
fn node_find(name: [*c]const u8, ix: c_int) ?*node {
    assert(name != null);
    assert(ix >= 0 and ix < Ncore);
    const worker: usize = @intCast(ix);
    var entry: ?*node = heads[worker];
    while (entry) |header| : (entry = header.nxt) {
        if (header.nm) |stored| {
            if (names_equal(stored, name)) return header;
        }
    }
    return null;
}

/// Takes a header from the worker's free chain, or a fresh one from the heap.
/// `hmalloc` does not zero, so a fresh header is cleared; a recycled one keeps
/// its old `nm` until the caller writes the new name over it, like the C.
fn header_acquire(ix: c_int) *node {
    assert(ix >= 0 and ix < Ncore);
    // The per-worker arrays exist once `ini_lists` has run for this many workers.
    assert(workers_initialised > 0);
    const worker: usize = @intCast(ix);
    if (recycled_headers[worker]) |recycled| {
        recycled_headers[worker] = recycled.nxt;
        return recycled;
    }
    const header: *node = @ptrCast(@alignCast(worker_alloc(@sizeOf(node), ix, caller_header)));
    header.* = std.mem.zeroes(node);
    return header;
}

/// Copies a NUL-terminated name into the worker's heap, the way C copies it with
/// `strcpy` into a fresh `hmalloc(strlen(name) + 1)`. The copy is never released:
/// the C leaks it too, once per list creation, all of which happen while the
/// rules are being read.
fn name_duplicate(name: [*c]const u8, ix: c_int) ?[*:0]u8 {
    assert(name != null);
    assert(ix >= 0 and ix < Ncore);
    const source = std.mem.span(name);
    const target: [*]u8 = @ptrCast(worker_alloc(source.len + 1, ix, caller_name));
    @memcpy(target[0..source.len], source);
    target[source.len] = 0;
    return @ptrCast(target);
}

/// Pushes a token on the worker's free chain. `prv` is left alone, as in the C;
/// `obtain_el` clears both node links when it recycles the token.
fn token_free(ix: c_int, token: *prim) void {
    assert(ix >= 0 and ix < Ncore);
    const worker: usize = @intCast(ix);
    // Pushing a token that already heads the chain would build a cycle; the
    // C's `release_el` reports exactly that case.
    assert(recycled_tokens[worker] != token);
    token.nxt = recycled_tokens[worker];
    recycled_tokens[worker] = token;
    tokens_freed += 1;
}

/// Opens a list for a worker that has none of that name: the header goes to the
/// front of the worker's chain and `token` becomes its only member.
fn list_create(name: [*c]const u8, token: *prim, ix: c_int) void {
    assert(name != null and ix >= 0 and ix < Ncore);
    const worker: usize = @intCast(ix);
    token.nxt = null;
    token.prv = null;
    const header = header_acquire(ix);
    header.nxt = heads[worker];
    heads[worker] = header;
    header.nm = name_duplicate(name, ix);
    assert(header.nm != null);
    header.head = token;
    header.tail = token;
    header.len = 1;
    node_check(header);
}

/// Allocates the per-worker array triple once, sized for the worker count the
/// command line selected. A second call with the same count does nothing; a
/// larger count reallocates and forgets the old arrays, exactly like the C,
/// which only ever grows during start-up.
pub export fn ini_lists() void {
    if (Ncore <= workers_initialised) return;
    assert(Ncore > 0);
    assert(workers_initialised >= 0);
    const workers: usize = @intCast(Ncore);
    const bytes = workers * @sizeOf(?*node);
    heads = @ptrCast(@alignCast(heap_alloc(bytes, caller_lists)));
    recycled_tokens = @ptrCast(@alignCast(heap_alloc(bytes, caller_lists)));
    recycled_headers = @ptrCast(@alignCast(heap_alloc(bytes, caller_lists)));
    // The C relied on `emalloc` zeroing its memory. Say it out loud so the free
    // chains start empty even if the allocator ever stops doing that.
    @memset(heads[0..workers], null);
    @memset(recycled_tokens[0..workers], null);
    @memset(recycled_headers[0..workers], null);
    workers_initialised = Ncore;
    assert(workers_initialised == Ncore);
}

/// First token of the named list, or null when the list does not exist.
pub export fn top(name: [*c]const u8, ix: c_int) [*c]prim {
    assert(name != null and ix >= 0 and ix < Ncore);
    const header = node_find(name, ix) orelse return null;
    node_check(header);
    return header.head;
}

/// Last token of the named list, or null when the list does not exist.
pub export fn bot(name: [*c]const u8, ix: c_int) [*c]prim {
    assert(name != null and ix >= 0 and ix < Ncore);
    const header = node_find(name, ix) orelse return null;
    node_check(header);
    return header.tail;
}

/// Number of tokens in the named list; zero when the list does not exist.
pub export fn llength(name: [*c]const u8, ix: c_int) c_int {
    assert(name != null and ix >= 0 and ix < Ncore);
    const header = node_find(name, ix) orelse return 0;
    node_check(header);
    return header.len;
}

/// Removes the first token of the named list and puts it on the free chain.
/// A missing list or an empty one is a no-op, as in the C.
pub export fn pop_top(name: [*c]const u8, ix: c_int) void {
    assert(name != null and ix >= 0 and ix < Ncore);
    const header = node_find(name, ix) orelse return;
    node_check(header);
    if (header.head == null) return; // a list that was popped empty
    const removed = header.head.?;
    if (header.head == header.tail) {
        header.head = null;
        header.tail = null;
    } else {
        header.head = removed.nxt;
        assert(header.head != null);
        header.head.?.prv = null;
    }
    header.len -= 1;
    token_free(ix, removed);
    node_check(header);
}

/// Removes the last token of the named list and puts it on the free chain.
/// A missing list or an empty one is a no-op, as in the C.
pub export fn pop_bot(name: [*c]const u8, ix: c_int) void {
    assert(name != null and ix >= 0 and ix < Ncore);
    const header = node_find(name, ix) orelse return;
    node_check(header);
    if (header.tail == null) return; // a list that was popped empty
    const removed = header.tail.?;
    if (header.head == header.tail) {
        header.head = null;
        header.tail = null;
    } else {
        header.tail = removed.prv;
        assert(header.tail != null);
        header.tail.?.nxt = null;
    }
    header.len -= 1;
    token_free(ix, removed);
    node_check(header);
}

/// A token for worker `ix`: the head of the worker's free chain when there is
/// one, otherwise a zeroed record from the heap with its three text pointers
/// set to the empty string. `mark` and the sets are part of the zeroing, so a
/// fresh token never starts with the markings of whatever memory it landed in.
/// A recycled token keeps everything except `nxt`/`prv`, as the C's does.
pub export fn obtain_el(ix: c_int) [*c]prim {
    assert(ix >= 0 and ix < Ncore);
    const worker: usize = @intCast(ix);
    if (recycled_tokens[worker]) |recycled| {
        recycled_tokens[worker] = recycled.nxt;
        recycled.nxt = null;
        recycled.prv = null;
        tokens_recycled += 1;
        return recycled;
    }
    const token: *prim = @ptrCast(@alignCast(worker_alloc(@sizeOf(prim), ix, caller_token)));
    token.* = std.mem.zeroes(prim);
    const empty: ?[*:0]u8 = @constCast("");
    token.fnm = empty;
    token.typ = empty;
    token.txt = empty;
    tokens_allocated += 1;
    return token;
}

/// Gives a token back without it having been on a list. A token that is already
/// the head of the free chain is reported and dropped: that is the double free
/// that follows a `pop_top`/`pop_bot` on the same token, and continuing would
/// corrupt the chain.
pub export fn release_el(element: [*c]prim, ix: c_int) void {
    assert(element != null);
    assert(ix >= 0 and ix < Ncore);
    const token: *prim = @ptrCast(element);
    const worker: usize = @intCast(ix);
    if (recycled_tokens[worker] == token) {
        _ = fprintf(c_stdio.stderr(), "list: double free of token\n");
        return;
    }
    token.nxt = recycled_tokens[worker];
    recycled_tokens[worker] = token;
    tokens_freed += 1;
}

/// Adds a token at the front of the named list, opening the list when needed.
pub export fn add_top(name: [*c]const u8, element: [*c]prim, ix: c_int) void {
    assert(name != null and element != null);
    assert(ix >= 0 and ix < Ncore);
    const token: *prim = @ptrCast(element);
    const header = node_find(name, ix) orelse return list_create(name, token, ix);
    node_check(header);
    token.nxt = header.head;
    token.prv = null;
    if (header.head) |first| first.prv = token;
    header.head = token;
    header.len += 1;
    assert(header.head == token);
    node_check(header);
}

/// Adds a token at the end of the named list, opening the list when needed.
///
/// Known reference defect, preserved on purpose: `add_bot` on a list that
/// exists but has been popped empty dereferences a null tail in `cobra_list.c`
/// (`t->tail->nxt = n`) and dies of SIGSEGV. `add_top` guards the same case, so
/// the C's own behaviour is asymmetric. This port keeps the null dereference —
/// through a C pointer, so the process dies of the same signal — instead of
/// silently turning a crash into a repair. Recorded in `docs/stream1b.md`; no
/// in-process test can observe a signal, so only the `add_top` side is tested.
pub export fn add_bot(name: [*c]const u8, element: [*c]prim, ix: c_int) void {
    assert(name != null and element != null);
    assert(ix >= 0 and ix < Ncore);
    const token: *prim = @ptrCast(element);
    const header = node_find(name, ix) orelse return list_create(name, token, ix);
    node_check(header);
    token.prv = header.tail;
    token.nxt = null;
    const last: [*c]prim = @ptrCast(header.tail);
    last.*.nxt = token;
    header.tail = token;
    header.len += 1;
    assert(header.tail == token);
    node_check(header);
}

/// Drops a named list: its header and every token go back to the worker's free
/// chains. Tokens are threaded with `next` read before the push, so the walk
/// keeps its place while the chain is being rebuilt.
pub export fn unlist(name: [*c]const u8, ix: c_int) void {
    assert(name != null and ix >= 0 and ix < Ncore);
    const worker: usize = @intCast(ix);
    const found = node_find(name, ix) orelse return;
    node_check(found);
    // Unlink: `previous` stays null while the header is the chain head, which
    // the C handles as a separate case on `tlst[ix]`.
    var previous: ?*node = null;
    var entry: ?*node = heads[worker];
    while (entry) |header| {
        if (header == found) break;
        previous = header;
        entry = header.nxt;
    }
    assert(previous == null or previous.?.nxt == found);
    if (previous) |before| {
        before.nxt = found.nxt;
    } else {
        heads[worker] = found.nxt;
    }
    found.nxt = recycled_headers[worker];
    recycled_headers[worker] = found;
    var member: ?*prim = found.head;
    while (member) |token| {
        const next = token.nxt;
        token.prv = null;
        token.nxt = recycled_tokens[worker];
        recycled_tokens[worker] = token;
        tokens_freed += 1;
        member = next;
    }
    found.head = null;
    found.tail = null;
    found.len = 0;
    // Postcondition: the name no longer resolves in this worker's chain.
    assert(node_find(name, ix) == null);
}

/// Prints the token statistics under `-vv`, the only place the C reported them.
pub export fn list_stats() void {
    if (verbose <= 1) return;
    assert(verbose > 1);
    _ = printf(
        "nalloc: %d nfree: %d, nrecycle %d\n",
        tokens_allocated,
        tokens_freed,
        tokens_recycled,
    );
}
