// Rule fixture: an allocation outside initialization.
const std = @import("std");

pub fn copyName(allocator: std.mem.Allocator) ![]u8 {
    const copy = try allocator.alloc(u8, 64); // ruleset:match
    return copy;
}
