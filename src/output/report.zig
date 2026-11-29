// SPDX-License-Identifier: Apache-2.0

//! JSON record writing: one match, the binding summary and the whole document.
//!
//! These are the three exported writers in `cobra_json.c`: `json_match` emits a
//! single record, `do_markups` reports the binding summary, and `json` walks the
//! token list and emits one record per match.  The text formatter they share
//! lives in `text.zig`; the field escaper lives in `escape.zig`.

const std = @import("std");
const assert = std.debug.assert;
const engine = @import("engine.zig");
const escape = @import("escape.zig");
const state = @import("state.zig");
const text = @import("text.zig");

/// Writes one JSON record for a match range.
///
/// The C's `first` flag suppresses the leading comma; the set name is used as
/// the type field when it is non-empty, otherwise the type argument is.  The
/// `json_plus` branch appends the bindings and the source text.
pub export fn json_match(
    setname: [*c]const u8,
    te: [*c]const u8,
    msg: [*c]const u8,
    from: [*c]const engine.Prim,
    upto: [*c]const engine.Prim,
    first: c_int,
) void {
    assert(first == 0 or first == 1);
    const f: [*c]const u8 = if (from != null) engine.c_text(from.*.fnm) else @as([*c]const u8, "");
    const ln: c_int = if (from != null) from.*.lnr else 0;
    const fd = if (engine.track_fd != null) engine.track_fd else engine.stdout();

    if (te == null or msg == null) return;
    if (first == 0) {
        _ = engine.fprintf(fd, ",\n");
    }
    _ = engine.fprintf(fd, "  { \"type\"\t:\t\"");
    if (setname != null and engine.strlen(setname) > 0) {
        escape.cleaned_up(fd, setname);
        _ = engine.fprintf(fd, "\",\n");
        _ = engine.fprintf(fd, "    \"message\"\t:\t\"");
        escape.cleaned_up(fd, te);
    } else {
        escape.cleaned_up(fd, te);
        _ = engine.fprintf(fd, "\",\n");
        _ = engine.fprintf(fd, "    \"message\"\t:\t\"");
        escape.cleaned_up(fd, msg);
    }
    _ = engine.fprintf(fd, "\",\n");

    if (state.json_plus != 0) {
        if (engine.strlen(@ptrCast(&state.bvars)) > 0) {
            _ = engine.fprintf(fd, "    \"bindings\"\t:\t\"");
            escape.cleaned_up(fd, @ptrCast(&state.bvars));
            _ = engine.fprintf(fd, "\",\n");
            _ = engine.strcpy(@ptrCast(&state.bvars), "");
        }
        _ = engine.fprintf(fd, "    \"source\"\t:\t\"");
        text.show_line(fd, f, 0, ln, ln, -1);
        _ = engine.fprintf(fd, "\",\n");
    }

    _ = engine.fprintf(fd, "    \"file\"\t:\t\"%s\",\n", f);
    _ = engine.fprintf(fd, "    \"line\"\t:\t%d,\n", ln);
    escape.cobra_export(from, upto);
    _ = engine.fprintf(fd, "  }\n");
}

/// Reports the binding summary and returns the number of patterns.
///
/// The C's `w++ == 0` increments `w` only when `verbose` is set, and the
/// self-referential binding check writes the internal-error line and stops.
pub export fn do_markups(setname: [*c]const u8) c_int {
    assert(setname != null);
    var seq: c_int = 1;
    var w: c_int = 0;
    var p: c_int = 0;
    var m: [*c]engine.Match = state.matches;
    while (m != null) {
        p += 1;
        if (m.*.bind) |head| {
            if (engine.verbose != 0) {
                const first = w;
                w += 1;
                if (first == 0) _ = engine.printf("bound variables matched:\n");
            }
            var b: [*c]engine.Bound = head;
            while (b != null) {
                w += 1;
                if (b.*.ref) |ref| ref.*.mark |= 4;
                if (b.*.bdef) |bdef| bdef.*.mark |= 16;
                if (engine.verbose != 0) {
                    _ = engine.printf(
                        "\t%d:%d %s:%d: %s (line %d)\n",
                        seq,
                        w,
                        if (b.*.ref) |ref| engine.c_text(ref.*.fnm) else @as([*c]const u8, ""),
                        if (b.*.ref) |ref| ref.*.lnr else 0,
                        if (b.*.ref) |ref| engine.c_text(ref.*.txt) else @as([*c]const u8, ""),
                        if (b.*.bdef) |bdef| bdef.*.lnr else 0,
                    );
                }
                if (b.*.nxt == b) {
                    b.*.nxt = null;
                    _ = engine.fprintf(
                        engine.stderr(),
                        "internal error: bound variables (%s)\n",
                        setname,
                    );
                    break;
                }
                b = b.*.nxt;
            }
        }
        seq += 1;
        m = m.*.nxt;
    }

    if (engine.gui != 0) {
        if (engine.strlen(setname) == 0) {
            _ = engine.printf("%d matches\n", p);
        } else {
            _ = engine.printf("%d matches stored in %s (json)\n", p, setname);
        }
    } else if (state.json_format == 0 and engine.no_match == 0 and engine.no_display == 0) {
        if (engine.strlen(setname) == 0) {
            _ = engine.printf(
                "%d pattern%s matched\n",
                p,
                if (p != 1) @as([*c]const u8, "s") else @as([*c]const u8, ""),
            );
        }
        if (w > 0) {
            _ = engine.printf(
                "%d bound variable%s\n",
                w,
                if (w == 1) @as([*c]const u8, "") else @as([*c]const u8, "s"),
            );
        }
    }
    return p;
}

