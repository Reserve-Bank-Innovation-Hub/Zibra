// SPDX-License-Identifier: Apache-2.0
//! Hand-written analysis units: links, cfg, fcg and symbols.
//!
//! The four C translation units are replaced by modules under `src/analysis/`
//! and reached through this root, the same way the lexer and pattern units are
//! reached. Importing the modules here is what exports their C symbols.

comptime {
    _ = @import("analysis/links.zig");
    _ = @import("analysis/links_scope.zig");
    _ = @import("analysis/cfg.zig");
    _ = @import("analysis/fcg.zig");
    _ = @import("analysis/symbol.zig");
}
