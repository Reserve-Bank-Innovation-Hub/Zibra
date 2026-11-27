// SPDX-License-Identifier: Apache-2.0

//! Behaviour tests for `array.zig` / `array_store.zig`, derived from
//! `cobra_array.c`.
//!
//! Three layers are covered:
//!
//! * the fixed table directly (`Tiny`, small enough to exhaust on purpose):
//!   append/read/overwrite at capacity, element and array exhaustion, per-worker
//!   isolation, the C's depth rules (`find_array` picks the deepest declaration,
//!   `rm_array` removes only the current or deeper scopes), the `find_index`
//!   cache, and a randomised comparison against a trivially correct model;
//! * the ownership table (`src/owner.zig`) for every reference field of the two
//!   records;
//! * the exported C entry points over `engine_stubs.zig`, proving `set_aname`,
//!   `eval_aname`, `array_ix`, `array_sz`, `array_sum_el`, `incr_aname_el`,
//!   `do_split`, `rm_aname`, `rm_aname_el`, `new_array` and `array_unify` keep
//!   the C contract.
//!
//! Tests that touch module state call `stubs.reset()` first; the array unit's
//! production store is attached once by `ini_arrays` and lives for the test
//! binary, as the C statics do.

const std = @import("std");
const assert = std.debug.assert;
const testing = std.testing;

const abi = @import("abi.zig");
const array = @import("array.zig");
const array_store = @import("array_store.zig");
const owner = @import("../owner.zig");
const stubs = @import("engine_stubs.zig");

const Array_var = array_store.Array_var;
const Array_element = array_store.Array_element;

/// Two workers, eight arrays, 128 elements, four buckets, 16 KiB names.
const TinyStorage = array_store.worker_storage_type(8, 128, 4, 1 << 14, 64);

/// A stack table with both workers attached; `init` fixes the pointers, so the
/// fixture must not be moved afterwards.
const Fixture = struct {
    store: array_store.Store = .{},
    slots: [2]?*array_store.Worker = @splat(null),
    alist: [16]?[*:0]const u8 = @splat(null),
    storage: [2]TinyStorage = undefined,

    fn init(fixture: *Fixture) void {
        fixture.store.init(&fixture.slots, &fixture.alist);
        for (&fixture.storage, 0..) |*storage, index| {
            storage.init();
            fixture.store.attach(@intCast(index), &storage.control);
        }
    }
};

fn set_value(
    store: *array_store.Store,
    ix: c_int,
    name: []const u8,
    index: []const u8,
    value: i32,
) bool {
    const array_slot = store.find_array(ix, name, true) orelse return false;
    var rv: abi.rtype = std.mem.zeroes(abi.rtype);
    rv.rtyp = array_store.val;
    rv.val = @floatFromInt(value);
    return store.set_element(array_slot, ix, index, &rv);
}

fn value_of(store: *array_store.Store, ix: c_int, name: []const u8, index: []const u8) ?i32 {
    const array_slot = store.find_array(ix, name, false) orelse return null;
    const element = store.get_element(array_slot, ix, index, false) orelse return null;
    return element.value;
}

test "array: append, read, overwrite and newest-first index order" {
    stubs.reset();
    var fixture: Fixture = .{};
    fixture.init();
    const store = &fixture.store;
    try testing.expect(set_value(store, 0, "a", "0", 10));
    try testing.expect(set_value(store, 0, "a", "1", 20));
    const array_slot = store.find_array(0, "a", true).?;
    try testing.expectEqual(@as(u32, 2), array_slot.size);
    try testing.expectEqual(@as(?i32, 10), value_of(store, 0, "a", "0"));
    try testing.expectEqual(@as(?i32, 20), value_of(store, 0, "a", "1"));
    // Overwriting an existing index neither grows the array nor reorders it.
    try testing.expect(set_value(store, 0, "a", "0", 11));
    try testing.expectEqual(@as(u32, 2), array_slot.size);
    try testing.expectEqual(@as(?i32, 11), value_of(store, 0, "a", "0"));
    // C `all` is newest first, so index 0 is "1" and index 1 is "0".
    const newest = store.find_index(0, "a", 0).?;
    const older = store.find_index(0, "a", 1).?;
    try testing.expectEqualStrings("1", newest.index);
    try testing.expectEqualStrings("0", older.index);
    try testing.expect(store.find_index(0, "a", 2) == null);
}

