// SPDX-License-Identifier: Apache-2.0

//! The parser's variable and label tables.
//!
//! `cobra_prog.y` keeps one hash chain per worker in `v_names[ix]`, with a
//! free list in `v_free[ix]`. The same chain is used by the parser (to create
//! loop variables and labels) and by the evaluator (to read and write values).
//! This module owns the table, the hash functions and the scope rules; the
//! value operations live in `eval/vars.zig`.
//!
//! The C source is `cobra_prog.y` lines 618-677 (hash) and 5618-5798 (table).

const std = @import("std");
const assert = std.debug.assert;
const context = @import("context.zig");
const c = context;
const blocks = @import("blocks.zig");
const c_stdio = @import("zibra_compat").stdio;

pub const Var_nm = c.Var_nm;
pub const Prim = c.Prim;

/// `NONE` and `ISVAR` from the grammar's prelude.
pub const NONE: c_int = -9;
pub const ISVAR: c_int = -7;

extern var Ncore: c_int;
extern var verbose: c_int;
extern fn emalloc(size: usize, caller: c_int) ?*anyopaque;
extern fn hmalloc(size: usize, ix: c_int, caller: c_int) ?*anyopaque;
extern fn printf(format: [*c]const u8, ...) c_int;
extern fn fprintf(stream: ?*anyopaque, format: [*c]const u8, ...) c_int;
extern fn strcmp(a: [*c]const u8, b: [*c]const u8) c_int;
extern fn snprintf(buf: [*c]u8, size: usize, format: [*c]const u8, ...) c_int;
extern fn ini_arrays() void;
extern fn ini_lists() void;
extern fn prepopulate(k: c_int, ix: c_int) void;
extern var p_debug: c_int;

/// C `char` is signed on this target; the hash mixes the signed byte.
inline fn signed_byte(byte: u8) i8 {
    return @bitCast(byte);
}

fn mix(h: u64, byte: u8) u64 {
    const shifted = (h << 7) ^ (h >> 57);
    const addend: u64 = @bitCast(@as(i64, signed_byte(byte)));
    return h ^ (shifted +% addend);
}

/// C `hash2`: cumulative-free hash of one name.
pub export fn hash2(s: [*c]const u8) c_ulong {
    assert(s != null);
    if (@sizeOf(c_ulong) == 8) {
        var h: u64 = @bitCast(@as(i64, 0x88888EEF) ^ (@as(i64, 0x88888EEF) << 31));
        const t: u8 = s[0];
        var p: [*c]const u8 = s + 1;
        while (p[0] != 0) : (p += 1) {
            h = mix(h, p[0]);
        }
        const tail: u64 = @bitCast(@as(i64, signed_byte(t)));
        return @bitCast(((h << 7) ^ (h >> 57)) ^ tail);
    } else {
        var h: c_ulong = 0x88888EEF;
        const t: u8 = s[0];
        var p: [*c]const u8 = s + 1;
        while (p[0] != 0) : (p += 1) {
            const shifted = (h << 8) ^ (h >> 24);
            const addend: c_ulong = @bitCast(@as(c_long, signed_byte(p[0])));
            h ^= shifted +% addend;
        }
        const tail: c_ulong = @bitCast(@as(c_long, signed_byte(t)));
        return ((h << 7) ^ (h >> 25)) ^ tail;
    }
}

/// C's `static Var_nm dummy` in `check_var`. A module-level record keeps the
/// returned pointer valid after the call, exactly as the C static does.
var check_var_dummy: Var_nm = std.mem.zeroes(Var_nm);

/// C `check_var`: find the binding for `s` in the worker's chain. A global
/// binding (`cdepth == 0`) is returned as the fallback when no local exists.
pub export fn check_var(s: [*c]const u8, ix: c_int) [*c]Var_nm {
    assert(s != null);
    assert(ix >= 0 and ix < Ncore);
    const h2 = hash2(s);
    var g: [*c]Var_nm = &check_var_dummy;
    var n: [*c]Var_nm = c.v_names[@intCast(ix)];
    while (n != null) : (n = n.*.nxt) {
        if (n.*.h2 > h2) break;
        if (n.*.h2 == h2 and strcmp(n.*.nm, s) == 0) {
            if (n.*.cdepth == c.Cdepth[@intCast(ix)]) return n;
            if (n.*.cdepth == 0) g = n;
        }
    }
    return g;
}

