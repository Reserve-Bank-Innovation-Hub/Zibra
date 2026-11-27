// SPDX-License-Identifier: Apache-2.0

//! Behaviour tests for `variable.zig`.
//!
//! The C specification is `cobra_prog.c`'s `mk_var`, `check_var`, `set_var`,
//! `rm_var` and the `Cdepth` counter. The tests pin:
//!
//! * fixed-capacity binding and handled exhaustion;
//! * per-worker isolation;
//! * scope push/pop, and the C rule that a global is reused rather than
//!   shadowed (array lookup is the half that does shadow, and
//!   `array_tests.zig` pins it);
//! * removal at the current depth only, and the deeper-scope sweep on pop;
//! * a randomised comparison against a plain name-to-value model.

const std = @import("std");
const assert = std.debug.assert;
const testing = std.testing;

const owner = @import("../owner.zig");
const variable = @import("variable.zig");

/// Two workers, four bindings each.
const Fixture = struct {
    table: variable.Table = .{},
    slots: [2]?*variable.Worker = @splat(null),
    storage: [2][4]variable.Variable = undefined,
    controls: [2]variable.Worker = undefined,

    fn init(fixture: *Fixture) void {
        fixture.table.init(&fixture.slots);
        for (&fixture.controls, &fixture.storage, 0..) |*control, *slots, index| {
            control.* = .{ .slots = slots };
            fixture.table.attach(@intCast(index), control);
        }
    }
};

fn put(table: *variable.Table, ix: c_int, name: []const u8, value: i32) ?*variable.Variable {
    return table.set(ix, name, variable.val, value, null, null);
}

test "variable: bind, set and read at capacity" {
    var fixture: Fixture = .{};
    fixture.init();
    const table = &fixture.table;
    try testing.expectEqual(@as(i32, 0), table.depth(0));
    const one = put(table, 0, "one", 1).?;
    try testing.expectEqual(variable.val, one.kind);
    try testing.expectEqual(@as(i32, 1), one.int_value);
    try testing.expectEqual(one, table.lookup(0, "one").?);
    _ = put(table, 0, "one", 2).?;
    try testing.expectEqual(@as(i32, 2), table.lookup(0, "one").?.int_value);
    _ = put(table, 0, "two", 2).?;
    _ = put(table, 0, "three", 3).?;
    _ = put(table, 0, "four", 4).?;
    // The fifth distinct name is a handled null, not a grown table.
    try testing.expectEqual(@as(?*variable.Variable, null), put(table, 0, "five", 5));
    try testing.expectEqual(@as(?*variable.Variable, null), table.lookup(0, "five"));
}

test "variable: two workers never see each other's bindings" {
    var fixture: Fixture = .{};
    fixture.init();
    const table = &fixture.table;
    _ = put(table, 0, "x", 1).?;
    _ = put(table, 1, "x", 2).?;
    try testing.expectEqual(@as(i32, 1), table.lookup(0, "x").?.int_value);
    try testing.expectEqual(@as(i32, 2), table.lookup(1, "x").?.int_value);
    _ = put(table, 1, "only-right", 9).?;
    try testing.expectEqual(@as(?*variable.Variable, null), table.lookup(0, "only-right"));
}

test "variable: push/pop removes locals and the C reuses a global" {
    var fixture: Fixture = .{};
    fixture.init();
    const table = &fixture.table;
    const global = put(table, 0, "x", 1).?;
    try testing.expectEqual(@as(i32, 0), global.depth);
    try testing.expect(table.push_scope(0));
    try testing.expectEqual(@as(i32, 1), table.depth(0));
    // C `mk_var` returns the global; it does not create a shadow.
    const deeper = put(table, 0, "x", 2).?;
    try testing.expectEqual(global, deeper);
    try testing.expectEqual(@as(i32, 2), global.int_value);
    const local = put(table, 0, "y", 3).?;
    try testing.expectEqual(@as(i32, 1), local.depth);
    try testing.expect(table.pop_scope(0));
    try testing.expectEqual(@as(?*variable.Variable, null), table.lookup(0, "y"));
    try testing.expectEqual(@as(i32, 0), table.depth(0));
    // The assignment through the global survived the call.
    try testing.expectEqual(@as(i32, 2), table.lookup(0, "x").?.int_value);
    try testing.expect(!table.pop_scope(0));
}

test "variable: remove drops the current depth only" {
    var fixture: Fixture = .{};
    fixture.init();
    const table = &fixture.table;
    _ = put(table, 0, "global", 1).?;
    try testing.expect(table.push_scope(0));
    _ = put(table, 0, "local", 2).?;
    table.remove(0, "global");
    // At depth 1 the global is not at the current depth, so it survives.
    try testing.expectEqual(@as(i32, 1), table.lookup(0, "global").?.int_value);
    table.remove(0, "local");
    try testing.expectEqual(@as(?*variable.Variable, null), table.lookup(0, "local"));
    try testing.expect(table.pop_scope(0));
}

test "variable: scope depth is bounded" {
    var fixture: Fixture = .{};
    fixture.init();
    const table = &fixture.table;
    var level: usize = 0;
    while (level < 512) : (level += 1) try testing.expect(table.push_scope(0));
    // `scope_depth_max` is 512, so the next call enters no new level.
    try testing.expect(!table.push_scope(0));
    try testing.expectEqual(@as(i32, 512), table.depth(0));
    while (level > 0) : (level -= 1) try testing.expect(table.pop_scope(0));
    try testing.expectEqual(@as(i32, 0), table.depth(0));
}

test "variable: every reference field has an ownership row" {
    owner.require_complete(variable.Variable, &owner.variable_rows);
}

test "variable: randomised comparison against a name-to-value model" {
    var fixture: Fixture = .{};
    fixture.init();
    const table = &fixture.table;
    var model: [4]?i32 = @splat(null);
    var prng = std.Random.DefaultPrng.init(0x5eed_77);
    const random = prng.random();
    for (0..2000) |_| {
        const which = random.intRangeAtMost(usize, 0, model.len - 1);
        const name = ([_][]const u8{ "a", "b", "c", "d" })[which];
        switch (random.intRangeAtMost(u8, 0, 2)) {
            0 => {
                const value: i32 = random.intRangeAtMost(i32, -1000, 1000);
                _ = put(table, 0, name, value).?;
                model[which] = value;
            },
            1 => {
                table.remove(0, name);
                model[which] = null;
            },
            else => {},
        }
        const found = table.lookup(0, name);
        try testing.expectEqual(model[which], if (found) |binding| binding.int_value else null);
    }
}
