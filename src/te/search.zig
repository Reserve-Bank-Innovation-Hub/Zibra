// SPDX-License-Identifier: Apache-2.0

//! The Thompson-NFA search driver: `pe_search`, `pe_search_range` and
//! `pe_search_run`.
//!
//! The C's `pe_search` uses `goto again`, `goto L` and `goto is_match`. The
//! port replaces the first with the outer token loop, the second with an
//! `.stop` result from the per-state walk, and the third with an `.match`
//! result from the per-transition checks. No `goto` remains. The individual
//! moves live in `moves.zig`.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const state = @import("state.zig");
const bindings = @import("bindings.zig");
const primitives = @import("primitives.zig");
const regex = @import("regex.zig");
const patterns = @import("patterns.zig");
const moves = @import("moves.zig");

/// Runs one transition. Returns `.stop` for the C's `goto L`.
fn process_transition(ctx: *moves.Ctx, c: [*c]abi.List, t: [*c]abi.Trans) moves.Action {
    const s = c.*.s;
    if (abi.verbose != 0) {
        _ = abi.printf(
            "\tcheck %d->%d\t%s, pat: '%s',  %s,  %s\t:: nxt S%d",
            s.*.seq,
            t.*.dest,
            if (t.*.match != 0) abi.cstr("match") else abi.cstr("-nomatch-"),
            if (t.*.pat != null) t.*.pat else abi.cstr(" -nopat- "),
            if (t.*.recall != null) abi.cstr("recall") else abi.cstr("-norecall-"),
            if (t.*.or_ != null) abi.cstr("or") else abi.cstr("no_or"),
            if (c.*.nxt != null and c.*.nxt.*.s != null) c.*.nxt.*.s.*.seq else -1,
        );
        if (t.*.cond != 0) {
            _ = abi.printf(" <constraint %d>\n", t.*.cond);
        } else {
            _ = abi.printf("\n");
        }
    }
    if (abi.has_positions != 0 and t.*.cond != 0) {
        ctx.worker.*.e_bindings = s.*.bindings[@intCast(ctx.ix)];
        if (abi.evaluate(ctx.worker.*.q_now, abi.constraints[@intCast(t.*.cond)], 1, ctx.ix) == 0) {
            if (abi.verbose != 0) {
                _ = abi.printf(
                    "\tconstraint %d fails (S%d -> S%d) <%s>\n",
                    t.*.cond,
                    s.*.seq,
                    t.*.dest,
                    ctx.worker.*.q_now.*.txt,
                );
            }
            return .next;
        } else if (abi.verbose != 0) {
            _ = abi.printf(
                "\t%s:%d: %s constraint %d holds (%d) (S%d -> S%d)\n",
                ctx.worker.*.q_now.*.fnm,
                ctx.worker.*.q_now.*.lnr,
                ctx.worker.*.q_now.*.txt,
                t.*.cond,
                (if (ctx.worker.*.q_now.*.jmp != null) ctx.worker.*.q_now.*.jmp.?.*.lnr else 0) -
                    ctx.worker.*.q_now.*.lnr,
                s.*.seq,
                t.*.dest,
            );
        }
    }
    if (t.*.pat == null) {
        if (!moves.epsilon_move(ctx, s, t)) return .next_state;
        return moves.finish_plain(ctx, c, t);
    }
    if (t.*.recall != null) {
        if (!moves.recall_move(ctx, c, t)) return .next;
        return moves.finish_plain(ctx, c, t);
    }
    if (t.*.or_ != null) {
        if (!moves.or_move(ctx, t)) return .next;
        return moves.finish_match(ctx, c, t);
    }
    if (!moves.single_move(ctx, c, t)) return .next;
    return moves.finish_match(ctx, c, t);
}

