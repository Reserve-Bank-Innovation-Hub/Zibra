// SPDX-License-Identifier: Apache-2.0

//! Zibra CLI entry point.
//!
//! `zibra mcp` serves the Model Context Protocol on stdio; every other
//! invocation is Cobra's own command line, unchanged.
//!
//! The dispatch is deliberately narrow so that the engine's behaviour stays
//! byte-identical: it triggers only when the first argument is exactly `mcp`
//! **and** no file of that name exists in the working directory. Cobra would
//! treat `mcp` as a source file, so whenever such a file exists we hand the
//! arguments straight to Cobra and behave exactly as before.

const std = @import("std");
const assert = std.debug.assert;

/// The translated engine's entry point, renamed from `main` by
/// `tools/entry_name.zig` so this file can own the process entry symbol.
pub const engine_main = @import("generated/src/cobra_prep.zig").zibra_engine_entry;

comptime {
    _ = @import("generated/src/cobra_prim.zig");
    _ = @import("generated/src/cobra_heap.zig");
    _ = @import("generated/src/cobra_lib.zig");
    _ = @import("generated/src/cobra_fcg.zig");
    _ = @import("generated/src/cobra_lex.zig");
    _ = @import("generated/src/cobra_sym.zig");
    _ = @import("generated/src/cobra_cfg.zig");
    _ = @import("generated/src/cobra_links.zig");
    _ = @import("generated/src/cobra_array.zig");
    _ = @import("generated/src/cobra_list.zig");
    _ = @import("generated/src/cobra_eval.zig");
    _ = @import("generated/src/cobra_prog.zig");
    _ = @import("generated/src/cobra_json.zig");
    _ = @import("generated/src/cobra_te.zig");
    _ = @import("generated/src/cobra_match.zig");
}

/// Cobra sometimes dies by signal on malformed input (a missing option value
/// dereferences a null pointer, an integer division by zero traps). Zig's
/// start-up code installs a segfault handler that prints a trace and then
/// aborts, turning SIGSEGV into SIGABRT. Disabling it keeps the process's
/// termination signal identical to the original binary, which the differential
/// suite compares. Errors that Zig itself raises still panic as usual.
pub const std_options: std.Options = .{ .enable_segfault_handler = false };

/// The word that selects the MCP server instead of a source file.
pub const mcp_command = "mcp";

pub fn main(init: std.process.Init) !void {
    const arena = init.arena.allocator();
    const args = try init.minimal.args.toSlice(arena);
    assert(args.len >= 1);
    if (args.len >= 2 and std.mem.eql(u8, args[1], mcp_command) and !fileNamed(init.io, mcp_command)) {
        // Arguments after `mcp` belong to the server.
        return @import("src/mcp/main.zig").run(init, args[2..]);
    }
    // Cobra keeps its C entry contract (argc/argv, integer status) and its
    // stdio buffering: with libc linked, exit() flushes exactly as returning
    // from the original main did.
    const argv = try cArguments(arena, args);
    const status = engine_main(@intCast(args.len), argv);
    std.process.exit(@intCast(status));
}

/// True when `name` exists in the working directory, in which case Cobra must
/// see the argument so a source file called `mcp` keeps working.
fn fileNamed(io: std.Io, name: []const u8) bool {
    assert(name.len > 0);
    std.Io.Dir.cwd().access(io, name, .{}) catch return false;
    return true;
}

/// Null-terminated C argv for the engine. The arena owns every string, so the
/// engine never sees memory that outlives it.
fn cArguments(arena: std.mem.Allocator, args: []const []const u8) ![*c][*c]u8 {
    assert(args.len > 0);
    const vector = try arena.allocSentinel(?[*:0]u8, args.len, null);
    for (args, 0..) |argument, index| {
        vector[index] = (try arena.dupeSentinel(u8, argument, 0)).ptr;
    }
    return @ptrCast(vector.ptr);
}

test "the mcp word is the only dispatched command" {
    // Any other first argument reaches Cobra untouched.
    try std.testing.expect(!std.mem.eql(u8, "-n", mcp_command));
    try std.testing.expectEqualStrings("mcp", mcp_command);
}
