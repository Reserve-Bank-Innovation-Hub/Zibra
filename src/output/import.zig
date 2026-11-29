// SPDX-License-Identifier: Apache-2.0

//! JSON record import for the output unit.
//!
//! `json_import` reads Cobra's JSON back in and replays it against the token
//! lists.  The C's importer is a single function with a `goto`; this module
//! splits the field parsers into helpers so each function stays small, while
//! keeping the C's byte-level parsing.  The first pass reads `"cobra"` records
//! and marks their ranges; when none are present, a second pass reads the
//! `"type"`, `"file"` and `"line"` fields and marks every token on the named
//! line.  The stale `lnr` and counters are deliberately kept across the second
//! pass, exactly as the C keeps them.

const std = @import("std");
const assert = std.debug.assert;
const engine = @import("engine.zig");
const records = @import("records.zig");

/// The importer's mutable state: buffers, counters and the current phase.
const Import = struct {
    buf: [1024]u8 = undefined,
    fnm: [512]u8 = @splat(0),
    typ: [512]u8 = @splat(0),
    msg: [512]u8 = @splat(0),
    src: [512]u8 = @splat(0),
    lnr: c_int = -1,
    once: c_int = 0,
    cnt: c_int = 0,
    ntp: c_int = 0,
    nln: c_int = 0,
    nfl: c_int = 0,
    ncb: c_int = 0,
    phase: c_int = 0,
    ix: c_int,
};

/// Parses a `"type"` field.  Returns false when the line has no such field.
fn handle_type(it: *Import, line: [*c]u8) bool {
    assert(it.ix >= 0);
    assert(line != null);
    const found = engine.strstr(line, "\"type\"");
    if (found == null) return false;
    var q = found + engine.strlen("\"type\"");
    while (q[0] != 0 and q[0] != '"') q += 1;
    if (q[0] == '"') {
        var r = q + 1;
        while (r[0] != 0 and r[0] != '"' and r[0] != '\n' and records.isspace(r[0]) == 0) r += 1;
        r[0] = 0;
        _ = engine.strncpy(@ptrCast(&it.typ), q + 1, it.typ.len - 1);
        it.ntp += 1;
        if (it.phase == 1 and engine.strlen(@ptrCast(&it.fnm)) > 0 and it.lnr >= 0) {
            it.cnt += records.json_add2(
                @ptrCast(&it.typ),
                @ptrCast(&it.msg),
                @ptrCast(&it.fnm),
                it.lnr,
                it.ix,
            );
            _ = engine.strcpy(@ptrCast(&it.fnm), "");
            it.lnr = -1;
        }
    }
    return true;
}

/// Parses a `"message"` field.  Returns false when the line has no such field.
fn handle_message(it: *Import, line: [*c]u8) bool {
    assert(it.ix >= 0);
    assert(line != null);
    const found = engine.strstr(line, "\"message\"");
    if (found == null) return false;
    var q = found + engine.strlen("\"message\"");
    while (q[0] != 0 and q[0] != '"') q += 1;
    if (q[0] == '"') {
        var r = q + 1;
        while (r[0] != 0 and r[0] != '"') r += 1;
        r[0] = 0;
        _ = engine.strncpy(@ptrCast(&it.msg), q + 1, it.msg.len - 1);
    }
    return true;
}

/// Parses a `"source"` field and discards it.  The C parses it and never uses
/// the value, so the destination is a scratch buffer kept for the same work.
fn handle_source(it: *Import, line: [*c]u8) bool {
    assert(it.ix >= 0);
    assert(line != null);
    const found = engine.strstr(line, "\"source\"");
    if (found == null) return false;
    var q = found + engine.strlen("\"source\"");
    while (q[0] != 0 and q[0] != '"') q += 1;
    if (q[0] == '"') {
        var r = q + 1;
        while (r[0] != 0 and r[0] != '"') r += 1;
        r[0] = 0;
        _ = engine.strncpy(@ptrCast(&it.src), q + 1, it.src.len - 1);
    }
    return true;
}

/// Parses a `"file"` field.  Returns false when the line has no such field.
fn handle_file(it: *Import, line: [*c]u8) bool {
    assert(it.ix >= 0);
    assert(line != null);
    const found = engine.strstr(line, "\"file\"");
    if (found == null) return false;
    var q = found + engine.strlen("\"file\"");
    while (q[0] != 0 and q[0] != '"') q += 1;
    if (q[0] == '"') {
        var r = q + 1;
        while (r[0] != 0 and r[0] != '"') r += 1;
        r[0] = 0;
        _ = engine.strncpy(@ptrCast(&it.fnm), q + 1, it.fnm.len - 1);
        it.nfl += 1;
        if (it.phase == 1 and engine.strlen(@ptrCast(&it.typ)) > 0 and it.lnr >= 0) {
            it.cnt += records.json_add2(
                @ptrCast(&it.typ),
                @ptrCast(&it.msg),
                @ptrCast(&it.fnm),
                it.lnr,
                it.ix,
            );
            _ = engine.strcpy(@ptrCast(&it.fnm), "");
            it.lnr = -1;
        }
    }
    return true;
}

