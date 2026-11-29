// SPDX-License-Identifier: Apache-2.0

//! Pass 3 of `zibra-duplicates`: what the candidates turned out to be.
//!
//! Three report shapes share one walk of the marked tokens:
//!
//!   * a plain duplicate (`N match of M tokens a.c:1-9 <-> b.c:4-12`), with
//!     the two texts in `--Detail` mode;
//!   * one-location patches (`--Patches`), which pair the current match with
//!     the previous one when the gap on both sides is shorter than `GapLimit`
//!     and neither side overlaps;
//!   * multi-clones (`--MultiClones=n`), which count each fragment's
//!     occurrences in a list sorted by file, start, end and file name.
//!
//! A match that crosses a file boundary is trimmed back to the file that holds
//! the larger half, which is the C's loop with `nrt` counting tokens up to the
//! boundary. `--ShowOnly=n` suppresses every finding but the n-th, and
//! `--verbose` adds the C's `Step` lines and a `double_check` that exits 1 when
//! a claimed length is not the real one.

const std = @import("std");
const assert = std.debug.assert;
const token = @import("zibra_checkers").token;
const state = @import("state.zig");
const c_stdio = @import("zibra_compat").stdio;

extern fn printf(format: [*c]const u8, ...) c_int;
extern fn fprintf(stream: ?*anyopaque, format: [*c]const u8, ...) c_int;
extern fn exit(status: c_int) noreturn;
extern var verbose: c_int;
/// The C's `Detail` output files; only `--Patches --Detail` opens them.
pub var patch_a: ?*anyopaque = null;
pub var patch_b: ?*anyopaque = null;

/// `report_out`'s statics: the finding number and the previous patch pair.
var finding: c_int = 1;
var last_from1: ?*token.Prim = null;
var last_upto1: ?*token.Prim = null;
var last_from2: ?*token.Prim = null;
var last_upto2: ?*token.Prim = null;

/// `printseq`: the tokens of one match as `tagfile:line`, one line per source
/// line.
fn printseq(start: *token.Prim, upto: *token.Prim, tag: [*:0]const u8) void {
    assert(std.mem.len(tag) > 0);
    assert(start.seq <= upto.seq);
    var from = start;
    var line: c_int = -1;
    _ = printf("%s%s:%d", tag, token.string(from.fnm), @as(c_int, from.lnr));
    while (from.seq <= upto.seq) {
        if (from.lnr > line and line >= 0) {
            _ = printf("\n%s%s:%d", tag, token.string(from.fnm), @as(c_int, from.lnr));
        }
        line = from.lnr;
        _ = printf(" %s", token.string(from.txt));
        from = from.nxt orelse token.die_like_c();
    }
    _ = printf("\n");
}

/// `double_check`: with `--verbose`, prove the claimed length is the real one.
fn double_check(a: *token.Prim, b: *token.Prim, claimed: c_int) void {
    assert(@intFromPtr(a) != 0);
    assert(@intFromPtr(b) != 0);
    var left = a;
    var right = b;
    var found: c_int = 0;
    while (token.eql(token.string(left.txt) orelse "", token.string(right.txt) orelse "")) {
        found += 1;
        left = left.nxt orelse token.die_like_c();
        right = right.nxt orelse token.die_like_c();
    }
    if (found < claimed) {
        _ = printf("warning: %d <--> %d\n", found, claimed);
        exit(1);
    }
}

/// `count_ref(f, u)`: add one occurrence to the sorted multi-clone list.
fn count_ref(from: *token.Prim, upto: *token.Prim) void {
    assert(@intFromPtr(from) != 0);
    assert(@intFromPtr(upto) != 0);
    const pool = state.cref_pool orelse token.die_like_c();
    var previous: state.NodeIndex = state.no_node;
    var index = state.cref_list;
    while (index != state.no_node) {
        const entry = &pool[@intCast(index)];
        const start = entry.from orelse token.die_like_c();
        if (start.seq == from.seq) {
            const end = entry.upto orelse token.die_like_c();
            if (end.seq == upto.seq) {
                const name = entry.fnm orelse token.die_like_c();
                const order = token.eql(name, token.string(from.fnm) orelse "");
                if (order) {
                    entry.count += 1;
                    return;
                }
                if (std.mem.order(u8, std.mem.span(name), //
                    std.mem.span(token.string(from.fnm) orelse "")) == .gt) break;
            } else if (end.seq > upto.seq) break;
        } else if (start.seq > from.seq) break;
        previous = index;
        index = entry.next;
    }
    const node = state.new_cref();
    pool[@intCast(node)] = .{
        .from = from,
        .upto = upto,
        .count = 1,
        .fnm = from.fnm,
        .next = index,
    };
    if (previous == state.no_node) {
        state.cref_list = node;
    } else {
        pool[@intCast(previous)].next = node;
    }
}

