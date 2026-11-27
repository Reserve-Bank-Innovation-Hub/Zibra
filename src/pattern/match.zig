// SPDX-License-Identifier: Apache-2.0

//! Match and bound records — the hand-written replacement for `cobra_match.c`.
//!
//! A match is a pair of tokens (`from`..`upto`) that a rule accepted, plus the
//! chain of variable bindings that produced it. `add_match` is called for every
//! accepted pattern, so this unit runs once per reported finding, and
//! `put_match` returns the record and its bindings to Cobra's free lists once
//! the result has been printed.
//!
//! Why this module looks the way it does:
//!
//! * The exported C symbols are unchanged — `put_match`, `add_match` and
//!   `add_pattern`, same argument types, C calling convention — so the
//!   generated translation unit of `cobra_match.c` is no longer needed in the
//!   link. `get_match` was `static` in C and is a file-private `fn` here.
//! * `bound`, `match`, `store`, `named` and `thread_local` mirror the C records
//!   (`cobra_fe.h`, `cobra_te.h`) field for field; the comptime block fails the
//!   build if one drifts, because the translated engine walks these chains.
//! * The token layout is not restated here: `list.zig` owns `prim` for both
//!   modules, which keeps one ABI witness instead of two copies.
//! * Records still come from Cobra's heap (`emalloc`/`hmalloc`) rather than
//!   `memory/pool.zig`: the engine holds `Match *` values in its own structures
//!   (`matches`, `thrl[ix].t_matches`, `Named.m`) for as long as a rule runs, so
//!   the lifetime is the engine's, not this module's.
//! * `get_match` locks the worker only when the caller does not already hold
//!   that worker's lock. The C did the same because the automaton calls it both
//!   ways; re-entering a semaphore there would deadlock.
//! * Streaming output (`-stream`) is written with `fprintf` into the engine's
//!   `FILE` so it interleaves with everything else the way it always has.

const std = @import("std");
const assert = std.debug.assert;
const types = @import("types.zig");

/// The records this unit reads and writes, owned by `types.zig` so `list.zig`
/// and `match.zig` cannot disagree about the layout of a shared pointer.
pub const prim = types.prim;
pub const bound = types.bound;
pub const match = types.match;
pub const store = types.store;
pub const named = types.named;
pub const thread_local = types.thread_local;

/// Caller tags for `emalloc`, kept from the C so a memory report stays
/// comparable.
const caller_bindings = 107;
const caller_match = 105;

/// Longest bound-variable list printed by `-stream` with `-verbose`; C's
/// `char bvars[1024]`, with room for the ", " separators and the terminator.
const variables_len = 1024;

extern var Ncore: c_int;
extern var matches: ?*match;
extern var namedset: ?*named;
extern var thrl: [*c]thread_local;
extern var track_fd: ?*anyopaque;
extern var stdout: ?*anyopaque;
extern var stderr: ?*anyopaque;
extern var stream: c_int;
extern var verbose: c_int;
extern var json_format: c_int;
extern var nr_json: c_int;
extern var p_matched: c_int;
extern var glob_te: ?[*:0]u8;
extern var json_msg: [variables_len]u8;
extern var bvars: [variables_len]u8;

extern fn emalloc(size: usize, caller: c_int) ?*anyopaque;
extern fn hmalloc(size: usize, ix: c_int, caller: c_int) ?*anyopaque;
extern fn fprintf(stream_out: ?*anyopaque, format: [*c]const u8, ...) c_int;
extern fn sprintf(target: [*c]u8, format: [*c]const u8, ...) c_int;
extern fn do_lock(ix: c_int, caller: c_int) void;
extern fn do_unlock(ix: c_int, caller: c_int) void;
extern fn have_lock(ix: c_int) c_int;
extern fn get_bound() [*c]bound;
extern fn put_bound(element: [*c]bound) void;
extern fn clear_bounds(element: [*c]prim) void;
extern fn findset(name: [*c]const u8, complain: c_int) [*c]named;
extern fn new_named_set(name: [*c]const u8) void;
extern fn json_match(
    name: [*c]const u8,
    mode: [*c]const u8,
    message: [*c]const u8,
    from: [*c]const prim,
    upto: [*c]const prim,
    flag: c_int,
) void;

