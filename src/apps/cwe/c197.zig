// SPDX-License-Identifier: Apache-2.0

//! `cwe_197.c`: numeric truncation (`int`/`long`/`size_t` into `short`/`char`).
//!
//! Per function definition, three passes over the body between `{` and its
//! jump:
//!
//!   1. every declaration that starts with `int`, `long`, `size_t`, `char` or
//!      `short` records its identifiers with the type word that introduced
//!      them (`Target`, the C's sorted `TrackPtr` list, one per core);
//!   2. an explicit cast `(short)`/`(char)` of an identifier whose recorded
//!      type is wider is mark 1970 (reported as `cwe_197b`);
//!   3. an assignment whose destination is recorded as `short`/`char` and
//!      whose source is recorded wider is mark 197, carrying the type word and
//!      the destination token (reported as `cwe_197a`).
//!
//! The `Target` list is cleared when the walk crosses to another file or back
//! to the outer block, so a type name is only known inside the function that
//! declared it — and the recorded type is the *first* word of the declaration
//! (`unsigned long x` records `unsigned`, which is why the rule misses it).
//!
//! Two C details are reproduced: the plain `cwe_197b` line has no trailing
//! newline, so it runs into the next line of output, and a ternary source is
//! only looked at through its true branch.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const cursor = @import("cursor.zig");
const marks = @import("marks.zig");
const pool = @import("pool.zig");
const ranges = @import("ranges.zig");
const report = @import("report.zig");
const token = @import("zibra_checkers").token;

/// The C's `TrackPtr`: one declared identifier and the type word before it.
const TrackPtr = struct {
    lst: ?*abi.Lnrs,
    t: ?*abi.Prim,
    ptr: ?*abi.Prim,
    nxt: ?*TrackPtr,
};

/// The C's `ThreadLocal197`.
const ThreadLocal = struct {
    target: ?*TrackPtr,
    /// The file the last function started in, compared with `strcmp`.
    ofnm: ?[*:0]u8,
};

var thr: [pool.cores_max]ThreadLocal = @splat(.{ .target = null, .ofnm = null });
/// `first_e`: whether the program has printed no JSON record yet.
var first_e: c_int = 1;

/// `cwe197_0`: mark functions, reset the per-core tables, scan, report.
pub fn cwe197_0() void {
    assert(abi.Ncore >= 1);
    assert(abi.Ncore <= pool.cores_max);
    marks.mark_fcts();
    pool.begin("cwe_197");
    @memset(thr[0..@intCast(abi.Ncore)], .{ .target = null, .ofnm = null });
    ranges.run_ranges(&cwe197_run);
    cwe197_report();
}

/// `cwe197_run`: one core's window.
fn cwe197_run(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    assert(arg != null);
    const index: *c_int = @ptrCast(@alignCast(arg.?));
    assert(index.* >= 0 and index.* < abi.Ncore);
    const window = ranges.window(index.*);
    cwe197_range(window.from, window.upto, index.*);
    return null;
}

/// `cwe197_range`: every function definition in the window, three passes each.
fn cwe197_range(from: ?*abi.Prim, upto: ?*abi.Prim, cid: c_int) void {
    assert(from == null or @intFromPtr(from.?) != 0);
    assert(cid >= 0 and cid < abi.Ncore);
    const end = ranges.limit_of(upto);
    var here = from;
    thr[@intCast(cid)].ofnm = if (from) |at| at.fnm else null;
    while (here != null and here.?.seq < end.seq and cursor.step(&here)) {
        const name = here orelse return;
        if (name.mark == 0) continue;
        reset_across_files(name, cid);
        cursor.skip_to(&here, "{");
        const start = here orelse token.die_like_c();
        const limit = start.jmp orelse continue;
        here = name.nxt;
        scan_declarations(&here, limit, cid);
        here = start;
        scan_casts(&here, limit, cid);
        here = start;
        scan_assignments(&here, limit, cid);
        here = limit;
    }
}

