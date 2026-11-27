// SPDX-License-Identifier: Apache-2.0

//! Module root for the rewritten JSON output unit.
//!
//! This module replaces the translated `cobra_json.c` behind the same exported
//! C symbols.  It lives at `src/output_entry.zig` so the module's relative
//! imports resolve under `src/output/`, and it is attached to the executable
//! and the trace target as `zibra_output`.
//!
//! The unit is split by concept: `engine.zig` restates the C ABI and globals,
//! `state.zig` owns the exported state, `escape.zig` writes the escaped fields,
//! `bounds.zig` and `sets.zig` manage the bound and named-set records,
//! `records.zig` emits JSON records, `import.zig` reads them back, `report.zig`
//! writes them, and `text.zig` formats source lines.  The `comptime` block
//! references every module that owns an exported symbol so the linker keeps its
//! definitions.

pub const engine = @import("output/engine.zig");
pub const state = @import("output/state.zig");
pub const escape = @import("output/escape.zig");
pub const bounds = @import("output/bounds.zig");
pub const sets = @import("output/sets.zig");
pub const records = @import("output/records.zig");
pub const importer = @import("output/import.zig");
pub const report = @import("output/report.zig");
pub const text = @import("output/text.zig");

comptime {
    _ = bounds;
    _ = sets;
    _ = records;
    _ = importer;
    _ = report;
    _ = text;
}
