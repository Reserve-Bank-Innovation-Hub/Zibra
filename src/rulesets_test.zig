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
const selectors = @import("lang/selectors.zig");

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

test "selectors parse the documented releases" {
    try std.testing.expect(selectors.parse("java17") == .verified);
    try std.testing.expect(selectors.parse("rust2024") == .verified);
    try std.testing.expect(selectors.parse("kotlin2.5") == .verified);
    try std.testing.expect(selectors.parse("kotlin2.0") == .none);
    try std.testing.expect(selectors.parse("java") == .none);
}

test "the hook script covers every extension of a shipped set" {
    const a = std.testing.allocator;
    const file = try std.Io.Dir.cwd().openFile(std.testing.io, "scripts/zibra_hook.sh", .{});
    defer file.close(std.testing.io);
    var source: std.ArrayList(u8) = .empty;
    defer source.deinit(a);
    var chunk: [16 * 1024]u8 = undefined;
    var reader = file.reader(std.testing.io, &.{});
    var done = false;
    while (!done) {
        const length = try reader.interface.readSliceShort(&chunk);
        assert(length <= chunk.len);
        if (length == 0) {
            done = true;
        } else {
            try source.appendSlice(a, chunk[0..length]);
        }
    }
    try std.testing.expect(source.items.len > 0);
    const shipped = [_][]const u8{
        "tiger/tiger_style_c.zibra",          "tiger/tiger_style_java.zibra",
        "tiger/tiger_style_python.zibra",     "tiger/tiger_style_rust.zibra",
        "tiger/tiger_style_go.zibra",         "tiger/tiger_style_kotlin.zibra",
        "tiger/tiger_style_csharp.zibra",     "tiger/tiger_style_haskell.zibra",
        "tiger/tiger_style_cython.zibra",     "tiger/tiger_style_swift.zibra",
        "tiger/tiger_style_d.zibra",          "tiger/tiger_style_odin.zibra",
        "tiger/tiger_style_c.zibra",          "tiger/tiger_style_java.zibra",
        "tiger/tiger_style_python.zibra",     "tiger/tiger_style_rust.zibra",
        "tiger/tiger_style_go.zibra",         "tiger/tiger_style_kotlin.zibra",
        "tiger/tiger_style_csharp.zibra",     "tiger/tiger_style_haskell.zibra",
        "tiger/tiger_style_cython.zibra",     "tiger/tiger_style_javascript.zibra",
        "tiger/tiger_style_typescript.zibra", "tiger/tiger_style_ada.zibra",
        "main/tiger_zig.zibra",
    };
    for (&rulesets.rows) |*row| {
        var covered = false;
        for (shipped) |name| {
            if (std.mem.eql(u8, row.rule, name)) covered = true;
        }
        if (!covered) continue;
        // The script names the rule row, so a language whose set ships has a
        // row there too.
        try std.testing.expect(std.mem.indexOf(u8, source.items, row.rule) != null);
        for (row.extensions) |extension| {
            var needle_buffer: [64]u8 = undefined;
            const needle = try std.fmt.bufPrint(&needle_buffer, "*.{s}", .{extension});
            try std.testing.expect(std.mem.indexOf(u8, source.items, needle) != null);
        }
    }
}

test "the Power of 10 set keeps its rules" {
    const a = std.testing.allocator;
    const file = try std.Io.Dir.cwd().openFile(std.testing.io, "reference/rules/p10/p10.zibra", .{});
    defer file.close(std.testing.io);
    var source: std.ArrayList(u8) = .empty;
    defer source.deinit(a);
    var chunk: [16 * 1024]u8 = undefined;
    var reader = file.reader(std.testing.io, &.{});
    var done = false;
    while (!done) {
        const length = try reader.interface.readSliceShort(&chunk);
        assert(length <= chunk.len);
        if (length == 0) {
            done = true;
        } else {
            try source.appendSlice(a, chunk[0..length]);
        }
    }
    const required = [_][]const u8{
        "P10_Goto",            "P10_Setjmp",                  "P10_Recursion",
        "P10_Unbounded_While", "P10_Unbounded_For",           "P10_Allocation",
        "P10_Function_Length", "P10_No_Assertions",           "P10_Single_Assertion",
        "P10_Tautology",       "P10_Conditional_Compilation", "P10_Pragma",
        "P10_Macro",           "P10_Token_Paste",             "P10_Multiple_Deref",
        "P10_Deref_Chain",     "P10_Function_Pointer",
    };
    for (required) |name| {
        try std.testing.expect(std.mem.indexOf(u8, source.items, name) != null);
    }
}

test "a version table keeps the descriptor classes" {
    const languages = @import("lang/registry.zig");
    const keyword_versions = @import("lang/keyword_versions.zig");
    for (&keyword_versions.all) |*history| {
        const language = languages.byName(history.language) orelse continue;
        for (history.releases) |*release| {
            if (release.status != .verified) continue;
            if (release.keywords.len == 0) continue;
            for (language.keywords) |descriptor| {
                var present = false;
                for (release.keywords) |word| {
                    if (!std.mem.eql(u8, word.text, descriptor.text)) continue;
                    present = true;
                    try std.testing.expectEqual(descriptor.class, word.class);
                }
                // A word with a non-keyword class is vocabulary the tokenizer
                // shares across releases (Zig `bool`, C `int`). A keyword the
                // descriptor carries for Cobra parity but a later release
                // dropped (Python 2 `print`) may be absent from that release.
                if (!present and descriptor.class != .key) {
                    std.debug.print("missing {s} in {s} {s}\n", .{ descriptor.text, history.language, release.name });
                    return error.VersionTableMissingWord;
                }
            }
        }
    }
}
