// SPDX-License-Identifier: Apache-2.0

//! The `c_util.c` functions `find_taint` calls, and the worker windows.
//!
//! `c_util.c` is shared with the `cwe` family; the taint program uses three of
//! its functions: `mark_fcts` (mark every function definition once),
//! `set_multi` (divide the token list into one window per core) and
//! `run_threads` (run one worker per window and sum their counts), plus
//! `set_thread` from `cobra_stub.c`, which `set_multi` calls. The app no
//! longer links the translated frontend archive, so they are ported here,
//! next to their only caller; when the `cwe` family is ported they move to a
//! shared module and this file keeps only the windows.
//!
//! `run_threads` keeps the C's threads. The workers mark tokens outside their
//! own window (`check_var` walks forward, `is_param_tainted` scans a whole
//! function body, `prop_returns_range` looks behind the call), so the windows
//! are not independent and the C's result for a run depends on how they
//! interleave. Running them in one thread would be a different program, not a
//! faithful one; `docs/apps.md` records what was measured instead.
//!
//! Every allocation here happens once, in `set_multi`, during phase zero.

const std = @import("std");
const assert = std.debug.assert;
const engine = @import("engine.zig");
const state = @import("state.zig");
const te = @import("zibra_te");

const Prim = engine.Prim;
const token = engine.token;

/// `thrl` (`cobra_stub.c`): the regex engine's per-worker block.
extern var thrl: [*c]te.records.ThreadLocal;

/// The C's `static int seen_mark_fcts`: `mark_fcts` runs once per process.
var seen_mark_fcts: c_int = 0;

/// `mark_fcts()`: mark the token that names every function definition.
pub export fn mark_fcts() void {
    assert(seen_mark_fcts >= 0);
    assert(engine.Ncore >= 1);
    if (seen_mark_fcts != 0) return; // ran before
    var at: ?*Prim = token.prim;
    while (advance(&at)) {
        if (state.is_type(at.?, "cpp")) {
            while (at != null and !state.is_text(at.?, "EOL")) _ = advance(&at);
            continue; // skip over preprocessing stuff
        }
        if (!state.is_type(at.?, "ident")) continue; // cannot be a fct name
        if (engine.cplusplus != 0) {
            if (at.?.round > 0) continue;
            if (cxx_not_a_name(at.?)) continue;
            if (state.is_text(at.?, "throw")) continue;
        } else if (at.?.curly > 0) continue;
        const candidate = at.?;
        _ = advance(&at); // look-ahead
        const open = at orelse {
            at = candidate;
            continue;
        };
        if (!state.is_text(open, "(") or open.jmp == null) {
            at = candidate;
            continue;
        }
        if (!is_definition(candidate, open)) continue;
        candidate.mark = 1;
        seen_mark_fcts += 1;
    }
}

/// `mycur_nxt()`: step to the next token, or to null at the end of the list.
fn advance(at: *?*Prim) bool {
    assert(@intFromPtr(at) != 0);
    assert(@sizeOf(?*Prim) == 8);
    at.* = if (at.*) |now| now.nxt else null;
    return at.* != null;
}

/// The C++ half of the candidate filter: a `,` or `>` before the name is a
/// template argument list, not a call.
fn cxx_not_a_name(at: *const Prim) bool {
    assert(@intFromPtr(at) != 0);
    assert(@offsetOf(Prim, "prv") == 56);
    const previous = at.prv orelse return false;
    if (state.is_text(previous, ",")) return true;
    const before = previous.prv orelse return false;
    return state.is_text(before, ">");
}

