// SPDX-License-Identifier: Apache-2.0

//! `cwe_170.c`: improper null termination (`strncpy` sizes).
//!
//! The rule remembers every `char name[constant]` declaration in the window —
//! without a `static` qualifier, so a `static char b[8]` counts too, as in the
//! C — together with its size and the block it was declared in, then checks
//! every `strncpy(dst, src, n)`:
//!
//!   * `n` is `sizeof(dst)` and the next token is not `-`: the copy can fill
//!     the buffer without a terminator, reported;
//!   * `n` is a constant at least as large as the declaration's size, found
//!     through the block-nesting table: reported.
//!
//! The nesting table is the C's `Curly[128]`, counted per core as the walk
//! meets `{`. The C indexed it with `mycur->curly + 1` and had no bound: a file
//! nesting more than 127 braces wrote past the array. The port states the bound
//! and panics by name instead of corrupting the neighbouring core's counters
//! (`docs/apps.md` records the measurement; no repository source reaches it).

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const cursor = @import("cursor.zig");
const pool = @import("pool.zig");
const ranges = @import("ranges.zig");
const report = @import("report.zig");
const token = @import("zibra_checkers").token;

/// The C's `TrackValues`: one `char name[size]` declaration.
const TrackValues = struct {
    t: ?*abi.Prim,
    /// The nesting level the size constant was written at (`Prim.curly`).
    n1: c_int,
    /// The block number: how many `{` the walk had counted at that level.
    n2: c_int,
    /// The declared size, `atoi` of the constant.
    val: c_int,
    nxt: ?*TrackValues,
};

/// The C's `ThreadLocal170`.
const ThreadLocal = struct {
    w_cnt: c_int,
    /// `{` seen per nesting level; `Curly[depth + 1]` numbers the block.
    curly: [128]c_int,
};

var thr: [pool.cores_max]ThreadLocal = @splat(.{ .w_cnt = 0, .curly = @splat(0) });
/// `first_e`: whether the program has printed no JSON record yet.
var first_e: c_int = 1;

/// `cwe170_0`: reset the per-core tables, scan every window, report.
pub fn cwe170_0() void {
    assert(abi.Ncore >= 1);
    assert(abi.Ncore <= pool.cores_max);
    pool.begin("cwe_170");
    @memset(thr[0..@intCast(abi.Ncore)], .{ .w_cnt = 0, .curly = @splat(0) });
    ranges.run_ranges(&cwe170_run);
    cwe170_report();
}

/// `cwe170_run`: one core's window.
fn cwe170_run(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    assert(arg != null);
    const index: *c_int = @ptrCast(@alignCast(arg.?));
    assert(index.* >= 0 and index.* < abi.Ncore);
    const window = ranges.window(index.*);
    cwe170_range(window.from, window.upto, index.*);
    return null;
}

/// `cwe170_range`: declarations first, then the `strncpy` calls in the same walk.
fn cwe170_range(from: ?*abi.Prim, upto: ?*abi.Prim, cid: c_int) void {
    assert(from == null or @intFromPtr(from.?) != 0);
    assert(cid >= 0 and cid < abi.Ncore);
    const limit = ranges.limit_of(upto);
    var strings: ?*TrackValues = null;
    var block: c_int = 0;
    var here = from;
    while (here != null and here.?.seq < limit.seq and cursor.step(&here)) {
        const at = here orelse return;
        if (cursor.matches(at, "{")) count_block(at, cid);
        if (cursor.matches(at, "char")) declaration(&here, cid, &strings, &block);
        if (!cursor.matches(here orelse token.die_like_c(), "strncpy")) continue;
        check_call(&here, cid, strings, block);
    }
}

/// `{`: one more block at this nesting level, in this core's table.
fn count_block(at: *abi.Prim, cid: c_int) void {
    assert(@intFromPtr(at) != 0);
    assert(cid >= 0);
    const index = @as(c_int, at.curly) + 1;
    // The C wrote past `Curly[127]` here; the port names the bound.
    if (index < 0 or index >= 128) {
        _ = abi.fprintf(abi.stderr(), "cwe_170: block nesting beyond %d levels\n", @as(c_int, 128));
        abi.exit(1);
    }
    thr[@intCast(cid)].curly[@intCast(index)] += 1;
}

/// `char name [ constant ]`: remember the size. The cursor is left where the C
/// left it — on the `[`, the constant or the token after it — because the walk
/// then tests the same token for `strncpy`.
fn declaration(here: *?*abi.Prim, cid: c_int, strings: *?*TrackValues, block: *c_int) void {
    assert(here.* != null);
    assert(cid >= 0);
    if (!cursor.step(here)) return;
    const name = here.* orelse token.die_like_c();
    if (!cursor.of_type(name, "ident")) return;
    if (!cursor.step(here)) return;
    if (!cursor.matches(here.* orelse token.die_like_c(), "[")) return;
    if (!cursor.step(here)) return;
    const size = here.* orelse token.die_like_c();
    if (!cursor.of_type(size, "const_int")) return;
    block.* = thr[@intCast(cid)].curly[@intCast(size.curly)];
    store_value(strings, name, size, block.*);
}

