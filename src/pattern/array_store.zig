// SPDX-License-Identifier: Apache-2.0

//! The fixed-capacity associative-array table behind `array.zig`.
//!
//! Cobra's `cobra_array.c` keeps a linked list of arrays per worker and, in
//! each array, a chained hash table that doubles when it gets full. Every array
//! header, element and name comes from the worker heap, so a run can allocate
//! at any moment. Tiger Style forbids that: this file reserves one
//! `WorkerStorage` block per worker at start-up and hands slots out from
//! high-water marks and free lists. Nothing allocates after `array.ini_arrays`.
//!
//! Why the shape differs from the C and why that is invisible:
//!
//! * The C grows `ht` from 512 buckets. A fixed bucket count changes only how
//!   many elements share a chain. Lookup compares the full hash and the index
//!   bytes, so a hit is identical; the one iteration that crosses buckets
//!   (`array_unify`) sums per index and picks the first non-empty string per
//!   index, both independent of bucket order.
//! * `Arr_var`/`Arr_el` are plain Zig records, not `extern struct`s: nothing
//!   outside this module ever sees them (the exported ABI is strings, integers
//!   and `Lextok *`). The engine's `Arr_*_t` names do not exist in C headers.
//! * The C keeps a name buffer per header and per element and reuses it when a
//!   recycled slot gets a shorter name. The rewrite copies every name into one
//!   monotonic per-worker arena. The C leaks the replaced buffers too, so the
//!   observable lifetime is the same; the arena just bounds it and reports
//!   `error`-free `null` when full.
//! * `find_array_index`'s C cache is a single static shared by every worker
//!   (`static Arr_el *last_e`, with a comment that it should be per worker).
//!   It is per worker here: a worker cannot read another worker's array, and a
//!   `-N1` and `-N4` run therefore return the same elements in the same order.
//!
//! Every loop is bounded by the lengths of the worker's reserved slices; a
//! caller that wants a smaller table passes smaller storage to
//! `worker_storage_type`, which is how the tests exhaust one on purpose.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");

/// The C value-type numbers (`Renum` in `cobra.h`).
pub const undef: c_uint = 0;
pub const val: c_uint = 1;
pub const str: c_uint = 2;
pub const ptr: c_uint = 3;
pub const stp: c_uint = 4;
pub const prcd: c_uint = 5;

/// One `Basename[A_Index]` binding header, C's `Arr_var` without the fields the
/// rewrite derives (`len`, `h_mask`, `h_limit`) or the C pointer spelling.
///
/// Every reference field has a row in `src/owner.zig`:
/// `name`/`buckets` point into the worker's reserved arena, the links point at
/// slots of the same worker.
pub const Array_var = struct {
    /// C `name`: basename, NUL-terminated bytes inside the worker arena.
    name: []const u8 = "",
    /// C `size`: elements currently in the array.
    size: u32 = 0,
    /// C `cdepth`: call depth where the array was declared.
    cdepth: i32 = 0,
    /// C `unified`: `a_unify` already ran for this array.
    unified: bool = false,
    /// C `typ`: `Renum` of the stored values.
    typ: c_uint = undef,
    /// C `all`: every element, newest first.
    all: ?*Array_element = null,
    /// C `ht`: hash chains; a slice of the worker's bucket storage.
    buckets: []?*Array_element = &.{},
    /// C `nxt`: next array in this worker's name chain.
    next: ?*Array_var = null,
    /// C `nxt` on `free_arr`: next recycled header.
    free_next: ?*Array_var = null,
};

/// One array element, C's `Arr_el`.
pub const Array_element = struct {
    /// C `h`: full hash of `index`.
    hash: u32 = 0,
    /// C `a_index`: index text, NUL-terminated inside the worker arena.
    index: []const u8 = "",
    /// C `val`: integer value seen by arithmetic and `array_sum`.
    value: i32 = 0,
    /// C `s`: string value, borrowed from whoever supplied it (see owner.zig).
    text: [*c]u8 = null,
    /// C `p`: token reference, borrowed from the token pool (see owner.zig).
    pointer: [*c]abi.prim = null,
    /// C `forw`: older element in `all`.
    forward: ?*Array_element = null,
    /// C `back`: newer element in `all`.
    backward: ?*Array_element = null,
    /// C `nxt`: next element in a hash chain, or on `free_els`.
    next: ?*Array_element = null,
};

