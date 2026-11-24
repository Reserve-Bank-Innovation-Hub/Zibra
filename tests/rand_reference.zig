// SPDX-License-Identifier: Apache-2.0

pub extern fn main(c_int, [*c][*c]u8) void;
comptime {
    _ = @import("fixed_clock.zig");
}
