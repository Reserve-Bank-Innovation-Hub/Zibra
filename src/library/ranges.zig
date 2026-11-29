// SPDX-License-Identifier: Apache-2.0

//! The per-core token-range workers of the selection commands.
//!
//! `run_threads` calls one of these once per core; each walks the core's
//! `TokRange` window and writes its count into that range's `param` slot, which
//! `run_threads` sums into `cnt`. The workers never allocate and never lock:
//! each owns its own tokens, and the only cross-worker state is the shared
//! `mset`/`mbnd` backup slots, which each worker touches only inside its own
//! window.
//!
//! `mark_range` is the largest C body in this group and is split by its four
//! C branches (`inside_range` with and without `and_mode`, and the plain/`&`
//! forms). `contains_range`, `stretch_range` and `extend_range` use the
//! `r_apply`/`same_level`/`one_up` matchers from `regex.zig`. `prog_range`
//! drives the inline-program interpreter, whose per-token call is
//! `exec_prog`; it is kept byte-for-byte, including the `-2`/`-1` control
//! returns and the streaming refill.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const prim = @import("prim.zig");
const state = @import("state.zig");
const regex = @import("regex.zig");
const select = @import("select.zig");

/// The C's worker signatures: `void *f(void *)`.
pub const Worker = *const fn (?*anyopaque) callconv(.c) ?*anyopaque;

/// The window one worker owns, with the C's null check for `nr_marks_range`.
fn window(arg: ?*anyopaque) *prim.TokRange {
    assert(arg != null);
    const cid: [*c]c_int = @ptrCast(@alignCast(arg));
    assert(cid.* >= 0 and cid.* < prim.Ncore);
    const range = prim.tokrange[@intCast(cid.*)];
    assert(range != null);
    return range;
}

/// `backup_range`: copies the current marks into backup slot `n`.
pub fn backup_range(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    assert(prim.global_n >= 0 and prim.global_n < 4);
    const range = window(arg);
    const n = prim.global_n;
    assert(n >= 0 and n < 4);
    if (range.from != null and range.upto != null) {
        const stop = if (range.upto != null) range.upto.?.seq else prim.plst.*.seq;
        var q = range.from;
        while (q != null and q.?.seq <= stop) : (q = q.?.nxt) {
            q.?.mset[@intCast(n)] = @intCast(q.?.mark);
            q.?.mbnd[@intCast(n)] = q.?.bound;
        }
    }
    return null;
}

/// `save_range`: stores the current marks into set `n` under the operator in
/// `global_t` (union, intersection, subtraction or plain copy).
pub export fn save_range(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    const range = window(arg);
    assert(range.from != null and range.upto != null);
    const n: usize = @intCast(prim.global_n);
    const op = prim.global_t;
    assert(op != null);
    var count: c_int = 0;
    var r = range.from;
    const stop = range.upto.?.seq;
    if (op[0] == '|') {
        while (r != null and r.?.seq <= stop) : (r = r.?.nxt) {
            if (r.?.mark != 0 and r.?.mset[n] == 0) {
                r.?.mset[n] = @intCast(r.?.mark);
                count += 1;
                if (r.?.bound != null) r.?.mbnd[n] = r.?.bound;
            }
        }
    } else if (op[0] == '&') {
        while (r != null and r.?.seq <= stop) : (r = r.?.nxt) {
            if (r.?.mset[n] == 0) continue;
            if (r.?.mark == 0) {
                r.?.mset[n] = 0;
                r.?.mbnd[n] = null;
            } else {
                count += 1;
            }
        }
    } else if (op[0] == '^') {
        while (r != null and r.?.seq <= stop) : (r = r.?.nxt) {
            if (r.?.mset[n] == 0) continue;
            if (r.?.mark != 0) {
                r.?.mset[n] = 0;
                r.?.mbnd[n] = null;
            } else {
                count += 1;
            }
        }
    } else {
        while (r != null and r.?.seq <= stop) : (r = r.?.nxt) {
            r.?.mset[n] = @intCast(r.?.mark);
            r.?.mbnd[n] = r.?.bound;
            if (r.?.mark != 0) count += 1;
        }
    }
    range.param = count;
    return null;
}