/// `report_multi`: every fragment seen at least `multiclones` times.
pub fn report_multi() void {
    assert(state.multiclones > 0);
    assert(state.cref_pool != null);
    const pool = state.cref_pool orelse token.die_like_c();
    var count: c_int = 0;
    var index = state.cref_list;
    while (index != state.no_node) : (index = pool[@intCast(index)].next) {
        const entry = &pool[@intCast(index)];
        if (entry.count < state.multiclones) continue;
        count += 1;
        if (state.showonly == 0 or state.showonly == count) multi_line(entry);
    }
    _ = printf("found %d multiclones\n", count);
}

/// One `report_multi` line, with the fragment text in `--Detail` mode.
fn multi_line(entry: *const state.CRef) void {
    assert(entry.from != null);
    assert(entry.upto != null);
    const from = entry.from.?;
    const upto = entry.upto.?;
    _ = printf("%s:%d-%d (has %d duplicates)", token.string(entry.fnm), //
        @as(c_int, from.lnr), @as(c_int, upto.lnr), entry.count);
    if (state.detail != 0) {
        _ = printf(":\n\t...");
        var line = from.lnr;
        var scan = from;
        while (scan.seq <= upto.seq) {
            while (line < scan.lnr) {
                line += 1;
                _ = printf("\n\t");
            }
            _ = printf(" %s", token.string(scan.txt));
            scan = scan.nxt orelse token.die_like_c();
        }
    }
    _ = printf("\n");
}

/// `report_out(from1, upto1, from2, upto2)`: the finding itself.
pub fn report_out(
    from1: *token.Prim,
    upto1: *token.Prim,
    from2: *token.Prim, //
    upto2: *token.Prim,
) void {
    assert(@intFromPtr(from1) != 0);
    assert(@intFromPtr(upto2) != 0);
    state.dup_count += 1;
    if (state.patches == 0) {
        if (state.multiclones != 0) {
            count_ref(from1, upto1);
            count_ref(from2, upto2);
        } else {
            plain_match(from1, upto1, from2, upto2);
        }
    } else {
        patch_match(from1, upto1, from2, upto2);
    }
    if (verbose != 0) double_check(from1, from2, upto2.mark);
}

/// The `N match of M tokens …` line, with both texts in `--Detail` mode.
fn plain_match(
    from1: *token.Prim,
    upto1: *token.Prim,
    from2: *token.Prim, //
    upto2: *token.Prim,
) void {
    assert(finding >= 1);
    assert(state.detail >= 0);
    if (state.showonly == 0 or state.showonly == finding) {
        _ = printf("%d match of %d tokens %s:%d-%d <-> %s:%d-%d\n", finding, //
            @as(c_int, upto2.mark), token.string(from1.fnm), @as(c_int, from1.lnr), //
            @as(c_int, upto1.lnr), token.string(from2.fnm), @as(c_int, from2.lnr), //
            @as(c_int, upto2.lnr));
        if (state.detail != 0) {
            printseq(from2, upto2, "<");
            _ = printf("---\n");
            printseq(from1, upto1, ">");
            _ = printf("\n");
        }
    }
    finding += 1;
}

/// The `--Patches` finding: one location differs from the previous match.
fn patch_match(
    from1: *token.Prim,
    upto1: *token.Prim,
    from2: *token.Prim, //
    upto2: *token.Prim,
) void {
    assert(from1.fnm != null);
    assert(upto1.fnm != null);
    const previous1 = last_upto1 orelse return;
    const previous2 = last_upto2 orelse return;
    const first1 = last_from1 orelse return;
    const first2 = last_from2 orelse return;
    if (!token.eql(from1.fnm.?, first1.fnm orelse token.die_like_c())) return;
    if (!token.eql(from2.fnm.?, first2.fnm orelse token.die_like_c())) return;
    if (state.overlaps(first1.seq, previous1.seq, from1.seq, upto1.seq)) return;
    if (state.overlaps(first2.seq, previous2.seq, from2.seq, upto2.seq)) return;
    if (!gap_below(from2.seq, previous2.seq, upto2.seq)) return;
    if (!gap_below(from1.seq, previous1.seq, upto1.seq)) return;
    state.patch_count += 1;
    if (state.showonly == 0 or state.showonly == state.patch_count) {
        patch_line(from1, upto1, from2, upto2, first1);
        if (state.detail != 0) patch_scripts(from1, upto1, from2, upto2, first1, first2);
    }
    last_from1 = from1;
    last_upto1 = upto1;
    last_from2 = from2;
    last_upto2 = upto2;
}

