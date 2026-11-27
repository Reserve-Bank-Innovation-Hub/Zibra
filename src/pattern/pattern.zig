// SPDX-License-Identifier: Apache-2.0

//! Root of the hand-written `pattern` units.
//!
//! `list.zig` and `match.zig` replace `cobra_list.c` and `cobra_match.c` behind
//! the same exported C symbols, so the engine links them the way it linked the
//! generated units. They are reachable as one module (`zibra_pattern`) because
//! they share `types.zig`, and a Zig file may belong to only one module — the
//! two units therefore travel together.
//!
//! The comptime block is what puts the units in the link: importing the module
//! runs it, and it references both files, whose `pub export fn` declarations are
//! then compiled with their C names. `main.zig` imports the module for exactly
//! this side effect.

pub const list = @import("list.zig");
pub const match = @import("match.zig");
pub const types = @import("types.zig");

comptime {
    _ = list;
    _ = match;
}
