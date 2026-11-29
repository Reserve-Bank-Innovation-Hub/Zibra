// SPDX-License-Identifier: Apache-2.0

//! The `list`/`display`/`pre` printer and the `cpp` stream switch.
//!
//! `list` walks the token list, and for every marked token prints either the
//! matched line, the raw tokens (`pre`), or the source text (`display`), in the
//! format the C uses: an optional `file:`, the line number (or `<->target`),
//! the enclosing function, the column and the token text. `reproduce` does the
//! raw case. `xchange` swaps between the preprocessed and the original token
//! streams.
//!
//! The C keeps `list`'s header, separator and body in one 150-line body; the
//! rewrite splits them into `print_header`, `print_body` and `print_texpr`,
//! each of which keeps one C block's exact writes and order.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const prim = @import("prim.zig");
const state = @import("state.zig");
const regex = @import("regex.zig");

/// The `show_line` and `fct_which` helpers of the source-text printer.
extern fn show_line(
    fd: [*c]abi.FILE,
    fnm: [*c]const u8,
    seq: c_int,
    from: c_int,
    upto: c_int,
    highlight: c_int,
) void;
extern fn fct_which(token: [*c]prim.Prim) [*c]const u8;
extern var scrub: c_int;
extern var unnumbered: c_int;
extern var tgrep: c_int;
extern var cobra_texpr: [*c]u8;
extern var gui: c_int;
extern var track_fd: [*c]abi.FILE;
extern var Nfiles: c_int;
extern var count: c_int;

/// The stream switch's saved state (C statics).
var saved_prim: [*c]prim.Prim = null;
var saved_plst: [*c]prim.Prim = null;
var saved_count: c_int = 0;
var swap_tmp: [*c]prim.Prim = null;
var swap_count: c_int = 0;
var warned_cpp_sticks: c_int = 0;

/// `list`: prints the marked tokens, one record per marked line.
pub export fn list(s: [*c]u8, t: [*c]u8) callconv(.c) void {
    assert(s != null and t != null);
    assert(@sizeOf(c_int) == 4);
    var n: c_int = 0;
    if (abi.strcmp(s, "*") != 0 and abi.strchr(s, '-') == null) {
        n = if (s[0] != 0) abi.atoi(s) else 0;
    }
    var text = t;
    var plus: c_int = 0;
    var tlnr: c_int = 0;
    if (text[0] != 0) {
        if (text[0] == '+') {
            plus += 1;
            text += 1;
        }
        tlnr = abi.atoi(text);
        if (state.raw == 0 and state.source == 0) {
            _ = abi.fprintf(abi.stderr(), "error: usage list [n]\n");
            return;
        }
    }
    if (abi.no_display != 0) return;
    const fd: [*c]abi.FILE = if (track_fd != null) track_fd else abi.stdout();
    walk(fd, s, text, n, plus, tlnr);
    state.p_stop = 0;
}

/// The token walk of `list`, with the C's record bookkeeping.
fn walk(
    fd: [*c]abi.FILE,
    s: [*c]u8,
    t: [*c]u8,
    n: c_int,
    plus: c_int,
    tlnr: c_int,
) void {
    assert(fd != null);
    assert(s != null and t != null);
    var lstfnm: [*c]const u8 = null;
    var lstlnr: c_int = 0;
    var hit: c_int = 0;
    var lastn: c_int = -1;
    var lcnt: c_int = 0;
    var lastfnm: [*c]const u8 = "";
    prim.cur = prim.prim;
    while (state.p_stop == 0 and prim.cur != null) : (prim.cur = prim.cur.*.nxt) {
        if (prim.cur.*.mark == 0) {
            lstfnm = null; // force a header on each match
            continue;
        }
        if (prim.cobra_lnr() == lastn and abi.strcmp(lastfnm, cobra_bfnm()) == 0) continue;
        lastfnm = cobra_bfnm();
        lastn = prim.cobra_lnr();
        lcnt += 1;
        if (n != 0 and lcnt != n) continue;
        if (scrub == 0 and (lstfnm == null or abi.strcmp(lstfnm, cobra_bfnm()) != 0)) {
            print_header(fd);
            lstfnm = cobra_bfnm();
            hit = 0;
        }
        if (state.raw != 0) regex.reproduce(lcnt, if (t[0] != 0) t else "0");
        if (scrub == 0 and hit != 0 and (tlnr > 0 or lstlnr + 1 != prim.cobra_lnr())) {
            if (abi.verbose != 0 and gui == 0) _ = abi.fprintf(fd, "\n");
        } else {
            hit += 1;
        }
        lstlnr = prim.cobra_lnr();
        if (state.raw != 0) continue;
        print_body(fd, lcnt, n, plus, tlnr, lastn);
        if (n != 0) break;
    }
    assert(fd != null);
}