/// `clear_range`: clears every mark, keeping slot 0 as the undo record; with
/// `clearbounds` it also clears the bound links.
pub export fn clear_range(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    const range = window(arg);
    assert(range.from != null and range.upto != null);
    var q = range.from;
    const stop = range.upto.?.seq;
    while (q != null and q.?.seq <= stop) : (q = q.?.nxt) {
        q.?.mset[0] = @intCast(q.?.mark);
        q.?.mark = 0;
        if (state.clearbounds != 0) {
            q.?.mbnd[0] = q.?.bound;
            q.?.bound = null;
        }
    }
    return null;
}

/// `restore_range`: applies set `n` back to the current marks under the
/// operator in `global_t`.
pub export fn restore_range(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    const range = window(arg);
    assert(range.from != null and range.upto != null);
    const n: usize = @intCast(prim.global_n);
    const op = prim.global_t;
    assert(op != null);
    var count: c_int = 0;
    var r = range.from;
    const stop = range.upto.?.seq;
    if (op[0] == '|') {
        while (r != null and r.?.seq <= stop) : (r = r.?.nxt) {
            if (r.?.mark == 0 and r.?.mset[n] != 0) {
                r.?.mark = r.?.mset[n];
                count += 1;
                if (r.?.mbnd[n] != null) r.?.bound = r.?.mbnd[n];
            }
        }
    } else if (op[0] == '&') {
        while (r != null and r.?.seq <= stop) : (r = r.?.nxt) {
            if (r.?.mark == 0) continue;
            if (r.?.mset[n] == 0) {
                r.?.mark = 0;
                r.?.bound = null;
            } else {
                count += 1;
            }
        }
    } else if (op[0] == '^') {
        while (r != null and r.?.seq <= stop) : (r = r.?.nxt) {
            if (r.?.mark == 0) continue;
            if (r.?.mset[n] != 0) {
                r.?.mark = 0;
                r.?.bound = null;
            } else {
                count += 1;
            }
        }
    } else {
        while (r != null and r.?.seq <= stop) : (r = r.?.nxt) {
            r.?.mark = r.?.mset[n];
            r.?.bound = r.?.mbnd[n];
            if (r.?.mark != 0) count += 1;
        }
    }
    range.param = count;
    return null;
}

/// `findtype_range`: marks each `struct s { ... }` body from `{` to `}`.
pub fn findtype_range(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    const range = window(arg);
    assert(range.from != null and range.upto != null);
    const name = state.global_s;
    assert(name != null);
    var count: c_int = 0;
    var r = range.from;
    const stop = range.upto.?.seq;
    while (r != null and r.?.seq <= stop) : (r = r.?.nxt) {
        if (r.?.round > 0 or r.?.bracket > 0) continue;
        if (abi.strcmp(r.?.txt, "struct") != 0) continue;
        if (abi.strcmp(r.?.nxt.?.txt, name) != 0) continue;
        count += mark_type_body(r.?);
    }
    range.param = count;
    return null;
}

/// From the `struct` token, finds the body and marks it; 1 when it marked.
fn mark_type_body(from: *prim.Prim) c_int {
    assert(from.nxt != null);
    var q = from.nxt;
    while (q != null) : (q = q.?.nxt) {
        if (abi.strcmp(q.?.txt, ";") == 0) return 0;
        if (abi.strcmp(q.?.txt, "{") != 0) continue;
        var r = q;
        while (r != null) : (r = r.?.nxt) {
            r.?.mark = 1;
            if (r == q.?.jmp) break;
        }
        return 1;
    }
    return 0;
}

/// `undo_range`: swaps the current marks with backup slot 0.
pub fn undo_range(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    const range = window(arg);
    assert(range.from != null and range.upto != null);
    var count: c_int = 0;
    var r = range.from;
    const stop = range.upto.?.seq;
    while (r != null and r.?.seq <= stop) : (r = r.?.nxt) {
        const mark = r.?.mark;
        r.?.mark = r.?.mset[0];
        r.?.mset[0] = @intCast(mark);
        const bound = r.?.bound;
        r.?.bound = r.?.mbnd[0];
        r.?.mbnd[0] = bound;
        if (r.?.mark != 0) count += 1;
    }
    range.param = count;
    return null;
}