/// One of the C's two `seq`-distance tests: a forward or backward gap < limit.
fn gap_below(start: c_int, last_upto: c_int, upto: c_int) bool {
    assert(start > 0);
    assert(upto >= start);
    if (start > last_upto and start - last_upto < state.gap_limit) return true;
    return upto < last_upto and last_upto - upto < state.gap_limit;
}

/// The header of one patch finding plus the two gap texts.
fn patch_line(
    from1: *token.Prim,
    upto1: *token.Prim,
    from2: *token.Prim, //
    upto2: *token.Prim,
    first1: *token.Prim,
) void {
    assert(@intFromPtr(first1) != 0);
    assert(state.patch_count > 0);
    const second = last_from2 orelse token.die_like_c();
    _ = printf("%d %s:%d-%d and %s:%d-%d differ in one location:\n", //
        state.patch_count, token.string(from1.fnm), @as(c_int, first1.lnr), //
        @as(c_int, upto1.lnr), token.string(from2.fnm), //
        @as(c_int, second.lnr), @as(c_int, upto2.lnr));
    show_gap((last_upto1 orelse token.die_like_c()).nxt, //
        from1.seq - (last_upto1 orelse from1).seq, " ", " <-> ");
    show_gap((last_upto2 orelse token.die_like_c()).nxt, //
        from2.seq - (last_upto2 orelse from2).seq, " ", "\n");
}

/// `show_gap(t, n, p1, p2)`: up to five tokens, then `...`.
fn show_gap(
    from: ?*token.Prim,
    count: c_int,
    before: [*:0]const u8, //
    after: [*:0]const u8,
) void {
    assert(std.mem.len(before) > 0);
    assert(std.mem.len(after) > 0);
    var m: c_int = 1;
    var at = from orelse token.die_like_c();
    var remaining = count;
    _ = printf("%s %s:%d: ", before, token.string(at.fnm), @as(c_int, at.lnr));
    while (remaining > 1 and m < 6) {
        m += 1;
        _ = printf("%s ", token.string(at.txt));
        at = at.nxt orelse token.die_like_c();
        remaining -= 1;
    }
    if (remaining > 1) _ = printf("...");
    _ = printf("%s", after);
}

/// The `--Patches --Detail` shell scripts that turn the patches into diffs.
fn patch_scripts(
    from1: *token.Prim,
    upto1: *token.Prim,
    from2: *token.Prim, //
    upto2: *token.Prim,
    first1: *token.Prim,
    first2: *token.Prim,
) void {
    assert(patch_a != null);
    assert(patch_b != null);
    _ = fprintf(patch_a, "echo \"\"; echo %d %s:%d...%d\n", state.patch_count, //
        token.string(from1.fnm), @as(c_int, first1.lnr), @as(c_int, upto1.lnr));
    _ = fprintf(patch_a, "lines %s %d %d | sed 's;^[><]* *[0-9]*;;' \n", //
        token.string(from1.fnm), @as(c_int, first1.lnr), @as(c_int, upto1.lnr));
    _ = fprintf(patch_b, "echo \"\"; echo %d %s:%d...%d\n", state.patch_count, //
        token.string(from2.fnm), @as(c_int, first2.lnr), @as(c_int, upto2.lnr));
    _ = fprintf(patch_b, "lines %s %d %d | sed 's;^[><]* *[0-9]*;;' \n", //
        token.string(from2.fnm), @as(c_int, first2.lnr), @as(c_int, upto2.lnr));
}

/// The four tokens one finding is made of: the two copies' starts and ends.
const Copy = struct { p: *token.Prim, q: *token.Prim, r: *token.Prim, cur: *token.Prim };

/// `report_matches`'s statics: the previously reported pair.
var last_p: ?*token.Prim = null;
var last_q: ?*token.Prim = null;