/// Drop the type table when the walk leaves the function's file or block.
fn reset_across_files(name: *abi.Prim, cid: c_int) void {
    assert(@intFromPtr(name) != 0);
    assert(cid >= 0);
    const state = &thr[@intCast(cid)];
    if (name.curly == 0) return reset_table(state, name);
    const known = state.ofnm orelse return reset_table(state, name);
    const other = name.fnm orelse token.die_like_c();
    if (abi.strcmp(@ptrCast(known), @ptrCast(other)) != 0) reset_table(state, name);
}

/// The C's `thr[cid].Target = 0; thr[cid].ofnm = mycur->fnm;`.
fn reset_table(state: *ThreadLocal, name: *abi.Prim) void {
    assert(@intFromPtr(state) != 0);
    assert(@intFromPtr(name) != 0);
    state.target = null;
    state.ofnm = name.fnm;
}

/// Pass 1: the declaration's identifiers and the type word that introduced them.
fn scan_declarations(here: *?*abi.Prim, limit: *abi.Prim, cid: c_int) void {
    assert(@intFromPtr(limit) != 0);
    assert(cid >= 0);
    while (true) {
        const at = here.* orelse token.die_like_c();
        if (at.seq >= limit.seq) return;
        if (is_type_word(at)) {
            // Inside braces and parentheses it is a cast, not a declaration.
            if (at.curly > 0 and at.round > 0) {
                _ = cursor.step(here);
                continue;
            }
            declaration(here, at, cid);
        }
        _ = cursor.step(here);
    }
}

/// One declaration, from the type word to the `;` or the end of the list.
fn declaration(here: *?*abi.Prim, word: *abi.Prim, cid: c_int) void {
    assert(here.* != null);
    assert(@intFromPtr(word) != 0);
    _ = cursor.step(here);
    while (true) {
        const at = here.* orelse token.die_like_c();
        if (declaration_end(at)) return;
        if (cursor.of_type(at, "ident")) {
            _ = store_ptr(cid, at, word);
            _ = cursor.step(here);
            skip_initialiser(here);
            continue;
        }
        if (cursor.matches(at, "*") or cursor.matches(at, "=")) {
            skip_to_separator(here);
            _ = cursor.step(here);
            return;
        }
        if (cursor.matches(at, "[") or cursor.matches(at, "(")) {
            here.* = at.jmp orelse token.die_like_c();
        } else {
            _ = cursor.step(here);
        }
    }
}

/// The C's `;`, operator, or a `)` closing the parameter list.
fn declaration_end(at: *abi.Prim) bool {
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(@intFromPtr(at) != 0);
    if (cursor.matches(at, ";")) return true;
    if (cursor.of_type(at, "oper")) return true;
    return cursor.matches(at, ")") and at.curly <= 0;
}

/// Skip the rest of one declarator: to `,`, `;` or the parameter list's `)`.
fn skip_initialiser(here: *?*abi.Prim) void {
    assert(here.* == null or @intFromPtr(here.*.?) != 0);
    assert(here.* != null);
    while (true) {
        const at = here.* orelse token.die_like_c();
        if (cursor.matches(at, ",") or cursor.matches(at, ";")) return;
        if (cursor.matches(at, ")") and at.curly <= 0) return;
        _ = cursor.step(here);
    }
}

/// The `*`/`=` branch: skip a parenthesised initialiser, then leave.
fn skip_to_separator(here: *?*abi.Prim) void {
    assert(here.* == null or @intFromPtr(here.*.?) != 0);
    assert(here.* != null);
    while (true) {
        const at = here.* orelse token.die_like_c();
        if (cursor.matches(at, ",") or cursor.matches(at, ";")) break;
        if (cursor.matches(at, ")") and at.curly <= 0) break;
        if (cursor.matches(at, "(")) here.* = at.jmp orelse token.die_like_c();
        _ = cursor.step(here);
    }
    _ = cursor.step(here);
}

