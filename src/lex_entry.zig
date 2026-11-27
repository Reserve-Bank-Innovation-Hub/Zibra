// SPDX-License-Identifier: Apache-2.0

//! Module root for the rewritten lexer.
//!
//! It lives in `src/` so the module path is `src/`, which lets `src/lex/*`
//! keep its relative imports (`../constants.zig`, `../lang/…`). Attached in
//! `build.zig` to the executable and to the thread-trace target, because the
//! trace harness recompiles a copy of `main.zig` in `intermediate/thread-trace/`
//! where a relative `src/lex/…` import would not resolve.
//!
//! `lex.zig` replaces `cobra_lex.c` behind the same exported C symbols
//! (`c_lex`, `t_lex`, `line`, `add_eof`, `zibra_lex_ticks`), so the engine
//! links this module the way it linked the generated unit. The `comptime`
//! block below is what puts the units in the link: `main.zig` imports the
//! module for its side effect, and referencing the exports here makes their
//! `pub export` declarations part of the compilation.

const std = @import("std");
const assert = std.debug.assert;

pub const lex = @import("lex/lex.zig");
pub const engine = @import("lex/engine.zig");

/// Installs the profile immediately. The tests use this; the engine names a
/// resolver instead, because its flags are parsed after `main` starts.
pub fn install(profile: @import("zibra_profile").Profile) void {
    assert(profile.table_count <= profile.tables.len);
    @import("zibra_profile").install(profile);
}

/// Names the function that resolves the profile from the engine's flags. It
/// runs once, on the first token; the caller owns the data it returns
/// (`src/lang/engine_map.zig`).
pub fn resolve_with(resolver: *const fn () @import("zibra_profile").Profile) void {
    assert(@intFromPtr(resolver) != 0);
    @import("zibra_profile").set_resolver(resolver);
}

comptime {
    _ = lex;
    _ = engine;
}