/// `report_matches`: pass 3, one finding per marked end token.
pub fn report_matches() void {
    assert(state.min_length > 0);
    assert(c_stdio.stderr() != null);
    if (verbose != 0) _ = fprintf(c_stdio.stderr(), "Step 3\n");
    token.cur = token.prim;
    while (token.step()) {
        const end = token.at() orelse token.die_like_c();
        if (end.mark < state.min_length) continue;
        const bound = end.bound orelse token.die_like_c();
        if (reported(end, bound)) continue;
        last_p = end;
        last_q = bound;
        const found = trim(end, bound) orelse continue;
        token.cur = found.cur;
        report_out(found.q, found.r, found.p, found.cur);
    }
    if (state.multiclones != 0) report_multi();
}

/// The C's three-way overlap test against the previous finding.
fn reported(end: *token.Prim, bound: *token.Prim) bool {
    assert(@intFromPtr(end) != 0);
    assert(@intFromPtr(bound) != 0);
    const previous_p = last_p orelse return false;
    const previous_q = last_q orelse token.die_like_c();
    const span = end.mark;
    if (state.overlaps(bound.seq, bound.seq + span, end.seq, end.seq + span)) return true;
    if (state.overlaps(previous_p.seq, previous_p.seq + state.min_length, //
        end.seq, end.seq + state.min_length)) return true;
    return state.overlaps(previous_q.seq, previous_q.seq + state.min_length, //
        bound.seq, bound.seq + state.min_length);
}

/// The backward walk to the first differing token, then the file-boundary
/// trim. Null is one of the C's `continue`s.
fn trim(end: *token.Prim, bound: *token.Prim) ?Copy {
    assert(end.mark >= state.min_length);
    assert(@intFromPtr(bound) != 0);
    var copy: Copy = .{ .p = end, .q = bound, .r = bound, .cur = end };
    var i: c_int = end.mark;
    while (i >= 0) : (i -= 1) {
        copy.p = copy.p.prv orelse token.die_like_c();
        copy.q = copy.q.prv orelse token.die_like_c();
        if (token.eql(token.string(copy.p.txt) orelse "", token.string(copy.q.txt) orelse "")) {
            continue;
        }
        copy.p = copy.p.nxt orelse token.die_like_c();
        copy.q = copy.q.nxt orelse token.die_like_c();
        end.mark -= i;
        break;
    }
    const p_name = copy.p.fnm orelse token.die_like_c();
    const cur_name = copy.cur.fnm orelse token.die_like_c();
    const q_name = copy.q.fnm orelse token.die_like_c();
    const r_name = copy.r.fnm orelse token.die_like_c();
    if (!token.eql(p_name, cur_name) or !token.eql(q_name, r_name)) {
        if (!trim_to_file(&copy)) return null;
    }
    return copy;
}

/// The C's file-boundary fixup: keep the half that lies inside `cur`'s file.
///
/// `nrt` counts tokens from `p` to the file boundary; the branch that keeps the
/// larger half walks `cur`/`r` back or `p`/`q` forward and then re-checks the
/// length against `MinLength`.
fn trim_to_file(copy: *Copy) bool {
    assert(copy.cur.mark >= state.min_length);
    assert(@intFromPtr(copy.r) != 0);
    const cur_name = copy.cur.fnm orelse token.die_like_c();
    var nrt: c_int = 0;
    var scan = copy.p;
    while (!token.eql(scan.fnm orelse token.die_like_c(), cur_name) and scan != copy.cur) {
        scan = scan.nxt orelse token.die_like_c();
        nrt += 1;
    }
    const bound = copy.cur.bound orelse token.die_like_c();
    if (nrt >= @divTrunc(copy.cur.mark, 2)) {
        nrt = copy.cur.mark;
        copy.cur.mark = 0;
        while (!token.eql(copy.p.fnm orelse token.die_like_c(), cur_name)) {
            copy.cur = copy.cur.prv orelse token.die_like_c();
            copy.r = copy.r.prv orelse token.die_like_c();
            nrt -= 1;
        }
    } else {
        nrt = copy.cur.mark;
        copy.cur.mark = 0;
        while (!token.eql(copy.p.fnm orelse token.die_like_c(), cur_name)) {
            copy.p = copy.p.nxt orelse token.die_like_c();
            copy.q = copy.q.nxt orelse token.die_like_c();
            nrt -= 1;
        }
    }
    if (nrt < state.min_length) return false;
    copy.cur.mark = nrt;
    copy.cur.bound = bound;
    return true;
}
