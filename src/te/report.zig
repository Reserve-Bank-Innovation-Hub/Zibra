// SPDX-License-Identifier: Apache-2.0

//! Match formatting: the per-match helpers that `pattern_matched` and
//! `pattern_full` call.
//!
//! The C's two long reporting routines live in `matched.zig`; the formatting
//! they share (`report_match`, `report_terse`, `report_body`, `json_report`,
//! `match_span`, `build_bvars`) is here, split so each function stays under
//! the Tiger Style line limit.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const patterns = @import("patterns.zig");

const primp = patterns.primp;
const matchp = patterns.matchp;

/// The C's `match_span`: the line span of a match and whether it crosses files.
pub fn match_span(m: [*c]abi.Match, notsamefile: *c_int) c_int {
    assert(m != null and m.*.from != null and m.*.upto != null);
    assert(@intFromPtr(notsamefile) != 0);
    if (abi.streq(m.*.from.?.*.fnm, m.*.upto.?.*.fnm)) {
        return m.*.upto.?.*.lnr - m.*.from.?.*.lnr;
    }
    notsamefile.* = 1;
    var ln = m.*.from.?.*.lnr;
    var r: c_int = 1;
    var tmp = primp(m.*.from);
    while (tmp != null and tmp.*.seq <= m.*.upto.?.*.seq) : (tmp = primp(tmp.*.nxt)) {
        if (tmp.*.lnr != ln) {
            ln = tmp.*.lnr;
            r += 1;
        }
    }
    return r;
}

/// The C's binding report inside `pattern_matched`.
fn print_bindings(m: [*c]abi.Match, fd: [*c]abi.FILE, ttag: *c_int) void {
    const bind = m.*.bind;
    if (bind == null) return;
    var heading: c_int = 0;
    ttag.* = 0;
    if (bind.?.bdef != null) {
        heading += 1;
        _ = abi.fprintf(fd, "\tbound variable matches:");
        _ = abi.fprintf(fd, " %s: (ln %d)", bind.?.bdef.?.txt, bind.?.bdef.?.lnr);
        if (bind.?.ref != null) {
            _ = abi.fprintf(fd, " :%s (ln %d)", bind.?.ref.?.txt, bind.?.ref.?.lnr);
            ttag.* = bind.?.ref.?.lnr;
            if (bind.?.aref != null and bind.?.aref.?.bound != null) {
                _ = abi.fprintf(fd, " [also: ");
                var g = primp(bind.?.aref.?.bound);
                while (g != null) : (g = primp(g.*.bound)) {
                    _ = abi.fprintf(
                        fd,
                        "ln %d%s",
                        g.*.lnr,
                        if (g.*.bound != null) abi.cstr(", ") else abi.cstr(""),
                    );
                }
                _ = abi.fprintf(fd, "]");
            }
        }
        _ = abi.fprintf(fd, "\n");
    }
    var q = bind.?.nxt;
    while (q != null) : (q = q.?.nxt) {
        if (q.?.nxt == q) {
            q.?.nxt = null;
            _ = abi.fprintf(abi.stderr(), "internal error: pattern_matched\n");
        }
        if (q.?.bdef == null or q.?.ref == null) continue;
        if (heading == 0) {
            heading += 1;
            _ = abi.fprintf(fd, "\tbound variable matches:");
        }
        _ = abi.fprintf(fd, ", %s: (ln %d)", q.?.bdef.?.txt, q.?.bdef.?.lnr);
        _ = abi.fprintf(fd, ", :%s (ln %d)", q.?.ref.?.txt, q.?.ref.?.lnr);
        _ = abi.fprintf(fd, "\n");
    }
}

/// The C's non-JSON branch of `pattern_matched`.
pub fn report_match(
    curset: [*c]abi.Named,
    m: [*c]abi.Match,
    r: c_int,
    n: c_int,
    p: c_int,
    fd: [*c]abi.FILE,
    notsamefile: c_int,
) void {
    assert(m != null and m.*.from != null and m.*.upto != null);
    assert(fd != null);
    assert(p >= 0);
    var ttag: c_int = 0;
    if (p == 1 and curset.*.msg != null) {
        _ = abi.fprintf(
            fd,
            "%s=== %s ===\n",
            if (abi.gui != 0) abi.cstr("\n") else abi.cstr(""),
            curset.*.msg,
        );
    }
    if (p > 1 and abi.unnumbered == 0 and abi.tgrep == 0) _ = abi.fprintf(fd, "\n");
    if (abi.unnumbered == 0) {
        _ = abi.fprintf(fd, "%d: ", n);
        if (abi.Nfiles > 1) {
            _ = abi.fprintf(fd, "%s:", if (m.*.from != null) m.*.from.?.*.fnm else abi.cstr("?"));
        }
        _ = abi.fprintf(fd, "%d", if (m.*.from != null) m.*.from.?.*.lnr else 0);
        if ((m.*.from != null and m.*.upto != null and m.*.from.?.*.lnr != m.*.upto.?.*.lnr) or
            notsamefile != 0)
        {
            _ = abi.fprintf(
                fd,
                "..%s%d",
                if (notsamefile != 0) abi.cstr("*") else abi.cstr(""),
                if (m.*.upto != null) m.*.upto.?.*.lnr else 0,
            );
        }
        if (r > 0) _ = abi.fprintf(fd, " (%d lines)\n", r);
    }
    print_bindings(m, fd, &ttag);
    if (abi.tgrep == 0 and (abi.unnumbered != 0 or r == 0)) _ = abi.fprintf(fd, "\n");
    const a = m.*.from.?.*.lnr;
    const b = m.*.upto.?.*.lnr;
    if (abi.no_display != 0 and r > 5) {
        report_terse(m, fd, a, b, notsamefile);
    } else {
        report_body(m, fd, a, b, r, n, ttag, notsamefile);
    }
}