/// The C's checks after the `(` look-ahead: is this token a definition?
fn is_definition(name: *Prim, open: *Prim) bool {
    assert(@intFromPtr(name) != 0);
    assert(state.is_text(open, "("));
    var close: ?*Prim = open.jmp orelse return false;
    if (close.?.nxt) |after| {
        if (state.is_text(after, ",") or state.is_text(after, ";")) return false;
    }
    const preansi = preansi_params(open, close.?);
    if (engine.cplusplus != 0 and close.?.nxt != null) close = cxx_tail(close.?, name);
    if (close == null or close.?.nxt == null) return false;
    if (close.?.curly != name.curly) return false; // sanity check
    var z = close.?.nxt;
    while (z != null and state.is_type(z.?, "cmnt")) z = z.?.nxt;
    if (preansi and z != null and (state.is_type(z.?, "type") or
        state.is_text(z.?, "struct") or state.is_text(z.?, "register")))
    {
        while (z != null and !state.is_text(z.?, "{")) z = z.?.nxt;
    }
    const body = z orelse return false;
    return state.is_text(body, "{");
}

/// Pre-ANSI parameter declarations: no `type` in the list but identifiers.
fn preansi_params(open: *Prim, close: [*c]Prim) bool {
    assert(@intFromPtr(open) != 0);
    assert(close != null);
    var seen: c_int = 0;
    var scan = open.nxt;
    while (scan) |at| : (scan = at.nxt) {
        if (@intFromPtr(at) == @intFromPtr(close.?)) break;
        if (state.is_type(at, "type")) {
            seen |= 1 | 2;
            break;
        }
        if (state.is_type(at, "ident")) seen |= 1;
    }
    return (seen & 2) == 0 and (seen & 1) != 0;
}

/// The C's C++ tail: skip `qualifier`s and a `throw` list, then point at the
/// token before the body.
fn cxx_tail(close_in: ?*Prim, name: *Prim) ?*Prim {
    assert(@intFromPtr(name) != 0);
    assert(engine.cplusplus != 0);
    var close = close_in orelse token.die_like_c();
    while (close.nxt != null and state.is_type(close.nxt.?, "qualifier")) close = close.nxt.?;
    const after = close.nxt orelse return close;
    if (!state.is_text(after, "throw")) return close;
    var mx_cnt: c_int = 50;
    var q: ?*Prim = after;
    if (q.?.jmp) |list| return list;
    while (q.?.nxt != null and q.?.curly == name.curly and
        !state.is_text(q.?.nxt.?, "{") and !state.is_text(q.?.nxt.?, ";") and mx_cnt > 0)
    {
        mx_cnt -= 1;
        q = q.?.nxt;
    }
    return q;
}

/// The symbol the patched `find_taint.c` copy calls. The C's `find_taint.c`
/// reached `c_util.c`'s `run_threads`, but the engine's command layer
/// (`cobra_lib.c`) defines a *different* `run_threads` of the same name, which
/// the patched library copy also exports; the linker would take one of them
/// silently. The copy's calls are renamed by `tools/patch_taint.zig`, so the
/// family's own worker loop is the one that runs.
pub export fn find_taint_run_threads(
    start: *const fn (?*anyopaque) callconv(.c) ?*anyopaque,
) c_int {
    assert(@intFromPtr(start) != 0);
    assert(engine.Ncore >= 1);
    return run_threads(start);
}

/// `run_threads(f)`: one worker per core window; the sum of their counts.
pub fn run_threads(start: *const fn (?*anyopaque) callconv(.c) ?*anyopaque) c_int {
    assert(@intFromPtr(start) != 0);
    assert(engine.Ncore >= 1);
    assert(engine.tokrange != null);
    if (engine.Ncore == 1) {
        var worker: c_int = 0;
        engine.start_timer(0);
        _ = start(@ptrCast(&worker));
        engine.stop_timer(0, 0, "A");
        return engine.tokrange[0].*.param;
    }
    var index: c_int = 0;
    while (index < engine.Ncore) : (index += 1) {
        engine.start_timer(index);
        const range = engine.tokrange[@intCast(index)];
        range.*.param = 0;
        const slot: *engine.pthread_t = @ptrCast(&engine.t_id[@intCast(index)]);
        _ = engine.pthread_create(slot, null, start, @ptrCast(&range.*.seq));
    }
    var cnt: c_int = 0;
    index = 0;
    while (index < engine.Ncore) : (index += 1) {
        _ = engine.pthread_join(engine.t_id[@intCast(index)], null);
        engine.stop_timer(index, 0, "B");
        cnt += engine.tokrange[@intCast(index)].*.param;
    }
    return cnt;
}

