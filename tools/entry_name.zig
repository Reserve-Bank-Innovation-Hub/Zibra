// SPDX-License-Identifier: Apache-2.0

//! Renames the translated engine's exported entry point.
//!
//! `src/cobra_prep.c` defines `main`. The translated unit therefore emits
//! `pub export fn main(argc, argv) c_int`, which occupies the process entry
//! symbol. Zibra needs its own entry (`main.zig`) to dispatch `zibra mcp` to
//! the MCP server before Cobra sees the arguments, so the translated function
//! keeps its body, arguments and return value but is exported under
//! `zibra_engine_entry`. The CLI calls it directly; the auxiliary applications
//! that reuse Cobra's `main` resolve it by that name.
//!
//! The rename is call-graph neutral: the C body, its arguments and its return
//! value are untouched, so Cobra's command line, diagnostics and exit status
//! keep flowing through the same code.
const std = @import("std");
const assert = std.debug.assert;

/// The unit that owns the engine entry point.
pub const target_unit = "src/cobra_prep.c";

/// The translated spelling before and after the rename.
pub const before = "pub export fn main(";
pub const after = "pub export fn zibra_engine_entry(";

/// Renames the exported entry in the engine's root unit, and only there.
/// Every other unit is returned byte-identical.
pub fn rename(allocator: std.mem.Allocator, input: []const u8, path: []const u8) ![]const u8 {
    assert(input.len <= 64 * 1024 * 1024);
    assert(std.mem.endsWith(u8, path, ".c"));
    // Only the engine's own root unit is renamed. Auxiliary programs under
    // `reference/upstream/rules/` keep their `main`; they are separate executables.
    if (!std.mem.eql(u8, path, target_unit)) return input;
    if (std.mem.count(u8, input, before) != 1) return error.EntryNameAnchorChanged;
    if (std.mem.count(u8, input, after) != 0) return error.EntryNameAlreadyRenamed;
    const replaced = try std.mem.replaceOwned(u8, allocator, input, before, after);
    assert(std.mem.count(u8, replaced, after) == 1);
    assert(std.mem.count(u8, replaced, before) == 0);
    return replaced;
}

test "rename frees the process entry symbol in the root unit" {
    const allocator = std.testing.allocator;
    const source = "pub export fn main(arg_argc: c_int, arg_argv: [*c][*c]u8) c_int {\n";
    const out = try rename(allocator, source, target_unit);
    defer allocator.free(out);
    try std.testing.expectEqual(@as(usize, 1), std.mem.count(u8, out, after));
    try std.testing.expectEqual(@as(usize, 0), std.mem.count(u8, out, before));
    try std.testing.expectEqual(@as(usize, 1), std.mem.count(u8, out, "pub export fn"));
}

test "rename leaves other units byte-identical" {
    const allocator = std.testing.allocator;
    const source = "pub fn helper(value: c_int) c_int {\n    return value;\n}\n";
    const out = try rename(allocator, source, "src/cobra_lib.c");
    // Unchanged units are returned as-is; the caller keeps ownership of the
    // original allocation, so nothing is freed here.
    try std.testing.expectEqual(@intFromPtr(source.ptr), @intFromPtr(out.ptr));
    try std.testing.expectEqualSlices(u8, source, out);
    try std.testing.expectEqual(@as(usize, 0), std.mem.count(u8, out, after));
}
