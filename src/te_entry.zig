// SPDX-License-Identifier: Apache-2.0
//! Module root for the hand-written Thompson-NFA regex engine (`cobra_te.c`).
//!
//! The C unit is one translation unit and its functions share one set of
//! globals. The port keeps that boundary: the modules below own the exported C
//! symbols and the internal helpers that the command surface, the search loop
//! and the construction pass call. The generated `cobra_te.zig` is no longer
//! imported; this root supplies the same 20 symbols.

pub const abi = @import("te/abi.zig");
pub const records = @import("te/records.zig");
pub const errors = @import("te/errors.zig");
pub const ranges = @import("te/ranges.zig");
pub const regex = @import("te/regex.zig");
pub const match_list = @import("te/match_list.zig");
pub const bindings = @import("te/bindings.zig");
pub const state = @import("te/state.zig");
pub const syntax = @import("te/syntax.zig");
pub const automaton = @import("te/automaton.zig");
pub const construct = @import("te/construct.zig");
pub const dot = @import("te/dot.zig");
pub const regapi = @import("te/regapi.zig");
pub const primitives = @import("te/primitives.zig");
pub const constraints = @import("te/constraints.zig");
pub const patterns = @import("te/patterns.zig");
pub const report = @import("te/report.zig");
pub const matched = @import("te/matched.zig");
pub const moves = @import("te/moves.zig");
pub const search = @import("te/search.zig");
pub const sets = @import("te/sets.zig");
pub const commands = @import("te/commands.zig");
pub const display = @import("te/display.zig");
pub const cobra = @import("te/cobra.zig");

comptime {
    _ = abi;
    _ = records;
    _ = errors;
    _ = ranges;
    _ = regex;
    _ = match_list;
    _ = bindings;
    _ = state;
    _ = syntax;
    _ = automaton;
    _ = construct;
    _ = dot;
    _ = regapi;
    _ = primitives;
    _ = constraints;
    _ = patterns;
    _ = report;
    _ = matched;
    _ = moves;
    _ = search;
    _ = sets;
    _ = commands;
    _ = display;
    _ = cobra;
}