/// One worker's cursors over slices of its `WorkerStorage`.
pub const Worker = struct {
    arrays: []Array_var = &.{},
    elements: []Array_element = &.{},
    buckets: []?*Array_element = &.{},
    names: []u8 = &.{},
    /// C `statstring[ix]`: the scratch `derive_string` writes an index to.
    scratch: []u8 = &.{},

    arrays_used: usize = 0,
    elements_used: usize = 0,
    names_used: usize = 0,
    head: ?*Array_var = null,
    free_arrays: ?*Array_var = null,
    free_elements: ?*Array_element = null,
    /// C `find_array_index`'s per-worker cache. `last_name` is the caller's
    /// NUL-terminated array name, as in C; it outlives the call.
    last_index: ?*Array_element = null,
    last_name: ?[*:0]const u8 = null,
    last_n: c_int = 1,

    pub fn init(worker: *Worker) void {
        assert(worker.arrays.len > 0);
        assert(worker.elements.len > 0);
        assert(worker.buckets.len % worker.arrays.len == 0);
        assert(worker.names.len > 0);
        assert(worker.scratch.len > 0);
        worker.arrays_used = 0;
        worker.elements_used = 0;
        worker.names_used = 0;
        worker.head = null;
        worker.free_arrays = null;
        worker.free_elements = null;
        worker.last_index = null;
        worker.last_name = null;
        worker.last_n = 1;
    }

    pub fn bucket_count(worker: *const Worker) usize {
        assert(worker.arrays.len > 0);
        const count = worker.buckets.len / worker.arrays.len;
        assert(count > 0 and std.math.isPowerOfTwo(count));
        return count;
    }
};

/// The reserved arrays for one worker plus the control block that indexes them.
pub fn worker_storage_type(
    comptime array_count_max: usize,
    comptime element_count_max: usize,
    comptime bucket_count: usize,
    comptime name_bytes_max: usize,
    comptime scratch_bytes: usize,
) type {
    assert(array_count_max > 0);
    assert(element_count_max > 0);
    assert(bucket_count > 0 and std.math.isPowerOfTwo(bucket_count));
    assert(name_bytes_max > 0);
    assert(scratch_bytes > 0);
    return struct {
        const Self = @This();

        arrays: [array_count_max]Array_var = undefined,
        elements: [element_count_max]Array_element = undefined,
        buckets: [array_count_max * bucket_count]?*Array_element = undefined,
        names: [name_bytes_max]u8 = undefined,
        scratch: [scratch_bytes]u8 = undefined,
        control: Worker = .{},

        pub fn init(storage: *Self) void {
            assert(storage.arrays.len > 0);
            storage.control = .{};
            storage.control.arrays = storage.arrays[0..];
            storage.control.elements = storage.elements[0..];
            storage.control.buckets = storage.buckets[0..];
            storage.control.names = storage.names[0..];
            storage.control.scratch = storage.scratch[0..];
            assert(storage.control.arrays.len == storage.arrays.len);
            storage.control.init();
        }
    };
}

