// SPDX-License-Identifier: Apache-2.0

//! Module root for the rewritten command layer.
//!
//! This module replaces the command layer of the translated `cobra_lib.zig`
//! behind the same C symbols. It lives at `src/library_entry.zig` so the
//! module's relative imports resolve under `src/library/`, and `build.zig`
//! attaches it to the executable as `zibra_library`.
//!
//! The layer is split by concept: `abi.zig` restates the C records, libc calls
//! and engine globals; `state.zig` owns the file-scope state the generated copy
//! now declares `extern`; `table.zig` owns the answer table and the qualifier
//! list; `args.zig` scans one line's arguments; `dispatch.zig` runs one line;
//! `history.zig`, `commands.zig`, `help.zig`, `help_ps.zig`, `help_output.zig`
//! and `help_text.zig` own the ported commands and their text.

const std = @import("std");
const assert = std.debug.assert;

pub const abi = @import("library/abi.zig");
pub const state = @import("library/state.zig");
pub const table = @import("library/table.zig");
pub const args = @import("library/args.zig");
pub const dispatch = @import("library/dispatch.zig");
pub const history = @import("library/history.zig");
pub const commands = @import("library/commands.zig");
pub const help = @import("library/help.zig");
pub const help_output = @import("library/help_output.zig");
pub const help_text = @import("library/help_text.zig");
pub const help_ps = @import("library/help_ps.zig");
pub const prim = @import("library/prim.zig");
pub const regex = @import("library/regex.zig");
pub const ranges = @import("library/ranges.zig");
pub const select = @import("library/select.zig");
pub const script = @import("library/script.zig");
pub const listing = @import("library/listing.zig");
pub const misc = @import("library/misc.zig");
pub const qualifiers = @import("library/qualifiers.zig");
pub const map = @import("library/map.zig");
pub const main_loop = @import("library/main_loop.zig");
pub const pre_scan = @import("library/pre_scan.zig");
pub const pre_scan_sets = @import("library/pre_scan_sets.zig");
pub const pre_scan_misc = @import("library/pre_scan_misc.zig");
pub const workers = @import("library/workers.zig");

/// The command layer's entry point, as the interactive loop and the script
/// reader call it.
pub const one_line = dispatch.one_line;

comptime {
    // Referencing each module keeps its exported definitions in the link, the
    // same way `src/output_entry.zig` keeps its unit modules.
    _ = abi;
    _ = state;
    _ = table;
    _ = args;
    _ = dispatch;
    _ = history;
    _ = commands;
    _ = help;
    _ = help_output;
    _ = help_text;
    _ = help_ps;
    _ = prim;
    _ = regex;
    _ = ranges;
    _ = select;
    _ = script;
    _ = listing;
    _ = misc;
    _ = qualifiers;
    _ = map;
    _ = main_loop;
    _ = pre_scan;
    _ = pre_scan_sets;
    _ = pre_scan_misc;
    _ = workers;
    assert(@sizeOf(abi.FILE) > 0);
    assert(abi.max_yytext == 2048);
}