/// The per-file header: `file:`, the line number or the bound target.
fn print_header(fd: [*c]abi.FILE) void {
    assert(fd != null);
    assert(prim.cur != null);
    if (scrub != 0) return;
    if (unnumbered != 0 or state.raw != 0) return;
    if (Nfiles > 1) _ = abi.fprintf(fd, "%s:", cobra_bfnm());
    _ = abi.fprintf(fd, "%d", prim.cobra_lnr());
    if (prim.cur.*.bound == null) {
        _ = abi.fprintf(fd, ":\n");
        return;
    }
    const target = prim.cur.*.bound.?.fnm;
    const slash = abi.strrchr(target, '/');
    const base: [*c]const u8 = if (slash != null) slash + 1 else target;
    if (tgrep != 0 and prim.cobra_lnr() == prim.cur.*.bound.?.lnr and
        abi.strcmp(cobra_bfnm(), base) == 0)
    {
        return;
    }
    _ = abi.fprintf(fd, "<->%s:%d\n", base, prim.cur.*.bound.?.lnr);
}

/// One marked line: source text or the token itself, in the selected format.
fn print_body(
    fd: [*c]abi.FILE,
    lcnt: c_int,
    n: c_int,
    plus: c_int,
    tlnr: c_int,
    lastn: c_int,
) void {
    assert(fd != null);
    assert(lcnt >= 1);
    const token = prim.cur;
    if (state.source != 0 and token.*.fnm != null and
        abi.strlen(token.*.fnm) > 0 and abi.strcmp(token.*.fnm, "stdin") != 0)
    {
        if (tlnr < 0) {
            show_line(fd, prim.cobra_fnm(), lcnt, lastn + tlnr, lastn, lastn);
        } else if (plus != 0) {
            show_line(fd, prim.cobra_fnm(), lcnt, lastn, lastn + tlnr, lastn);
        } else {
            show_line(fd, prim.cobra_fnm(), lcnt, lastn - tlnr, lastn + tlnr, lastn);
        }
        if (n != 0 and state.nowindow == 0 and cobra_texpr == null) {
            popup_window(prim.cobra_fnm(), prim.cobra_lnr());
        }
        return;
    }
    if (scrub != 0) {
        _ = abi.fprintf(fd, "%s:%d: ", prim.cobra_fnm(), prim.cobra_lnr());
    } else {
        if (cobra_texpr == null and unnumbered == 0) _ = abi.fprintf(fd, "%3d: ", lcnt);
        if (gui != 0) _ = abi.fprintf(fd, "%s:%05d:  ", prim.cobra_fnm(), prim.cobra_lnr());
    }
    print_caller(fd);
    if (scrub != 0) {
        _ = abi.fprintf(fd, "'%s'\n", prim.cobra_txt());
    } else {
        if (cobra_texpr == null and unnumbered == 0) {
            _ = abi.fprintf(fd, " %5d", prim.cobra_lnr());
        }
        _ = abi.fprintf(fd, " \t%s", prim.cobra_txt());
        if (cobra_texpr != null) print_texpr(fd);
        _ = abi.fprintf(fd, "\n");
    }
}

