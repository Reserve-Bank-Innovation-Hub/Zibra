// SPDX-License-Identifier: Apache-2.0

//! `run_threads`: the worker entry point the engine's C units call.
//!
//! `cobra_lib.c` starts `Ncore` pthreads, waits for them and adds each range's
//! count into `cnt`. The hand-written pool in `src/workers/engine.zig` does the
//! same work without creating a thread per call, so this file is the exported C
//! entry point and nothing else: it keeps the C's diagnostic for a run with no
//! tokens, then hands the ranges to the pool.
//!
//! The symbol and its C signature are unchanged, because `cobra_links.c`,
//! `cobra_sym.c`, `cobra_te.c` and the command layer all call it through
//! `cobra_fe.h`. `tools/patch_workers.zig` removes the generated definition
//! from the copy of the translated unit, so this is the only one.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const prim = @import("prim.zig");
const state = @import("state.zig");
const workers = @import("zibra_workers");

/// `run_threads(f)`: call `f` once per core and add the counts into `cnt`.
///
/// The C returns without running anything when no range was built (`tokrange`
/// is null), after printing `error: no tokens`; a match command on empty input
/// therefore prints that line and no count.
pub export fn run_threads(f: ?*const fn (?*anyopaque) callconv(.c) ?*anyopaque) void {
    assert(prim.Ncore >= 1);
    assert(@intFromPtr(&state.cnt) != 0);
    if (prim.tokrange == null) {
        _ = abi.fprintf(abi.stderr(), "error: no tokens\n");
        return;
    }
    // `workers.range.TokRange` is the pool's own declaration of the same
    // extern struct; the C array is cast once here, as the translated wrapper
    // cast it.
    workers.run(f, @ptrCast(prim.tokrange), prim.Ncore, &state.cnt);
}