/// `store_ptr`: insert by identifier text, keeping first-seen order for equals.
fn store_ptr(cid: c_int, name: *abi.Prim, word: *abi.Prim) *TrackPtr {
    assert(cid >= 0);
    assert(@intFromPtr(name) != 0);
    assert(@intFromPtr(word) != 0);
    const list = &thr[@intCast(cid)].target;
    const text = token.text_of(name);
    var previous: ?*TrackPtr = null;
    var here = list.*;
    while (here) |entry| : ({
        previous = entry;
        here = entry.nxt;
    }) {
        const known = entry.t orelse continue;
        if (std.mem.order(u8, text, token.text_of(known)) == .lt) break;
    }
    const node = pool.new(TrackPtr);
    node.* = .{ .lst = null, .t = name, .ptr = word, .nxt = null };
    if (previous) |before| {
        node.nxt = before.nxt;
        before.nxt = node;
    } else {
        node.nxt = list.*;
        list.* = node;
    }
    return node;
}

/// `is_ptr`: the type word recorded for this identifier, or null.
fn is_ptr(list: ?*TrackPtr, name: *abi.Prim) ?*abi.Prim {
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(@intFromPtr(name) != 0);
    var here = list;
    while (here) |entry| : (here = entry.nxt) {
        const known = entry.t orelse return null;
        const order = std.mem.order(u8, token.text_of(name), token.text_of(known));
        if (order == .eq) return entry.ptr;
        if (order == .lt) return null;
    }
    return null;
}

/// `int`, `long`, `size_t`, `char` or `short`.
fn is_type_word(at: *abi.Prim) bool {
    assert(@sizeOf(c_int) == 4);
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(@intFromPtr(at) != 0);
    return cursor.matches(at, "int") or cursor.matches(at, "long") or //
        cursor.matches(at, "size_t") or cursor.matches(at, "char") or //
        cursor.matches(at, "short");
}

/// The types the rule treats as wider than `short`/`char`.
fn is_wide(at: ?*abi.Prim) bool {
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(at == null or @intFromPtr(at.?) != 0);
    const word = at orelse return false;
    return cursor.matches(word, "int") or cursor.matches(word, "long") or //
        cursor.matches(word, "size_t");
}

/// `short` or `char`.
fn is_narrow(at: ?*abi.Prim) bool {
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(at == null or @intFromPtr(at.?) != 0);
    const word = at orelse return false;
    return cursor.matches(word, "short") or cursor.matches(word, "char");
}

/// Pass 2: `(short)`/`(char)` casts of a wider identifier.
fn scan_casts(here: *?*abi.Prim, limit: *abi.Prim, cid: c_int) void {
    assert(@intFromPtr(limit) != 0);
    assert(cid >= 0);
    while (true) {
        const at = here.* orelse token.die_like_c();
        if (at.seq >= limit.seq) return;
        if (cursor.matches(at, "(")) cast(here, cid);
        _ = cursor.step(here);
    }
}

/// One `(`: a cast only when a `short`/`char` word follows it into `)`.
fn cast(here: *?*abi.Prim, cid: c_int) void {
    assert(here.* != null);
    assert(cid >= 0);
    if (!cursor.step(here)) return;
    const word = here.* orelse token.die_like_c();
    if (!is_narrow(word)) return;
    if (!cursor.step(here)) return;
    if (cursor.matches(here.* orelse token.die_like_c(), ",")) return;
    if (!cursor.step(here)) return;
    const value = here.* orelse token.die_like_c();
    if (!cursor.of_type(value, "ident")) return;
    if (!is_wide(is_ptr(thr[@intCast(cid)].target, value))) return;
    value.mark = 1970;
}

/// Pass 3: `short x = wider;` without a cast.
fn scan_assignments(here: *?*abi.Prim, limit: *abi.Prim, cid: c_int) void {
    assert(@intFromPtr(limit) != 0);
    assert(cid >= 0);
    while (true) {
        const at = here.* orelse token.die_like_c();
        if (at.seq >= limit.seq) return;
        if (cursor.matches(at, "=")) assignment(here, cid);
        _ = cursor.step(here);
    }
}