/// The enclosing-function column of one printed line.
fn print_caller(fd: [*c]abi.FILE) void {
    assert(prim.cur != null);
    assert(fd != null);
    if (count >= 500000) return;
    const caller = fct_which(prim.cur);
    if (scrub != 0 or caller == null or cobra_texpr != null or unnumbered != 0) return;
    const global = abi.strcmp(caller, "global") == 0;
    if (global) _ = abi.printf("  ");
    if (tgrep != 0) return;
    const kind: [*c]const u8 = if (global) "" else "()";
    _ = abi.fprintf(fd, "%12s%s:\t", caller, kind);
}

/// The `-expr` tail: further marked tokens on the same line.
fn print_texpr(fd: [*c]abi.FILE) void {
    assert(prim.cur != null);
    assert(fd != null);
    var q = prim.cur.*.nxt;
    while (q != null and q.?.mark != 0 and q.?.lnr == prim.cur.*.lnr) : (q = q.?.nxt) {
        _ = abi.fprintf(fd, " %s", q.?.txt);
    }
}

extern fn popup_window(fnm: [*c]const u8, lnr: c_int) void;

/// `cobra_bfnm` from cobra_prim.c: the base name of the current token's file.
extern fn cobra_bfnm() [*c]const u8;

/// `xchange`: the `cpp on|off` command; swaps or rescans the token stream.
pub export fn xchange(s: [*c]u8) callconv(.c) void {
    assert(abi.max_yytext > 0);
    if (abi.is_comments_or_source() == 1) {
        _ = abi.fprintf(abi.stderr(), "warning: switching back to source stream\n");
        abi.comments_or_source(0);
        prim.cur = prim.prim;
    }
    if (!wants(s)) return;
    if (abi.no_cpp != 0 and abi.no_cpp_sticks != 0) {
        if (warned_cpp_sticks == 0) {
            _ = abi.fprintf(abi.stderr(), "error: cpp was disabled on the command-line\n");
            warned_cpp_sticks = 1;
        }
        return;
    }
    abi.no_cpp = 1 - abi.no_cpp;
    if (prim.no_match == 0) {
        const mode: [*c]const u8 = if (abi.no_cpp != 0) "disabled" else "enabled";
        _ = abi.printf("preprocessing: %s\n", mode);
    }
    if (saved_prim == null or saved_plst == null) {
        rescan_stream();
    } else {
        swap_tmp = saved_prim;
        saved_prim = prim.prim;
        prim.prim = swap_tmp;
        swap_tmp = saved_plst;
        saved_plst = prim.plst;
        prim.plst = swap_tmp;
        swap_count = count;
        count = saved_count;
        saved_count = swap_count;
    }
    ctokens(1);
    fct_defs();
}

/// The `on`/`off` validation of `xchange`; false when nothing should happen.
fn wants(s: [*c]u8) bool {
    assert(abi.max_yytext > 1);
    assert(abi.max_yytext > 0);
    if (s == null) {
        _ = abi.printf("missing flag, expecting on or off\n");
        return false;
    }
    if (abi.strcmp(s, "off") == 0) return abi.no_cpp == 0;
    if (abi.strcmp(s, "on") == 0) return abi.no_cpp != 0;
    _ = abi.printf(
        "%s flag '%s' (expecting on or off)\n",
        if (abi.strlen(s) > 0)
            @as([*c]const u8, "unrecognized")
        else
            @as([*c]const u8, "missing"),
        s,
    );
    return false;
}

/// The first `cpp` switch: save the stream, rescan with one core.
fn rescan_stream() void {
    assert(saved_prim == null);
    const oncore = prim.Ncore;
    saved_prim = prim.prim;
    saved_plst = prim.plst;
    saved_count = count;
    prim.prim = null;
    prim.plst = null;
    count = 0;
    if (prim.Ncore > 1) set_ncore(1);
    rescan();
    if (oncore != prim.Ncore) set_ncore(oncore);
    assert(saved_prim != null);
}

extern fn rescan() void;
extern fn set_ncore(n: c_int) void;
extern fn comments_or_source(which: c_int) void;
extern fn ctokens(talk: c_int) void;
extern fn fct_defs() void;
