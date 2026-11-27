// SPDX-License-Identifier: Apache-2.0

//! Per-worker scalar variables and call-depth scopes.
//!
//! Cobra keeps variables in `v_names[ix]`, one chain per worker, with a
//! `cdepth` on every binding and a single integer `Cdepth[ix]` saying where the
//! interpreter is. `mk_var` finds a binding at the current depth, otherwise
//! reuses a global one, otherwise creates a local; `rm_var` deletes one depth's
//! bindings on return. This file is the hand-written form of that contract.
//!
//! Why it is not wired into the link yet: the C variable routines still live in
//! `cobra_prog.c` (generated), and the array unit reaches them through
//! `extern rm_var`. Replacing them needs the parser/evaluation stream to own
//! `cobra_prog.c`, which is outside stream 3. The module is written now so the
//! scope and shadowing rules are pinned by tests and the later swap has one
//! place to attach; `array.zig` keeps reading the engine's `Cdepth` so both
//! units agree on the same integer.
//!
//! Why there is no `scope.zig`: a scope in Cobra is one counter per worker, not
//! a table. Splitting an integer into its own file would be a three-line module
//! with no second concept, so the counter lives with the bindings it measures.
//!
//! Why the semantics look odd: `mk_var` does **not** shadow a global. If a
//! binding with the name exists at depth zero, a deeper `mk_var` returns that
//! global and assigns through it. Only a name with no global gets a local. That
//! is Cobra's behaviour, and the tests assert it rather than "fixing" it.
//! Array lookup is different: `find_array` picks the deepest declaration at or
//! above the current depth, so arrays do shadow. `array_tests.zig` pins that
//! half.
//!
//! Capacity is the length of the caller's `slots` slice; the production
//! capacity is `constants.variable_count_max` per worker and the scope bound is
//! `constants.scope_depth_max`. Exhaustion is a handled `null`/`false`, never a
//! new allocation and never a crash.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const constants = @import("../constants.zig");

/// The C value-type numbers (`Renum` in `cobra.h`).
pub const undef: c_uint = 0;
pub const val: c_uint = 1;
pub const str: c_uint = 2;
pub const ptr: c_uint = 3;

/// One scalar binding: C's `Var_nm` without `h2` (the C orders the chain by a
/// hash; the chain is short and this table compares names) and with the value
/// fields spelled out.
///
/// `name` is borrowed from the caller and must outlive the binding, exactly as
/// `Var_nm.nm` points at the parser's string. `next`/`free_next` point at slots
/// of the same worker. Rows are in `src/owner.zig`.
pub const Variable = struct {
    /// C `nm`.
    name: []const u8 = "",
    /// C `cdepth`.
    depth: i32 = 0,
    /// C `rtyp`.
    kind: c_uint = undef,
    /// C `v` (`VAL`).
    int_value: i32 = 0,
    /// C `s` (`STR`), borrowed like an array's string value.
    text: [*c]u8 = null,
    /// C `pm` (`PTR`), borrowed from the token pool.
    token: [*c]abi.prim = null,
    /// C `nxt`: next binding in this worker's chain.
    next: ?*Variable = null,
    /// C `nxt` on `v_free`.
    free_next: ?*Variable = null,
};

/// One worker's reserved bindings and its scope counter.
pub const Worker = struct {
    slots: []Variable = &.{},
    used: usize = 0,
    free: ?*Variable = null,
    head: ?*Variable = null,
    /// C `Cdepth[ix]`.
    depth: c_int = 0,

    pub fn init(worker: *Worker) void {
        assert(worker.slots.len > 0);
        assert(worker.used <= worker.slots.len);
        worker.used = 0;
        worker.free = null;
        worker.head = null;
        worker.depth = 0;
        assert(worker.depth == 0 and worker.head == null);
    }
};

