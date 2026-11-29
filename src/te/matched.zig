// SPDX-License-Identifier: Apache-2.0

//! The match reporting entry points: `pattern_matched` and `pattern_full`.
//!
//! The formatting helpers live in `report.zig`; these two decide which match
//! is reported, in what order, and whether the gui or JSON branch handles it.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const patterns = @import("patterns.zig");
const report = @import("report.zig");

const primp = patterns.primp;
const matchp = patterns.matchp;

/// True when a match is dropped by the suppression tags. The verbose warning
/// is part of the C's output.
fn suppressed(m: [*c]abi.Match) bool {
    assert(m != null);
    if (abi.has_suppress_tags == 0) return false;
    if (abi.matches_suppress(primp(m.*.from), m.*.msg) == 0) return false;
    if (abi.verbose != 0) {
        _ = abi.fprintf(
            abi.stderr(),
            "warning suppressed: %s:%d\n",
            m.*.from.?.*.fnm,
            m.*.from.?.*.lnr,
        );
    }
    return true;
}

/// The C's gui branch: tag the match instead of printing it.
fn emit_tagged(curset: [*c]abi.Named, m: [*c]abi.Match, r: c_int, fd: [*c]abi.FILE) void {
    assert(m != null);
    assert(m.*.from != null and m.*.upto != null);
    _ = abi.fprintf(
        fd,
        "tagged %d %d %d %s\n",
        m.*.from.?.*.lnr,
        m.*.upto.?.*.lnr,
        r,
        curset.*.nm,
    );
}

/// The C's `pattern_matched`.
pub fn pattern_matched(curset: [*c]abi.Named, which: c_int, N: c_int, M: c_int) void {
    assert(curset == null or @intFromPtr(curset) != 0);
    const fd = if (abi.track_fd != null) abi.track_fd else abi.stdout();
    assert(fd != null);
    if (abi.verbose != 0) {
        _ = abi.fprintf(
            abi.stderr(),
            "genmatch>%s\n",
            if (curset != null) curset.*.nm else abi.cstr("??"),
        );
    }
    var n: c_int = 0;
    var p: c_int = 0;
    var first_entry: c_int = 1;
    var notsamefile: c_int = 0;
    var m = matchp(abi.matches);
    while (m != null) : (m = matchp(m.*.nxt)) {
        if (m.*.from == null or m.*.upto == null) continue;
        if (abi.pattern_filter != null and
            !abi.streq(abi.pattern_filter, m.*.from.?.*.fnm)) continue;
        if (suppressed(m)) continue;
        if (m.*.from.?.*.seq > m.*.upto.?.*.seq) {
            const tmp = m.*.from;
            m.*.from = m.*.upto;
            m.*.upto = tmp;
        }
        const r = report.match_span(m, &notsamefile);
        if (N >= 0) {
            if (M < 0) {
                if (r < which or r > N) continue;
            } else if (r < N or r > M) {
                continue;
            }
        }
        n += 1;
        if ((N < 0 or M > 0) and which != 0 and n != which) continue;
        if (abi.gui != 0 and abi.pattern_filter != null) {
            emit_tagged(curset, m, r, fd);
            continue;
        }
        p += 1;
        if (abi.json_format != 0) {
            report.json_report(curset, m, fd, &first_entry);
        } else {
            report.report_match(curset, m, r, n, p, fd, notsamefile);
        }
        if (which != 0 and n == which) break;
    }
    if (abi.opened != 0 and p > 0) {
        _ = abi.fprintf(fd, "]\n");
        abi.closed = 1;
    }
    if (abi.gui == 0) {
        _ = abi.fprintf(fd, "\n%d pattern%s\n", p, if (p != 1) abi.cstr("s") else abi.cstr(""));
    }
    _ = abi.fflush(fd);
}

/// The C's `pattern_full`: report the marked token ranges.
pub fn pattern_full(which: c_int, N: c_int, M: c_int) void {
    const fd = if (abi.track_fd != null) abi.track_fd else abi.stdout();
    assert(fd != null);
    assert(@sizeOf([*c]abi.FILE) == @sizeOf(usize));
    var r: c_int = 0;
    var n: c_int = 0;
    var hits: c_int = 0;
    var total: c_int = 0;
    var ttcur = primp(abi.prim);
    while (ttcur != null) : (ttcur = primp(ttcur.*.nxt)) {
        if ((ttcur.*.mark & 2) == 0) continue;
        if (ttcur.*.bound == null) {
            _ = abi.fprintf(fd, "%s:%d: bound not set, skipping\n", ttcur.*.fnm, ttcur.*.lnr);
            continue;
        }
        if (abi.pattern_filter != null and !abi.streq(abi.pattern_filter, ttcur.*.fnm)) continue;
        total += 1;
        if (N >= 0) {
            var k = ttcur.*.lnr;
            r = 1;
            var p = ttcur;
            while (p != null) : (p = primp(p.*.nxt)) {
                if (p.*.lnr != k) {
                    k = p.*.lnr;
                    r += 1;
                }
                if (p == primp(ttcur.*.bound)) break;
            }
            if (M < 0) {
                if (r < which or r > N) continue;
            } else if (r < N or r > M) {
                continue;
            }
        }
        n += 1;
        if ((N < 0 or M > 0) and which != 0 and n != which) continue;
        hits += 1;
        const lst = ttcur.*.lnr;
        _ = abi.fprintf(fd, "%s:%d..", ttcur.*.fnm, lst);
        if (!abi.streq(ttcur.*.fnm, ttcur.*.bound.?.*.fnm)) {
            _ = abi.fprintf(fd, "%s:", ttcur.*.bound.?.*.fnm);
        }
        _ = abi.fprintf(fd, "%d", ttcur.*.bound.?.*.lnr);
        if (r > 0) {
            _ = abi.fprintf(fd, " (%d lines)\n", r);
        } else {
            _ = abi.fprintf(fd, "\n");
        }
        var bv: c_int = 0;
        var p = ttcur;
        while (p != null) : (p = primp(p.*.nxt)) {
            if ((p.*.mark & 4) != 0) {
                _ = abi.fprintf(fd, "bound var '%s', line %d\n", p.*.txt, p.*.lnr);
                bv = p.*.lnr;
            }
            if (p == primp(ttcur.*.bound)) break;
        }
        if (abi.no_display != 0 and ttcur.*.bound.?.lnr + 4 > lst) {
            abi.show_line(fd, ttcur.*.fnm, 0, lst, lst + 1, bv);
            _ = abi.fprintf(fd, "...\n");
            abi.show_line(fd, ttcur.*.fnm, 0, ttcur.*.bound.?.lnr - 1, ttcur.*.bound.?.lnr, bv);
        } else {
            abi.show_line(fd, ttcur.*.fnm, 0, lst, ttcur.*.bound.?.lnr, bv);
        }
    }
    if (which == 0 or M < 0) {
        _ = abi.fprintf(fd, "%d of %d patterns printed\n", hits, total);
    }
}