test "array: element and array capacity are handled exhaustion" {
    stubs.reset();
    var fixture: Fixture = .{};
    fixture.init();
    const store = &fixture.store;
    var index: [8]u8 = undefined;
    for (0..128) |item| {
        const text = try std.fmt.bufPrint(&index, "{d}", .{item});
        try testing.expect(set_value(store, 0, "full", text, @intCast(item)));
    }
    const array_slot = store.find_array(0, "full", true).?;
    try testing.expectEqual(@as(u32, 128), array_slot.size);
    // The 129th distinct index is refused, not allocated and not a crash.
    {
        const refused = set_value(store, 0, "full", "128", 128);
        try testing.expect(!refused);
    }
    try testing.expectEqual(@as(u32, 128), array_slot.size);
    // Removing one element at the current depth frees a slot for the next.
    store.remove_element(0, "full", "0");
    try testing.expectEqual(@as(u32, 127), array_slot.size);
    try testing.expect(set_value(store, 0, "full", "128", 128));
    try testing.expectEqual(@as(u32, 128), array_slot.size);
    // Seven more headers fit beside "full"; the ninth name is refused.
    var name: [8]u8 = undefined;
    for (0..7) |item| {
        const text = try std.fmt.bufPrint(&name, "n{d}", .{item});
        try testing.expect(store.find_array(0, text, true) != null);
    }
    try testing.expect(store.find_array(0, "n7", true) == null);
}

test "array: two workers never see each other's arrays" {
    stubs.reset();
    var fixture: Fixture = .{};
    fixture.init();
    const store = &fixture.store;
    try testing.expect(set_value(store, 0, "same", "k", 1));
    try testing.expect(set_value(store, 1, "same", "k", 2));
    const left = store.find_array(0, "same", true).?;
    const right = store.find_array(1, "same", true).?;
    try testing.expect(left != right);
    try testing.expectEqual(@as(?i32, 1), value_of(store, 0, "same", "k"));
    try testing.expectEqual(@as(?i32, 2), value_of(store, 1, "same", "k"));
    // A name that exists only on worker 1 is not visible on worker 0.
    try testing.expect(set_value(store, 1, "only-right", "x", 9));
    try testing.expect(store.find_array(0, "only-right", false) == null);
    try testing.expect(store.find_array(1, "only-right", false) != null);
    // The per-worker index cache cannot leak an element across workers.
    try testing.expectEqualStrings("x", store.find_index(1, "only-right", 0).?.index);
    try testing.expect(store.find_index(0, "only-right", 0) == null);
}

test "array: scope push/pop picks the deepest declaration and keeps globals" {
    stubs.reset();
    var fixture: Fixture = .{};
    fixture.init();
    const store = &fixture.store;
    // A local is created first, while no global of that name is visible.
    stubs.Cdepth[0] = 1;
    try testing.expect(set_value(store, 0, "a", "0", 2));
    const local = store.find_array(0, "a", true).?;
    try testing.expectEqual(@as(i32, 1), local.cdepth);
    // The global is created at depth 0, where the depth-1 local is invisible.
    stubs.Cdepth[0] = 0;
    try testing.expect(set_value(store, 0, "a", "0", 1));
    const global = store.find_array(0, "a", true).?;
    try testing.expectEqual(@as(i32, 0), global.cdepth);
    try testing.expect(global != local);
    // Each level sees the deepest declaration at or above it.
    stubs.Cdepth[0] = 2;
    try testing.expectEqual(local, store.find_array(0, "a", false).?);
    try testing.expectEqual(@as(?i32, 2), value_of(store, 0, "a", "0"));
    stubs.Cdepth[0] = 1;
    try testing.expectEqual(local, store.find_array(0, "a", false).?);
    stubs.Cdepth[0] = 0;
    try testing.expectEqual(global, store.find_array(0, "a", false).?);
    try testing.expectEqual(@as(?i32, 1), value_of(store, 0, "a", "0"));
    // `one == false` at depth 0 removes the depth-1 local but keeps the global.
    stubs.Cdepth[0] = 0;
    try testing.expect(store.remove_array(0, "a", false));
    try testing.expectEqual(global, store.find_array(0, "a", false).?);
    try testing.expectEqual(@as(u32, 1), global.size);
    try testing.expect(store.find_array(0, "a", false) != null);
    // At depth 1 the best match is the global; `one == true` recycles its
    // elements in place and leaves the header on the chain, as the C does.
    stubs.Cdepth[0] = 1;
    try testing.expect(store.remove_array(0, "a", true));
    try testing.expectEqual(global, store.find_array(0, "a", false).?);
    try testing.expectEqual(@as(u32, 0), global.size);
}