/// Parses a `"line"` field.  Returns false when the line has no such field.
fn handle_line(it: *Import, line: [*c]u8) bool {
    assert(it.ix >= 0);
    assert(line != null);
    const found = engine.strstr(line, "\"line\"");
    if (found == null) return false;
    var q = found + engine.strlen("\"line\"");
    while (q[0] != 0 and engine.isdigit(q[0]) == 0) q += 1;
    if (engine.isdigit(q[0]) != 0) {
        it.lnr = engine.atoi(q);
        it.nln += 1;
        if (it.phase == 1 and engine.strlen(@ptrCast(&it.typ)) > 0 and
            engine.strlen(@ptrCast(&it.fnm)) > 0)
        {
            it.cnt += records.json_add2(
                @ptrCast(&it.typ),
                @ptrCast(&it.msg),
                @ptrCast(&it.fnm),
                it.lnr,
                it.ix,
            );
            _ = engine.strcpy(@ptrCast(&it.fnm), "");
            it.lnr = -1;
        }
    }
    return true;
}

/// Parses a `"cobra"` field.  Only active in phase 0.
fn handle_cobra(it: *Import, line: [*c]u8, f: [*c]const u8) bool {
    assert(it.ix >= 0);
    assert(line != null);
    if (it.phase != 0) return false;
    const found = engine.strstr(line, "\"cobra\"");
    if (found == null) return false;
    var q = found + engine.strlen("\"cobra\"");
    q = engine.strchr(q, '"');
    if (q != null and engine.strlen(@ptrCast(&it.typ)) > 0 and
        engine.strlen(@ptrCast(&it.fnm)) > 0 and it.lnr >= 0)
    {
        var a: c_int = 0;
        var b: c_int = 0;
        var c: c_int = 0;
        if (engine.sscanf(q, "\"%d %d %d\"", &a, &b, &c) == 3) {
            it.cnt += records.json_add(
                @ptrCast(&it.typ),
                @ptrCast(&it.msg),
                @ptrCast(&it.fnm),
                it.lnr,
                b,
                c,
                it.ix,
            );
            it.ncb += 1;
            if (engine.no_cpp != a) {
                const first = it.once;
                it.once += 1;
                if (first == 0) {
                    _ = engine.fprintf(
                        engine.stderr(),
                        "warning: preprocessing is %sabled\n",
                        if (engine.no_cpp != 0)
                            @as([*c]const u8, "dis")
                        else
                            @as([*c]const u8, "en"),
                    );
                    _ = engine.fprintf(
                        engine.stderr(),
                        "warning: but '%s' was written with%s preprocessing\n",
                        f,
                        if (a != 0) @as([*c]const u8, "out") else @as([*c]const u8, ""),
                    );
                    _ = engine.fprintf(
                        engine.stderr(),
                        "warning: which can affect location accuray\n",
                    );
                }
            }
            _ = engine.strcpy(@ptrCast(&it.fnm), "");
            it.lnr = -1;
        }
    }
    return true;
}

/// Reads one pass of the file.  The C's `while (fgets(...))` body.
fn run_pass(it: *Import, fd: [*c]engine.FILE, f: [*c]const u8) void {
    assert(it.buf.len > 0);
    assert(fd != null);
    while (engine.fgets(@ptrCast(&it.buf), @intCast(it.buf.len), fd) != null) {
        const line: [*c]u8 = @ptrCast(&it.buf);
        if (handle_type(it, line)) continue;
        if (handle_message(it, line)) continue;
        if (handle_source(it, line)) continue;
        if (handle_file(it, line)) continue;
        if (handle_line(it, line)) continue;
        _ = handle_cobra(it, line, f);
    }
}

/// Imports a JSON file, replaying its records against the token lists.
///
/// The C's `goto again` runs a second pass when the first pass found no
/// `"cobra"` field but did find type, file and line fields.  The stale `lnr`
/// and counters are deliberately kept across the second pass, exactly as the C
/// keeps them.
pub export fn json_import(f: [*c]const u8, ix: c_int) void {
    assert(f != null);
    assert(ix == 0);
    assert(ix < engine.Ncore);
    var fd = engine.fopen(f, "r");
    if (fd == null) {
        _ = engine.fprintf(engine.stderr(), "cobra: cannot find file '%s'\n", f);
        return;
    }

    var it = Import{ .ix = ix };
    var again = true;
    while (again) {
        again = false;
        _ = engine.strcpy(@ptrCast(&it.fnm), "");
        _ = engine.strcpy(@ptrCast(&it.typ), "");
        _ = engine.strcpy(@ptrCast(&it.msg), "");
        run_pass(&it, fd, f);
        if (it.phase == 1 and engine.strlen(@ptrCast(&it.typ)) > 0 and
            engine.strlen(@ptrCast(&it.fnm)) > 0 and it.lnr >= 0)
        {
            _ = records.json_add2(
                @ptrCast(&it.typ),
                @ptrCast(&it.msg),
                @ptrCast(&it.fnm),
                it.lnr,
                it.ix,
            );
        }
        _ = engine.fclose(fd);
        if (it.phase == 0 and it.ncb == 0) {
            it.phase = 1;
            if (it.ntp == 0 or it.nfl == 0 or it.nln == 0) {
                if (engine.verbose != 0) {
                    _ = engine.fprintf(
                        engine.stderr(),
                        "warning: no usable records found (file, line, or cobra fields missing)\n",
                    );
                }
            } else {
                if (it.nfl != it.nln or it.ntp != it.nfl) {
                    _ = engine.fprintf(
                        engine.stderr(),
                        "warning: not all records have type, file and line fields\n",
                    );
                }
                const reopened = engine.fopen(f, "r");
                if (reopened != null) {
                    fd = reopened;
                    again = true;
                }
            }
        }
    }
    if (engine.no_display == 0 and engine.no_match == 0) {
        _ = engine.printf("imported %d records, marked %d tokens\n", it.ntp, it.cnt);
    }
}