/// `set_multi()`: divide `prim`..`plst` into `Ncore` windows of
/// `count/Ncore` tokens, and reserve the thread ids and the worker block.
pub export fn set_multi() void {
    assert(engine.Ncore >= 1);
    assert(engine.count >= 0);
    const workers: usize = @intCast(engine.Ncore);
    const span = @divTrunc(engine.count, engine.Ncore);
    const first: [*c]Prim = token.prim;
    const last: [*c]Prim = engine.plst;
    const ranges = engine.emalloc(workers * @sizeOf([*c]engine.TokRange), 6) orelse
        @panic("find_taint: no memory for the token ranges");
    engine.tokrange = @ptrCast(@alignCast(ranges));
    const ids = engine.emalloc(workers * @sizeOf(engine.pthread_t), 7) orelse
        @panic("find_taint: no memory for the thread ids");
    engine.t_id = @ptrCast(@alignCast(ids));
    set_thread();
    if (engine.Ncore == 1) {
        const only = new_range(8);
        only.* = .{ .seq = 0, .param = 0, .from = first, .upto = last };
        engine.tokrange[0] = only;
        return;
    }
    var cursor: ?*Prim = engine.ptr(first);
    var index: c_int = 0;
    while (index < engine.Ncore) : (index += 1) {
        const range = new_range(9);
        range.*.seq = index;
        range.*.from = cursor;
        var step: c_int = 0;
        while (cursor != null and step < span) : (step += 1) cursor = cursor.?.nxt;
        if (cursor == null) {
            range.*.upto = last;
            // The C asserts that only the last window can run out of tokens.
            // `-N` over several files can make this fail (the windows are
            // counted from `count`, which is a race under `-N`), so the port
            // raises the C's own assertion: same message, same status.
            if (index != engine.Ncore - 1) c_assert_fail();
        } else {
            range.*.upto = cursor.?.prv;
        }
        engine.tokrange[@intCast(index)] = range;
    }
    engine.tokrange[@intCast(engine.Ncore - 1)].*.upto = last;
}

/// `assert(i == Ncore-1)` in `c_util.c`'s `set_multi`: the C message.
fn c_assert_fail() noreturn {
    assert(@sizeOf(c_uint) == 4);
    assert(@sizeOf(usize) == 8);
    compat_assert_fail(
        "i == Ncore-1",
        "reference/upstream/src_app/c_util.c",
        218,
        "set_multi",
    );
}

/// The C library's assertion exit, spelled by the compat seam: `__assert_fail`
/// on ELF, `__assert_rtn` on Darwin, the UCRT's own line on Windows.
const compat_assert_fail = @import("zibra_compat").assert_fail;

/// One window record, with the C's heap caller id for its shape.
fn new_range(caller: c_int) *engine.TokRange {
    assert(caller == 8 or caller == 9);
    assert(@sizeOf(engine.TokRange) == 24);
    const raw = engine.emalloc(@sizeOf(engine.TokRange), caller) orelse
        @panic("find_taint: no memory for a token range");
    return @ptrCast(@alignCast(raw));
}

/// `set_thread()` (`cobra_stub.c`): reserve the regex engine's worker block.
fn set_thread() void {
    assert(engine.Ncore >= 1);
    assert(@sizeOf(te.records.ThreadLocal) > 0);
    const workers: usize = @intCast(engine.Ncore);
    const bytes = workers * @sizeOf(te.records.ThreadLocal);
    const block = engine.emalloc(bytes, 7) orelse
        @panic("find_taint: no memory for the thread block");
    thrl = @ptrCast(@alignCast(block));
}