test "array: an element is removed only from the array at the current depth" {
    stubs.reset();
    var fixture: Fixture = .{};
    fixture.init();
    const store = &fixture.store;
    stubs.Cdepth[0] = 0;
    try testing.expect(set_value(store, 0, "g", "k", 1));
    stubs.Cdepth[0] = 1;
    // The C refuses to delete from the global while a deeper scope is active.
    store.remove_element(0, "g", "k");
    try testing.expectEqual(@as(?i32, 1), value_of(store, 0, "g", "k"));
    stubs.Cdepth[0] = 0;
    store.remove_element(0, "g", "k");
    try testing.expectEqual(@as(?i32, null), value_of(store, 0, "g", "k"));
}

test "array: every reference field has an ownership row" {
    owner.require_complete(Array_var, &owner.array_rows);
    owner.require_complete(Array_element, &owner.array_element_rows);
}

test "array: hash_index matches the engine hasher on terminated strings" {
    stubs.reset();
    const cases = [_][*:0]const u8{ "", "0", "1", "42", "abc", "index_0123456789", "a\xFF\x01z" };
    for (cases) |text| {
        try testing.expectEqual(stubs.hasher(text), array_store.hash_index(std.mem.span(text)));
    }
}

/// One model entry and its array, mirroring `all` (insertion order) and values.
const Model_entry = struct {
    index: [16]u8 = @splat(0),
    len: usize = 0,
    value: i32 = 0,
};

const Model_array = struct {
    entries: [32]Model_entry = @splat(.{}),
    count: usize = 0,

    fn find(model: *Model_array, index: []const u8) ?usize {
        var at = model.count;
        while (at > 0) {
            at -= 1;
            if (std.mem.eql(u8, model.entries[at].index[0..model.entries[at].len], index)) {
                return at;
            }
        }
        return null;
    }

    fn set(model: *Model_array, index: []const u8, value: i32) void {
        if (model.find(index)) |at| {
            model.entries[at].value = value;
            return;
        }
        assert(model.count < model.entries.len);
        assert(index.len < model.entries[model.count].index.len);
        @memcpy(model.entries[model.count].index[0..index.len], index);
        model.entries[model.count].len = index.len;
        model.entries[model.count].value = value;
        model.count += 1;
    }

    fn remove(model: *Model_array, index: []const u8) void {
        const at = model.find(index) orelse return;
        var cursor = at;
        while (cursor + 1 < model.count) : (cursor += 1) {
            model.entries[cursor] = model.entries[cursor + 1];
        }
        model.count -= 1;
    }
};

fn model_at(model: *const Model_array, newest_first: usize) ?*const Model_entry {
    if (newest_first >= model.count) return null;
    return &model.entries[model.count - 1 - newest_first];
}

