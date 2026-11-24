// SPDX-License-Identifier: Apache-2.0

pub const main = @import("subject").main;
comptime {
    _ = @import("fixed_clock.zig");
}
