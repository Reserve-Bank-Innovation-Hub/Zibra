// SPDX-License-Identifier: Apache-2.0

//! Module root for `zibra-find_taint`: Cobra's taint-propagation checker.
//!
//! The family is three C files that were one program: `find_taint.c` (the five
//! phases and the report), `find_taint_tbl.c` (the two per-core tables) and
//! `find_taint_cfg.c` (the rule tables read from `$C_BASE` or `--cfg`). The
//! app still links the three *translated* units — `tools/patch_taint.zig`
//! copies them under `intermediate/generated/taint/` and replaces the body of
//! every function ported so far with a one-line call into this module, so the
//! symbol table is the C's and the generated code that is not yet ported stays
//! in charge of its own part.
//!
//! This module therefore exports no `cobra_main` of its own: the copy keeps
//! the `pub export fn cobra_main` and delegates its body here once the core
//! unit is ported. What lives here is the port, one file per concern:
//!
//! | file | C source | owns |
//! |---|---|---|
//! | `find_taint/tbl.zig` | `find_taint_tbl.c` | the two tables, their chains and the node pool |
//! | `find_taint/cfg.zig` | `find_taint_cfg.c` | the five rule lists and the configuration reader |
//! | `find_taint/util.zig` | `c_util.c`, `cobra_stub.c` | `mark_fcts`, `set_multi`, `run_threads` |
//! | `find_taint/state.zig` | `find_taint.h` | the tag bits and the family's globals |
//! | `find_taint/engine.zig` | `find_taint.h` | the engine symbols the family reaches |
//!
//! A workspace module may be imported by one module only, so every file above
//! belongs to this module and the patched copies reach it as `zibra_taint`.

pub const engine = @import("find_taint/engine.zig");
pub const state = @import("find_taint/state.zig");
pub const tbl = @import("find_taint/tbl.zig");
pub const cfg = @import("find_taint/cfg.zig");
pub const util = @import("find_taint/util.zig");
pub const marks = @import("find_taint/marks.zig");
pub const args = @import("find_taint/args.zig");
pub const scope = @import("find_taint/scope.zig");
pub const propagate = @import("find_taint/propagate.zig");
pub const uses = @import("find_taint/uses.zig");
pub const taints = @import("find_taint/taints.zig");
pub const main = @import("find_taint/main.zig");

comptime {
    // The exported symbols (`mark_fcts`, `set_multi`, `run_threads`,
    // `configged`) reach the link only when their file is analysed; naming the
    // modules here is what puts them in it, as `src/heap_entry.zig` does.
    _ = util;
    _ = cfg;
}
