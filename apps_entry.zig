// SPDX-License-Identifier: Apache-2.0

//! The process entry every hand-written auxiliary checker shares.
//!
//! A checker is not a CLI: it is Cobra's own engine with a different
//! `cobra_main`. The C sources in `src_app/` were linked against the engine and
//! defined only `cobra_main`, so the engine's option loop, file reading and
//! preprocessing stayed exactly the CLI's. This file reproduces that link
//! shape: `main` forwards `argv` to the hand-written driver entry, and
//! `cobra_main` — the symbol the driver calls once the token list is built —
//! runs the checker's body.
//!
//! The command line is forwarded untouched: `-L`, language selection and
//! `zibra mcp` are CLI sugar, and a checker invoked as `zibra-cwe -n file.c`
//! never had them. Unlike `main.zig`, the engine receives the process's own
//! `argv` and not a copy: the C `main` did, and `-F` file lists are edited in
//! place, so the storage has to be as writable as the process's was. It is also
//! why `main` takes `std.process.Init.Minimal`: no arena, no environment map
//! and no I/O layer is created for a program that only ever reads `argv` and
//! writes through the engine's own `printf`.
//!
//! The checker module is imported as `checker`; every checker exports exactly
//! one function, `run`.

const std = @import("std");
const assert = std.debug.assert;

/// The checker this program runs.
pub const checker = @import("checker");

/// Cobra dies by signal on malformed input; the C reference does, so the
/// checker must too. Zig's start-up handler would turn SIGSEGV into SIGABRT and
/// change the status the differential suite compares. See `main.zig`.
pub const std_options: std.Options = .{ .enable_segfault_handler = false };

comptime {
    // The engine's exported symbols are reached from the patched units, so the
    // modules are referenced the way `main.zig` references them. The command
    // layer's `cobra_main` is not exported any more (`src/library/main_loop.zig`),
    // so it is linked here like every other engine module.
    _ = @import("zibra_pattern");
    _ = @import("zibra_heap");
    _ = @import("zibra_engine_prep"); // the patched prep copy's exported seam
    _ = @import("zibra_engine_lib");
    _ = @import("zibra_library"); // cobra_lib.c's command layer, hand-written
    _ = @import("zibra_lex");
    _ = @import("zibra_analysis");
    _ = @import("zibra_eval");
    _ = @import("zibra_parse");
    _ = @import("zibra_eval_prog");
    _ = @import("zibra_prog");
    _ = @import("zibra_output");
    _ = @import("zibra_te");
    _ = @import("zibra_prim"); // cobra_prim.c, hand-written
}

/// `cobra_main`: the engine calls this once the token list is complete.
pub export fn cobra_main() callconv(.c) void {
    assert(@sizeOf(*anyopaque) == 8);
    checker.run();
}

/// The process entry: forward the command line to the engine, then exit with
/// the status the C `main` returned.
pub fn main(init: std.process.Init.Minimal) !void {
    // The lexer reads one resolved language profile. The engine parses its own
    // command line inside the driver, so the profile is resolved from the
    // flags on the first token, exactly as `main.zig` does for the CLI.
    @import("zibra_lex").resolve_with(&@import("src/lang/engine_map.zig").engine_profile);
    const argv = process_argv(init.args);
    assert(argv[0] != null);
    assert(@sizeOf(c_int) == 4);
    const status = @import("zibra_driver").entry(@intCast(argument_count(init.args)), argv);
    std.process.exit(@intCast(status));
}

/// The checker's `argv`: the process's own argument vector.
///
/// On POSIX the runtime hands over the vector the C `main` would have seen,
/// whose storage is writable and whose element after the last one is a null
/// pointer — the shape the engine's `argc`/`argv` contract needs. Windows
/// hands over a UTF-16 vector instead, and no check is built for it yet: the
/// cross-target trees still build the translated units (see `docs/apps.md`).
fn process_argv(args: std.process.Args) [*c][*c]u8 {
    const vector = args.vector;
    if (@TypeOf(vector) != []const [*:0]const u8) {
        @compileError("a checker needs a POSIX argv; Windows still runs the translated units");
    }
    assert(vector.len >= 1);
    // The element after the last argument is a null pointer; the C `main`
    // received the same vector, so the count the engine gets matches.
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
