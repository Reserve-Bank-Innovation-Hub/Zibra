// SPDX-License-Identifier: Apache-2.0

//! Module root for front ends that live outside `src/`.
//!
//! The LSP (`integrations/server`) and the web UI compile their own module, so
//! a relative import into `src/lang/` would be rejected as "outside module
//! path". They import this file as the module `lang` instead:
//!
//! ```zig
//! const lang = @import("lang");
//! const registry = lang.registry;   // names, extensions, descriptors
//! const advisory = lang.advisory;   // alias lookup and ruleset filtering
//! ```
//!
//! `registry` and `advisory` are re-exported from **one** module, so a
//! `*const registry.Language` returned by `advisory.lookup` is the same type as
//! the one in `registry.all`. Importing `registry.zig` and `advisory.zig` as
//! two separate modules would compile `language.zig` twice and make those
//! pointers incompatible.

pub const registry = @import("registry.zig");
pub const advisory = @import("advisory.zig");
pub const language = @import("language.zig");

pub const Language = language.Language;
pub const Advisory = language.Advisory;