/// A table of workers. The production table points at one reserved storage
/// block per live thread; the tests point at small blocks on the stack.
pub const Store = struct {
    workers: []?*Worker = &.{},
    /// Scratch list used by `array_unify` when no name is given.
    alist_names: []?[*:0]const u8 = &.{},

    pub fn init(store: *Store, workers: []?*Worker, alist_names: []?[*:0]const u8) void {
        assert(workers.len > 0);
        @memset(workers, null);
        store.workers = workers;
        store.alist_names = alist_names;
        assert(store.workers.len == workers.len);
    }

    /// Attaches a reserved worker block. The block must live as long as the
    /// table and must not already be attached.
    pub fn attach(store: *Store, ix: c_int, worker: *Worker) void {
        assert(ix >= 0);
        const index: usize = @intCast(ix);
        assert(index < store.workers.len);
        assert(store.workers[index] == null);
        // `hmalloc` returns word-aligned memory, which is this type's
        // strictest alignment requirement (slices and pointers).
        assert(@alignOf(Worker) <= @alignOf(usize));
        worker.init();
        store.workers[index] = worker;
        assert(store.workers[index] == worker);
    }

    /// The worker control block, or null when the index is outside this table.
    pub fn worker_state(store: *Store, ix: c_int) ?*Worker {
        assert(store.workers.len > 0);
        assert(ix >= 0);
        const index: usize = @intCast(ix);
        if (index >= store.workers.len) return null;
        return store.workers[index];
    }

    /// C `find_array(nm, ix, mk)`: the visible array named `name` at the
    /// worker's current call depth, or a fresh one when `make`.
    pub fn find_array(
        store: *Store,
        ix: c_int,
        name: []const u8,
        make: bool,
    ) ?*Array_var {
        // Every argument is validated here even though `worker_state` also
        // checks `ix`: a caller elsewhere in the tree may be wrong, and this
        // function is the boundary that must catch it. The cost is measured and
        // accepted; safety is not traded for Ir.
        assert(store.workers.len > 0);
        assert(ix >= 0 and ix < Ncore);
        assert(Cdepth != null);
        const worker = store.worker_state(ix) orelse return null;
        assert(worker.arrays.len > 0);
        // Inlined `depth(ix)`: this is the hot lookup path, and the call plus
        // its assertions cost more than the two loads it wraps.
        const level = Cdepth[@intCast(ix)];
        var best: ?*Array_var = null;
        var best_level: i32 = -1;
        var entry = worker.head;
        while (entry) |array| : (entry = array.next) {
            if (std.mem.eql(u8, array.name, name) and
                array.cdepth > best_level and array.cdepth <= level)
            {
                best = array;
                best_level = array.cdepth;
            }
        }
        // The loop only records a candidate whose depth is within the level, so
        // this cannot fail; it is checked anyway because a future edit to the
        // condition must not be able to break the invariant silently.
        assert(best == null or best.?.cdepth <= level);
        if (best) |found| return found;
        if (!make) return null;
        return store.open_array(worker, ix, name, level);
    }

    /// C `get_array_element(a, el, mk, ix)`.
    pub fn get_element(
        store: *Store,
        array: *Array_var,
        ix: c_int,
        index: []const u8,
        make: bool,
    ) ?*Array_element {
        const worker = store.worker_state(ix) orelse return null;
        assert(array.size <= worker.elements.len);
        const count = worker.bucket_count();
        const hash = hash_index(index);
        const bucket = hash & (count - 1);
        var previous: ?*Array_element = null;
        var entry = array.buckets[bucket];
        while (entry) |element| {
            if (element.hash > hash) break;
            if (element.hash == hash and std.mem.eql(u8, element.index, index)) {
                return element;
            }
            previous = element;
            entry = element.next;
        }
        if (!make) return null;
        const owned = store.copy_text(ix, index) orelse return null;
        const element = take_element(worker) orelse return null;
        element.* = .{ .hash = hash, .index = owned };
        array.size += 1;
        element.forward = array.all;
        if (array.all) |newer| newer.backward = element;
        array.all = element;
        if (previous) |before| {
            element.next = before.next;
            before.next = element;
        } else {
            element.next = array.buckets[bucket];
            array.buckets[bucket] = element;
        }
        assert(array.size > 0);
        return element;
    }

    /// C `find_array_element`: find or create the array and its element.
    pub fn find_element(
        store: *Store,
        ix: c_int,
        name: []const u8,
        index: []const u8,
        make: bool,
    ) ?*Array_element {
        assert(ix >= 0);
        assert(index.len <= std.math.maxInt(u32));
        const array = store.find_array(ix, name, make) orelse return null;
        return store.get_element(array, ix, index, make);
    }

    /// C `set_array_element(a, el, rv, ix)`; false when the element could
    /// not be created (capacity exhaustion).
    pub fn set_element(
        store: *Store,
        array: *Array_var,
        ix: c_int,
        index: []const u8,
        rv: *abi.rtype,
    ) bool {
        assert(rv.rtyp <= prcd);
        assert(array.typ <= prcd);
        const element = store.get_element(array, ix, index, true) orelse return false;
        if (rv.rtyp == undef) rv.rtyp = array.typ;
        switch (rv.rtyp) {
            undef => {
                rv.rtyp = val;
                element.value = from_float(rv.val);
            },
            val => element.value = from_float(rv.val),
            str => {
                element.text = rv.s;
                const digit = rv.s != null and rv.s[0] >= '0' and rv.s[0] <= '9';
                element.value = if (digit) decimal(rv.s) else 1;
            },
            ptr => {
                element.pointer = rv.ptr;
                element.value = 1;
            },
            else => {},
        }
        array.typ = rv.rtyp;
        return true;
    }

    /// C `rm_array_element(nm, el, ix)`: removes an element only from an
    /// array declared at the current depth, exactly as the C does.
    pub fn remove_element(store: *Store, ix: c_int, name: []const u8, index: []const u8) void {
        const array = store.find_array(ix, name, false) orelse return;
        const worker = store.worker_state(ix) orelse return;
        assert(ix >= 0);
        assert(array.size <= worker.elements.len);
        const level = depth(ix);
        const count = worker.bucket_count();
        const hash = hash_index(index);
        const bucket = hash & (count - 1);
        var previous: ?*Array_element = null;
        var entry = array.buckets[bucket];
        while (entry) |element| {
            if (element.hash > hash) break;
            if (element.hash == hash and std.mem.eql(u8, element.index, index) and
                array.cdepth == level)
            {
                if (element.backward) |newer| {
                    newer.forward = element.forward;
                } else {
                    array.all = element.forward;
                }
                if (element.forward) |older| {
                    older.backward = element.backward;
                    element.forward = null;
                }
                element.backward = null;
                if (previous) |before| {
                    before.next = element.next;
                } else {
                    array.buckets[bucket] = element.next;
                }
                element.next = worker.free_elements;
                worker.free_elements = element;
                array.size -= 1;
                break;
            }
            previous = element;
            entry = element.next;
        }
    }

    /// C `recycle_els`: every element goes to the free chain, every bucket
    /// is cleared, `size` becomes zero.
    pub fn recycle_elements(store: *Store, ix: c_int, array: *Array_var) void {
        const worker = store.worker_state(ix) orelse return;
        assert(array.size <= worker.elements.len);
        var entry = array.all;
        while (entry) |element| {
            const older = element.forward;
            element.forward = null;
            element.backward = null;
            element.next = worker.free_elements;
            worker.free_elements = element;
            entry = older;
        }
        for (array.buckets) |*bucket| bucket.* = null;
        array.all = null;
        array.size = 0;
        assert(array.all == null and array.size == 0);
    }

    /// C `rm_aname(a, one, ix)`. Returns true when at least one array was
    /// removed; false means the caller must fall back to `rm_var`.
    pub fn remove_array(store: *Store, ix: c_int, name: []const u8, one: bool) bool {
        const worker = store.worker_state(ix) orelse return false;
        const level = depth(ix);
        assert(level >= 0);
        const best = if (one) store.find_array(ix, name, false) else null;
        var removed: usize = 0;
        var previous: ?*Array_var = null;
        var entry = worker.head;
        while (entry) |array| {
            const next = array.next;
            const selected = if (one)
                best != null and array == best.?
            else
                array.cdepth > level;
            if (selected) {
                removed += 1;
                if (best != null and best.?.cdepth == 0) {
                    // A global stays on the chain; only its elements go.
                    store.recycle_elements(ix, array);
                } else {
                    if (previous) |before| {
                        before.next = next;
                    } else {
                        worker.head = next;
                    }
                    store.recycle_elements(ix, array);
                    array.next = worker.free_arrays;
                    worker.free_arrays = array;
                }
            } else {
                previous = array;
            }
            entry = next;
        }
        assert(removed <= worker.arrays.len);
        return removed != 0;
    }

    /// C `find_array_index(nm, n, ix)`: element `n` counting from the
    /// newest, with the C's one-step cache (per worker here).
    pub fn find_index(
        store: *Store,
        ix: c_int,
        name: [*:0]const u8,
        n: c_int,
    ) ?*Array_element {
        const worker = store.worker_state(ix) orelse return null;
        assert(worker.arrays.len > 0);
        if (n < 0) return null;
        assert(n >= 0);
        if (n == worker.last_n + 1 and worker.last_index != null and
            worker.last_name != null and
            std.mem.eql(u8, std.mem.span(worker.last_name.?), std.mem.span(name)))
        {
            worker.last_n += 1;
            worker.last_index = worker.last_index.?.forward;
            return worker.last_index;
        }
        const array = store.find_array(ix, std.mem.span(name), false) orelse return null;
        if (array.size < @as(u32, @intCast(n))) return null;
        var element = array.all;
        var count: c_int = 0;
        while (count < n) : (count += 1) {
            element = element.?.forward;
        }
        worker.last_index = element;
        worker.last_n = n;
        worker.last_name = name;
        return element;
    }

    /// C `array_sum_el`: the value of one index summed over all workers.
    pub fn sum_element(store: *Store, name: [*:0]const u8, index: [*:0]const u8) i32 {
        assert(Ncore > 0);
        assert(std.mem.len(name) <= std.math.maxInt(u32));
        var total: i32 = 0;
        const hash = hash_index(std.mem.span(index));
        var ix: c_int = 0;
        while (ix < Ncore) : (ix += 1) {
            const array = store.find_array(ix, std.mem.span(name), false) orelse continue;
            const worker = store.worker_state(ix) orelse continue;
            const count = worker.bucket_count();
            const bucket = hash & (count - 1);
            var entry = array.buckets[bucket];
            while (entry) |element| : (entry = element.next) {
                if (element.hash > hash) break;
                if (element.hash == hash and
                    std.mem.eql(u8, element.index, std.mem.span(index)))
                {
                    total +%= element.value;
                }
            }
        }
        return total;
    }

    /// C `mk_alist`: the distinct array names visible on each worker, in
    /// discovery order. Returns how many were stored.
    pub fn build_alist(store: *Store) usize {
        assert(Ncore > 0);
        var used: usize = 0;
        var ix: c_int = 0;
        while (ix < Ncore) : (ix += 1) {
            const worker = store.worker_state(ix) orelse continue;
            const level = depth(ix);
            var entry = worker.head;
            while (entry) |array| : (entry = array.next) {
                if (array.cdepth != level) continue;
                if (used == store.alist_names.len) break;
                var known = false;
                for (store.alist_names[0..used]) |name| {
                    known = known or std.mem.eql(u8, std.mem.span(name.?), array.name);
                }
                if (known) continue;
                store.alist_names[used] = @ptrCast(array.name.ptr);
                used += 1;
            }
        }
        assert(used <= store.alist_names.len);
        return used;
    }

    /// Copies `bytes` and a terminator into the worker arena. Returns null
    /// when the arena is full; the caller treats that as exhaustion.
    pub fn copy_text(store: *Store, ix: c_int, bytes: []const u8) ?[]const u8 {
        const worker = store.worker_state(ix) orelse return null;
        assert(worker.names_used <= worker.names.len);
        if (bytes.len + 1 > worker.names.len - worker.names_used) return null;
        const start = worker.names_used;
        @memcpy(worker.names[start..][0..bytes.len], bytes);
        worker.names[start + bytes.len] = 0;
        worker.names_used = start + bytes.len + 1;
        const owned = worker.names[start..][0..bytes.len];
        assert(worker.names[start + bytes.len] == 0);
        return owned;
    }

    /// Opens a fresh header for `name` at `level`.
    fn open_array(
        store: *Store,
        worker: *Worker,
        ix: c_int,
        name: []const u8,
        level: i32,
    ) ?*Array_var {
        const header = take_array(worker) orelse return null;
        const owned = store.copy_text(ix, name) orelse {
            header.next = worker.free_arrays;
            worker.free_arrays = header;
            return null;
        };
        header.* = .{ .name = owned, .cdepth = level, .next = worker.head };
        const count = worker.bucket_count();
        const slot = (@intFromPtr(header) - @intFromPtr(&worker.arrays[0])) /
            @sizeOf(Array_var);
        assert(slot < worker.arrays.len);
        header.buckets = worker.buckets[slot * count ..][0..count];
        @memset(header.buckets, null);
        worker.head = header;
        assert(worker.head == header);
        return header;
    }
};

