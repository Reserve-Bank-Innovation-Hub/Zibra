// SPDX-License-Identifier: Apache-2.0

//! The two output-oriented commands that only select how `list` renders.
//!
//! `display` asks `list` to print the original source text, `pre` asks for the
//! preprocessed text. Both set a mode flag, call the generated `list`, and
//! restore the flag; `list` itself is unchanged and still generated. The flags
//! are shared through `state.zig` for the same reason as the rest of the
//! command layer's state.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const state = @import("state.zig");

/// `display`: the `display` command.
pub export fn display(selection: [*c]u8, extra: [*c]u8) callconv(.c) void {
    assert(selection != null);
    assert(extra != null);
    state.source = 1;
    abi.list(selection, extra);
    state.source = 0;
    assert(state.source == 0);
}

/// `prep`: the `pre` command.
pub export fn prep(selection: [*c]u8, extra: [*c]u8) callconv(.c) void {
    assert(selection != null);
    assert(extra != null);
    state.raw = 1;
    abi.list(selection, extra);
    state.raw = 0;
    assert(state.raw == 0);
}
