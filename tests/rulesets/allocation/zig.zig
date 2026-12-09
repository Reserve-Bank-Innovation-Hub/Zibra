// Rule fixture: an allocation outside initialization.
const std = @import("std");

pub fn copyName(allocator: std.mem.Allocator, old: []const u8) ![]u8 {
    const copy = try allocator.allocSentinel(u8, 64, 0); // ruleset:match
    const aligned = try allocator.alignedAlloc(u8, null, 32);
    const options = try allocator.allocWithOptions(u8, 16, null, null);
    const same = try allocator.dupeSentinel(u8, old, 0);
    const text = try std.fmt.allocPrintSentinel(allocator, "{s}", .{"x"}, 0);
    _ = aligned;
    _ = options;
    _ = same;
    _ = text;
    return copy;
}
