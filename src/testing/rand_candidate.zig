// SPDX-License-Identifier: Apache-2.0

//! The fixed-clock candidate: the hand-written `rand` example, run as a root.
//!
//! `main` is the example's own. `std_options` repeats the example's choice
//! because the Zig standard library reads it from the root module, and here the
//! root is this file: a zero modulus must die by SIGFPE's default action as the
//! C does, not through Zig's signal handler.

const std = @import("std");

pub const main = @import("subject").main;
pub const std_options: std.Options = .{ .enable_segfault_handler = false };
comptime {
    _ = @import("fixed_clock.zig");
}