/// The C's terse branch of `pattern_matched`.
fn report_terse(m: [*c]abi.Match, fd: [*c]abi.FILE, a: c_int, b: c_int, notsamefile: c_int) void {
    if (abi.gui != 0) {
        abi.show_line(fd, m.*.from.?.*.fnm, 0, a, a + 2, 0);
        _ = abi.fprintf(fd, "...\n");
        abi.show_line(fd, m.*.upto.?.*.fnm, 0, b - 2, b, 0);
    } else {
        abi.show_line(fd, m.*.from.?.*.fnm, 0, a, a + 1, 0);
        _ = abi.fprintf(fd, "...\n");
        if (notsamefile != 0) {
            const bnm = abi.strrchr(m.*.upto.?.*.fnm, '/');
            _ = abi.fprintf(fd, "%s", if (bnm != null) bnm else m.*.upto.?.*.fnm);
        }
        abi.show_line(fd, m.*.upto.?.*.fnm, 0, b - 1, b, 0);
    }
}

/// The C's display branch of `pattern_matched`.
fn report_body(
    m: [*c]abi.Match,
    fd: [*c]abi.FILE,
    a: c_int,
    b: c_int,
    r: c_int,
    n: c_int,
    ttag: c_int,
    notsamefile: c_int,
) void {
    if (r == 0 and abi.gui != 0) {
        const omark = m.*.from.?.*.mark;
        m.*.from.?.*.mark = 1;
        switch (abi.display_mode) {
            1 => abi.list(abi.cstr("0"), abi.cstr("")),
            3 => abi.reproduce(n, abi.cstr("0")),
            else => abi.show_line(fd, m.*.from.?.*.fnm, 0, a - 5, a + 5, a),
        }
        m.*.from.?.*.mark = omark;
        return;
    }
    if (abi.streq(m.*.from.?.*.fnm, m.*.upto.?.*.fnm)) {
        var req: c_int = 0;
        if (abi.tgrep != 0 and abi.unnumbered == 0 and a == b) {
            abi.unnumbered = 1;
            req = 1;
        }
        abi.show_line(fd, m.*.from.?.*.fnm, 0, a, b, ttag);
        if (req != 0) abi.unnumbered = 0;
    } else {
        abi.show_line(fd, m.*.from.?.*.fnm, 0, a - 1, a + 5, a);
        _ = abi.fprintf(fd, " ...");
        if (notsamefile != 0) {
            const bnm = abi.strrchr(m.*.upto.?.*.fnm, '/');
            _ = abi.fprintf(fd, "%s", if (bnm != null) bnm else m.*.upto.?.*.fnm);
        }
        _ = abi.fprintf(fd, "\n");
        abi.show_line(fd, m.*.upto.?.*.fnm, 0, b - 5, b + 1, a);
    }
}

/// The C's JSON branch of `pattern_matched`.
pub fn json_report(
    curset: [*c]abi.Named,
    m: [*c]abi.Match,
    fd: [*c]abi.FILE,
    first_entry: *c_int,
) void {
    assert(m != null);
    assert(fd != null);
    assert(@intFromPtr(first_entry) != 0);
    if (m.*.msg != null) {
        _ = abi.strncpy(&abi.json_msg, m.*.msg, abi.json_msg.len - 1);
    } else if (abi.streq(m.*.from.?.*.fnm, m.*.upto.?.*.fnm)) {
        _ = abi.sprintf(&abi.json_msg, "lines %d..%d", m.*.from.?.*.lnr, m.*.upto.?.*.lnr);
    } else {
        _ = abi.sprintf(
            &abi.json_msg,
            "%s:%d..%s:%d",
            m.*.from.?.*.fnm,
            m.*.from.?.*.lnr,
            m.*.upto.?.*.fnm,
            m.*.upto.?.*.lnr,
        );
    }
    _ = abi.memset(&abi.bvars, 0, abi.bvars.len);
    build_bvars(m);
    const t = if (curset.*.msg != null) curset.*.msg else curset.*.nm;
    if (abi.opened == 0) {
        _ = abi.fprintf(fd, "[\n");
        abi.opened = 1;
        first_entry.* = 1;
        abi.closed = 0;
    } else if (abi.closed != 0) {
        _ = abi.fprintf(fd, ",[\n");
        abi.opened = 1;
        first_entry.* = 1;
        abi.closed = 0;
    }
    abi.json_match(curset.*.nm, t, &abi.json_msg, primp(m.*.from), primp(m.*.upto), first_entry.*);
    first_entry.* = 0;
}

/// Builds the C's `bvars` summary from a match's bindings.
fn build_bvars(m: [*c]abi.Match) void {
    const bind = m.*.bind;
    if (bind == null) return;
    var u = bind;
    while (u != null) : (u = u.?.nxt) {
        var vb: [512]u8 = undefined;
        _ = abi.memset(&vb, 0, vb.len);
        if (u.?.bdef != null and u.?.ref != null and
            abi.streq(u.?.bdef.?.txt, u.?.ref.?.txt))
        {
            _ = abi.snprintf(
                &vb,
                vb.len,
                "%s (ln %d..%d)",
                u.?.bdef.?.txt,
                u.?.bdef.?.lnr,
                u.?.ref.?.lnr,
            );
            if (abi.strlen(&abi.bvars) + abi.strlen(&vb) + 3 < abi.bvars.len) {
                if (abi.bvars[0] != 0) _ = abi.strcat(&abi.bvars, ", ");
                _ = abi.strcat(&abi.bvars, &vb);
            }
        }
    }
}
