// SPDX-License-Identifier: Apache-2.0

//! Per-worker associative arrays and variables — the hand-written replacement
//! for `cobra_array.c` (874 lines).
//!
//! Cobra's `Basename[A_Index]` maps live in `arr_vars[ix]`, one chain per
//! worker, with elements in a heap-allocated hash table. `cobra_array.c` also
//! owns the call-depth scope rules: an array is visible while its declaration
//! depth is at most `Cdepth[ix]`, and the deepest visible declaration of a name
//! wins. This file keeps that contract behind the same exported C symbols;
//! `array_store.zig` owns the fixed-capacity table itself.
//!
//! Why this module looks the way it does:
//!
//! * The exported symbols are unchanged — `array_sum_el`, `array_ix`,
//!   `array_sz`, `is_aname`, `incr_aname_el`, `array_unify`, `rm_aname`,
//!   `rm_aname_el`, `set_aname`, `eval_aname`, `new_array`, `ini_arrays`,
//!   `prepopulate`, `do_split`, `wrap_stats` — with the C argument types and
//!   calling convention, so the generated translation unit of `cobra_array.c`
//!   is no longer linked. Everything else is a file-private `fn`, which is what
//!   C's `static` meant.
//! * Storage is reserved in `ini_arrays` (start-up, before any rule runs), one
//!   `array_store.Worker` per live thread, from `hmalloc` so the reservation
//!   does not zero megabytes that a review may never touch. After that point
//!   nothing allocates: array headers, elements, hash buckets and names come
//!   from fixed slots. Exhaustion is a handled `null`; the exported wrappers
//!   treat it as "not stored" rather than crashing.
//! * String values (`Arr_el.s`) stay borrowed C pointers, exactly as the C
//!   stores `rv->s`. They are not copied: a later write through the same
//!   pointer must be visible, as in Cobra. `src/owner.zig` records the owner.
//! * A global array is recycled in place rather than unlinked
//!   (`rm_aname` with `bm->cdepth == 0`), and an element is removed only from
//!   an array declared at the current depth. Both quirks are Cobra behaviour
//!   that rules rely on; they are tested, not repaired.
//! * `do_split` scans the input instead of temporarily writing NUL over the
//!   separator. The C restores the separator before returning, so no caller can
//!   observe the difference, and a scan cannot corrupt a shared string.
//! * `prepopulate` is a no-op: the fixed capacity is already reserved, and the
//!   C's preallocation had no observable effect beyond heap traffic.
//! * `looktyp` stays here rather than in a table because it names the `Renum`
//!   values this unit prints in one diagnostic; it is not a dispatcher.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const array_store = @import("array_store.zig");
const constants = @import("../constants.zig");
const c_stdio = @import("zibra_compat").stdio;

pub const Array_var = array_store.Array_var;
pub const Array_element = array_store.Array_element;

/// Production storage: capacities come from `src/constants.zig`. One block is
/// reserved per live worker by `ini_arrays`; the `Store` points at the slots.
pub const WorkerStorage = array_store.worker_storage_type(
    constants.array_count_max,
    constants.array_element_count_max,
    constants.array_bucket_count,
    constants.array_name_bytes_max,
    constants.array_index_text_max,
);

/// One pointer per possible worker, plus the `a_unify` name list.
var worker_slots: [constants.core_count_max]?*array_store.Worker = @splat(null);
var engine_store: array_store.Store = .{};

/// The C parser's token type numbers used here (`cobra_prog.h`).
const name_token: c_int = 260;
const incr_token: c_int = 378;
const decr_token: c_int = 379;

/// Caller tags, kept from the C so a memory report stays comparable.
const caller_alist = 116;
const caller_worker = 117;

var workers_initialised: c_int = 0;

extern var Ncore: c_int;
extern var Cdepth: [*c]c_int;
extern var verbose: c_int;
extern fn emalloc(size: usize, caller: c_int) ?*anyopaque;
extern fn hmalloc(size: usize, ix: c_int, caller: c_int) ?*anyopaque;
extern fn printf(format: [*c]const u8, ...) c_int;
extern fn fprintf(stream: ?*anyopaque, format: [*c]const u8, ...) c_int;
extern fn hasher(text: [*c]const u8) c_uint;
extern fn do_lock(ix: c_int, caller: c_int) void;
extern fn do_unlock(ix: c_int, caller: c_int) void;
extern fn rm_var(s: [*c]const u8, one: c_int, ix: c_int) void;
extern fn derive_string(
    ref_p: [*c][*c]abi.prim,
    t: [*c]abi.lextok,
    ix: c_int,
    scratch: [*c]const u8,
) [*c]u8;
extern fn eval_prog(ref_p: [*c][*c]abi.prim, q: [*c]abi.lextok, rv: [*c]abi.rtype, ix: c_int) void;

