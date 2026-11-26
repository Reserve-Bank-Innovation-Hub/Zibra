// SPDX-License-Identifier: Apache-2.0

//! Module root for front ends compiled as their own module.
//!
//! The language server (`src/lsp/`) and the web UI's review backend are built
//! outside the `src/zibra.zig` test tree, so they import this file as a module:
//!
//! ```zig
//! const core = @import("front").core;
//! const lang = @import("front").lang;
//! ```
//!
//! One module, not two, because Zig allows a file to belong to a single module:
//! `src/core/core.zig` imports `../lang/advisory.zig`, so importing the core and
//! the language registry as separate modules would compile that file twice and
//! make `core.Advisory` and `lang.Advisory` different types. Through this root
//! they are the same type, and the core's own imports still resolve because the
//! root sits in `src/`.
//!
//! `src/zibra.zig` stays the in-tree root for `test-src`.

pub const core = @import("core/core.zig");
pub const lang = @import("lang/root.zig");
