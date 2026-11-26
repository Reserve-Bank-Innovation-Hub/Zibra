// SPDX-License-Identifier: Apache-2.0
//! Executable root for the MCP server.
//!
//! The real entry point is `src/mcp/main.zig`; this file exists so the
//! executable's module root is `src/`, which lets `../stdx/jsonrpc.zig` resolve.

const mcp = @import("mcp/main.zig");

pub fn main(init: std.process.Init) !void {
    return mcp.main(init);
}

const std = @import("std");
