// SPDX-License-Identifier: Apache-2.0

pub extern fn main(c_int, [*c][*c]u8) c_int;
comptime {
    _ = @import("thread_trace.zig");
}