/// Pops a recycled header, or takes the next unused slot.
fn take_array(worker: *Worker) ?*Array_var {
    assert(worker.arrays.len > 0);
    assert(worker.arrays_used <= worker.arrays.len);
    if (worker.free_arrays) |recycled| {
        worker.free_arrays = recycled.free_next;
        recycled.free_next = null;
        return recycled;
    }
    if (worker.arrays_used == worker.arrays.len) return null;
    const header = &worker.arrays[worker.arrays_used];
    worker.arrays_used += 1;
    return header;
}

/// Pops a recycled element, or takes the next unused slot.
fn take_element(worker: *Worker) ?*Array_element {
    assert(worker.elements.len > 0);
    assert(worker.elements_used <= worker.elements.len);
    if (worker.free_elements) |recycled| {
        worker.free_elements = recycled.next;
        recycled.next = null;
        return recycled;
    }
    if (worker.elements_used == worker.elements.len) return null;
    const element = &worker.elements[worker.elements_used];
    worker.elements_used += 1;
    return element;
}

/// The worker's current call depth, C's `Cdepth[ix]`.
fn depth(ix: c_int) i32 {
    assert(ix >= 0 and ix < Ncore);
    assert(Cdepth != null);
    return Cdepth[@intCast(ix)];
}

/// C `hasher` (`cobra_links.c`) over a slice. The C function takes a NUL-
/// terminated string and measures it with `strlen`; the table's API is a slice,
/// which need not be terminated (tests build indices with `bufPrint`). This is
/// the same algorithm, byte for byte, so an index hashes to the C value; the
/// test compares it with the engine's `hasher` for terminated inputs.
pub fn hash_index(text: []const u8) u32 {
    assert(text.len <= std.math.maxInt(u32));
    var h: u32 = @intCast(text.len);
    var len = text.len >> 2;
    var at: usize = 0;
    while (len > 0) : (len -= 1) {
        h +%= hash16(text, at);
        const tmp = (hash16(text, at + 2) << 11) ^ h;
        h = (h << 16) ^ tmp;
        at += 4;
        h +%= h >> 11;
    }
    switch (text.len & 3) {
        3 => {
            h +%= hash16(text, at);
            h ^= h << 16;
            h ^= @as(u32, text[at + 2]) << 18;
            h +%= h >> 11;
        },
        2 => {
            h +%= hash16(text, at);
            h ^= h << 11;
            h +%= h >> 17;
        },
        1 => {
            h +%= text[at];
            h ^= h << 10;
            h +%= h >> 1;
        },
        else => {},
    }
    h ^= h << 3;
    h +%= h >> 5;
    h ^= h << 4;
    h +%= h >> 17;
    h ^= h << 25;
    h +%= h >> 6;
    assert(at <= text.len);
    return h;
}