/// `nr_marks_range`: counts the marks in set `n` (set 0 is the current marks).
pub export fn nr_marks_range(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    const range = window(arg);
    if (range.from == null or range.upto == null) return null;
    const n: usize = @intCast(prim.global_n);
    var count: c_int = 0;
    var r = range.from;
    const stop = range.upto.?.seq;
    while (r != null and r.?.seq <= stop) : (r = r.?.nxt) {
        const marked = if (prim.global_n == 0) r.?.mark != 0 else r.?.mset[n] != 0;
        if (marked) count += 1;
    }
    range.param = count;
    return null;
}

/// `contains_range`: keeps the marked ranges that contain a match for `s`
/// (and `t` after it), honouring `top`, `up`, `&` and `no`. A marked token
/// with no span is cleared and dropped before the search, as the C does.
pub fn contains_range(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    const range = window(arg);
    assert(range.from != null and range.upto != null);
    const s = state.global_s;
    const t = prim.global_t;
    assert(s != null and t != null);
    var count: c_int = 0;
    var r = range.from;
    const stop = range.upto.?.seq;
    while (r != null and r.?.seq <= stop) : (r = r.?.nxt) {
        if (r.?.mark <= 0) continue;
        r.?.mark = 0;
        const end = select.span_end(r.?) orelse continue;
        const found = range_matches(r.?, end, s, t);
        if ((found and prim_inverse() == 0) or (!found and prim_inverse() != 0)) {
            if (prim_and_mode() == 0 or prim_inverse() != 0) {
                count += 1;
                r.?.mark += 1;
            }
        }
    }
    range.param = count;
    if (prim_and_mode() != 0 and prim_inverse() == 0 and count > 0) {
        var q = range.from;
        while (q != null and q.?.seq <= stop) : (q = q.?.nxt) {
            if (q.?.mark < 0) q.?.mark = -q.?.mark;
        }
    }
    return null;
}

/// One `contains_range` candidate: does the marked range hold a match?
fn range_matches(r: *prim.Prim, stop: *prim.Prim, s: [*c]u8, t: [*c]u8) bool {
    assert(s != null and t != null);
    assert(@intFromPtr(stop) != 0);
    var q = r.nxt;
    while (q != null and q.?.seq < stop.seq) : (q = q.?.nxt) {
        const same = if (prim_top_up() != 0)
            regex.one_up(r, q.?) != 0
        else
            (prim_top_only() == 0 or regex.same_level(r, q.?) != 0);
        if (!same) continue;
        if (regex.r_apply(r, q.?, s, 0) == 0) continue;
        if (t[0] != 0 and regex.r_apply(r, q.?.nxt, t, 1) == 0) continue;
        if (prim_and_mode() != 0 and prim_inverse() == 0) {
            q.?.mark = -1;
        } else {
            return true;
        }
    }
    return prim_and_mode() != 0 and prim_inverse() == 0 and any_hidden(r, stop);
}

/// True when `r`'s span holds a token hidden by the `&` form of `contains`.
fn any_hidden(r: *prim.Prim, stop: *prim.Prim) bool {
    assert(@intFromPtr(stop) != 0);
    assert(@intFromPtr(r) != 0);
    var q = r.nxt;
    while (q != null and q.?.seq < stop.seq) : (q = q.?.nxt) {
        if (q.?.mark < 0) return true;
    }
    return false;
}

/// `extend_range`: keeps the marks whose next token matches, moving the mark
/// onto the match. The C walks `r`, then re-points it at `q->prv` so the loop
/// increment lands on `q` again after a match; the null-able `prv` of the
/// first token is why the walk is explicit here.
pub fn extend_range(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    const range = window(arg);
    assert(range.from != null and range.upto != null);
    const s = state.global_s;
    const t = prim.global_t;
    assert(s != null and t != null);
    var count: c_int = 0;
    var r = range.from;
    const stop = range.upto.?.seq;
    while (r != null and r.?.seq <= stop) {
        if (r.?.mark == 0) {
            r = r.?.nxt;
            continue;
        }
        r.?.mark = 0;
        const marked = r.?;
        const match = marked.nxt;
        if (match == null) break;
        if (regex.r_apply(match, match, s, 0) != 0) {
            if (t[0] != 0 and regex.r_apply(marked, match.?.nxt, t, 1) == 0) {
                // The C's `continue`: the loop increment steps past the match.
                r = match.?.nxt;
                continue;
            }
            count += 1;
            marked.mark += 1;
        }
        // The C's tail (`r = r->prv`) plus the increment lands back on the
        // matched token, which is unmarked and steps past on the next pass.
        r = match;
    }
    range.param = count;
    return null;
}