/// Head of the recycled-match chain. The C declared it `static`, shared by all
/// workers and protected by the worker lock taken in `match_acquire`.
var free_matches: ?*match = null;

/// A C string as the pointer type `fprintf("%s")` wants; null stays null.
fn c_text(text: ?[*:0]u8) [*c]const u8 {
    // The two spellings must stay one word with one alignment, or the cast
    // would change how the string is passed to C.
    assert(@sizeOf(@TypeOf(text)) == @sizeOf([*c]const u8));
    assert(@alignOf(@TypeOf(text)) == @alignOf([*c]const u8));
    return @ptrCast(text);
}

/// True when the two NUL-terminated names spell the same bytes: C's
/// `strcmp(left, right) == 0`.
fn names_equal(left: ?[*:0]u8, right: ?[*:0]u8) bool {
    assert(left != null);
    assert(right != null);
    return std.mem.eql(u8, std.mem.span(left.?), std.mem.span(right.?));
}

/// Takes a match record, locking the worker only when the caller does not hold
/// its lock already. A recycled record keeps its message pointer and links; the
/// binding chain is dropped because `put_match` already returned every binding.
fn match_acquire(ix: c_int) *match {
    assert(ix >= 0 and ix < Ncore);
    var locked_here = false;
    if (have_lock(ix) == 0) {
        do_lock(ix, 2);
        locked_here = true;
    }
    var record: *match = undefined;
    if (free_matches) |recycled| {
        free_matches = recycled.nxt;
        recycled.bind = null;
        record = recycled;
    } else if (Ncore == 1) {
        record = @ptrCast(@alignCast(emalloc(@sizeOf(match), caller_match) orelse
            @panic("match: emalloc returned null")));
    } else {
        record = @ptrCast(@alignCast(hmalloc(@sizeOf(match), ix, caller_match) orelse
            @panic("match: hmalloc returned null")));
        // The C leaves a fresh worker-heap record uninitialised and only gets
        // zeroed fields because `hmalloc` slices a chunk that `emalloc` zeroed.
        // That assumption is not in `hmalloc`'s contract, and `cobra_te.c`
        // reads `Match.msg` (which only `add_pattern` writes) through
        // `matches_suppress`, so the dependency is real. Clear it here: no
        // reachable behaviour changes, an uninitialised read disappears.
        record.* = std.mem.zeroes(match);
    }
    if (locked_here) do_unlock(ix, 3);
    // The record is handed to the caller, which stores `Prim *` values in it;
    // both heaps return word-aligned memory, so the cast above must hold.
    assert(@intFromPtr(record) % @alignOf(match) == 0);
    return record;
}

/// Copies a message into the heap, `strcpy` into a fresh `emalloc(strlen + 1)`.
/// Null stays null: `add_pattern` has an unlabelled match (`-pe` in some modes).
fn message_duplicate(message: [*c]const u8, caller: c_int) ?[*:0]u8 {
    assert(caller >= 0);
    if (message == null) return null;
    const source = std.mem.span(message);
    // `+ 1` for the terminator must not wrap before it reaches `emalloc`.
    assert(source.len + 1 > source.len);
    const target: [*]u8 = @ptrCast(emalloc(source.len + 1, caller) orelse
        @panic("match: emalloc returned null"));
    @memcpy(target[0..source.len], source);
    target[source.len] = 0;
    return @ptrCast(target);
}

