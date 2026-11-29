// SPDX-License-Identifier: Apache-2.0

//! Source-line formatting for the JSON `source` field and the text reports.
//!
//! `show_line` is the only text formatter in `cobra_json.c`.  It reads one
//! source file and writes either a numbered text view (`gui`, `tag >= 0`) or
//! the cleaned JSON string (`tag < 0`).  The C uses a `goto` to share the
//! final `fprintf("%s")`; the hand-written version shares it through the
//! `scrub_line` and `json_line` helpers instead, with the same bytes.
//!
//! The static `wcnt` counter is process-wide in the C.  It stays module-wide
//! here for the same reason: successive calls continue the numbering.

const std = @import("std");
const assert = std.debug.assert;
const engine = @import("engine.zig");
const escape = @import("escape.zig");
const state = @import("state.zig");

/// The C's `static int wcnt = 1`.
var wcnt: c_int = 1;

/// The `>` marker the C prints when the line is the tagged line of a range.
fn marker(ln: c_int, tag: c_int, from: c_int, upto: c_int) c_int {
    assert(ln >= 0);
    assert(tag >= -1);
    return if (ln == tag and upto > from) '>' else ' ';
}

/// Writes the scrub caption header and advances the global counter.
fn scrub_header(fdo: [*c]engine.FILE, fnm: [*c]const u8, tag: c_int) void {
    assert(fdo != null);
    assert(fnm != null);
    _ = engine.fprintf(fdo, "cobra%05d <Med> :%s:%d: %s\n", wcnt, fnm, tag, state.scrub_caption);
    wcnt += 1;
}

/// Writes one scrub line: optional tab, optional `cobra` prefix, marker, text.
fn scrub_line(
    fdo: [*c]engine.FILE,
    fnm: [*c]const u8,
    ln: c_int,
    tag: c_int,
    from: c_int,
    upto: c_int,
    buf: [*c]u8,
) void {
    assert(fdo != null);
    assert(fnm != null);
    if (engine.strlen(state.scrub_caption) > 0) {
        _ = engine.fprintf(fdo, "\t");
    } else {
        _ = engine.fprintf(fdo, "cobra%05d <Med> :%s:%d: ", wcnt, fnm, ln);
        wcnt += 1;
    }
    _ = engine.fprintf(fdo, "%c", marker(ln, tag, from, upto));
    _ = engine.fprintf(fdo, "%s", buf);
}

/// Writes the JSON form of one line: trim leading blanks, strip the newline and
/// comment, then escape the remainder.
fn json_line(fdo: [*c]engine.FILE, buf: [*c]u8) void {
    assert(fdo != null);
    assert(buf != null);
    var p = buf;
    while (p[0] == ' ' or p[0] == '\t') p += 1;
    while (true) {
        const newline = engine.strchr(p, '\n');
        if (newline != null) {
            newline[0] = 0;
            continue;
        }
        const carriage = engine.strchr(p, '\r');
        if (carriage != null) {
            carriage[0] = 0;
            continue;
        }
        break;
    }
    const comment = engine.strstr(p, "//");
    if (comment != null) comment[0] = 0;
    escape.cleaned_up(fdo, p);
}

/// The C's `show_line`: read `fnm` from `from` to `upto` and write the lines.
pub export fn show_line(
    fdo: [*c]engine.FILE,
    fnm: [*c]const u8,
    n: c_int,
    from: c_int,
    upto: c_int,
    tag: c_int,
) void {
    assert(fdo != null);
    assert(fnm != null);
    if (engine.tgrep != 0 and (engine.tcount != 0 or engine.lcount != 0)) return;
    if (engine.scrub != 0 and engine.strlen(state.scrub_caption) > 0) {
        scrub_header(fdo, fnm, tag);
        if (upto == from) return;
    }
    const fdi = engine.fopen(fnm, "r");
    if (fdi == null) {
        if (engine.verbose != 0 or n < 0) {
            _ = engine.fprintf(engine.stderr(), "show_line, cannot open '%s'\n", fnm);
        }
        return;
    }
    var buf: [2048]u8 = undefined;
    var ln: c_int = 0;
    while (engine.fgets(@ptrCast(&buf), @intCast(buf.len), fdi) != null) {
        ln += 1;
        if (ln > upto) break;
        if (ln < from) continue;
        if (engine.scrub != 0) {
            if (buf[0] == '\n' or buf[0] == '\r') continue;
            scrub_line(fdo, fnm, ln, tag, from, upto, @ptrCast(&buf));
            continue;
        }
        if (n > 0 and state.cobra_texpr == null and state.unnumbered == 0) {
            _ = engine.fprintf(fdo, "%3d: ", n);
        }
        if (engine.gui != 0) {
            _ = engine.fprintf(fdo, "%c%s:%05d:  ", marker(ln, tag, from, upto), fnm, ln);
        } else if (tag >= 0) {
            if (state.unnumbered == 0) {
                _ = engine.fprintf(fdo, "%c%5d  ", marker(ln, tag, from, upto), ln);
            }
        } else {
            json_line(fdo, @ptrCast(&buf));
            continue;
        }
        _ = engine.fprintf(fdo, "%s", @as([*c]const u8, @ptrCast(&buf)));
    }
    _ = engine.fclose(fdi);
}
