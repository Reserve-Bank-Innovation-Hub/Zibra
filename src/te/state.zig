// SPDX-License-Identifier: Apache-2.0

//! Automaton states, transitions, active sets and snapshots.
//!
//! A `State` is one NFA state; a `Trans` is one labelled edge; a `List` is one
//! active-set entry. The C keeps the canonical states in a flat array and one
//! active list per worker. The port keeps the same layout and ownership.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const bindings = @import("bindings.zig");
const ranges = @import("ranges.zig");
const regex = @import("regex.zig");

/// Creates the canonical states and the per-worker snapshot arrays. The C's
/// `mk_states`.
pub fn mk_states(nr: c_int) void {
    assert(nr >= 0);
    abi.nr_states = nr;
    const count: usize = @intCast(nr + 1);
    abi.states = abi.emalloc_array(abi.State, count, 98);
    abi.states[@intCast(nr)].accept = 1;
    var index: c_int = 0;
    while (index <= nr) : (index += 1) {
        abi.states[@intCast(index)].seq = index;
        abi.states[@intCast(index)].bindings = abi.emalloc_array(
            [*c]abi.Store,
            @intCast(abi.Ncore),
            98,
        );
    }
    var worker: c_int = 0;
    while (worker < abi.Ncore) : (worker += 1) {
        const ix: usize = @intCast(worker);
        abi.thrl[@intCast(ix)].snapshot = abi.emalloc_array([*c]abi.Snapshot, count, 98);
        abi.thrl[@intCast(ix)].snap_pop = abi.emalloc_array([*c]abi.Snapshot, count, 98);
        var slot: usize = 0;
        while (slot < count) : (slot += 1) {
            abi.thrl[@intCast(ix)].snapshot[slot] = abi.emalloc_obj(abi.Snapshot, 98);
            abi.thrl[@intCast(ix)].snap_pop[slot] = abi.emalloc_obj(abi.Snapshot, 98);
        }
    }
}

/// Copies the snapshot for state `from` into state `into`. The C's
/// `copy_snapshot`.
pub fn copy_snapshot(from: c_int, into: c_int, ix: c_int) void {
    assert(from >= 0);
    assert(into >= 0);
    assert(ix >= 0 and ix < abi.Ncore);
    if (from == into) return;
    const worker = &abi.thrl[@intCast(ix)];
    const source = worker.snapshot[@intCast(from)];
    const target = worker.snapshot[@intCast(into)];
    target.*.n = source.*.n;
    target.*.p = source.*.p;
}

/// Creates one transition edge. A null `pat` is an epsilon edge. The C mutates
/// the pattern text to split a `name:text` binding and to remove a backslash.
pub fn mk_trans(src: c_int, match: c_int, pat: [*c]u8, dest: c_int, cond: c_int) void {
    assert(src >= 0);
    assert(src < abi.nr_states);
    assert(abi.states != null);
    const trans = abi.emalloc_obj(abi.Trans, 100);
    var pattern = pat;
    if (pattern != null and pattern[0] != '[') {
        const colon = abi.strchr(pattern, ':');
        if (colon != null) {
            if (colon > pattern and (colon - 1)[0] == '\\') {
                const length = abi.strlen(pattern) + 1;
                const copy = abi.emalloc_array(u8, length, 101);
                (colon - 1)[0] = 0;
                _ = abi.strncpy(copy, pattern, length);
                _ = abi.strncat(copy, colon, length);
                pattern = copy;
            } else if (colon[1] != 0) {
                if (colon == pattern) {
                    pattern = colon + 1;
                    trans.*.recall = pattern;
                } else {
                    colon[0] = 0;
                    trans.*.saveas = pattern;
                    pattern = colon + 1;
                }
            }
        }
    }
    if (pattern != null and pattern[0] == '/' and abi.strlen(pattern) > 1) {
        const compiled = regex.start(pattern + 1, 0);
        if (compiled == null) return;
        trans.*.t = compiled;
    }
    if (pattern != null and abi.streq_slice(pattern, "|\\|")) _ = abi.strcpy(pattern, "||");
    trans.*.cond = cond;
    trans.*.match = match;
    trans.*.pat = pattern;
    trans.*.dest = dest;
    trans.*.nxt = abi.states[@intCast(src)].trans;
    abi.states[@intCast(src)].trans = trans;
    if (pattern != null and pattern[0] == '[') trans.*.or_ = ranges.range(pattern);
    if (abi.verbose > 1) {
        _ = abi.printf(
            "N%d - %s%s -> N%d;\n",
            src,
            if (match != 0) abi.cstr("") else abi.cstr("!"),
            if (pattern != null) pattern else abi.cstr("-nil-"),
            dest,
        );
    }
}