/// Runs one active state. Returns `.stop` for the C's `goto L`.
fn search_state(ctx: *moves.Ctx, c: [*c]abi.List) moves.Action {
    const s = c.*.s;
    if (abi.has_positions == 0 and s.*.seq < 256 and
        abi.constraints[@intCast(s.*.seq)] != null)
    {
        ctx.worker.*.e_bindings = s.*.bindings[@intCast(ctx.ix)];
        if (abi.evaluate(ctx.worker.*.q_now, abi.constraints[@intCast(s.*.seq)], 1, ctx.ix) == 0) {
            if (abi.verbose != 0) _ = abi.printf("S%d: constraint does not hold\n", s.*.seq);
            return .next;
        }
    }
    var t = s.*.trans;
    while (t != null) : (t = t.*.nxt) {
        const a = process_transition(ctx, c, t);
        if (a == .stop) return .stop;
        if (a == .next_state) return .next_state;
    }
    return .next;
}

/// The C's `pe_search`.
pub fn pe_search(from: [*c]abi.Prim, upto: [*c]abi.Prim, ix: c_int) void {
    assert(ix >= 0 and ix < abi.Ncore);
    var ctx = moves.Ctx{ .ix = ix, .worker = abi.worker(ix) };
    _ = abi.memset(&ctx.dummy, 0, @sizeOf(abi.Trans));
    const worker = ctx.worker;
    worker.*.tcur = from;
    while (worker.*.tcur != null and worker.*.tcur.*.seq <= upto.*.seq) : ({
        worker.*.tcur = worker.*.tcur.*.nxt;
    }) {
        if (abi.topmode != 0 and worker.*.tcur.*.mark != 0) continue;
        state.free_list(worker.*.current, ix);
        state.free_list(1 - worker.*.current, ix);
        state.copy_list(2, ix, worker.*.current);
        primitives.clr_stacks(ix);
        if (abi.stream == 1 and worker.*.tcur.*.seq + 100 > abi.plst.*.seq) {
            const place = worker.*.tcur;
            if (abi.add_stream(worker.*.tcur) != 0) {
                worker.*.tcur = place;
            } else {
                abi.stream = 2;
            }
        }
        worker.*.q_now = worker.*.tcur;
        while (worker.*.q_now != null) : (worker.*.q_now = worker.*.q_now.*.nxt) {
            if (abi.across_file_match == 0 and worker.*.q_now.*.fnm != worker.*.tcur.*.fnm) {
                if (abi.verbose != 0) _ = abi.printf("stop match attempt at file boundary\n");
                break;
            }
            ctx.anychange = 0;
            ctx.rx = if (moves.txtp(worker.*.q_now.*.txt)[1] == 0)
                primitives.check_level(ix)
            else
                0;
            if (abi.verbose != 0) patterns.show_curstate(ctx.rx, ix);
            var c = worker.*.curstates[@intCast(worker.*.current)];
            while (c != null) : (c = c.*.nxt) {
                if (search_state(&ctx, c) == .stop) break;
            }
            ctx.mustbreak = 0;
            state.free_list(worker.*.current, ix);
            if (ctx.anychange != 0) {
                worker.*.current = 1 - worker.*.current;
                if (worker.*.fullmatch != 0) {
                    worker.*.fullmatch = 0;
                    break;
                }
            } else {
                break;
            }
        }
    }
}

/// The C's `pe_search_range`.
pub fn pe_search_range(from: [*c]abi.Prim, upto: [*c]abi.Prim, ix: c_int) void {
    assert(from == null or @intFromPtr(from) != 0);
    assert(upto == null or @intFromPtr(upto) != 0);
    assert(ix >= 0 and ix < abi.Ncore);
    pe_search(from, upto, ix);
}

/// The C's `pe_search_run`.
pub fn pe_search_run(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    assert(arg != null);
    const i: *c_int = @ptrCast(@alignCast(arg));
    const range = abi.tokrange[@intCast(i.*)];
    pe_search_range(range.*.from, range.*.upto, i.*);
    return null;
}