/// `stretch_range`: extends each marked token to the first following match,
/// linking the two with `bound`.
pub fn stretch_range(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    const range = window(arg);
    assert(range.from != null and range.upto != null);
    const s = state.global_s;
    const t = prim.global_t;
    assert(s != null and t != null);
    var count: c_int = 0;
    var r = range.from;
    const stop = range.upto.?.seq;
    while (r != null and r.?.seq <= stop) : (r = r.?.nxt) {
        if (r.?.mark == 0) continue;
        count += stretch_one(r.?, s, t);
    }
    range.param = count;
    return null;
}

/// The inner search of `stretch_range` for one marked token.
fn stretch_one(r: *prim.Prim, s: [*c]u8, t: [*c]u8) c_int {
    assert(s != null and t != null);
    var q = r.nxt;
    while (q != null) : (q = q.?.nxt) {
        if (prim_inside_range() != 0 and q.?.curly == 0) break;
        const same = if (prim_top_up() != 0)
            regex.one_up(r, q.?) != 0
        else
            (prim_top_only() == 0 or regex.same_level(r, q.?) != 0);
        if (!same) continue;
        if (regex.r_apply(r, q.?, s, 0) == 0) continue;
        if (t[0] != 0 and regex.r_apply(r, q.?.nxt, t, 1) == 0) continue;
        r.bound = q;
        q.?.bound = r;
        return 1;
    }
    r.mark = 0;
    return 0;
}

/// `mark_range`: the four forms of the `mark` search. The `ir` form walks
/// backwards over the already-marked tokens, so it sees a stable set.
pub fn mark_range(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    assert(@sizeOf(prim.TokRange) == 24);
    const range = window(arg);
    assert(range.from != null and range.upto != null);
    const count = if (prim_inside_range() != 0)
        mark_inside(range, prim_and_mode() != 0)
    else
        mark_all(range, prim_and_mode() != 0);
    range.param = count;
    return null;
}

/// The `ir` forms: only tokens inside an existing marked range.
fn mark_inside(range: *prim.TokRange, and_mode: bool) c_int {
    assert(range.from != null);
    assert(range.upto != null);
    const s = state.global_s;
    const t = prim.global_t;
    var count: c_int = 0;
    var r = range.upto;
    while (r != null and r.?.seq >= range.from.?.seq) : (r = r.?.prv) {
        if (r.?.mark == 0) continue;
        const stop = select.span_end(r.?) orelse break;
        if (and_mode) {
            var q = r.?.nxt;
            while (q != null and q.?.seq < stop.seq) : (q = q.?.nxt) {
                if (q.?.mark == 0) continue;
                if (!mark_candidate(r.?, q.?, s, t)) q.?.mark = 0 else count += 1;
            }
        } else {
            r.?.mark = 0;
            var q = r.?.nxt;
            while (q != null and q.?.seq < stop.seq) : (q = q.?.nxt) {
                if (regex.r_apply(r, q, s, 0) == 0) continue;
                if (t[0] != 0 and !select.chain(r.?, q.?.nxt, t, 1)) continue;
                count += 1;
                q.?.mark = 1;
            }
        }
    }
    return count;
}

/// One `&` candidate: the token matches and, when `t` is given, so does the
/// chain that follows it.
fn mark_candidate(r: *prim.Prim, q: *prim.Prim, s: [*c]u8, t: [*c]u8) bool {
    assert(@intFromPtr(q) != 0);
    assert(s != null and t != null);
    if (regex.r_apply(r, q, s, 0) == 0) return false;
    return t[0] == 0 or select.chain(r, q.nxt, t, 1);
}

