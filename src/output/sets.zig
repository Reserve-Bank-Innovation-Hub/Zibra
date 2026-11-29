// SPDX-License-Identifier: Apache-2.0

//! Named-set table for the JSON output unit.
//!
//! `cobra_json.c` owns the head of the named-set chain and the four helpers
//! that look up, create, test and delete sets.  The chain itself is the
//! `namedset` global in `state.zig`; this module only walks and links it.
//!
//! `findset` deliberately truncates its argument at the first colon.  The C
//! casts away `const` and writes a NUL there, and `new_named_set` relies on
//! that truncation when it copies the name, so the behaviour is reproduced.

const std = @import("std");
const assert = std.debug.assert;
const engine = @import("engine.zig");
const state = @import("state.zig");

/// Finds a named set by name, optionally reporting a miss.
///
/// The C compares with both `strcmp` and `strlen`; the second check is redundant
/// for NUL-terminated strings but is kept because the generated unit keeps it.
pub export fn findset(s: [*c]const u8, complain: c_int) [*c]engine.Named {
    assert(s != null);
    assert(complain >= 0);
    var count: c_int = 0;
    const colon = engine.strchr(s, ':');
    if (colon != null) colon[0] = 0;

    var x: [*c]engine.Named = state.namedset;
    while (x != null) {
        count += 1;
        if (engine.strcmp(x.*.nm, s) == 0 and engine.strlen(x.*.nm) == engine.strlen(s)) {
            return x;
        }
        x = x.*.nxt;
    }

    if (complain != 0 and state.json_format == 0 and engine.no_display == 0 and
        engine.no_match == 0)
    {
        _ = engine.fprintf(engine.stderr(), "named set '%s' not found\n", s);
        _ = engine.fprintf(engine.stderr(), "there are %d stored sets: ", count);
        var y: [*c]engine.Named = state.namedset;
        while (y != null) {
            _ = engine.fprintf(engine.stderr(), "'%s', ", y.*.nm);
            y = y.*.nxt;
        }
        _ = engine.fprintf(engine.stderr(), "\n");
    }
    return null;
}

/// Reports whether a set exists and has at least one match.
///
/// The C's loop breaks after the first name match; the `break` is unreachable
/// because the return already left the loop, so the hand-written loop returns
/// directly.
pub export fn setexists(s: [*c]const u8) c_int {
    assert(s != null);
    assert(@sizeOf(engine.Named) > 0);
    var x: [*c]engine.Named = state.namedset;
    while (x != null) {
        if (engine.strcmp(x.*.nm, s) == 0) {
            return if (x.*.m != null) 1 else 0;
        }
        x = x.*.nxt;
    }
    return 0;
}

/// Creates a set, renaming an existing set with the same name first.
///
/// The C warns only when `verbose` is set; the warning text and the `_` prefix
/// are part of the observable output and are reproduced exactly.
pub export fn new_named_set(setname: [*c]const u8) void {
    assert(setname != null);
    assert(engine.strlen(setname) < 64 * 1024 * 1024);

    var q = findset(setname, 0);
    if (q != null) {
        if (engine.verbose != 0) {
            _ = engine.fprintf(engine.stderr(), "warning: set name %s already exists\n", q.*.nm);
            _ = engine.fprintf(
                engine.stderr(),
                "         the earlier set is now renamed _%s\n",
                q.*.nm,
            );
        }
        q.*.nm = @ptrCast(@alignCast(engine.emalloc(engine.strlen(setname) +% 2, 100)));
        _ = engine.sprintf(q.*.nm, "_%s", setname);
    }

    q = @ptrCast(@alignCast(engine.emalloc(@sizeOf(engine.Named), 100)));
    q.*.nm = @ptrCast(@alignCast(engine.emalloc(engine.strlen(setname) +% 1, 100)));
    _ = engine.strcpy(q.*.nm, setname);
    q.*.m = state.matches;
    q.*.nxt = state.namedset;
    state.namedset = q;
}

/// Deletes the match in a set that spans exactly `from`..`upto`.
///
/// The C takes the worker lock around the whole operation.  The lock is held
/// even on the early return, so the unlock is on every path.  A set that is not
/// found is a warning only when `verbose` is set.
pub export fn del_pattern(
    s: [*c]const u8,
    from: [*c]engine.Prim,
    upto: [*c]engine.Prim,
    cid: c_int,
) void {
    assert(s != null);
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    engine.do_lock(cid, 4);

    const x = findset(s, 0);
    if (x == null) {
        if (engine.verbose != 0) {
            _ = engine.fprintf(engine.stderr(), "warning: del_pattern: no such set '%s'\n", s);
        }
        engine.do_unlock(cid, 4);
        return;
    }

    var om: [*c]engine.Match = null;
    var m: [*c]engine.Match = x.*.m;
    while (m != null) {
        if (m.*.from == from and m.*.upto == upto) {
            if (om != null) {
                om.*.nxt = m.*.nxt;
            } else {
                x.*.m = m.*.nxt;
            }
            x.*.cloned = null;
            break;
        }
        om = m;
        m = m.*.nxt;
    }
    if (m == null and engine.verbose != 0) {
        _ = engine.fprintf(engine.stderr(), "warning: del_pattern: pattern not found in set %s\n",
            s);
    }
    engine.do_unlock(cid, 4);
}
