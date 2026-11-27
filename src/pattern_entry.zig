// SPDX-License-Identifier: Apache-2.0
//! Module root for the rewritten pattern units.
//!
//! It lives in `src/` so the module path is `src/`, which lets the pattern
//! modules keep their relative imports (`../constants.zig`, `../token/…`).
//! Attached in `build.zig` to the executable and the thread-trace target.

pub const pattern = @import("pattern/pattern.zig");
pub const list = @import("pattern/list.zig");
pub const match = @import("pattern/match.zig");
