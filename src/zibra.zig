//! Zibra source-tree root.
//!
//! Everything under `src/` is reachable from this file, so one `zig test
//! src/zibra.zig` compiles the whole tree as a single module and relative
//! imports across directories (`../stdx/…`, `../lang/…`) resolve. Building
//! each file as its own root would reject those imports, which is why the
//! older per-file gates used symlinks.
//!
//! Directories are added here as they land; see docs/tasks.md.

pub const core = @import("core/core.zig");
pub const types = @import("types.zig");
pub const owner = @import("owner.zig");
pub const workers = @import("workers_entry.zig");
pub const lang = @import("lang/registry.zig");
pub const advisory = @import("lang/advisory.zig");
pub const jsonrpc = @import("stdx/jsonrpc.zig");
pub const mcp = @import("mcp/main.zig");

test {
    _ = @import("core/core_tests.zig");
    _ = @import("types_tests.zig");
    _ = @import("owner_tests.zig");
    _ = @import("token/token_pool_tests.zig");
    _ = @import("pattern/pattern_tests.zig");
    _ = @import("pattern/list_tests.zig");
    _ = @import("pattern/match_tests.zig");
    _ = @import("pattern/array_tests.zig");
    _ = @import("pattern/variable_tests.zig");
    _ = @import("mcp/mcp_tests.zig");
    _ = @import("lang/registry.zig");
    _ = @import("lang/engine_map.zig");
    _ = @import("lex/lex_tests.zig");
    _ = @import("lang/advisory.zig");
    _ = @import("stdx/jsonrpc.zig");
}