fn hash16(text: []const u8, at: usize) u32 {
    assert(at < text.len);
    assert(at + 1 < text.len);
    return (@as(u32, text[at + 1]) << 8) + text[at];
}

/// C `atoi` for a string that starts with a digit: decimal digits up to the
/// first non-digit, clamped instead of invoking C's signed-overflow UB.
fn decimal(text: [*c]const u8) i32 {
    var value: i64 = 0;
    var at: usize = 0;
    while (text[at] >= '0' and text[at] <= '9') : (at += 1) {
        value = value * 10 + (text[at] - '0');
        if (value > std.math.maxInt(i32)) return std.math.maxInt(i32);
    }
    assert(at > 0);
    assert(value >= 0);
    return @intCast(value);
}

/// `float` to `int` as the pinned x86_64 build does. C leaves an out-of-range
/// conversion undefined; GCC emits `cvttss2si`, which returns `INT_MIN` for
/// every value outside the `int` range (and for NaN). The reference binary
/// prints `-2147483648` for `x["a"]=2147483648`, and so does this conversion.
fn from_float(value: f32) i32 {
    if (!(value >= -2147483648.0 and value < 2147483648.0)) {
        assert(!(value >= -2147483648.0 and value < 2147483648.0));
        return std.math.minInt(i32);
    }
    const result: i32 = @intFromFloat(value);
    assert(result >= std.math.minInt(i32) and result <= std.math.maxInt(i32));
    return result;
}

extern var Ncore: c_int;
extern var Cdepth: [*c]c_int;
