// SPDX-License-Identifier: Apache-2.0

//! Module root for the hand-written driver (`cobra_prep.c`).
//!
//! It lives in `src/` so the module path is `src/`, which lets `driver/*`
//! keep its relative imports. `build.zig` attaches it as `zibra_driver` to the
//! executable, exactly as the lexer, pattern and heap units are attached.
//!
//! The translated `cobra_prep.zig` is *not* replaced wholesale. It is copied to
//! `intermediate/generated/` by `tools/patch_prep.zig`, which
//!
//!   * renames the translated `zibra_engine_entry` to `zibra_engine_continue`,
//!     gives it the state number to enter, and prepends a
//!     `zibra_engine_entry` wrapper that calls `entry` below;
//!   * replaces the body of every function this module owns with a one-line
//!     delegation, so the exported symbol set, its linkage and every other
//!     function stay exactly as the generator produced them.
//!
//! Copy-and-patch is used instead of exporting the same symbols from here for
//! one reason: the translated unit has both exported and file-local functions,
//! and the local ones (`process`, `usage`, `one_core`, `preproc_setdefault`, …)
//! cannot be redefined from another module without also exporting them, which
//! would change the binary's symbol set. Patching the body keeps every symbol
//! and its visibility, and the reference tree stays byte-identical for replay.
//!
//! What is still translated inside that unit is listed in
//! `docs/stream10-prep.md`: the post-option body of `main` (file-list
//! discovery, `-recursive`, streaming setup, the `cwe`/`taint` argument
//! gathering), `add_file`, and the tool-configuration trio `set_base`,
//! `list_checkers`, `do_configure` (reached through `abi.Hooks`).

pub const abi = @import("driver/abi.zig");
pub const options = @import("driver/options.zig");
pub const parse = @import("driver/parse.zig");
pub const flags = @import("driver/flags.zig");
pub const values = @import("driver/values.zig");
pub const patterns = @import("driver/patterns.zig");
pub const cpp = @import("driver/cpp.zig");
pub const files = @import("driver/files.zig");
pub const process = @import("driver/process.zig");
pub const usage = @import("driver/usage.zig");
pub const entry_mod = @import("driver/entry.zig");

/// `zibra_engine_entry`'s front half; the patched unit calls it.
pub const entry = entry_mod.entry;

comptime {
    // Referencing every module keeps their `pub` items analysable when this
    // root is imported for its side effect only.
    _ = abi;
    _ = options;
    _ = parse;
    _ = flags;
    _ = values;
    _ = patterns;
    _ = cpp;
    _ = files;
    _ = process;
    _ = usage;
}
