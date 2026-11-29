// SPDX-License-Identifier: Apache-2.0

//! The process entry of `zibra-find_taint`.
//!
//! Every other ported checker uses `apps_entry.zig`, which *defines*
//! `cobra_main` and calls `checker.run()`. The taint family cannot: its own
//! `cobra_main` is the program (the five phases, with the argument handling
//! and the report), and two definitions of the symbol do not link. So this
//! entry defines `main` only, and pulls the patched family in through
//! `backend`, whose `pub export fn cobra_main` the driver's own
//! `extern fn cobra_main` then reaches — the same link shape the C had, where
//! `src_app/find_taint.c` defined `cobra_main` and the engine defined `main`.
//!
//! `main` is `apps_entry.zig`'s, which is `main.zig`'s checker-shaped
//! reduction: forward the process's own `argv` (writable, null-terminated
//! after the last element) to the hand-written driver and exit with the status
//! it returns. The duplicate is three statements; the alternative would be a
//! second export of `cobra_main` in a shared entry. It sits at the repository
//! root, like `apps_entry.zig`, because it needs `src/lang/` for the lexer
//! profile and a module root may not reach outside its own directory.

const std = @import("std");
const assert = std.debug.assert;

/// The patched family: `intermediate/generated/taint/taint.zig`, written by
/// `tools/patch_taint.zig`, importing the three copies.
pub const backend = @import("backend");

/// Cobra dies by signal on malformed input; the C reference does, so this
/// program must too (`main.zig` explains the handler).
pub const std_options: std.Options = .{ .enable_segfault_handler = false };

comptime {
    // The engine's modules, referenced the way `apps_entry.zig` references
    // them: the patched copies reach their exported symbols through the link.
    _ = @import("zibra_pattern");
    _ = @import("zibra_heap");
    _ = @import("zibra_engine_prep");
    _ = @import("zibra_engine_lib");
    _ = @import("zibra_library");
    _ = @import("zibra_lex");
    _ = @import("zibra_analysis");
    _ = @import("zibra_eval");
    _ = @import("zibra_parse");
    _ = @import("zibra_eval_prog");
    _ = @import("zibra_prog");
    _ = @import("zibra_output");
    _ = @import("zibra_te");
    _ = @import("zibra_prim"); // cobra_prim.c, hand-written
    _ = backend;
}

/// The process entry: forward the command line to the engine, then exit with
/// the status the C `main` returned.
pub fn main(init: std.process.Init.Minimal) !void {
    assert(init.args.vector.len >= 1);
    assert(@sizeOf(c_int) == 4);
    @import("zibra_lex").resolve_with(&@import("src/lang/engine_map.zig").engine_profile);
    const argv = process_argv(init.args);
    const status = @import("zibra_driver").entry(@intCast(argument_count(init.args)), argv);
    std.process.exit(@intCast(status));
}

/// The checker's `argv`: the process's own argument vector, as `apps_entry.zig`
/// builds it.
fn process_argv(args: std.process.Args) [*c][*c]u8 {
    const vector = args.vector;
    if (@TypeOf(vector) != []const [*:0]const u8) {
        @compileError("a checker needs a POSIX argv; Windows still runs the translated units");
    }
    assert(vector.len >= 1);
    const raw: [*]const ?[*:0]const u8 = @ptrCast(vector.ptr);
    assert(raw[vector.len] == null);
    return @ptrCast(@constCast(vector.ptr));
}

/// `argc`: one more than the highest index `process_argv` may read.
fn argument_count(args: std.process.Args) usize {
    assert(args.vector.len >= 1);
    assert(args.vector.len < std.math.maxInt(c_int));
    return args.vector.len;
}
