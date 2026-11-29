// SPDX-License-Identifier: Apache-2.0

//! Error reporting shared by the Thompson-NFA modules.
//!
//! The C's `te_error` prints to stderr and, in a non-interactive query, stops
//! the timer and leaves the engine. The port keeps both behaviours: the error
//! count is the only state the construction code reads afterwards.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");

/// Reports a construction error. In query mode it does not return.
pub fn te_error(message: [*c]const u8) void {
    assert(message != null);
    _ = abi.fprintf(abi.stderr(), "error: %s...\n", message);
    if (abi.cobra_texpr != null) {
        abi.stop_timer(0, 0, "te");
        abi.noreturn();
    }
    abi.nerrors += 1;
}

/// Reports an unrecoverable construction error and leaves the engine. The C
/// calls `memusage()` before `noreturn()` in the same places.
pub fn fatal(message: [*c]const u8) noreturn {
    assert(message != null);
    _ = abi.fprintf(abi.stderr(), "%s", message);
    abi.memusage();
    abi.noreturn();
    unreachable;
}