/// Emits one record per `mark & 2` start and updates the `seen` flags.
///
/// The C's first loop walks the token list once.  A token with `mark != 0`
/// sets the "marked" bit; a token with `mark & 2` starts a record.  The
/// bound's first and last tokens choose the message text.
fn emit_patterns(te: [*c]const u8, fd: [*c]engine.FILE, seen: *c_int) void {
    assert(te != null);
    assert(fd != null);
    var sop: [*c]engine.Prim = null;
    var mycur: [*c]engine.Prim = engine.prim;
    while (mycur != null) {
        if (mycur.*.mark != 0) seen.* |= 2;
        if ((mycur.*.mark & 2) == 0) {
            mycur = mycur.*.nxt;
            continue;
        }
        if (sop != null) _ = engine.fprintf(fd, ",\n");
        sop = mycur;
        var q: [*c]engine.Prim = mycur;
        if (q.*.bound) |bnd| {
            if (engine.strcmp(q.*.fnm, bnd.*.fnm) == 0) {
                _ = engine.sprintf(@ptrCast(&state.json_msg), "lines %d..%d", q.*.lnr, bnd.*.lnr);
            } else {
                _ = engine.sprintf(
                    @ptrCast(&state.json_msg),
                    "lines %s:%d..%s:%d",
                    q.*.fnm,
                    q.*.lnr,
                    bnd.*.fnm,
                    bnd.*.lnr,
                );
            }
            while (q != null and q.*.mark > 0) {
                escape.check_bvar(q);
                q = q.*.nxt;
            }
        } else {
            while (q != null and q.*.mark > 0) {
                escape.check_bvar(q);
                if (q.*.nxt) |next| {
                    q = next;
                } else {
                    break;
                }
            }
            const q_name: [*c]const u8 = if (q != null)
                engine.c_text(q.*.fnm)
            else
                @as([*c]const u8, "");
            if (engine.strcmp(sop.*.fnm, q_name) == 0) {
                _ = engine.sprintf(
                    @ptrCast(&state.json_msg),
                    "lines %d..%d",
                    sop.*.lnr,
                    if (q != null) q.*.lnr else 0,
                );
            } else {
                _ = engine.sprintf(
                    @ptrCast(&state.json_msg),
                    "lines %s:%d..%s:%d",
                    sop.*.fnm,
                    sop.*.lnr,
                    if (q != null) engine.c_text(q.*.fnm) else @as([*c]const u8, ""),
                    if (q != null) q.*.lnr else 0,
                );
            }
        }
        json_match("Patterns", te, @ptrCast(&state.json_msg), sop, q, 1);
        seen.* |= 4;
        mycur = mycur.*.nxt;
    }
}

/// Emits the contiguous marked ranges when no pattern start was found.
///
/// The C's second loop runs only when `seen == 2`, i.e. tokens were marked but
/// no `mark & 2` start was seen.  It groups each run of adjacent marked tokens
/// into one record.
fn emit_marked(te: [*c]const u8, fd: [*c]engine.FILE) void {
    assert(te != null);
    assert(fd != null);
    var mycur: [*c]engine.Prim = engine.prim;
    while (mycur != null) {
        if (mycur.*.mark == 0) {
            mycur = mycur.*.nxt;
            continue;
        }
        const sop = mycur;
        while (mycur != null and mycur.*.mark != 0) {
            if (mycur.*.nxt) |next| {
                mycur = next;
            } else {
                break;
            }
        }
        _ = engine.sprintf(
            @ptrCast(&state.json_msg),
            "lines %d..%d",
            sop.*.lnr,
            if (mycur != null) mycur.*.lnr else 0,
        );
        json_match("Marked", te, @ptrCast(&state.json_msg), sop, mycur, 1);
        mycur = mycur.*.nxt;
    }
}

/// Emits the whole JSON document for the current token list.
///
/// The first pass reports one record per `mark & 2` start.  The second runs only
/// when tokens were marked but no pattern start was found, grouping contiguous
/// marked tokens into ranges.  The `seen` flags are the C's exact test.
pub export fn json(te: [*c]const u8) void {
    assert(te != null);
    var seen: c_int = 0;
    const fd = if (engine.track_fd != null) engine.track_fd else engine.stdout();

    _ = engine.memset(@ptrCast(&state.bvars), 0, state.bvars.len);
    _ = engine.fprintf(fd, "[\n");
    emit_patterns(te, fd, &seen);
    if (seen == 2) emit_marked(te, fd);
    _ = engine.fprintf(fd, "\n]\n");
}