/// C `mk_var`: create or reuse a binding at the current depth.
pub export fn mk_var(s: [*c]const u8, t: c_int, ix: c_int) [*c]Var_nm {
    assert(s != null);
    assert(ix >= 0 and ix < Ncore);
    const h2 = hash2(s);
    var g: [*c]Var_nm = null;
    var lastn: [*c]Var_nm = null;
    var n: [*c]Var_nm = c.v_names[@intCast(ix)];
    while (n != null) : (n = n.*.nxt) {
        if (n.*.h2 > h2) break;
        if (n.*.h2 == h2 and strcmp(n.*.nm, s) == 0) {
            if (n.*.cdepth == c.Cdepth[@intCast(ix)]) return n;
            if (n.*.cdepth == 0) g = n;
        }
        lastn = n;
    }
    if (g != null) return g;
    if (c.v_free[@intCast(ix)] != null) {
        n = c.v_free[@intCast(ix)];
        n.*.rtyp = 0;
        n.*.v = 0;
        c.v_free[@intCast(ix)] = c.v_free[@intCast(ix)].*.nxt;
        if (n.*.pm == null or n.*.pm.*.seq != ISVAR) {
            n.*.pm = alloc_prim(ix, 142);
        }
    } else {
        n = alloc_var(ix, 143);
        n.*.pm = alloc_prim(ix, 143);
    }
    n.*.pm.*.fnm = @ptrCast(@constCast(""));
    n.*.pm.*.txt = @ptrCast(@constCast(""));
    n.*.pm.*.typ = @ptrCast(@constCast(""));
    n.*.pm.*.len = 0;
    n.*.pm.*.seq = ISVAR;
    n.*.nm = s;
    n.*.h2 = h2;
    n.*.rtyp = @bitCast(t);
    n.*.s = @ptrCast(@constCast(""));
    n.*.cdepth = c.Cdepth[@intCast(ix)];
    if (lastn != null) {
        n.*.nxt = lastn.*.nxt;
        lastn.*.nxt = n;
    } else {
        n.*.nxt = c.v_names[@intCast(ix)];
        c.v_names[@intCast(ix)] = n;
    }
    return n;
}

fn alloc_prim(ix: c_int, caller: c_int) [*c]Prim {
    const raw = hmalloc(@sizeOf(Prim), ix, caller) orelse @panic("parse: out of memory");
    const p: [*c]Prim = @ptrCast(@alignCast(raw));
    p.* = std.mem.zeroes(Prim);
    return p;
}

fn alloc_var(ix: c_int, caller: c_int) [*c]Var_nm {
    const raw = hmalloc(@sizeOf(Var_nm), ix, caller) orelse @panic("parse: out of memory");
    const n: [*c]Var_nm = @ptrCast(@alignCast(raw));
    n.* = std.mem.zeroes(Var_nm);
    return n;
}

/// C `rm_var`: drop one binding (`one`) or every binding deeper than the
/// current depth (`!one`).
pub export fn rm_var(s: [*c]const u8, one: c_int, ix: c_int) void {
    assert(s != null);
    assert(ix >= 0 and ix < Ncore);
    const h2 = hash2(s);
    var lst: [*c]Var_nm = null;
    var n: [*c]Var_nm = c.v_names[@intCast(ix)];
    while (n != null) {
        const nxt = n.*.nxt;
        if (one != 0 and n.*.h2 > h2) break;
        if ((one != 0 and n.*.h2 == h2 and strcmp(n.*.nm, s) == 0 and
            n.*.cdepth == c.Cdepth[@intCast(ix)]) or
            (one == 0 and n.*.cdepth > c.Cdepth[@intCast(ix)]))
        {
            if (lst != null) {
                lst.*.nxt = nxt;
            } else {
                c.v_names[@intCast(ix)] = nxt;
            }
            n.*.nxt = c.v_free[@intCast(ix)];
            c.v_free[@intCast(ix)] = n;
        } else {
            lst = n;
        }
        n = nxt;
    }
}

/// C `ini_vars`: allocate the per-worker tables once, and refresh the
/// thread-local copies when the worker count grows. The C keeps `vmax` and
/// `nmax` as function statics; they are module vars here for the same reason.
var vmax: c_int = 0;
var nmax: c_int = 0;

pub export fn ini_vars() void {
    if (Ncore > vmax) {
        vmax = Ncore;
        c.v_names = null;
        c.cstack = null;
        c.Cdepth = null;
        c.t_stop = null;
    }
    if (c.v_names == null) {
        c.v_names = alloc_ptr_array(84);
        c.v_free = alloc_ptr_array(84);
    }
    if (c.cstack == null) {
        c.cstack = alloc_cstack_array(84);
        c.c_free = alloc_cstack_array(84);
    }
    if (c.Cdepth == null) {
        c.Cdepth = alloc_int_array(84);
    }
    if (c.has_lock == null) {
        c.has_lock = alloc_int_array(84);
    }
    if (c.t_stop == null) {
        c.t_stop = alloc_int_array(84);
    }
    if (c.sep == null or nmax < Ncore + 1) {
        nmax = Ncore + 1;
        c.my_tree = alloc_lexptr_array(84);
        c.sep = alloc_sep_array(84);
        var i: c_int = 0;
        while (i <= Ncore) : (i += 1) {
            c.sep[@intCast(i)].Nest = c.nest;
            c.sep[@intCast(i)].T_stop = c.t_stop[@intCast(i)];
        }
    }
    var i: c_int = 0;
    while (i <= Ncore) : (i += 1) {
        c.sep[@intCast(i)].Verbose = verbose;
        c.sep[@intCast(i)].P_debug = p_debug;
    }
    ini_arrays();
    ini_lists();
}