/// The bytes of a NUL-terminated C string.
fn c_slice(text: [*c]const u8) []const u8 {
    assert(text != null);
    const bytes = std.mem.span(@as([*:0]const u8, @ptrCast(text)));
    assert(bytes.len <= std.math.maxInt(u32));
    return bytes;
}

/// The pointer a `%s` conversion needs for an arena-owned string.
fn c_name(name: []const u8) [*c]const u8 {
    assert(name.len <= constants.array_name_bytes_max);
    assert(name.len == 0 or @intFromPtr(name.ptr) != 0);
    return @ptrCast(name.ptr);
}

/// C's `looktyp`: the printed spelling of a `Renum`.
fn looktyp(kind: c_uint) [*c]const u8 {
    const text: [*c]const u8 = switch (kind) {
        array_store.undef => "undefined",
        array_store.val => "value",
        array_store.str => "string",
        array_store.ptr => "pointer",
        else => "?",
    };
    assert(text != null);
    assert(text[0] != 0);
    return text;
}

/// Allocates the reserved worker blocks and the `a_unify` name list once.
/// A larger thread count discards the old blocks and starts empty, exactly like
/// the C; a second call with the same or a smaller count does nothing.
pub export fn ini_arrays() void {
    if (Ncore <= workers_initialised) return;
    assert(Ncore > 0);
    assert(workers_initialised >= 0);
    const workers: usize = @intCast(Ncore);
    const alist_bytes = workers * constants.array_count_max * @sizeOf(?[*:0]const u8);
    const raw_alist = emalloc(alist_bytes, caller_alist) orelse
        @panic("array: emalloc returned null");
    const alist: [*]?[*:0]const u8 = @ptrCast(@alignCast(raw_alist));
    engine_store.init(worker_slots[0..workers], alist[0 .. workers * constants.array_count_max]);
    var ix: c_int = 0;
    while (ix < Ncore) : (ix += 1) {
        const raw = hmalloc(@sizeOf(WorkerStorage), ix, caller_worker) orelse
            @panic("array: hmalloc returned null");
        const storage: *WorkerStorage = @ptrCast(@alignCast(raw));
        storage.init();
        engine_store.attach(ix, &storage.control);
    }
    workers_initialised = Ncore;
    assert(workers_initialised == Ncore);
}

/// The C reserved headers here; the fixed table is already reserved. Kept as an
/// exported no-op so `mk_varpool` keeps its call site.
pub export fn prepopulate(k: c_int, ix: c_int) void {
    assert(k >= 0);
    assert(ix >= 0 and ix < Ncore);
}

/// C `array_sum_el`: sum of one index across all workers.
pub export fn array_sum_el(nm: [*c]const u8, el: [*c]const u8) c_int {
    assert(nm != null and el != null);
    return engine_store.sum_element(
        @ptrCast(@alignCast(nm)),
        @ptrCast(@alignCast(el)),
    );
}

/// C `array_ix`: element `idx` counting from the newest, or the empty string.
pub export fn array_ix(name: [*c]const u8, idx: c_int, ix: c_int) [*c]u8 {
    assert(name != null);
    const element = engine_store.find_index(ix, @ptrCast(@alignCast(name)), idx) orelse
        return @constCast("");
    const text = element.index;
    return @ptrCast(@constCast(text.ptr));
}

/// C `array_sz`: number of elements visible on one worker.
pub export fn array_sz(nm: [*c]const u8, ix: c_int) c_int {
    const array = engine_store.find_array(ix, c_slice(nm), false) orelse return 0;
    assert(array.size <= std.math.maxInt(c_int));
    return @intCast(array.size);
}

/// C `is_aname`: is the name a visible associative array?
pub export fn is_aname(name: [*c]const u8, ix: c_int) c_int {
    assert(name != null);
    return @intFromBool(engine_store.find_array(ix, c_slice(name), false) != null);
}

