// SPDX-License-Identifier: Apache-2.0

//! Module root for the hand-written heap unit.
//!
//! It lives in `src/` so the module path is `src/`, which lets
//! `src/memory/heap.zig` keep its relative imports (`../constants.zig`,
//! `arena.zig`). Attached in `build.zig` as `zibra_heap`; `main.zig` imports
//! the module for its side effect, exactly as it does for the lexer, pattern
//! and output units.
//!
//! `memory/heap.zig` replaces `cobra_heap.c` behind the same exported C
//! symbols (`emalloc`, `hmalloc`, `efree`, `ini_heap`, `ini_lock`, the locks,
//! the timers and `memusage`), so the engine links this module the way it
//! linked the generated unit. The `comptime` block below is what puts the
//! exports in the link.

pub const heap = @import("memory/heap.zig");
pub const exports = @import("memory/heap_exports.zig");

comptime {
    _ = heap;
    _ = exports;
}
