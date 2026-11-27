// SPDX-License-Identifier: Apache-2.0

//! Named module root for the engine's worker layer.
//!
//! The translated `cobra_lib.zig` cannot import `src/workers/engine.zig` by a
//! relative path when it is built as its own module.  `build.zig` attaches this
//! root as `zibra_workers`, so the patched wrapper calls
//! `@import("zibra_workers").run(...)` without knowing the source layout.

pub const engine = @import("workers/engine.zig");

pub const run = engine.run;

comptime {
    _ = engine;
}
