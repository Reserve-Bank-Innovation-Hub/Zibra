// SPDX-License-Identifier: Apache-2.0

//! JSON record emission for the output unit.
//!
//! `json_add` and `json_add2` mark the tokens a JSON record names and record a
//! pattern for the marked range.  `json_add` walks a token range given by a
//! one-based start position and a length; `json_add2` marks every token on a
//! line.  Both are internal to the output unit: the C declares them `static`, so
//! the importer in `import.zig` is the only caller.
//!
//! The C's `json_add` walks one token past the requested range and writes
//! `mark` without a null check.  A record whose range runs past the end of the
//! token list therefore dereferences null.  That is reproduced deliberately:
//! the C crashes there, and a bounds check would change the observable outcome.

const std = @import("std");
const assert = std.debug.assert;
const engine = @import("engine.zig");

/// The C's `static char lastname[516]` in `json_add`.
var lastname_add: [516]u8 = @splat(0);

/// The C's `static char lastname[516]` in `json_add2`.
var lastname_add2: [516]u8 = @splat(0);

/// The C's `isspace` on a byte.  The generated unit uses a local `__isspace`
/// with the same definition, so the classification is byte-for-byte identical.
pub fn isspace(c: c_int) c_int {
    assert(c >= 0);
    assert(c <= 255);
    return @intFromBool(c == ' ' or (@as(c_uint, @bitCast(c)) -% 9) < 5);
}

/// Marks a range starting at `pos` and records a pattern for it.
///
/// The C's `pos` and `len` are one-based and count tokens; `pos` is decremented
/// while walking.  The last walk deliberately does not check for null before
/// writing `mark`, matching the C's unsafe behaviour.
pub fn json_add(
    tp: [*c]const u8,
    msg: [*c]const u8,
    fnm: [*c]const u8,
    lnr: c_int,
    pos_in: c_int,
    len_in: c_int,
    ix: c_int,
) c_int {
    assert(fnm != null);
    assert(ix >= 0);
    assert(ix < engine.Ncore);
    var pos = pos_in;
    var len = len_in;
    var cnt: c_int = 0;

    const f = engine.findfile(fnm);
    if (f == null) {
        if (engine.strcmp(@ptrCast(&lastname_add), fnm) != 0) {
            _ = engine.fprintf(engine.stderr(), "warning: cannot find '%s'\n", fnm);
        }
        _ = engine.strncpy(@ptrCast(&lastname_add), fnm, lastname_add.len - 1);
        return 0;
    }

    var p: [*c]engine.Prim = f.*.first_token;
    while (p != null and p != f.*.last_token) {
        if (p.*.lnr == lnr) {
            while (p != null and pos > 1) {
                p = p.*.nxt;
                pos -= 1;
            }
            if (p == null) break;
            p.*.mark += 1;
            cnt += 1;
            var q: [*c]engine.Prim = p;
            while (q != null and len > 0) {
                q = q.*.nxt;
                q.*.mark += 1;
                cnt += 1;
                len -= 1;
            }
            if (tp != null and engine.strlen(tp) > 0) {
                engine.add_pattern(tp, msg, p, q, ix);
            }
            break;
        }
        p = p.*.nxt;
    }
    return cnt;
}

/// Marks every token on a line and records a pattern for each one.
pub fn json_add2(
    tp: [*c]const u8,
    msg: [*c]const u8,
    fnm: [*c]const u8,
    lnr: c_int,
    ix: c_int,
) c_int {
    assert(fnm != null);
    assert(ix >= 0);
    assert(ix < engine.Ncore);
    var cnt: c_int = 0;

    const f = engine.findfile(fnm);
    if (f == null) {
        if (engine.strcmp(@ptrCast(&lastname_add2), fnm) != 0) {
            _ = engine.fprintf(engine.stderr(), "warning: cannot find '%s'\n", fnm);
        }
        _ = engine.strncpy(@ptrCast(&lastname_add2), fnm, lastname_add2.len - 1);
        return 0;
    }

    var p: [*c]engine.Prim = f.*.first_token;
    while (p != null and p != f.*.last_token) {
        if (p.*.lnr == lnr) {
            while (p != null and p.*.lnr == lnr) {
                if (tp != null and engine.strlen(tp) > 0) {
                    engine.add_pattern(tp, msg, p, p, ix);
                }
                p.*.mark += 1;
                p = p.*.nxt;
                cnt += 1;
            }
            break;
        }
        p = p.*.nxt;
    }
    return cnt;
}
