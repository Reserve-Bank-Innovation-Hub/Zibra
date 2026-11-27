// SPDX-License-Identifier: Apache-2.0
//! Compile probe for the Thompson-NFA unit.
//!
//! The production entry point is `src/te_entry.zig`; this probe keeps a second
//! root that imports the same hand-written modules so a standalone
//! `zig build-obj` can check that the unit compiles without the rest of the CLI.

pub const te = @import("te_entry.zig");

comptime {
    _ = te;
}
