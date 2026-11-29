// SPDX-License-Identifier: Apache-2.0

//! `convert2string` and `derive_string`: turning a list of expressions into
//! the index string an associative array is keyed by.
//!
//! `derive_string` walks a comma tree. A leaf is evaluated and converted (a
//! value through `val2str`, a token reference through its `seq`); an inner
//! node joins its two halves as `"<left>,<right>"`. The C walks the right
//! child first and then the left, and the join order decides the string, so
//! the order is reproduced exactly.
//!
//! The C recursion is an explicit bounded machine here: a program's comma list
//! is as long as its source, and the C stack was the only bound. Two stacks
//! hold the pending nodes and the strings produced so far; each is
//! `2 * tree_depth_max` frames deep, far past any index expression the lexer
//! can produce from a 2048-byte line, and exhaustion is a named panic.
//!
//! `derive_string`'s fourth argument is a caller buffer: `rm_aname_el` passes a
//! 512-byte per-worker scratch string and the leaf writes its text there
//! instead of allocating, which is the C's way of not leaking an index string
//! in a loop that runs once per token. That contract is kept byte for byte:
//! below `SZ_STATS` the caller's buffer is written, otherwise a new string is
//! allocated and the caller's buffer is left alone.

const std = @import("std");
const assert = std.debug.assert;
const context = @import("zibra_parse").context;
const walk = @import("walk.zig");
const externs = @import("externs.zig");
const state = @import("state.zig");
const value = @import("value.zig");
const guard = @import("guard.zig");
const program = @import("program.zig");
const debug = @import("debug.zig");

const Rtype = context.Rtype;
const Lextok = context.Lexptr;
const Prim = context.Prim;

/// `SZ_STATS` from `cobra_array.h`: the largest index the caller's scratch
/// buffer can hold.
pub const stats_max: usize = 512;

const Frame = struct {
    node: Lextok,
    stage: u8,
};

const Frames = walk.stack(Frame);
const Strings = walk.stack([*c]u8);

comptime {
    assert(stats_max == 512);
    assert(walk.frames_max > 0);
}

/// C `convert2string`: the string form of one index expression. A token
/// reference becomes the number of its `seq`, a value goes through `val2str`,
/// and a stop or an unknown type is an error that stops the program.
pub fn convert2string(ref_p: [*c][*c]Prim, q: Lextok, rv: [*c]Rtype, ix: c_int) void {
    guard.c_assert(q != null and q.*.typ != ',', "q->typ != ','", 3820, "convert2string");
    assert(q.*.typ != ',');
    program.eval_prog(ref_p, q, rv, ix);
    switch (rv.*.rtyp) {
        context.STR => return,
        context.PTR => {
            rv.*.val = @floatFromInt(rv.*.ptr.*.seq);
            rv.*.rtyp = context.VAL;
            value.val2str(rv, ix);
            return;
        },
        context.VAL => {
            value.val2str(rv, ix);
            return;
        },
        else => {
            _ = externs.fprintf(
                externs.stderr(),
                "line %d: error: unexpected type of index (%d)\n",
                q.*.lnr,
                rv.*.rtyp,
            );
            assert(ix >= 0 and ix < externs.Ncore);
            guard.stop(ix);
            rv.*.s = @constCast("?");
        },
    }
    rv.*.rtyp = context.STR;
    assert(rv.*.rtyp == context.STR);
}

/// C `derive_string`: the comma-joined index key of `q`, allocated in the
/// worker's heap unless a scratch buffer was supplied and fits.
pub export fn derive_string(
    ref_p: [*c][*c]Prim,
    q: Lextok,
    ix: c_int,
    usethis: [*c]const u8,
) [*c]u8 {
    assert(q != null);
    assert(ix >= 0);
    var pending = Frames.begin();
    defer pending.finish();
    var produced = Strings.begin();
    defer produced.finish();
    pending.push(.{ .node = q, .stage = 0 });
    while (pending.pop()) |frame| {
        switch (frame.stage) {
            0 => {
                if (frame.node.*.typ != ',') {
                    produced.push(leaf(ref_p, frame.node, ix, usethis));
                } else {
                    pending.push(.{ .node = frame.node, .stage = 1 });
                    pending.push(.{ .node = frame.node.*.rgt, .stage = 0 });
                }
            },
            1 => {
                pending.push(.{ .node = frame.node, .stage = 2 });
                pending.push(.{ .node = frame.node.*.lft, .stage = 0 });
            },
            else => {
                const left = produced.pop() orelse @panic("eval: derive_string lost its data");
                const right = produced.pop() orelse @panic("eval: derive_string lost its data");
                produced.push(join(ref_p, left, right, ix));
            },
        }
    }
    const result = produced.pop() orelse @panic("eval: derive_string produced nothing");
    assert(produced.pop() == null);
    assert(result != null);
    return result;
}

/// One leaf of the comma tree: evaluate it, convert, and copy the text into
/// the caller's scratch buffer when it fits.
fn leaf(ref_p: [*c][*c]Prim, node: Lextok, ix: c_int, usethis: [*c]const u8) [*c]u8 {
    assert(node != null);
    assert(node.*.typ != ',');
    var tmp: Rtype = std.mem.zeroes(Rtype);
    convert2string(ref_p, node, &tmp, ix);
    var out: [*c]u8 = undefined;
    if (usethis != null and externs.strlen(tmp.s) < stats_max) {
        out = @constCast(usethis);
    } else if (tmp.rtyp == context.VAL) {
        // `val2str` allocated exactly this string; reuse it.
        out = tmp.s;
    } else {
        out = state.bytes(externs.strlen(tmp.s) + 1, ix, 137); // derive_string 1
    }
    _ = externs.strcpy(out, tmp.s);
    assert(externs.strlen(out) == externs.strlen(tmp.s));
    return out;
}

/// Joins the two halves of a comma node, right after left.
fn join(ref_p: [*c][*c]Prim, left: [*c]const u8, right: [*c]const u8, ix: c_int) [*c]u8 {
    assert(left != null);
    assert(right != null);
    if (externs.strlen(left) == 0) {
        _ = externs.printf(
            "%s:%d: OH NO!!, unexpected error\n",
            ref_p.*.*.fnm,
            ref_p.*.*.lnr,
        );
    }
    const n = externs.strlen(left) + externs.strlen(right) + 2;
    const out = state.bytes(n, ix, 138); // derive_string 2
    _ = externs.snprintf(out, n, "%s,%s", left, right);
    assert(out[0] != 0);
    return out;
}