/// Moves one active entry out of the list and recycles its bindings.
pub fn leave_state(src: c_int, into: c_int, ix: c_int) void {
    assert(src >= 0);
    assert(into >= 0 and into < 3);
    assert(ix >= 0 and ix < abi.Ncore);
    const worker = &abi.thrl[@intCast(ix)];
    var previous: [*c]abi.List = null;
    var entry = worker.curstates[@intCast(into)];
    while (entry != null) {
        if (entry.*.s != null and entry.*.s.*.seq == src) {
            var binding = entry.*.s.*.bindings[@intCast(ix)];
            while (binding != null) {
                const next_binding = binding.*.nxt;
                binding.*.nxt = worker.free_stored;
                worker.free_stored = binding;
                binding = next_binding;
            }
            entry.*.s.*.bindings[@intCast(ix)] = null;
            if (entry.*.s != &abi.states[@intCast(entry.*.s.*.seq)]) {
                entry.*.s.*.nxt = worker.free_state;
                worker.free_state = entry.*.s;
            }
            if (previous != null) {
                previous.*.nxt = entry.*.nxt;
            } else {
                worker.curstates[@intCast(into)] = entry.*.nxt;
            }
            entry.*.nxt = worker.freelist;
            worker.freelist = entry;
            break;
        }
        previous = entry;
        entry = entry.*.nxt;
    }
}

/// Prepends `chain` to a state's bindings for `ix`, newest first.
fn prepend_bindings(slot: *allowzero [*c]abi.Store, chain: [*c]abi.Store, ix: c_int) void {
    assert(@intFromPtr(slot) != 0);
    assert(ix >= 0 and ix < abi.Ncore);
    var carried = chain;
    while (carried != null) {
        const store = bindings.get_store(carried, ix);
        store.*.nxt = slot.*;
        slot.* = store;
        carried = carried.*.nxt;
    }
}

/// True when the chain already holds a binding with the same name and text.
fn holds_binding(chain: [*c]abi.Store, want: [*c]abi.Store) bool {
    assert(want != null);
    assert(@intFromPtr(want) != 0);
    var known = chain;
    while (known != null) : (known = known.*.nxt) {
        if (abi.streq(known.*.name, want.*.name) and
            abi.streq(known.*.text, want.*.text)) return true;
    }
    return false;
}

/// Finds the active entry for state `src` in one worker's `into` set.
fn find_entry(worker: *allowzero abi.ThreadLocal, into: c_int, src: c_int) [*c]abi.List {
    assert(@intFromPtr(worker) != 0);
    assert(into >= 0 and into < 3);
    var entry = worker.curstates[@intCast(into)];
    while (entry != null) : (entry = entry.*.nxt) {
        if (entry.*.s != null and entry.*.s.*.seq == src) return entry;
    }
    return null;
}

/// Takes one active-list record from the worker's free list.
fn take_entry(worker: *allowzero abi.ThreadLocal, ix: c_int) [*c]abi.List {
    assert(@intFromPtr(worker) != 0);
    assert(ix >= 0 and ix < abi.Ncore);
    if (worker.freelist != null) {
        const entry = worker.freelist;
        worker.freelist = worker.freelist.*.nxt;
        entry.*.nxt = null;
        return entry;
    }
    return abi.alloc_obj(abi.List, ix, 103);
}

/// Gives a new active entry its own copy of state `src` plus the bindings.
fn make_entry_state(
    entry: [*c]abi.List,
    bnd: [*c]abi.Store,
    new: [*c]abi.Store,
    src: c_int,
    ix: c_int,
) void {
    assert(entry != null);
    assert(src >= 0 and src <= abi.nr_states);
    assert(ix >= 0 and ix < abi.Ncore);
    const worker = &abi.thrl[@intCast(ix)];
    if (worker.free_state != null) {
        entry.*.s = worker.free_state;
        worker.free_state = worker.free_state.*.nxt;
        entry.*.s.*.nxt = null;
    } else {
        entry.*.s = abi.alloc_obj(abi.State, ix, 104);
        entry.*.s.*.bindings = abi.alloc_array(
            [*c]abi.Store,
            @intCast(abi.Ncore),
            ix,
            104,
        );
    }
    const canonical = &abi.states[@intCast(src)];
    entry.*.s.*.seq = canonical.seq;
    entry.*.s.*.accept = canonical.accept;
    entry.*.s.*.trans = canonical.trans;
    entry.*.s.*.nxt = canonical.nxt;
    entry.*.s.*.bindings[@intCast(ix)] = canonical.bindings[@intCast(ix)];
    if (new != null) prepend_bindings(&entry.*.s.*.bindings[@intCast(ix)], new, ix);
    prepend_bindings(&entry.*.s.*.bindings[@intCast(ix)], bnd, ix);
}

/// Adds an active entry, carrying bindings forward. An entry already present
/// for `src` receives the new bindings instead of a second entry.
pub fn mk_active(
    bnd: [*c]abi.Store,
    new: [*c]abi.Store,
    orig: c_int,
    src: c_int,
    into: c_int,
    ix: c_int,
) void {
    assert(orig >= 0 and orig <= abi.nr_states);
    assert(src >= 0 and src <= abi.nr_states);
    assert(into >= 0 and into < 3);
    assert(ix >= 0 and ix < abi.Ncore);
    copy_snapshot(orig, src, ix);
    const worker = &abi.thrl[@intCast(ix)];
    if (find_entry(worker, into, src)) |entry| {
        if (bnd == null and new == null) return;
        const slot = &entry.*.s[0].bindings[@intCast(ix)];
        if (new != null and !holds_binding(slot.*, new)) prepend_bindings(slot, new, ix);
        prepend_bindings(slot, bnd, ix);
        return;
    }
    const entry = take_entry(worker, ix);
    if (bnd == null and new == null) {
        entry.*.s = &abi.states[@intCast(src)];
    } else {
        make_entry_state(entry, bnd, new, src, ix);
    }
    entry.*.nxt = worker.curstates[@intCast(into)];
    worker.curstates[@intCast(into)] = entry;
    if (abi.verbose != 0) list_states("\t\t\t", into, ix);
}