/// The plain forms: every token in the window.
fn mark_all(range: *prim.TokRange, and_mode: bool) c_int {
    assert(range.from != null);
    assert(range.upto != null);
    const s = state.global_s;
    const t = prim.global_t;
    var count: c_int = 0;
    var r = range.from;
    while (r != null and r.?.seq <= range.upto.?.seq) : (r = r.?.nxt) {
        if (and_mode) {
            if (r.?.mark == 0) continue;
            if (!mark_candidate(r.?, r.?, s, t)) r.?.mark = 0 else count += 1;
            continue;
        }
        const wanted = if (prim_inverse() != 0) r.?.mark != 0 else r.?.mark == 0;
        if (regex.r_apply(r, r, s, 0) != 0 and wanted) {
            if (!(t[0] != 0 and !select.chain(r.?, r.?.nxt, t, 1))) {
                r.?.mark = if (prim_inverse() != 0) 0 else 1;
            }
        }
        if (r.?.mark != 0) count += 1;
    }
    return count;
}

/// `inspect_range`: prints the tokens and their types on one line.
pub fn inspect_range(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    const range = window(arg);
    assert(range.from != null and range.upto != null);
    const line: c_int = abi.atoi(prim.global_t);
    var found: c_int = 0;
    var r = range.from;
    const stop = range.upto.?.seq;
    while (r != null and r.?.seq <= stop) : (r = r.?.nxt) {
        if (!on_line(r.?, line)) continue;
        pad_print(r.?.txt, abi.strlen(r.?.txt), abi.strlen(r.?.typ));
        found = 1;
    }
    if (found == 0) return null;
    _ = abi.printf("\n");
    r = range.from;
    while (r != null and r.?.seq <= stop) : (r = r.?.nxt) {
        if (!on_line(r.?, line)) continue;
        pad_print(r.?.typ, abi.strlen(r.?.typ), abi.strlen(r.?.txt));
        found += 1;
    }
    _ = abi.printf("\n");
    range.param = 0;
    assert(found >= 1);
    return null;
}

/// The `inspect` filter: same file as `global_s` and the requested line.
fn on_line(r: *prim.Prim, line: c_int) bool {
    assert(state.global_s != null);
    assert(@intFromPtr(r) != 0);
    return abi.strcmp(r.fnm, state.global_s) == 0 and r.lnr == line;
}

/// Prints one field and pads it to the other field's width, plus a space.
fn pad_print(text: ?[*:0]u8, width: usize, target: usize) void {
    assert(width <= target);
    _ = abi.printf("%s ", @as([*c]const u8, @ptrCast(text)));
    var i = width;
    while (i < target) : (i += 1) _ = abi.printf(" ");
}

/// `jump_range`: moves each mark to the end of its bound range.
pub fn jump_range(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    const range = window(arg);
    assert(range.from != null and range.upto != null);
    var count: c_int = 0;
    var r = range.from;
    const stop = range.upto.?.seq;
    while (r != null and r.?.seq <= stop) : (r = r.?.nxt) {
        if (r.?.mark == 0) continue;
        const dest = select.span_end(r.?) orelse continue;
        if (r.?.mset[0] != @as(c_short, @intCast(r.?.mark))) continue;
        dest.mark = r.?.mark;
        r.?.mark = 0;
        count += 1;
    }
    range.param = count;
    return null;
}

/// `next_range`: moves each mark one token forward, or to the next match.
pub fn next_range(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    const range = window(arg);
    assert(range.from != null and range.upto != null);
    const s = state.global_s;
    const t = prim.global_t;
    var count: c_int = 0;
    var r = range.upto;
    while (r != null and r.?.seq >= range.from.?.seq) : (r = r.?.prv) {
        if (r.?.mark == 0) continue;
        r.?.mark = 0;
        if (s[0] != 0) {
            var q = r;
            while (q != null) : (q = q.?.nxt) {
                if (regex.r_apply(r, q, s, 0) == 0) continue;
                if (t[0] != 0 and regex.r_apply(r, q.?.nxt, t, 1) == 0) continue;
                count += 1;
                q.?.mark = 1;
                break;
            }
        } else if (r.?.nxt != null) {
            r.?.nxt.?.mark = 1;
            count += 1;
        }
    }
    range.param = count;
    return null;
}