/// C's `strcat` of one name into `bvars`, with the same guard: a name is added
/// only when it, the text already there and the ", " separator all fit.
fn variables_append(text: ?[*:0]u8) void {
    const name = text orelse return;
    const used = std.mem.len(@as([*:0]const u8, @ptrCast(&bvars)));
    const need = std.mem.len(name);
    // `used` is a length inside the buffer, so it can never exceed it.
    assert(used <= variables_len);
    if (need + used + 3 >= variables_len) return;
    var at = used;
    if (at != 0) {
        @memcpy(bvars[at..][0..2], ", ");
        at += 2;
    }
    @memcpy(bvars[at..][0..need], name[0..need]);
    bvars[at + need] = 0;
    // Postcondition: the name fitted and the buffer is still a C string.
    assert(at + need < variables_len);
    assert(bvars[at + need] == 0);
}

/// Rebuilds `bvars` from the bindings of one match, in store order.
fn variables_reset(stores: [*c]store) void {
    @memset(bvars[0..], 0);
    assert(bvars[0] == 0);
    var entry: [*c]store = stores;
    while (entry != null) : (entry = entry.*.nxt) {
        // A store that points at itself would make this walk unbounded.
        if (entry.*.nxt) |next| assert(next != entry);
        if (entry.*.ref) |reference| variables_append(reference.txt);
    }
}

/// `sprintf` of the token range into `json_msg`: one file prints `a:b`, two
/// files print `a:x..b:y`, and a missing token prints line zero.
fn stream_message(from: [*c]prim, upto: [*c]prim) void {
    const message: [*c]u8 = @ptrCast(&json_msg);
    if (from != null and upto != null) {
        if (names_equal(from.*.fnm, upto.*.fnm)) {
            _ = sprintf(message, "lines %d..%d", from.*.lnr, upto.*.lnr);
        } else {
            _ = sprintf(
                message,
                "lines %s:%d..%s:%d",
                c_text(from.*.fnm),
                from.*.lnr,
                c_text(upto.*.fnm),
                upto.*.lnr,
            );
        }
        return;
    }
    const from_line: c_int = if (from != null) from.*.lnr else 0;
    const upto_line: c_int = if (upto != null) upto.*.lnr else 0;
    assert(from_line >= 0 and upto_line >= 0);
    _ = sprintf(message, "lines %d:%d", from_line, upto_line);
}

/// The plain `-stream` body: every token from `from` up to and including
/// `upto`, with a fresh `stdin:<line>:` prefix whenever the line changes.
fn stream_tokens(fd: ?*anyopaque, from: [*c]prim, upto: [*c]prim) void {
    // C dereferences `from` here without a null check; `-stream` without JSON
    // only runs for a real match, so the first token is always present.
    assert(from != null);
    assert(stream == 1);
    var current: [*c]prim = from;
    var line_start: [*c]prim = from;
    while (current != null) : (current = current.*.nxt) {
        _ = fprintf(fd, "%s ", c_text(current.*.txt));
        if (current.*.lnr != line_start.*.lnr) {
            _ = fprintf(fd, "\nstdin:%d: ", current.*.lnr);
            line_start = current;
        }
        if (current == upto) break;
    }
}

/// The `-stream` output for one match, byte for byte as `add_match` wrote it:
/// JSON through `json_match`, otherwise the covered source tokens, and the
/// bound variables when `verbose` asks for them.
fn emit_stream(fd: ?*anyopaque, from: [*c]prim, upto: [*c]prim, stores: [*c]store) void {
    assert(stream == 1);
    assert(fd != null);
    if (json_format != 0) {
        const open: [*c]const u8 = if (nr_json > 0) "," else "[";
        _ = fprintf(fd, "%s {\n", open);
        stream_message(from, upto);
        variables_reset(stores);
        json_match("Stream", c_text(glob_te), @ptrCast(&json_msg), from, upto, 1);
        _ = fprintf(fd, "}");
        nr_json += 1;
    } else {
        _ = fprintf(fd, "stdin:%d: ", from.*.lnr);
        stream_tokens(fd, from, upto);
        _ = fprintf(fd, "\n");
    }
    if (verbose != 0 and stores != null and stores.*.ref != null) {
        _ = fprintf(fd, "bound variables matched : ");
        var entry: [*c]store = stores;
        while (entry != null and entry.*.ref != null) : (entry = entry.*.nxt) {
            _ = fprintf(fd, "%s ", c_text(entry.*.ref.?.txt));
        }
        _ = fprintf(fd, "\n");
    }
}

