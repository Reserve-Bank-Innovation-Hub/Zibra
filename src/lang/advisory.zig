// SPDX-License-Identifier: Apache-2.0

//! Advisory lookup for front ends.
//!
//! The advisory *data* lives with each language in `src/lang/<language>.zig`
//! (`Language.advisories`), because a caveat is a property of the language.
//! This file only answers the two questions the core asks, so there is exactly
//! one table: adding a language and its caveat touches the descriptor, never
//! this file.
//!
//! An advisory is *reported*, never silently acted on: the front ends display
//! it, and a run that relies on a caveat still produces its findings.

const std = @import("std");
const assert = std.debug.assert;
const registry = @import("registry.zig");
const language = @import("language.zig");

pub const Advisory = language.Advisory;

/// Spellings editors and the CLI use that are not the descriptor's own name.
const Aliases = struct { alias: []const u8, name: []const u8 };

const aliases = [_]Aliases{
    .{ .alias = "cpp", .name = "c++" },
    // VS Code language ids for C++-syntaxed files and JSX/TSX documents: the
    // editor spelling differs, the language the engine sees does not.
    .{ .alias = "cuda", .name = "c++" },
    .{ .alias = "cuda-cpp", .name = "c++" },
    .{ .alias = "py", .name = "python" },
    .{ .alias = "js", .name = "javascript" },
    .{ .alias = "jsx", .name = "javascript" },
    .{ .alias = "javascriptreact", .name = "javascript" },
    .{ .alias = "ts", .name = "typescript" },
    .{ .alias = "tsx", .name = "typescript" },
    .{ .alias = "typescriptreact", .name = "typescript" },
    // Objective-C: editors send `objective-c`; the short form and the
    // Objective-C++ ids reach the same descriptor.
    .{ .alias = "objc", .name = "objective-c" },
    .{ .alias = "objective-cpp", .name = "objective-c" },
    .{ .alias = "objcpp", .name = "objective-c" },
    // C# and Kotlin spellings from VS Code, Neovim, Helix and Zed.
    .{ .alias = "cs", .name = "csharp" },
    .{ .alias = "c-sharp", .name = "csharp" },
    .{ .alias = "kt", .name = "kotlin" },
    .{ .alias = "kts", .name = "kotlin" },
};

/// The language named by `name`, accepting the descriptor's name and the
/// aliases above, case-insensitively.
pub fn lookup(name: []const u8) ?*const language.Language {
    if (name.len == 0) return null;
    for (aliases) |entry| {
        assert(entry.alias.len > 0);
        if (std.ascii.eqlIgnoreCase(name, entry.alias)) return registry.byName(entry.name);
    }
    return registry.byName(name);
}

/// The advisories for `name`, in descriptor order. Unknown languages have none:
/// an unknown language is a registry question, not a caveat to invent.
pub fn for_language(name: []const u8) []const Advisory {
    assert(name.len <= std.fs.max_path_bytes);
    const found = lookup(name) orelse return &.{};
    return found.advisories;
}

/// The advisories for `name` that modify `ruleset`. An unknown or empty
/// ruleset is not filtered, so a caveat is never hidden by a spelling mistake.
/// Ruleset spellings the tree ships. A caveat never names one outside this
/// list, so a caller asking for an unknown ruleset gets everything rather than
/// silence from a typo.
pub const known_rulesets = [_][]const u8{
    "tiger_style", "cwe", "misra", "cert", "jpl", "pedantic", "main",
};

pub fn for_ruleset(name: []const u8, ruleset: []const u8) []const Advisory {
    assert(name.len <= std.fs.max_path_bytes);
    assert(ruleset.len <= std.fs.max_path_bytes);
    const found = lookup(name) orelse return &.{};
    if (!is_known_ruleset(ruleset)) return found.advisories;
    // Returned by value so the slice borrows the caller's stack frame; front
    // ends copy the advisories into their response, so this is enough.
    return found.advisoryFor(ruleset).slice();
}

fn is_known_ruleset(ruleset: []const u8) bool {
    for (known_rulesets) |candidate| {
        if (std.ascii.eqlIgnoreCase(candidate, ruleset)) return true;
    }
    return false;
}

comptime {
    @setEvalBranchQuota(100_000);
    // Every shipped language answers a lookup through its own name and through
    // each alias, and no alias points at a language that does not exist.
    for (&registry.all) |*entry| assert(for_language(entry.name).len == entry.advisories.len);
    for (aliases) |alias| assert(lookup(alias.alias) != null);
    for (known_rulesets) |ruleset| assert(is_known_ruleset(ruleset));
    assert(for_language("cobol").len == 0);
    assert(for_ruleset("cobol", "cwe").len == 0);
}

test "java reports its garbage-collection caveat under every spelling" {
    for ([_][]const u8{ "java", "Java", "JAVA" }) |spelling| {
        const found = for_language(spelling);
        try std.testing.expectEqual(@as(usize, 1), found.len);
        try std.testing.expectEqualStrings("gc-memory-rules", found[0].label);
    }
}

test "aliases reach the same descriptor as the canonical name" {
    const cases = [_][2][]const u8{
        .{ "cpp", "c++" },
        .{ "cuda", "c++" },
        .{ "cuda-cpp", "c++" },
        .{ "py", "python" },
        .{ "js", "javascript" },
        .{ "jsx", "javascript" },
        .{ "javascriptreact", "javascript" },
        .{ "ts", "typescript" },
        .{ "tsx", "typescript" },
        .{ "typescriptreact", "typescript" },
    };
    for (cases) |case| {
        const alias = lookup(case[0]) orelse return error.MissingAlias;
        const canonical = lookup(case[1]) orelse return error.MissingName;
        try std.testing.expectEqual(canonical, alias);
        try std.testing.expect(alias.advisories.len > 0);
    }
}

test "an unknown ruleset hides nothing and an unrelated one filters" {
    const java_all = for_ruleset("java", "not-a-ruleset");
    try std.testing.expectEqual(for_language("java").len, java_all.len);
    try std.testing.expectEqual(@as(usize, 0), for_ruleset("java", "misra").len);
    try std.testing.expect(for_ruleset("java", "tiger_style").len > 0);
}