/// A table of variable workers. Production points at one reserved worker per
/// thread; the tests point at small ones on the stack.
pub const Table = struct {
    workers: []?*Worker = &.{},

    pub fn init(table: *Table, workers: []?*Worker) void {
        assert(table.workers.len == 0);
        assert(workers.len > 0);
        @memset(workers, null);
        table.workers = workers;
        assert(table.workers.len == workers.len);
    }

    pub fn attach(table: *Table, ix: c_int, worker: *Worker) void {
        assert(ix >= 0);
        const index: usize = @intCast(ix);
        assert(index < table.workers.len);
        assert(table.workers[index] == null);
        worker.init();
        table.workers[index] = worker;
    }

    pub fn worker_state(table: *Table, ix: c_int) ?*Worker {
        assert(table.workers.len > 0);
        assert(ix >= 0);
        const index: usize = @intCast(ix);
        if (index >= table.workers.len) return null;
        return table.workers[index];
    }

    /// Enters a call level. False when `scope_depth_max` is reached.
    pub fn push_scope(table: *Table, ix: c_int) bool {
        const state = table.worker_state(ix) orelse return false;
        assert(state.depth >= 0);
        const next = state.depth + 1;
        if (next > @as(c_int, @intCast(constants.scope_depth_max))) return false;
        state.depth = next;
        assert(state.depth > 0);
        return true;
    }

    /// Leaves a call level and drops every binding declared deeper than the new
    /// level. False at depth zero.
    pub fn pop_scope(table: *Table, ix: c_int) bool {
        const state = table.worker_state(ix) orelse return false;
        assert(state.depth >= 0);
        if (state.depth == 0) return false;
        state.depth -= 1;
        remove_matching(state, "", state.depth, true);
        assert(state.depth >= 0);
        return true;
    }

    pub fn depth(table: *Table, ix: c_int) i32 {
        const state = table.worker_state(ix) orelse return 0;
        assert(state.depth >= 0);
        assert(state.depth <= @as(c_int, @intCast(constants.scope_depth_max)));
        return state.depth;
    }

    /// C `mk_var(s, t, ix)`: current-depth binding, else the global, else a
    /// fresh local at the current depth.
    pub fn bind(table: *Table, ix: c_int, name: []const u8, kind: c_uint) ?*Variable {
        const state = table.worker_state(ix) orelse return null;
        assert(state.depth >= 0);
        var global: ?*Variable = null;
        var entry = state.head;
        while (entry) |binding| : (entry = binding.next) {
            if (!std.mem.eql(u8, binding.name, name)) continue;
            if (binding.depth == state.depth) return binding;
            if (binding.depth == 0) global = binding;
        }
        if (global) |found| return found;
        const binding = take(state) orelse return null;
        binding.* = .{ .name = name, .depth = state.depth, .kind = kind };
        binding.next = state.head;
        state.head = binding;
        assert(state.head == binding);
        return binding;
    }

    /// C `check_var`: the current-depth binding, else the global, else null.
    pub fn lookup(table: *Table, ix: c_int, name: []const u8) ?*Variable {
        const state = table.worker_state(ix) orelse return null;
        assert(ix >= 0);
        assert(state.depth >= 0);
        var global: ?*Variable = null;
        var entry = state.head;
        while (entry) |binding| : (entry = binding.next) {
            if (!std.mem.eql(u8, binding.name, name)) continue;
            if (binding.depth == state.depth) return binding;
            if (binding.depth == 0) global = binding;
        }
        return global;
    }

    /// C `set_var`'s value half: bind, coerce the type, store the payload.
    /// `kind` is the type of the right-hand side; `undef` keeps the variable's
    /// own type, as in C.
    pub fn set(
        table: *Table,
        ix: c_int,
        name: []const u8,
        kind: c_uint,
        int_value: i32,
        text: [*c]u8,
        token: [*c]abi.prim,
    ) ?*Variable {
        const binding = table.bind(ix, name, kind) orelse return null;
        var stored = kind;
        if (stored == undef) stored = binding.kind;
        binding.kind = stored;
        switch (stored) {
            val => binding.int_value = int_value,
            str => binding.text = text,
            ptr => binding.token = token,
            else => {},
        }
        assert(binding.kind == stored);
        assert(binding.depth <= @as(i32, @intCast(constants.scope_depth_max)));
        return binding;
    }

    /// C `rm_var(s, one=1, ix)`: drop the binding at the current depth.
    pub fn remove(table: *Table, ix: c_int, name: []const u8) void {
        const state = table.worker_state(ix) orelse return;
        assert(ix >= 0);
        assert(state.depth >= 0);
        remove_matching(state, name, state.depth, false);
    }

    /// Drops every binding declared deeper than the current depth.
    pub fn remove_scope(table: *Table, ix: c_int) void {
        const state = table.worker_state(ix) orelse return;
        assert(ix >= 0);
        assert(state.depth >= 0);
        remove_matching(state, "", state.depth, true);
    }
};

/// Drops same-name bindings at exactly `level` (or every binding deeper than
/// `level` when `deeper`).
fn remove_matching(state: *Worker, name: []const u8, level: i32, deeper: bool) void {
    assert(level >= 0);
    assert(state.used <= state.slots.len);
    var previous: ?*Variable = null;
    var entry = state.head;
    while (entry) |binding| {
        const next = binding.next;
        const selected = if (deeper)
            binding.depth > level
        else
            binding.depth == level and std.mem.eql(u8, binding.name, name);
        if (selected) {
            if (previous) |before| {
                before.next = next;
            } else {
                state.head = next;
            }
            binding.free_next = state.free;
            state.free = binding;
        } else {
            previous = binding;
        }
        entry = next;
    }
}

/// Pops a recycled binding, or takes the next unused slot.
fn take(state: *Worker) ?*Variable {
    assert(state.slots.len > 0);
    assert(state.used <= state.slots.len);
    if (state.free) |recycled| {
        state.free = recycled.free_next;
        recycled.free_next = null;
        return recycled;
    }
    if (state.used == state.slots.len) return null;
    const binding = &state.slots[state.used];
    state.used += 1;
    return binding;
}