/// C `incr_aname_el`: `A[i]++` or `A[i]--`; false when no element could be
/// created.
pub export fn incr_aname_el(
    p: [*c]abi.lextok,
    ts: [*c]abi.rtype,
    tp: c_int,
    rv: [*c]abi.rtype,
    ix: c_int,
) c_int {
    assert(p != null and ts != null and rv != null);
    const name = c_slice(p.*.s);
    const index = c_slice(ts.*.s);
    const array = engine_store.find_array(ix, name, true) orelse return 0;
    if (array.typ != array_store.undef and array.typ != array_store.val) {
        _ = printf(
            "array %s converted from type \"%s\" to \"value\"\n",
            c_name(array.name),
            looktyp(array.typ),
        );
    }
    array.typ = array_store.val;
    const element = engine_store.find_element(ix, name, index, true) orelse return 0;
    rv.*.rtyp = array_store.val;
    if (tp == incr_token) {
        element.value +%= 1;
    } else if (tp == decr_token) {
        element.value -%= 1;
    }
    rv.*.val = @floatFromInt(element.value);
    return 1;
}

/// C `array_unify`: make `qin->rgt->s` (or every array when it is null)
/// contain all indices on every worker.
pub export fn array_unify(qin: [*c]abi.lextok, cid: c_int) void {
    assert(qin != null);
    if (Ncore <= 1) return;
    const target = qin.*.rgt;
    if (target != null) {
        if (target.*.s != null) unify_name(@ptrCast(@alignCast(target.*.s)), cid);
        return;
    }
    const used = engine_store.build_alist();
    var index = used;
    // C pushes each new name on the head of `alist`, so it walks the names in
    // reverse discovery order; the store appends, hence the reverse walk.
    while (index > 0) {
        index -= 1;
        const name = engine_store.alist_names[index] orelse continue;
        unify_name(name, cid);
    }
}

/// C `rm_aname`: remove an array (or every deeper-scoped array when `one` is
/// false), falling back to `rm_var` when the name was not an array.
pub export fn rm_aname(a: [*c]const u8, one: c_int, ix: c_int) void {
    assert(a != null);
    if (!engine_store.remove_array(ix, c_slice(a), one != 0)) rm_var(a, one, ix);
}

/// C `rm_aname_el`: remove one element, or the whole array when no index is
/// given.
pub export fn rm_aname_el(ref_p: [*c][*c]abi.prim, t: [*c]abi.lextok, ix: c_int) void {
    assert(t != null);
    assert(t.*.lft != null and t.*.lft.*.typ == name_token);
    if (t.*.rgt == null) {
        rm_aname(t.*.lft.*.s, 1, ix);
        return;
    }
    const worker = engine_store.worker_state(ix) orelse return;
    const index = derive_string(ref_p, t.*.rgt, ix, worker.scratch.ptr);
    if (index == null) return;
    engine_store.remove_element(ix, c_slice(t.*.lft.*.s), c_slice(index));
}

/// C `set_aname`: store `rv` under `p->s[ts->s]`.
pub export fn set_aname(
    p: [*c]const abi.lextok,
    ts: [*c]abi.rtype,
    rv: [*c]abi.rtype,
    ix: c_int,
) void {
    assert(p != null and ts != null and rv != null);
    const array = engine_store.find_array(ix, c_slice(p.*.s), true) orelse return;
    _ = engine_store.set_element(array, ix, c_slice(ts.*.s), rv);
}

/// C `eval_aname`: read `q->lft->s[ts->s]` into `ts`.
pub export fn eval_aname(
    ref_p: [*c][*c]abi.prim,
    q: [*c]abi.lextok,
    ts: [*c]abi.rtype,
    ix_in: c_int,
) void {
    assert(q != null and ts != null);
    var ix = ix_in;
    if (q.*.core != null) {
        var temp: abi.rtype = std.mem.zeroes(abi.rtype);
        eval_prog(ref_p, q.*.core, &temp, ix);
        assert(temp.rtyp == array_store.val);
        ix = @intFromFloat(temp.val);
    }
    const array = engine_store.find_array(ix, c_slice(q.*.lft.*.s), false) orelse {
        ts.*.rtyp = array_store.val;
        ts.*.val = 0;
        return;
    };
    const element = engine_store.get_element(array, ix, c_slice(ts.*.s), false) orelse {
        ts.*.rtyp = array_store.val;
        ts.*.val = 0;
        return;
    };
    ts.*.rtyp = array.typ;
    switch (array.typ) {
        array_store.val => ts.*.val = @floatFromInt(element.value),
        array_store.str => ts.*.s = element.text,
        array_store.ptr => ts.*.ptr = element.pointer,
        array_store.stp, array_store.prcd => {},
        else => {
            ts.*.rtyp = array_store.val;
            ts.*.val = @floatFromInt(element.value);
        },
    }
}

/// C `new_array`: declare a global array (depth zero).
pub export fn new_array(s: [*c]u8, ix: c_int) void {
    assert(s != null);
    if (engine_store.find_array(ix, c_slice(s), true)) |array| {
        if (verbose != 0) _ = printf("global array %s[]\n", c_name(array.name));
        array.cdepth = 0;
    } else {
        _ = fprintf(c_stdio.stderr(), "error: global decl of %s[] failed\n", c_name(c_slice(s)));
    }
}

