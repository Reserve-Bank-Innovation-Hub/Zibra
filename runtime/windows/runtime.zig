// SPDX-License-Identifier: Apache-2.0

//! The same OS adapters are linked into the original-C reference and Zibra.
comptime {
    _ = @import("terminal.zig");
    _ = @import("timing.zig");
    _ = @import("semaphore.zig");
}