fn alloc_ptr_array(caller: c_int) [*c][*c]Var_nm {
    const raw = emalloc(@as(usize, @intCast(Ncore + 1)) * @sizeOf([*c]Var_nm), caller) orelse
        @panic("parse: out of memory");
    const p: [*c][*c]Var_nm = @ptrCast(@alignCast(raw));
    return p;
}

fn alloc_cstack_array(caller: c_int) [*c][*c]c.Cstack {
    const raw = emalloc(@as(usize, @intCast(Ncore + 1)) * @sizeOf([*c]c.Cstack), caller) orelse
        @panic("parse: out of memory");
    const p: [*c][*c]c.Cstack = @ptrCast(@alignCast(raw));
    return p;
}

fn alloc_int_array(caller: c_int) [*c]c_int {
    const raw = emalloc(@as(usize, @intCast(Ncore + 1)) * @sizeOf(c_int), caller) orelse
        @panic("parse: out of memory");
    const p: [*c]c_int = @ptrCast(@alignCast(raw));
    return p;
}

fn alloc_lexptr_array(caller: c_int) [*c][*c]c.Lextok {
    const raw = emalloc(@as(usize, @intCast(Ncore + 1)) * @sizeOf([*c]c.Lexptr), caller) orelse
        @panic("parse: out of memory");
    const p: [*c][*c]c.Lextok = @ptrCast(@alignCast(raw));
    return p;
}

fn alloc_sep_array(caller: c_int) [*c]c.Separate {
    const raw = emalloc(@as(usize, @intCast(Ncore + 1)) * @sizeOf(c.Separate), caller) orelse
        @panic("parse: out of memory");
    const p: [*c]c.Separate = @ptrCast(@alignCast(raw));
    return p;
}

/// C `mk_varpool`: pre-fill the free lists so the evaluator does not allocate.
pub export fn mk_varpool() void {
    var i: c_int = 0;
    while (i < Ncore) : (i += 1) {
        var k: c_int = c.v_cnt;
        var n: [*c]Var_nm = c.v_free[@intCast(i)];
        while (n != null) : (n = n.*.nxt) {
            k -= 1;
        }
        while (k >= 0) : (k -= 1) {
            const raw = emalloc(@sizeOf(Var_nm), 85) orelse @panic("parse: out of memory");
            const fresh: [*c]Var_nm = @ptrCast(@alignCast(raw));
            fresh.* = std.mem.zeroes(Var_nm);
            fresh.*.pm = &c.none;
            c.none.seq = NONE;
            fresh.*.nxt = c.v_free[@intCast(i)];
            c.v_free[@intCast(i)] = fresh;
        }
        prepopulate(c.a_cnt, i);
    }
}

/// C `ini_blocks`: allocate the block tables, recover any block a previous
/// run leaked, and pre-fill `n_blocks + 2` blocks per worker so `push_context`
/// does not allocate during the walk.
///
/// `maxb` is the C's function static: when a rule sets `ncore` larger than the
/// previous program, the tables are reallocated for the new width (the old
/// arrays leak, as they do in the C). When the width did not grow, every
/// context a previous program left on a worker's stack is popped, freed and
/// reported; the C prints `recover block N` for each and that line is part of
/// the observable output.
pub export fn ini_blocks() void {
    if (c.block == null or Ncore > maxb) {
        c.block = alloc_block_array(86);
        c.b_free = alloc_block_array(86);
        if (Ncore > maxb) maxb = Ncore;
    } else {
        var i: c_int = 0;
        while (i < Ncore) : (i += 1) {
            while (true) {
                const b = blocks.pop_context(i, 5);
                if (b == null) break;
                blocks.bfree(b, i);
                _ = printf("recover block %d\n", i);
            }
        }
    }
    var i: c_int = 0;
    while (i < Ncore) : (i += 1) {
        var have_blocks: c_int = 0;
        var b: [*c]c.Block = c.b_free[@intCast(i)];
        while (b != null) : (b = b.*.nxt) have_blocks += 1;
        while (have_blocks < c.n_blocks + 2) : (have_blocks += 1) {
            const raw = emalloc(@sizeOf(c.Block), 87) orelse @panic("parse: out of memory");
            const fresh: [*c]c.Block = @ptrCast(@alignCast(raw));
            fresh.* = std.mem.zeroes(c.Block);
            blocks.bfree(fresh, i);
        }
    }
}

/// The C `static int maxb` of `ini_blocks`.
var maxb: c_int = 0;

fn alloc_block_array(caller: c_int) [*c][*c]c.Block {
    const raw = emalloc(@as(usize, @intCast(Ncore + 1)) * @sizeOf([*c]c.Block), caller) orelse
        @panic("parse: out of memory");
    const p: [*c][*c]c.Block = @ptrCast(@alignCast(raw));
    return p;
}
