// SPDX-License-Identifier: Apache-2.0

//! The records and engine symbols the CWE family shares (`cwe.h`, `c_api.h`).
//!
//! Every CWE rule walks the same token list and records what it finds in the
//! same two C structures: `TrackVar` (a name, a count or tag bits, a sorted
//! chain of same-named entries) and `Lnrs` (one recorded line of one name).
//! `cwe.h` declares them, `c_util.c` manipulates them, and every rule holds
//! pointers to them, so the port keeps the C layout rather than replacing it:
//! a second, Zig-shaped list type would have to be converted at every rule
//! boundary for no behavioural gain, and `-terse` counts depend on the exact
//! `cnt` tag arithmetic.
//!
//! This module declares the two records, the token range, and the engine
//! symbols the rules read and write. Nothing here allocates or owns memory: the
//! records come from `pool.zig`, the tokens belong to the engine's lexer, and
//! the globals are `cobra_prep.c`'s and `cobra_prim.c`'s exported storage.

const std = @import("std");
const c_stdio = @import("zibra_compat").stdio;
const assert = std.debug.assert;

/// `struct Prim` from `cobra_prim.h`; the type the engine's token list uses.
pub const Prim = @import("zibra_checkers").token.Prim;

/// `struct Lnrs` from `cwe.h`: one recorded use of one name.
pub const Lnrs = extern struct {
    /// The token that is the use. Borrowed; the token list outlives the list.
    nv: ?*Prim,
    /// `c_util.c` never writes this field; the C left it uninitialised. It is
    /// kept so the layout matches the records the remaining translated units
    /// allocate for themselves.
    fnr: c_int,
    /// The next older recorded use of the same name, or null.
    nxt: ?*Lnrs,
};

/// `struct TrackVar` from `cwe.h`: one name and its recorded uses.
pub const TrackVar = extern struct {
    /// Newest first. Borrowed from `pool.zig`; never freed.
    lst: ?*Lnrs,
    /// The token the entry was created for (`strcmp` compares its text).
    t: ?*Prim,
    /// A use count, or the OR of the tag bits `store_var` was called with.
    cnt: c_int,
    /// The next name in the list, in `strcmp` order (see `lists.zig`).
    nxt: ?*TrackVar,
};

/// `struct TokRange` from `cobra_prim.h`: one core's window of the token list.
pub const TokRange = extern struct {
    seq: c_int,
    param: c_int,
    from: ?*Prim,
    upto: ?*Prim,
};

/// The head of the token list. Owned by `cobra_prim.c`.
pub extern var prim: ?*Prim;
/// The last token of the token list.
pub extern var plst: ?*Prim;
/// The number of tokens in the list.
pub extern var count: c_int;
/// The number of tokens ever created; an upper bound on any per-token table.
pub extern var tnew: c_int;
/// The number of cores (`-N`), which is also the number of token ranges.
pub extern var Ncore: c_int;
/// Set for C++ input: `mark_fcts` then rejects template arguments as names.
pub extern var cplusplus: c_int;
/// Set by `-terse`: the rules count warnings instead of printing them.
pub extern var no_display: c_int;
/// Set by `--json`: every report is a record list, not a text line.
pub extern var json_format: c_int;
/// Set by `--json+`: records carry their source text.
pub extern var json_plus: c_int;
/// Set by `-runtimes`: `note` prints a timer line per rule.
pub extern var runtimes: c_int;
/// Set by `-v`: `note` names each rule on stderr.
pub extern var verbose: c_int;
/// The words the driver collected from `--options`.
pub extern var backend: [*c]u8;
/// One range per core, sized and filled by `ranges.set_multi`.
pub extern var tokrange: [*c][*c]TokRange;

/// The engine's per-core timers, used only under `-runtimes`.
pub extern fn start_timer(ix: c_int) void;
pub extern fn stop_timer(cid: c_int, always: c_int, label: [*c]const u8) void;
/// The per-core heap lock `c_util.c` took around its allocations.
pub extern fn do_lock(ix: c_int, caller: c_int) void;
pub extern fn do_unlock(ix: c_int, caller: c_int) void;
/// The engine's C entry points.
pub extern fn emalloc(size: usize, caller: c_int) ?*anyopaque;
pub extern fn atoi(text: [*c]const u8) c_int;
pub extern fn strcmp(left: [*c]const u8, right: [*c]const u8) c_int;
pub extern fn strlen(text: [*c]const u8) usize;
pub extern fn strcpy(into: [*c]u8, from: [*c]const u8) [*c]u8;
pub extern fn strncpy(into: [*c]u8, from: [*c]const u8, n: usize) [*c]u8;
pub extern fn strstr(haystack: [*c]const u8, needle: [*c]const u8) [*c]u8;
pub extern fn sprintf(buffer: [*c]u8, format: [*c]const u8, ...) c_int;
pub extern fn printf(format: [*c]const u8, ...) c_int;
pub extern fn fprintf(stream: ?*anyopaque, format: [*c]const u8, ...) c_int;
pub extern fn exit(status: c_int) noreturn;
/// The engine's worker pool: one task per core, merged when the last finishes.
/// `c_util.c` created one pthread per core itself; `src/workers/` takes over.
pub extern fn run_threads(f: ?*const fn (?*anyopaque) callconv(.c) ?*anyopaque) void;
/// The JSON writer `cobra_json.c` exports (`src/output/report.zig`).
pub extern fn json_match(
    setname: [*c]const u8,
    te: [*c]const u8,
    msg: [*c]const u8, //
    from: [*c]const Prim,
    upto: [*c]const Prim,
    first: c_int,
) void;
/// The shared JSON message buffer `cobra_json.c` owns.
pub extern var json_msg: [1024]u8;
// The shared file streams the C printed through.
/// The C `stdout`, through the compat seam.
pub fn stdout() [*c]u8 {
    return @ptrCast(c_stdio.stdout());
}
/// The C `stderr`, through the compat seam.
pub fn stderr() [*c]u8 {
    return @ptrCast(c_stdio.stderr());
}

comptime {
    // The rules compare these two records with the ones `c_util.c` allocates
    // for the translated units still linked; a mismatch would silently change
    // what `cnt` and `nxt` mean.
    assert(@sizeOf(Lnrs) == 24);
    assert(@sizeOf(TrackVar) == 32);
    assert(@sizeOf(TokRange) == 24);
    assert(@offsetOf(TrackVar, "lst") == 0);
    assert(@offsetOf(TrackVar, "nxt") == 24);
}
