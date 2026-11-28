// SPDX-License-Identifier: Apache-2.0

//! Module root for the hand-written driver (`cobra_prep.c`).
//!
//! It lives in `src/` so the module path is `src/`, which lets `driver/*`
//! keep its relative imports. `build.zig` attaches it as `zibra_driver` to the
//! executable, exactly as the lexer, pattern and heap units are attached.
//!
//! The translated `cobra_prep.zig` is *not* replaced wholesale. It is copied to
//! `intermediate/generated/` by `tools/patch_prep.zig`, which replaces the body
//! of every function this module owns with a one-line delegation, so the
//! exported symbol set, its linkage and every other function stay exactly as
//! the generator produced them.
//!
//! Copy-and-patch is used instead of exporting the same symbols from here for
//! one reason: the translated unit has both exported and file-local functions,
//! and the local ones (`process`, `usage`, `one_core`, `preproc_setdefault`, …)
//! cannot be redefined from another module without also exporting them, which
//! would change the binary's symbol set. Patching the body keeps every symbol
//! and its visibility, and the reference tree stays byte-identical for replay.
//!
//! Every function `cobra_prep.c` defines is owned here now. What the patched
//! copy still holds is the libc prelude, the generator's `zb_*` string shims,
//! the Zibra `ticks` extension (`zibra_relex_input`), and the exported state
//! other units read; `docs/stream10-prep-2.md` lists it.

pub const abi = @import("driver/abi.zig");
pub const state = @import("driver/state.zig");
pub const options = @import("driver/options.zig");
pub const parse = @import("driver/parse.zig");
pub const flags = @import("driver/flags.zig");
pub const values = @import("driver/values.zig");
pub const patterns = @import("driver/patterns.zig");
pub const cpp = @import("driver/cpp.zig");
pub const files = @import("driver/files.zig");
pub const process = @import("driver/process.zig");
pub const usage = @import("driver/usage.zig");
pub const config = @import("driver/config.zig");
pub const html = @import("driver/html.zig");
pub const python = @import("driver/python.zig");
pub const comments = @import("driver/comments.zig");
pub const addfile = @import("driver/addfile.zig");
pub const typedefs = @import("driver/typedefs.zig");
pub const prune = @import("driver/prune.zig");
pub const main_body = @import("driver/main_body.zig");
pub const ticks = @import("driver/ticks.zig");
pub const entry_mod = @import("driver/entry.zig");

/// `zibra_engine_entry`'s replacement; the patched unit calls it.
pub const entry = entry_mod.entry;

comptime {
    // Referencing every module keeps their `pub` items analysable when this
    // root is imported for its side effect only.
    _ = abi;
    _ = state;
    _ = options;
    _ = parse;
    _ = flags;
    _ = values;
    _ = patterns;
    _ = cpp;
    _ = files;
    _ = process;
    _ = usage;
    _ = config;
    _ = html;
    _ = python;
    _ = comments;
    _ = addfile;
    _ = typedefs;
    _ = prune;
    _ = main_body;
    _ = ticks;
}