/// Returns a match record and all of its bindings to the free chains. The next
/// binding is read before the record is released because `put_bound` reuses the
/// `nxt` field. A binding that points at itself is reported and dropped, as in
/// the C, so the walk cannot spin.
pub export fn put_match(element: [*c]match) void {
    assert(element != null);
    const record: *match = @ptrCast(element);
    record.from = null;
    record.upto = null;
    var binding = record.bind;
    while (binding) |entry| {
        var next = entry.nxt;
        if (next == entry) {
            _ = fprintf(stderr, "internal error: put_match\n");
            next = null;
        }
        clear_bounds(@ptrCast(entry.aref));
        put_bound(entry);
        binding = next;
    }
    record.bind = null;
    record.nxt = free_matches;
    free_matches = record;
    assert(record.bind == null);
}

/// Records one accepted pattern: a match for `from`..`upto`, one binding for
/// every store, and the streaming print when `-stream` asked for it.
pub export fn add_match(
    from: [*c]prim,
    upto: [*c]prim,
    stores: [*c]store,
    parallel: c_int,
    ix: c_int,
) void {
    assert(ix >= 0 and ix < Ncore);
    assert(parallel == 0 or thrl != null);
    const fd = track_fd orelse stdout;
    const record = match_acquire(ix);
    record.from = @ptrCast(from);
    record.upto = @ptrCast(upto);
    var entry: [*c]store = stores;
    while (entry != null) : (entry = entry.*.nxt) {
        const binding: *bound = @ptrCast(get_bound());
        binding.bdef = entry.*.bdef;
        binding.ref = entry.*.ref;
        binding.aref = entry.*.aref;
        binding.nxt = record.bind;
        record.bind = binding;
    }
    if (parallel != 0) {
        const worker: usize = @intCast(ix);
        record.nxt = thrl[worker].t_matches;
        thrl[worker].t_matches = record;
    } else {
        record.nxt = matches;
        matches = record;
    }
    p_matched += 1;
    if (stream == 1) emit_stream(fd, from, upto, stores);
}

/// Records one named pattern. A set that already holds a match for the same
/// token range is left alone (the tokens arrive once per match, not once per
/// occurrence), otherwise a new match is pushed onto the set's chain.
pub export fn add_pattern(
    name: [*c]const u8,
    message: [*c]const u8,
    from: [*c]prim,
    upto: [*c]prim,
    cid: c_int,
) void {
    assert(name != null);
    assert(cid >= 0 and cid < Ncore);
    do_lock(cid, 3);
    const previous = matches;
    matches = null;
    var set: [*c]named = findset(name, 0);
    if (set == null) {
        new_named_set(name);
        set = namedset;
    } else if (set.*.m) |existing| {
        if (existing.from == @as(?*prim, @ptrCast(from)) and
            existing.upto == @as(?*prim, @ptrCast(upto)))
        {
            matches = previous;
            do_unlock(cid, 3);
            return;
        }
    }
    assert(set != null);
    add_match(from, upto, null, 0, cid);
    const created = matches orelse @panic("match: add_match recorded nothing");
    created.nxt = set.*.m;
    created.msg = message_duplicate(message, caller_bindings);
    set.*.m = created;
    set.*.cloned = null;
    matches = previous;
    p_matched += 1;
    do_unlock(cid, 3);
    assert(matches == previous);
}
