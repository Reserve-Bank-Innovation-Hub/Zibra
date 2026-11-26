// SPDX-License-Identifier: Apache-2.0

//! Module root for front ends outside `src/` that call the core.
//!
//! `src/core/core.zig` imports `../lang/advisory.zig`, which Zig only accepts
//! when the module root is `src/`. The web UI therefore imports this file as
//! the module `core`, exactly as `src/mcp_entry.zig` gives the MCP server its
//! root. One module graph means one `Language` type: the registry descriptor
//! the web stores on a file is the one the core reports advisories for. The
//! review backend compiled into the same binary imports it under its own name,
//! `lang`, and reaches `registry` and `advisory` through this root.
//!
//! Only the core and the language registry are exposed; the CLI and the MCP
//! server are not compiled into a front end that imports this root.

pub const core = @import("core/core.zig");
pub const registry = @import("lang/registry.zig");
pub const advisory = @import("lang/advisory.zig");
pub const language = @import("lang/language.zig");

pub const Language = language.Language;
pub const Advisory = language.Advisory;
// The core's vocabulary, re-exported so an adapter can write `core.Request`
// without a second qualified name.
pub const Core = core.Core;
pub const Config = core.Config;
pub const Request = core.Request;
pub const Response = core.Response;
pub const View = core.View;
pub const viewCommands = core.viewCommands;