test "array: randomised comparison against a trivially correct model" {
    stubs.reset();
    var fixture: Fixture = .{};
    fixture.init();
    const store = &fixture.store;
    stubs.Cdepth[0] = 0;
    var model: [4]Model_array = @splat(.{});
    var prng = std.Random.DefaultPrng.init(0x5eed_1234);
    const random = prng.random();
    var index_buffer: [16]u8 = undefined;
    for (0..3000) |step| {
        const which = random.intRangeAtMost(usize, 0, model.len - 1);
        const key = random.intRangeAtMost(usize, 0, 15);
        const index = std.fmt.bufPrint(&index_buffer, "k{d}", .{key}) catch unreachable;
        const name = ([_][]const u8{ "a", "b", "c", "d" })[which];
        switch (random.intRangeAtMost(u8, 0, 2)) {
            0 => {
                const value: i32 = random.intRangeAtMost(i32, -1000, 1000);
                try testing.expect(set_value(store, 0, name, index, value));
                model[which].set(index, value);
            },
            1 => {
                store.remove_element(0, name, index);
                model[which].remove(index);
            },
            else => {},
        }
        const array_slot = store.find_array(0, name, false);
        if (model[which].count == 0) {
            try testing.expect(array_slot == null or array_slot.?.size == 0);
        } else {
            try testing.expectEqual(@as(u32, @intCast(model[which].count)), array_slot.?.size);
        }
        fixture.storage[0].control.last_index = null;
        fixture.storage[0].control.last_n = 1;
        fixture.storage[0].control.last_name = null;
        for (0..model[which].count + 1) |newest_first| {
            const expected = model_at(&model[which], newest_first);
            const name_z = std.fmt.bufPrintSentinel(
                &index_buffer,
                "{s}",
                .{name},
                0,
            ) catch unreachable;
            const actual = store.find_index(0, name_z, @intCast(newest_first));
            if (expected) |entry| {
                try testing.expect(actual != null);
                try testing.expectEqualStrings(entry.index[0..entry.len], actual.?.index);
                try testing.expectEqual(entry.value, actual.?.value);
            } else {
                try testing.expect(actual == null);
            }
        }
        if (step % 257 == 0) {
            // Fresh walk must agree after the cache was exercised.
            const array_slot_now = store.find_array(0, name, false);
            if (array_slot_now) |found| {
                var entry = found.all;
                var seen: usize = 0;
                while (entry) |element| : (entry = element.forward) {
                    seen += 1;
                    assert(seen <= found.size);
                }
                try testing.expectEqual(@as(usize, found.size), seen);
            }
        }
    }
}

/// A fresh, zeroed expression node with literal text.
fn node(text: [*c]u8) abi.lextok {
    var value: abi.lextok = std.mem.zeroes(abi.lextok);
    value.s = text;
    return value;
}

/// A C string the array unit returned, as a slice.
fn span_index(text: [*c]const u8) []const u8 {
    assert(text != null);
    return std.mem.span(@as([*:0]const u8, @ptrCast(text)));
}

test "array: the exported C entry points keep the C contract" {
    stubs.reset();
    const saved = stubs.Ncore;
    stubs.Ncore = 2;
    defer stubs.Ncore = saved;
    stubs.Cdepth[0] = 0;
    stubs.Cdepth[1] = 0;
    array.ini_arrays();
    try abi_scalars();
    try abi_split_and_remove();
    try abi_unify();
}

fn abi_scalars() !void {
    var lhs = node(@constCast("A"));
    lhs.typ = 260; // NAME
    const index = node(@constCast("1"));
    var ts: abi.rtype = std.mem.zeroes(abi.rtype);
    ts.s = index.s;
    var rv: abi.rtype = std.mem.zeroes(abi.rtype);
    rv.rtyp = array_store.val;
    rv.val = 5;
    array.set_aname(&lhs, &ts, &rv, 0);
    try testing.expectEqual(@as(c_int, 1), array.array_sz("A", 0));
    try testing.expectEqual(@as(c_int, 1), array.is_aname("A", 0));
    var q_lhs: abi.lextok = std.mem.zeroes(abi.lextok);
    q_lhs.lft = &lhs;
    var read: abi.rtype = std.mem.zeroes(abi.rtype);
    read.s = index.s;
    array.eval_aname(null, &q_lhs, &read, 0);
    try testing.expectEqual(array_store.val, read.rtyp);
    try testing.expectEqual(@as(f32, 5), read.val);
    try testing.expectEqual(@as(c_int, 1), array.incr_aname_el(&lhs, &ts, 378, &read, 0));
    try testing.expectEqual(@as(f32, 6), read.val);
    try testing.expectEqual(@as(c_int, 1), array.incr_aname_el(&lhs, &ts, 379, &read, 0));
    try testing.expectEqual(@as(f32, 5), read.val);
    // A string-typed array is coerced to VAL by an increment, printing the C
    // `looktyp` diagnostic once.
    var s_lhs = node(@constCast("S"));
    s_lhs.typ = 260;
    var s_ts: abi.rtype = std.mem.zeroes(abi.rtype);
    s_ts.s = @constCast("k");
    var s_rv: abi.rtype = std.mem.zeroes(abi.rtype);
    s_rv.rtyp = array_store.str;
    s_rv.s = @constCast("5");
    array.set_aname(&s_lhs, &s_ts, &s_rv, 0);
    s_rv.rtyp = array_store.val;
    s_rv.val = 0;
    try testing.expectEqual(@as(c_int, 1), array.incr_aname_el(&s_lhs, &s_ts, 378, &s_rv, 0));
    try testing.expectEqualStrings(
        "array S converted from type \"string\" to \"value\"\n",
        stubs.stdout_text(),
    );
}

