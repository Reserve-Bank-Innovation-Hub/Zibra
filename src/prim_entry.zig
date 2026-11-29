// SPDX-License-Identifier: Apache-2.0

//! Module root for the hand-written preprocessor layer.
//!
//! It lives in `src/` so the module path is `src/`, which lets `src/prim/`
//! import `zibra_pattern`'s and `zibra_lex`'s records by module name instead of
//! by path. `build.zig` attaches it to the executable and to every auxiliary
//! checker as `zibra_prim`, and `main.zig` imports it for its side effect
//! exactly as it imports the other hand-written units.
//!
//! The `src/prim/` files replace `cobra_prim.c` behind the same exported C
//! symbols — the token builder (`builder.zig`, `recycle.zig`, `brackets.zig`,
//! `line.zig`), the file table (`table.zig`), the argument expansion
//! (`args.zig`), the `{}` repair (`imbalance.zig`), the stream merge
//! (`merge.zig`), the checker cursor (`walk.zig`) and the read/rescan entry
//! points (`scan.zig`) — so the engine links this module where it linked the
//! generated unit. `state.zig` owns the chain's exported endpoints.
//!
//! The `comptime` block below is what puts the exports in the link: referencing
//! every file here makes its `pub export fn`/`pub export var` declarations part
//! of the compilation. Without it the root is analysed but `process_line`,
//! `post_process`, `basic_prim`, `pre`, … stay undefined symbols.

const std = @import("std");
const assert = std.debug.assert;

pub const abi = @import("prim/abi.zig");
pub const limits = @import("prim/limits.zig");
pub const hash = @import("prim/hash.zig");
pub const sizes = @import("prim/sizes.zig");
pub const buckets = @import("prim/buckets.zig");
pub const state = @import("prim/state.zig");
pub const heap = @import("prim/heap.zig");
pub const builder = @import("prim/builder.zig");
pub const brackets = @import("prim/brackets.zig");
pub const line = @import("prim/line.zig");
pub const recycle = @import("prim/recycle.zig");
pub const table = @import("prim/table.zig");
pub const args = @import("prim/args.zig");
pub const imbalance = @import("prim/imbalance.zig");
pub const merge = @import("prim/merge.zig");
pub const scan = @import("prim/scan.zig");
pub const walk = @import("prim/walk.zig");

comptime {
    // Every unit that defines an exported symbol the engine calls.
    _ = state;
    _ = builder;
    _ = brackets;
    _ = line;
    _ = recycle;
    _ = table;
    _ = args;
    _ = imbalance;
    _ = merge;
    _ = scan;
    _ = walk;
    assert(abi.hash_max == 256);
}
