// SPDX-License-Identifier: Apache-2.0

//! Link the translated Cobra translation units without compiling Cobra C.
pub const main = @import("generated/src/cobra_prep.zig").main;
comptime {
    _ = @import("generated/src/cobra_prim.zig");
    _ = @import("generated/src/cobra_heap.zig");
    _ = @import("generated/src/cobra_lib.zig");
    _ = @import("generated/src/cobra_fcg.zig");
    _ = @import("generated/src/cobra_lex.zig");
    _ = @import("generated/src/cobra_sym.zig");
    _ = @import("generated/src/cobra_cfg.zig");
    _ = @import("generated/src/cobra_links.zig");
    _ = @import("generated/src/cobra_array.zig");
    _ = @import("generated/src/cobra_list.zig");
    _ = @import("generated/src/cobra_eval.zig");
    _ = @import("generated/src/cobra_prog.zig");
    _ = @import("generated/src/cobra_json.zig");
    _ = @import("generated/src/cobra_te.zig");
    _ = @import("generated/src/cobra_match.zig");
}
