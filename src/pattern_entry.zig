// SPDX-License-Identifier: Apache-2.0
//! Module root for the rewritten pattern units.
//!
//! It lives in `src/` so the module path is `src/`, which lets the pattern
//! modules keep their relative imports (`../constants.zig`, `../types.zig`,
//! `../token/…`). Attached in `build.zig` to the executable and the
//! thread-trace target.
//!
//! `list.zig` and `match.zig` replace `cobra_list.c` and `cobra_match.c` behind
//! the same exported C symbols, so the engine links them the way it linked the
//! generated units. They share `abi.zig`, and a Zig file may belong to only one
//! module, so the two units travel together in this module.
//!
//! The `comptime` block below is what puts the units in the link: `main.zig`
//! imports the module for its side effect, and referencing both containers here
//! makes their `pub export fn` declarations part of the compilation. Without it
//! the root is analysed but `top`, `bot`, `list_stats`, `add_match`, … stay
//! undefined symbols.

pub const pattern = @import("pattern/pattern.zig");
pub const list = @import("pattern/list.zig");
pub const match = @import("pattern/match.zig");
pub const types = @import("types.zig");
pub const owner = @import("owner.zig");

comptime {
    _ = list;
    _ = match;
}