/// C `do_split`: split `str` on `sep` into the freshly created array `nm`.
/// Returns the number of fields stored.
pub export fn do_split(
    str: [*c]u8,
    nm: [*c]const u8,
    sep: [*c]const u8,
    rv: [*c]abi.rtype,
    ix: c_int,
) c_int {
    assert(str != null and nm != null and sep != null and rv != null);
    rm_aname(nm, 1, ix);
    const array = engine_store.find_array(ix, c_slice(nm), true) orelse return 0;
    const text = c_slice(str);
    const separator = c_slice(sep);
    if (text.len == 0 or separator.len != 1) return 0;
    assert(rv != null);
    rv.*.rtyp = array_store.str;
    var fields: c_int = 0;
    var start: usize = 0;
    var at: usize = 0;
    while (at < text.len) : (at += 1) {
        if (text[at] != separator[0]) continue;
        store_field(ix, array, text[start..at], fields, rv);
        fields += 1;
        start = at + 1;
    }
    if (start < text.len) {
        store_field(ix, array, text[start..], fields, rv);
        fields += 1;
    }
    array.typ = array_store.str;
    assert(fields >= 0);
    return fields;
}

/// C's `wrap_stats` with `STATS` off: nothing.
pub export fn wrap_stats() void {}

/// Stores one `do_split` field: the text is copied into the arena (the C does
/// `hmalloc`+`strcpy`), the decimal index is a local C string.
fn store_field(
    ix: c_int,
    array: *Array_var,
    field: []const u8,
    number: c_int,
    rv: *abi.rtype,
) void {
    assert(number >= 0);
    assert(field.len < constants.array_name_bytes_max);
    var digits: [32]u8 = undefined;
    const index = std.fmt.bufPrintSentinel(&digits, "{d}", .{number}, 0) catch unreachable;
    rv.*.s = @ptrCast(@constCast(field.ptr));
    if (engine_store.copy_text(ix, field)) |owned| {
        rv.*.s = @ptrCast(@constCast(owned.ptr));
    }
    _ = engine_store.set_element(array, ix, index, rv);
}

/// C `array_unify_name`: ensure every worker has every index of one array and
/// reduce the per-worker values into one sum.
fn unify_name(nm: [*:0]const u8, cid: c_int) void {
    assert(cid >= 0 and cid < Ncore);
    if (Ncore <= 1) return;
    const name = std.mem.span(nm);
    const first = engine_store.find_array(0, name, true) orelse return;
    do_lock(cid, 11);
    if (first.unified) {
        do_unlock(cid, 11);
        if (verbose != 0) {
            _ = fprintf(c_stdio.stderr(), "error: duplicate call to a_unify for '%s'\n",
                c_name(name));
        }
        return;
    }
    first.unified = true;
    do_unlock(cid, 11);
    assert(first.unified);
    var ix: c_int = 1;
    while (ix < Ncore) : (ix += 1) {
        const other = engine_store.find_array(ix, name, false) orelse continue;
        if (first.typ != other.typ) {
            _ = fprintf(
                c_stdio.stderr(),
                "warning: a_unify, array %s has a different type on cpu %d and %d\n",
                c_name(name),
                @as(c_int, 0),
                ix,
            );
        }
        for (other.buckets) |bucket| {
            var entry = bucket;
            while (entry) |element| : (entry = element.next) {
                _ = engine_store.get_element(first, 0, element.index, true);
            }
        }
    }
    for (first.buckets) |bucket| {
        var entry = bucket;
        while (entry) |element| : (entry = element.next) {
            var rv: abi.rtype = std.mem.zeroes(abi.rtype);
            rv.rtyp = first.typ;
            ix = 0;
            while (ix < Ncore) : (ix += 1) {
                const worker = engine_store.find_array(ix, name, true) orelse continue;
                const found = engine_store.get_element(worker, ix, element.index, true) orelse
                    continue;
                rv.val += @floatFromInt(found.value);
                if (found.text != null and std.mem.len(found.text) > 0 and rv.s == null) {
                    rv.s = found.text;
                }
                if (found.pointer != null and rv.ptr == null) rv.ptr = found.pointer;
            }
            ix = 0;
            while (ix < Ncore) : (ix += 1) {
                const worker = engine_store.find_array(ix, name, true) orelse continue;
                _ = engine_store.set_element(worker, ix, element.index, &rv);
            }
        }
    }
}
