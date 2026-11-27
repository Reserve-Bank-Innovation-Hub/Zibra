// SPDX-License-Identifier: Apache-2.0

//! Test-only stand-in for `zibra_pattern`.
//!
//! The parser's `context.zig` needs the shared ABI records, and
//! `declaration.zig` calls `array.new_array` when a `GLOBAL` declaration names
//! an array. The focused parser tests do not link the pattern engine, so this
//! shim supplies the same names without the engine's externs. The production
//! build uses `src/pattern_entry.zig`; this file is never imported there.

const std = @import("std");
const assert = std.debug.assert;

pub const abi = @import("pattern/abi.zig");

pub const array = struct {
    pub fn new_array(name: [*c]u8, ix: c_int) void {
        _ = name;
        assert(ix >= 0);
    }
};
