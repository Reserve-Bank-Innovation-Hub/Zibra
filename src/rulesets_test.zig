// SPDX-License-Identifier: Apache-2.0

//! The rule-set table against the language registry.
//!
//! `src/driver/rulesets.zig` is compiled into the driver module, and the
//! registry into the engine's own modules. A test that imports both has to be
//! a root of its own, or Zig rejects the second module for the same file. This
//! root keeps the drift check: a language cannot be registered without a row,
//! and its extensions and Tiger rule file must match.

const std = @import("std");
const assert = std.debug.assert;
const rulesets = @import("driver/rulesets.zig");
const registry = @import("lang/registry.zig");

test "the table covers every language the registry declares" {
    assert(registry.all.len > 0);
    try std.testing.expectEqual(registry.all.len, rulesets.rows.len);
    for (&registry.all) |*language| {
        var found: ?*const rulesets.Row = null;
        for (&rulesets.rows) |*row| {
            if (std.mem.eql(u8, row.name, language.name)) found = row;
        }
        try std.testing.expect(found != null);
        try std.testing.expectEqual(language.extensions.len, found.?.extensions.len);
        for (language.extensions) |extension| {
            var seen = false;
            for (found.?.extensions) |candidate| {
                if (std.ascii.eqlIgnoreCase(candidate, extension)) seen = true;
            }
            try std.testing.expect(seen);
        }
        var buffer: [64]u8 = undefined;
        const named = language.tiger_style_ruleset;
        const expected = if (named.len == 0 or std.mem.eql(u8, named, "tiger_style"))
            rulesets.generic
        else
            try std.fmt.bufPrint(&buffer, "tiger/{s}.zibra", .{named});
        try std.testing.expectEqualStrings(expected, found.?.rule);
    }
}