/// Copies one worker's active set from `src` into `dst`.
pub fn copy_list(src: c_int, ix: c_int, dst: c_int) void {
    assert(src >= 0 and src < 3);
    assert(dst >= 0 and dst < 3);
    assert(ix >= 0 and ix < abi.Ncore);
    var entry = abi.thrl[@intCast(ix)].curstates[@intCast(src)];
    while (entry != null) {
        mk_active(
            entry.*.s.*.bindings[@intCast(ix)],
            null,
            entry.*.s.*.seq,
            entry.*.s.*.seq,
            dst,
            ix,
        );
        entry = entry.*.nxt;
    }
}

/// Returns a whole active list to the worker's free lists.
pub fn free_list(n: c_int, ix: c_int) void {
    assert(n >= 0 and n < 3);
    assert(ix >= 0 and ix < abi.Ncore);
    const worker = &abi.thrl[@intCast(ix)];
    var entry = worker.curstates[@intCast(n)];
    while (entry != null) {
        const next = entry.*.nxt;
        entry.*.nxt = worker.freelist;
        worker.freelist = entry;
        var binding = entry.*.s.*.bindings[@intCast(ix)];
        while (binding != null) {
            const next_binding = binding.*.nxt;
            binding.*.nxt = worker.free_stored;
            worker.free_stored = binding;
            binding = next_binding;
        }
        entry.*.s.*.bindings[@intCast(ix)] = null;
        if (abi.states != null and entry.*.s != &abi.states[@intCast(entry.*.s.*.seq)]) {
            entry.*.s.*.nxt = worker.free_state;
            worker.free_state = entry.*.s;
        }
        entry.*.s = null;
        entry = next;
    }
    worker.curstates[@intCast(n)] = null;
}

/// Reports whether state `dest` is accepting. On success the C records the
/// match and resets the active set to the initial list.
pub fn is_accepting(b: [*c]abi.Store, dest: c_int, ix: c_int) bool {
    assert(dest >= 0 and dest <= abi.nr_states);
    assert(ix >= 0 and ix < abi.Ncore);
    if (abi.states[@intCast(dest)].accept == 0) return false;
    const worker = &abi.thrl[@intCast(ix)];
    abi.add_match(worker.tcur, worker.q_now, b, 1, ix);
    if (abi.verbose != 0) {
        _ = abi.printf("%s:%d..", worker.tcur.*.fnm, worker.tcur.*.lnr);
        if (!abi.streq(worker.tcur.*.fnm, worker.q_now.*.fnm)) {
            _ = abi.printf("%s:", worker.q_now.*.fnm);
        }
        _ = abi.printf("%d: matches (state %d) bindings: %p\n", worker.q_now.*.lnr, dest, b);
    }
    free_list(1 - worker.current, ix);
    copy_list(2, ix, 1 - worker.current);
    worker.fullmatch = 1;
    return true;
}

/// Prints one active list in verbose mode.
pub fn list_states(tag: [*c]const u8, n: c_int, ix: c_int) void {
    assert(tag != null);
    _ = abi.printf("%s", tag);
    var entry = abi.thrl[@intCast(ix)].curstates[@intCast(n)];
    while (entry != null) {
        if (entry.*.s != null) {
            var trans = entry.*.s.*.trans;
            while (trans != null) {
                _ = abi.printf(
                    "%d->%d%s%s ",
                    entry.*.s.*.seq,
                    trans.*.dest,
                    if (entry.*.s.*.bindings[@intCast(ix)] != null)
                        abi.cstr("*")
                    else
                        abi.cstr(" "),
                    if (entry.*.s.*.accept != 0) abi.cstr("+") else abi.cstr(" "),
                );
                _ = abi.printf(
                    "[m=%d, p=%s] ",
                    trans.*.match,
                    trans.*.pat,
                );
                if (trans.*.nxt != null) _ = abi.printf("\n%s", tag);
                trans = trans.*.nxt;
            }
            if (entry.*.s.*.bindings[@intCast(ix)] != null) {
                var binding = entry.*.s.*.bindings[@intCast(ix)];
                while (binding != null) {
                    _ = abi.printf("<%s::%s> ", binding.*.name, binding.*.text);
                    binding = binding.*.nxt;
                }
            }
            if (entry.*.nxt != null) _ = abi.printf("\n%s", tag);
        }
        entry = entry.*.nxt;
    }
    _ = abi.printf("\n");
}
