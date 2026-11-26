// SPDX-License-Identifier: Apache-2.0

//! Bounds the runtime thread count requested by `-N`.
//!
//! Pinned Cobra accepts `-N` with no upper limit, so `-N2000` would attempt to
//! create 2000 OS threads. Zibra documents a hard ceiling of `thread_limit`
//! and rejects anything larger with an explicit diagnostic instead of failing
//! deep inside thread creation.
//!
//! This is an intentional, recorded deviation from pinned Cobra. The bound is
//! a runtime value read from the command line, never a compile-time constant
//! of the engine: the engine keeps Cobra's `Ncore` variable and its
//! single-core fast path.
const std = @import("std");
const assert = std.debug.assert;

/// The documented maximum number of worker threads on one machine.
pub const thread_limit: c_int = 1024;

const target_unit = "src/cobra_prep.c";
const anchor = "    Nthreads_set(atoi(s));\n";

/// Inserts the ceiling check immediately before the flag is applied.
pub fn bound(allocator: std.mem.Allocator, input: []const u8, path: []const u8) ![]const u8 {
    assert(input.len <= 64 * 1024 * 1024);
    assert(std.mem.endsWith(u8, path, ".c"));
    if (!std.mem.eql(u8, path, target_unit)) return input;
    const found = std.mem.count(u8, input, anchor);
    if (found != 1) return error.ThreadLimitAnchorChanged;
    const guard = try std.fmt.allocPrint(allocator,
        \\    if (atoi(s) > @as(c_int, {d})) {{
        \\        _ = fprintf(stderr, "error: -N limit is {d}\n");
        \\        exit(1);
        \\    }}
        \\
    , .{ thread_limit, thread_limit });
    defer allocator.free(guard);
    const replacement = try std.mem.concat(allocator, u8, &.{ guard, anchor });
    defer allocator.free(replacement);
    const replaced = try std.mem.replaceOwned(u8, allocator, input, anchor, replacement);
    assert(std.mem.count(u8, replaced, anchor) == 1);
    assert(std.mem.indexOf(u8, replaced, "-N limit is") != null);
    return replaced;
}

test "bound inserts exactly one ceiling check before the flag is applied" {
    const allocator = std.testing.allocator;
    const source = "    Nthreads_set(atoi(s));\n}\n";
    const out = try bound(allocator, source, target_unit);
    defer allocator.free(out);
    const guard_marker = "atoi(s) > @as(c_int, 1024)";
    try std.testing.expectEqual(@as(usize, 1), std.mem.count(u8, out, guard_marker));
    try std.testing.expectEqual(@as(usize, 1), std.mem.count(u8, out, anchor));
    // The check precedes the application of the flag.
    const guard_at = std.mem.indexOf(u8, out, "-N limit is").?;
    const apply_at = std.mem.indexOf(u8, out, anchor).?;
    try std.testing.expect(guard_at < apply_at);
}

test "bound leaves other units byte-identical and rejects a changed anchor" {
    const allocator = std.testing.allocator;
    const other = "pub fn unrelated() void {}\n";
    try std.testing.expectEqualStrings(other, try bound(allocator, other, "src/cobra_lib.c"));
    const missing = "no anchor\n";
    try std.testing.expectError(error.ThreadLimitAnchorChanged, //
        bound(allocator, missing, target_unit));
}