/// `store_var_vals`: insert by name, keeping equal names in first-seen order.
fn store_value(list: *?*TrackValues, name: *abi.Prim, size: *abi.Prim, block: c_int) void {
    assert(@intFromPtr(name) != 0);
    assert(@intFromPtr(size) != 0);
    const text = token.text_of(name);
    var previous: ?*TrackValues = null;
    var here = list.*;
    while (here) |entry| : ({
        previous = entry;
        here = entry.nxt;
    }) {
        const known = entry.t orelse return;
        if (std.mem.order(u8, text, token.text_of(known)) == .lt) break;
    }
    const node = pool.new(TrackValues);
    node.* = .{
        .t = name,
        .n1 = size.curly,
        .n2 = block,
        .val = abi.atoi(token.string(size.txt) orelse token.die_like_c()),
        .nxt = null,
    };
    if (previous) |before| {
        node.nxt = before.nxt;
        before.nxt = node;
    } else {
        node.nxt = list.*;
        list.* = node;
    }
}

/// `is_stored_value`: the declared size visible at this nesting and block.
fn stored_value(list: ?*TrackValues, dst: *abi.Prim, level: c_int, block: c_int) c_int {
    assert(@intFromPtr(dst) != 0);
    assert(level >= 0);
    var here = list;
    while (here) |entry| : (here = entry.nxt) {
        const known = entry.t orelse return 0;
        const order = std.mem.order(u8, token.text_of(dst), token.text_of(known));
        if (order == .eq and visible(entry, level, block) and same_file(known, dst)) {
            return entry.val;
        }
        if (order == .lt) return 0;
    }
    return 0;
}

/// The C's `p->n1 < n1 || (p->n1 == n1 && p->n2 == n2)`: an outer declaration
/// is visible inside, one in a sibling block is not.
fn visible(entry: *const TrackValues, level: c_int, block: c_int) bool {
    assert(@sizeOf(TrackValues) > 0);
    assert(@intFromPtr(entry) != 0);
    if (entry.n1 < level) return true;
    return entry.n1 == level and entry.n2 == block;
}

/// `strcmp(a->fnm, b->fnm) == 0`, with the C's crash on a missing name.
fn same_file(left: *abi.Prim, right: *abi.Prim) bool {
    assert(@intFromPtr(left) != 0);
    assert(@intFromPtr(right) != 0);
    const l = left.fnm orelse token.die_like_c();
    const r = right.fnm orelse token.die_like_c();
    return abi.strcmp(@ptrCast(l), @ptrCast(r)) == 0;
}

/// `strncpy(dst, src, size)`: the two shapes the C reports.
fn check_call(here: *?*abi.Prim, cid: c_int, strings: ?*TrackValues, block: c_int) void {
    assert(cid >= 0);
    assert(here.* != null);
    _ = cursor.step(here); // "("
    _ = cursor.step(here); // dst
    const dst = here.* orelse token.die_like_c();
    if (!cursor.of_type(dst, "ident")) return;
    cursor.skip_to(here, ",");
    _ = cursor.step(here); // source
    cursor.skip_to(here, ",");
    _ = cursor.step(here); // the size argument
    const size = here.* orelse token.die_like_c();
    if (cursor.matches(size, "sizeof")) {
        sizeof_form(here, dst);
        return;
    }
    if (!cursor.of_type(size, "const_int")) return;
    const declared = stored_value(strings, dst, size.curly, block);
    if (declared <= 0) return;
    const asked = abi.atoi(token.string(size.txt) orelse token.die_like_c());
    if (declared > asked) return;
    size.mark = 170;
    size.bound = dst;
}

/// `strncpy(dst, src, sizeof(dst) …)`: reported unless a `- 1` follows.
fn sizeof_form(here: *?*abi.Prim, dst: *abi.Prim) void {
    assert(here.* != null);
    assert(@intFromPtr(dst) != 0);
    _ = cursor.step(here); // "("
    _ = cursor.step(here); // the type or variable
    const inner = here.* orelse token.die_like_c();
    if (!cursor.of_type(inner, "ident")) return;
    if (!std.mem.eql(u8, token.text_of(inner), token.text_of(dst))) return;
    _ = cursor.step(here); // the ")"
    cursor.skip_to(here, ")");
    if (!cursor.step(here)) return;
    const after = here.* orelse token.die_like_c();
    if (cursor.matches(after, "-")) return;
    after.mark = 170;
    after.bound = dst;
}

/// `cwe170_report`: one line per mark 170 that carries a destination.
fn cwe170_report() void {
    assert(abi.json_msg.len == 1024);
    assert(first_e == 0 or first_e == 1);
    var at = abi.prim;
    const opened = report.open_json(&at, marked);
    var count: c_int = 0;
    while (at) |here| : (at = here.nxt) {
        if (here.mark != 170 or here.bound == null) continue;
        if (abi.no_display != 0) {
            count += 1;
        } else {
            const dst = here.bound orelse token.die_like_c();
            _ = abi.sprintf(report.message(), "'%s' in strncpy may not be null terminated", //
                token.string(dst.txt));
            if (abi.json_format != 0) {
                report.record("cwe_170", here, &first_e);
            } else {
                report.line("cwe_170: ", here);
            }
        }
        here.mark = 0;
        here.bound = null;
    }
    if (abi.no_display != 0 and count > 0) {
        _ = abi.fprintf(abi.stderr(), "cwe_170: %d warnings: destination in strncpy ", count);
        _ = abi.fprintf(abi.stderr(), "may not be null terminated\n");
    }
    report.close_json(opened);
}

/// The JSON frame's predicate: a mark that carries its destination.
fn marked(at: *abi.Prim) bool {
    assert(abi.Ncore >= 1);
    assert(@offsetOf(abi.Prim, "seq") == 28);
    assert(@intFromPtr(at) != 0);
    return at.mark == 170 and at.bound != null;
}