/// One `=`: report a wide source assigned to a narrow destination.
fn assignment(here: *?*abi.Prim, cid: c_int) void {
    assert(here.* != null);
    assert(cid >= 0);
    here.* = here.*.?.prv orelse token.die_like_c();
    const dst = here.* orelse token.die_like_c();
    const narrow = is_ptr(thr[@intCast(cid)].target, dst);
    _ = cursor.step(here); // back to "="
    if (!is_narrow(narrow)) return;
    if (!cursor.step(here)) return;
    const value = here.* orelse token.die_like_c();
    if (!cursor.of_type(value, "ident")) return;
    const after = value.nxt orelse token.die_like_c();
    if (cursor.matches(after, "?")) {
        here.* = after.nxt orelse token.die_like_c();
        const branch = here.* orelse token.die_like_c();
        if (!cursor.of_type(branch, "ident")) return;
    }
    const source = here.* orelse token.die_like_c();
    if (!is_wide(is_ptr(thr[@intCast(cid)].target, source))) return;
    // `x` is the *destination's* type word: the report names it and its line,
    // and the C required it to be declared no later than the destination.
    const word = narrow orelse token.die_like_c();
    if (word.lnr > dst.lnr) return;
    source.mark = 197;
    source.bound = dst;
    source.jmp = word;
}

/// `cwe197_report`: the two record classes, in token order.
fn cwe197_report() void {
    assert(abi.json_msg.len == 1024);
    assert(first_e == 0 or first_e == 1);
    var at = abi.prim;
    const opened = report.open_json(&at, marked);
    var assigned: c_int = 0;
    var casted: c_int = 0;
    while (at) |here| : (at = here.nxt) {
        if (here.mark == 1970) {
            casted += report_cast(here);
            here.mark = 0;
            continue;
        }
        if (here.mark != 197 or here.bound == null or here.jmp == null) continue;
        assigned += report_assignment(here);
        here.mark = 0;
        here.bound = null;
        here.jmp = null;
    }
    if (abi.no_display != 0) {
        if (assigned > 0) {
            _ = abi.fprintf(abi.stderr(), "cwe_197a: %d warnings: ", assigned);
            _ = abi.fprintf(abi.stderr(), "potential loss of information in assignment\n");
        }
        if (casted > 0) {
            _ = abi.fprintf(abi.stderr(), "cwe_197b: %d warnings: ", casted);
            _ = abi.fprintf(abi.stderr(), "potential loss of information in cast\n");
        }
    }
    report.close_json(opened);
}

/// One mark 1970; returns 1 when it counted as a warning.
fn report_cast(at: *abi.Prim) c_int {
    assert(@intFromPtr(at) != 0);
    assert(at.mark == 1970);
    if (abi.no_display != 0) return 1;
    _ = abi.sprintf(report.message(), "potential loss of information in cast of %s", //
        token.string(at.txt));
    if (abi.json_format != 0) {
        report.record("cwe_197b", at, &first_e);
        return 0;
    }
    // The C's line has no trailing newline; the next line runs into it.
    _ = abi.printf("%s:%d: cwe_197b, %s", at.fnm, at.lnr, report.message_const());
    return 0;
}

/// One mark 197; returns 1 when it counted as a warning.
fn report_assignment(at: *abi.Prim) c_int {
    assert(at.mark == 197);
    assert(at.bound != null and at.jmp != null);
    if (abi.no_display != 0) return 1;
    const dst = at.bound orelse token.die_like_c();
    const word = at.jmp orelse token.die_like_c();
    _ = abi.sprintf(report.message(), //
        "potential loss of information in assignment from '%s' to '%s' type: %s set at %s:%d", //
        token.string(at.txt), token.string(dst.txt), token.string(word.txt), //
        word.fnm, word.lnr);
    if (abi.json_format != 0) {
        report.record("cwe_197a", at, &first_e);
        return 0;
    }
    report.line("cwe_197a, ", at);
    return 0;
}

/// The JSON frame's predicate: a cast mark, or an assignment that carries both.
fn marked(at: *abi.Prim) bool {
    assert(abi.Ncore >= 1);
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(@intFromPtr(at) != 0);
    if (at.mark == 1970) return true;
    return at.mark == 197 and at.bound != null and at.jmp != null;
}