/// `back_range`: moves each mark one token back, or to the match before it.
pub fn back_range(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    const range = window(arg);
    assert(range.from != null and range.upto != null);
    const s = state.global_s;
    const t = prim.global_t;
    var count: c_int = 0;
    var r = range.from;
    const stop = range.upto.?.seq;
    while (r != null and r.?.seq <= stop) : (r = r.?.nxt) {
        if (r.?.mark == 0) continue;
        r.?.mark = 0;
        if (s[0] != 0) {
            var q = r.?.prv;
            while (q != null and q.?.seq >= prim.prim.*.seq) : (q = q.?.prv) {
                if (regex.r_apply(r, q, s, 0) == 0) continue;
                if (t[0] != 0 and regex.r_apply(r, q.?.nxt, t, 1) == 0) continue;
                q.?.mark = 1;
                count += 1;
                break;
            }
        } else if (r.?.prv != null) {
            r.?.prv.?.mark = 1;
            count += 1;
        }
    }
    range.param = count;
    return null;
}

/// `eval_range`: marks the tokens an `(expr)` accepts; in `view_mode` it
/// prints every evaluated token instead of marking it.
pub fn eval_range(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    const range = window(arg);
    assert(range.from != null and range.upto != null);
    var count: c_int = 0;
    var r = range.from;
    const stop = range.upto.?.seq;
    while (r != null and r.?.seq <= stop) : (r = r.?.nxt) {
        if (prim_and_mode() != 0) {
            if (r.?.mark == 0) continue;
            r.?.mark = 0;
            const value = prim.do_eval(r, 0);
            if (value == 0) continue;
            r.?.mark = 1;
            count += 1;
            if (state.prefix != null) print_eval(r.?, state.prefix, value);
            continue;
        }
        if (abi.view_mode != 0) {
            if (r.?.mark == 0) continue;
            const value = prim.do_eval(r, 0);
            print_eval(
                r.?,
                if (state.prefix != null) state.prefix else @as([*c]u8, @constCast("")),
                value,
            );
            continue;
        }
        if (r.?.mark != 0) continue;
        const value = prim.do_eval(r, 0);
        if (value == 0) continue;
        r.?.mark = 1;
        count += 1;
        if (state.prefix != null) print_eval(r.?, state.prefix, value);
    }
    range.param = count;
    return null;
}

/// One `file:line<TAB>prefix value` line from `eval_range`.
fn print_eval(r: *prim.Prim, prefix: [*c]u8, value: c_int) void {
    assert(prefix != null);
    assert(@intFromPtr(r) != 0);
    _ = abi.printf("%s:%d\t%s %d\n", r.fnm, r.lnr, prefix, value);
}

/// `prog_range`: runs the inline program over every token; `exec_prog`
/// returns the number of matches, or -1/-2 to stop/skip.
pub export fn prog_range(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    const range = window(arg);
    assert(range.from != null);
    var count: c_int = 0;
    var upto = range.upto;
    if (upto != null) {
        var r = range.from;
        while (r != null and r.?.seq <= upto.?.seq) : (r = r.?.nxt) {
            const step = exec_prog(&r, range.seq);
            if (stream_flag() == 1 and r.?.seq + 100 > upto.?.seq) {
                const place = r;
                if (add_stream(r) != 0) {
                    r = place;
                    upto = prim.plst;
                } else {
                    stream_off();
                    if (prim.verbose != 0) _ = abi.printf("exhausted input\n");
                }
            }
            if (step == -2) continue;
            if (step == -1) break;
            count += step;
        }
    }
    range.param = count;
    if (prim.verbose > 1) {
        _ = abi.printf("cpu%d\n", range.seq);
        _ = abi.fflush(abi.stdout());
    }
    wrap_stats();
    list_stats();
    return null;
}

// The selection flags. They are exported by the generated copy and written by
// `nextarg`/`one_command`; the workers only read them.
fn prim_inverse() c_int {
    return abi.inverse;
}
fn prim_and_mode() c_int {
    return abi.and_mode;
}
fn prim_inside_range() c_int {
    return abi.inside_range;
}
fn prim_top_only() c_int {
    return abi.top_only;
}
fn prim_top_up() c_int {
    return abi.top_up;
}

/// The streaming interpreter surface `prog_range` drives.
extern var stream: c_int;
extern fn exec_prog(r: [*c][*c]prim.Prim, cid: c_int) c_int;
extern fn add_stream(place: [*c]prim.Prim) c_int;
extern fn wrap_stats() void;
extern fn list_stats() void;

fn stream_flag() c_int {
    return stream;
}

fn stream_off() void {
    stream = 0;
}
