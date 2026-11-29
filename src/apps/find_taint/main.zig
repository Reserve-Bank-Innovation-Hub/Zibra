// SPDX-License-Identifier: Apache-2.0

//! `find_taint.c`'s program: the five phases and the report.
//!
//! Zero prepares (`set_multi` splits the token list, the configuration is read,
//! function definitions are marked and moved to `mset[2]`). One marks what can
//! come from outside, to a fixed point. Two marks the stack buffers and what
//! they are assigned to, to a fixed point. Three looks for the two marks
//! meeting in one call, and prints the totals.
//!
//! The two `while` loops are the C's, bounded by the marks they can place: an
//! iteration that reports progress has set at least one bit that was not set
//! before, and a token has `max_rounds_per_token` bits to set, so the loop
//! cannot run longer than `tokens * max_rounds_per_token + 1` times. The C has
//! no bound; the port panics by name if the claim is ever false, which is a
//! finding about the analysis, not about the input.
//!
//! `phase_three`'s totals are printed to stderr and are part of the output:
//! `warnings` is decremented by the `gets`/`fopen` counts first, then the three
//! counters are printed, and `warnings` can be negative in the C — so it can
//! here.

const std = @import("std");
const assert = std.debug.assert;
const engine = @import("engine.zig");
const state = @import("state.zig");
const args = @import("args.zig");
const cfg = @import("cfg.zig");
const scope = @import("scope.zig");
const propagate = @import("propagate.zig");
const taints = @import("taints.zig");
const uses = @import("uses.zig");
const tbl = @import("tbl.zig");
const util = @import("util.zig");

const Prim = engine.Prim;
const token = engine.token;

/// How many mark bits one round of phase one can set on a token (the C's
/// eleven tags, with room to spare), used to bound the fixed-point loops.
const max_rounds_per_token: usize = 16;

/// `cobra_main`: the C entry point, reached through the patched copy.
pub fn run() void {
    assert(state.first_e == 0 or state.first_e == 1);
    assert(engine.Ncore >= 1);
    args.handle_args();
    if (phase_zero() == 0) return; // setup failed
    if (phase_one() == 0 and state.ngets == 0) {
        if (engine.json_format != 0) _ = engine.printf("\n]\n");
        return;
    }
    scope.save_set(3); // uses of VulnerableTarget
    if (phase_two() == 0) {
        _ = engine.fprintf(engine.stderr(), "find_taint: no vulnerable targets found\n");
        if (engine.json_format != 0) _ = engine.printf("\n]\n");
        return;
    }
    scope.save_set(1); // uses of CorruptableSource
    phase_three(0);
    if (engine.json_format != 0) _ = engine.printf("\n]\n");
}

/// `phase_zero`: prepare the tables and mark the function definitions.
fn phase_zero() c_int {
    assert(engine.Ncore >= 1);
    assert(state.into_slot() < 4);
    if (engine.json_format != 0) _ = engine.printf("[\n");
    util.set_multi();
    engine.ini_timers();
    if (cfg.taint_configs() == 0) { // read user-defined configs, if any
        if (engine.json_format != 0) _ = engine.printf("\n]\n");
        return 0;
    }
    util.mark_fcts(); // executes sequentially
    scope.save_set(2); // marking function definitions
    return 1;
}

/// `phase_one`: mark the external sources and everything they reach.
fn phase_one() c_int {
    assert(state.external_source == 256);
    assert(engine.json_format == 0 or engine.json_format == 1);
    if (engine.verbose > 1) {
        _ = engine.fprintf(engine.stderr(), "\n=====Phase1 -- mark external sources\n");
    }
    var cnt = scope.find_sources(); // mark as ExternalSource
    if (cnt == 0) {
        _ = engine.fprintf(engine.stderr(), "find_taint: no sources of external input found\n");
        if (engine.p_debug == 0) return 0;
        _ = engine.fprintf(engine.stderr(), "find_taint: debug mode, continuing scan anyway\n");
    }
    var any: c_int = 0;
    const limit = round_limit();
    var round: usize = 0;
    while (cnt != 0) : (round += 1) {
        if (round > limit) @panic("find_taint: phase one did not settle");
        cnt = scope.pre_scope(); // mark DerivedFromExternal
        scope.check_scope(); // mark DerivedFromExternal
        cnt += propagate.prop_iterate(); // mark PropViaFct
        any += cnt;
    }
    // How the marked vars may be used in dangerous calls.
    uses.check_uses(state.vulnerable_target);
    return any;
}

/// `phase_two`: mark the stack buffers and what can be assigned into them.
fn phase_two() c_int {
    assert(state.target == 2 and state.corruptable_source == 128);
    assert(state.into_slot() < 4);
    if (engine.verbose > 1) {
        _ = engine.fprintf(engine.stderr(), "\n=====Phase2 -- mark taintable targets\n");
    }
    if (taints.find_taintable() == 0) {
        _ = engine.fprintf(engine.stderr(), "find_taint: no taintable targets found\n");
        return 0;
    }
    var cnt = taints.find_taints(); // mark UseOfTaint, DerivedFromTaint
    tbl.reset_tables();
    const limit = round_limit();
    var round: usize = 0;
    while (propagate.prop_iterate() != 0) : (round += 1) {
        if (round > limit) @panic("find_taint: phase two did not settle");
        cnt += 1;
    }
    uses.check_uses(state.corruptable_source);
    // At least the stack buffers, or the run would have stopped above.
    return cnt + 1;
}

/// `phase_three(cid)`: the overlap check and the totals.
fn phase_three(cid: c_int) void {
    assert(cid >= 0);
    assert(state.ngets >= 0 and state.nfopen >= 0);
    if (engine.verbose > 1) {
        _ = engine.fprintf(engine.stderr(), "\n=====Phase3 -- check overlap\n");
    }
    taints.check_contamination(1, 3, cid); // not parallel
    if (engine.verbose != 0 or engine.no_display == 0 or engine.no_match == 0) {
        state.warnings -= state.ngets + state.nfopen + state.ngets_bad;
    }
    if (state.ngets != 0) {
        _ = engine.fprintf(
            engine.stderr(),
            "%3d calls to gets() noted, %d writing to taintable objects\n",
            state.ngets,
            state.ngets_bad,
        );
    }
    if (state.nfopen != 0) {
        _ = engine.fprintf(
            engine.stderr(),
            "%3d uses of potentially tainted arguments in calls to fopen()\n",
            state.nfopen,
        );
    }
    if (state.warnings == 0) return;
    _ = engine.fprintf(
        engine.stderr(),
        "%3d %staint warnings\n",
        state.warnings,
        @as([*c]const u8, if (state.ngets + state.nfopen > 0) "other " else ""),
    );
    _ = engine.fprintf(
        engine.stderr(),
        "%3d total warnings\n",
        state.warnings + state.ngets + state.nfopen + state.ngets_bad,
    );
}

/// The bound both fixed-point loops are held to, from the token count.
fn round_limit() usize {
    assert(token.tnew >= 0);
    assert(max_rounds_per_token >= 11);
    return @as(usize, @intCast(token.tnew)) * max_rounds_per_token + 1;
}