fn abi_split_and_remove() !void {
    var rv: abi.rtype = std.mem.zeroes(abi.rtype);
    const input = @constCast("a,b,c");
    try testing.expectEqual(@as(c_int, 3), array.do_split(input, "B", ",", &rv, 0));
    try testing.expectEqual(@as(c_int, 3), array.array_sz("B", 0));
    try testing.expectEqualStrings("2", span_index(array.array_ix("B", 0, 0)));
    try testing.expectEqualStrings("1", span_index(array.array_ix("B", 1, 0)));
    try testing.expectEqualStrings("0", span_index(array.array_ix("B", 2, 0)));
    // A string field's value is its numeric prefix, or 1.
    try testing.expectEqual(@as(c_int, 1), array.array_sum_el("B", "0"));
    var b_read: abi.rtype = std.mem.zeroes(abi.rtype);
    b_read.s = @constCast("1");
    var b_lhs = node(@constCast("B"));
    b_lhs.typ = 260;
    var b_q: abi.lextok = std.mem.zeroes(abi.lextok);
    b_q.lft = &b_lhs;
    array.eval_aname(null, &b_q, &b_read, 0);
    try testing.expectEqualStrings("b", span_index(b_read.s));
    // rm_aname_el removes one index through derive_string's scratch.
    const index = node(@constCast("1"));
    var t: abi.lextok = std.mem.zeroes(abi.lextok);
    t.lft = &b_lhs;
    t.rgt = @constCast(&index);
    array.rm_aname_el(null, &t, 0);
    try testing.expectEqual(@as(c_int, 2), array.array_sz("B", 0));
    // A global stays on the chain when removed; only its elements go.
    array.rm_aname("A", 1, 0);
    try testing.expectEqual(@as(c_int, 0), array.array_sz("A", 0));
    try testing.expectEqual(@as(c_int, 1), array.is_aname("A", 0));
    const before = stubs.rm_var_calls;
    array.rm_aname("missing", 1, 0);
    try testing.expectEqual(before + 1, stubs.rm_var_calls);
    array.new_array(@constCast("G"), 0);
    try testing.expectEqual(@as(c_int, 1), array.is_aname("G", 0));
}

fn abi_unify() !void {
    var u: abi.rtype = std.mem.zeroes(abi.rtype);
    u.rtyp = array_store.val;
    u.val = 7;
    var u_lhs = node(@constCast("U"));
    u_lhs.typ = 260;
    var u_ts: abi.rtype = std.mem.zeroes(abi.rtype);
    u_ts.s = @constCast("k");
    array.set_aname(&u_lhs, &u_ts, &u, 0);
    u.val = 11;
    array.set_aname(&u_lhs, &u_ts, &u, 1);
    var qin: abi.lextok = std.mem.zeroes(abi.lextok);
    qin.rgt = &u_lhs;
    array.array_unify(&qin, 0);
    var u_q: abi.lextok = std.mem.zeroes(abi.lextok);
    u_q.lft = &u_lhs;
    var unified: abi.rtype = std.mem.zeroes(abi.rtype);
    unified.s = u_ts.s;
    array.eval_aname(null, &u_q, &unified, 0);
    try testing.expectEqual(@as(f32, 18), unified.val);
    // No name in the a_unify node walks the whole `alist` (C mk_alist).
    var all: abi.lextok = std.mem.zeroes(abi.lextok);
    array.array_unify(&all, 0);
    try testing.expectEqual(@as(f32, 18), unified.val);
}
