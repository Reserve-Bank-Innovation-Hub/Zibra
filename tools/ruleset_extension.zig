// SPDX-License-Identifier: Apache-2.0

//! Teaches the translated `-f` resolver that `.zibra` is an extension.
//!
//! Pinned Cobra appends `.cobra` to a `-f` target unless the target already
//! names `.cobra` or `.def` (`reference/upstream/src/cobra_lib.c:1348` and `:1357`). Zibra
//! keeps its own rulesets under the `.zibra` extension, so the resolver must
//! treat `.zibra` like the other two: otherwise `-f rules/main/x.zibra` would
//! be looked up as `rules/main/x.zibra.cobra` and fail.
//!
//! This is an intentional, recorded deviation from pinned Cobra. It only widens
//! the set of names that are used verbatim: `.cobra` stays accepted, which is
//! what keeps the pinned upstream rules and their replay oracle unchanged.
const std = @import("std");
const assert = std.debug.assert;

const target_unit = "src/cobra_lib.c";

/// The translated form of
/// `if (strstr(cobra_target, ".cobra") == null && strstr(cobra_target, ".def") == null)`.
/// It appears once for the rules directory and once for the `rules/main`
/// directory fallback.
const anchor =
    "(@as(?*anyopaque, @ptrCast(@alignCast(strstr(cobra_target, \".cobra\")))) == " ++
    "@as(?*anyopaque, null)) and " ++
    "(@as(?*anyopaque, @ptrCast(@alignCast(strstr(cobra_target, \".def\")))) == " ++
    "@as(?*anyopaque, null))";

/// The `.zibra` test appended to the two resolver guards.
const appended =
    " and (@as(?*anyopaque, @ptrCast(@alignCast(strstr(cobra_target, \".zibra\")))) == " ++
    "@as(?*anyopaque, null))";

/// Expected number of resolver guards in the translated unit.
const guard_count = 2;

/// Adds `.zibra` to both `-f` extension guards of the translated resolver.
pub fn repair(allocator: std.mem.Allocator, input: []const u8, path: []const u8) ![]const u8 {
    assert(input.len <= 64 * 1024 * 1024);
    assert(std.mem.endsWith(u8, path, ".c"));
    if (!std.mem.eql(u8, path, target_unit)) return input;
    if (std.mem.count(u8, input, anchor) != guard_count)
        return error.RulesetGuardCountChanged;
    const replacement = try std.mem.concat(allocator, u8, &.{ anchor, appended });
    defer allocator.free(replacement);
    const replaced = try std.mem.replaceOwned(u8, allocator, input, anchor, replacement);
    assert(std.mem.count(u8, replaced, anchor) == guard_count);
    assert(std.mem.count(u8, replaced, appended) == guard_count);
    assert(std.mem.count(u8, replaced, ".cobra") == std.mem.count(u8, input, ".cobra"));
    assert(std.mem.count(u8, replaced, ".def") == std.mem.count(u8, input, ".def"));
    return replaced;
}

test "repair adds .zibra to exactly two resolver guards" {
    const allocator = std.testing.allocator;
    const source = "    if (" ++ anchor ++ ") {\n        _ = 1;\n    }\n" ++
        "        if (" ++ anchor ++ ") {\n            _ = 2;\n        }\n";
    const out = try repair(allocator, source, target_unit);
    defer allocator.free(out);
    try std.testing.expectEqual(@as(usize, 2), std.mem.count(u8, out, ".zibra"));
    try std.testing.expectEqual(@as(usize, 2), std.mem.count(u8, out, appended));
    // The existing extensions and the surrounding guards are untouched.
    try std.testing.expectEqual(@as(usize, 2), std.mem.count(u8, out, ".cobra"));
    try std.testing.expectEqual(@as(usize, 2), std.mem.count(u8, out, ".def"));
    try std.testing.expectEqual(@as(usize, 2), std.mem.count(u8, out, anchor));
    try std.testing.expectEqual(source.len + 2 * appended.len, out.len);
}

test "repair leaves other units byte-identical and rejects a changed guard count" {
    const allocator = std.testing.allocator;
    const other = "pub fn unrelated() void {}\n";
    try std.testing.expectEqualStrings(other, try repair(allocator, other, "src/cobra_lex.c"));
    const missing = "no resolver guard\n";
    try std.testing.expectError(error.RulesetGuardCountChanged, //
        repair(allocator, missing, target_unit));
    // One guard instead of two is a translation-shape change.
    const single = "if (" ++ anchor ++ ") {\n";
    try std.testing.expectError(error.RulesetGuardCountChanged, //
        repair(allocator, single, target_unit));
}
