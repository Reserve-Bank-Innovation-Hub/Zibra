// SPDX-License-Identifier: Apache-2.0

//! Every C symbol the hand-written evaluator calls, declared once.
//!
//! The evaluator is C `cobra_prog.c` lines 3207–8685. Its callees are the C
//! library (formatted output, C string primitives, `atof`, POSIX file calls),
//! the engine's own exported entry points (`emalloc`, `show_error`, the array
//! unit, the pattern engine) and the data definitions that the generated copy
//! still owns (`key`-adjacent tables, `track_fd`, the option globals).
//!
//! The declarations are copied from the translator's own output for the same
//! unit, so the types are the ones the pinned C compiled against. They are
//! declarations only — nothing here defines a symbol — and the signatures are
//! what make a wrong call a compile error instead of a silent ABI break.
//!
//! `regex_t` is sized for glibc's `struct re_pattern_buffer`; the compile-time
//! size check below turns a platform change into a build failure rather than a
//! heap overrun in `prog_regstart`.

const std = @import("std");
const assert = std.debug.assert;
const context = @import("zibra_parse").context;
const c_stdio = @import("zibra_compat").stdio;

pub const FILE = context.File;
pub const Prim = context.Prim;
pub const Lextok = context.Lexptr;
pub const Node = context.Lextok;
pub const Rtype = context.Rtype;
pub const Named = context.Named;
pub const REX = context.REX;

/// glibc `regex_t`: `struct re_pattern_buffer`.
pub const regex_t = extern struct {
    re_nsub: usize,
    buffer: ?*anyopaque,
    padding: [4]?*anyopaque,
    nsub2: usize,
    padding2: u8,
};

pub const REG_EXTENDED: c_int = 1;
pub const REG_NOSUB: c_int = 8;

comptime {
    assert(@sizeOf(regex_t) == 64);
    assert(@offsetOf(regex_t, "nsub2") == 48);
}

// --- C library ------------------------------------------------------------

/// The C `stdout`, through the compat seam.
pub fn stdout() ?*FILE {
    return @ptrCast(c_stdio.stdout());
}
/// The C `stderr`, through the compat seam.
pub fn stderr() ?*FILE {
    return @ptrCast(c_stdio.stderr());
}

pub extern fn printf(format: [*c]const u8, ...) c_int;
pub extern fn fprintf(stream: ?*FILE, format: [*c]const u8, ...) c_int;
pub extern fn sprintf(buffer: [*c]u8, format: [*c]const u8, ...) c_int;
pub extern fn snprintf(buffer: [*c]u8, size: usize, format: [*c]const u8, ...) c_int;
pub extern fn fflush(stream: ?*FILE) c_int;
pub extern fn fopen(name: [*c]const u8, mode: [*c]const u8) ?*FILE;
pub extern fn fclose(stream: ?*FILE) c_int;
pub extern fn set_ranges(from: [*c]Prim, upto: [*c]Prim, pad: c_int) void;
pub extern fn fgets(buffer: [*c]u8, size: c_int, stream: ?*FILE) [*c]u8;
pub extern fn perror(text: [*c]const u8) void;
pub extern fn unlink(name: [*c]const u8) c_int;
pub extern fn system(command: [*c]const u8) c_int;
pub extern fn sleep(seconds: c_uint) c_uint;
pub extern fn exit(status: c_int) noreturn;

pub extern fn memcpy(dst: ?*anyopaque, src: ?*const anyopaque, n: usize) ?*anyopaque;
pub extern fn memset(dst: ?*anyopaque, byte: c_int, n: usize) ?*anyopaque;
pub extern fn strcpy(dst: [*c]u8, src: [*c]const u8) [*c]u8;
pub extern fn strcat(dst: [*c]u8, src: [*c]const u8) [*c]u8;
pub extern fn strncpy(dst: [*c]u8, src: [*c]const u8, n: usize) [*c]u8;
pub extern fn strcmp(a: [*c]const u8, b: [*c]const u8) c_int;
pub extern fn strncmp(a: [*c]const u8, b: [*c]const u8, n: usize) c_int;
pub extern fn strstr(haystack: [*c]const u8, needle: [*c]const u8) [*c]u8;
pub extern fn strchr(text: [*c]const u8, ch: c_int) [*c]u8;
pub extern fn strlen(text: [*c]const u8) usize;

pub extern fn atoi(text: [*c]const u8) c_int;
pub extern fn atof(text: [*c]const u8) f64;
pub extern fn isdigit(ch: c_int) c_int;
pub extern fn isprint(ch: c_int) c_int;
pub extern fn tolower(ch: c_int) c_int;
pub extern fn pow(base: f64, exponent: f64) f64;
pub extern fn round(value: f64) f64;

pub extern fn regcomp(regex: [*c]regex_t, pattern: [*c]const u8, flags: c_int) c_int;
pub extern fn regexec(
    regex: [*c]const regex_t,
    text: [*c]const u8,
    nmatch: usize,
    matches: ?*anyopaque,
    flags: c_int,
) c_int;
pub extern fn regerror(code: c_int, regex: [*c]const regex_t, buffer: [*c]u8, n: usize) usize;

// --- The engine's own exported entry points -------------------------------

pub extern fn emalloc(size: usize, caller: c_int) ?*anyopaque;
pub extern fn hmalloc(size: usize, ix: c_int, caller: c_int) [*c]usize;
pub extern fn efree(ptr: ?*anyopaque) void;

pub extern fn show_error(stream: ?*FILE, lnr: c_int) void;
pub extern fn show_line(
    stream: ?*FILE,
    fnm: [*c]const u8,
    from_line: c_int,
    upto_line: c_int,
    with_nr: c_int,
    pad: c_int,
) void;
pub extern fn lock_print(ix: c_int) void;
pub extern fn unlock_print(ix: c_int) void;
pub extern fn lock_other(ix: c_int) void;
pub extern fn unlock_other(ix: c_int) void;
pub extern fn do_lock(ix: c_int, caller: c_int) void;
pub extern fn do_unlock(ix: c_int, caller: c_int) void;

pub extern fn add_pattern(
    name: [*c]const u8,
    where: [*c]const u8,
    from: [*c]Prim,
    upto: [*c]Prim,
    ix: c_int,
) void;
pub extern fn del_pattern(name: [*c]const u8, from: [*c]Prim, upto: [*c]Prim, ix: c_int) void;
pub extern fn cp_pset(name: [*c]u8, constraint: [*c]Node, ix: c_int) [*c]Prim;
pub extern fn is_pset(name: [*c]const u8) c_int;
pub extern fn setexists(name: [*c]const u8) c_int;
pub extern fn fct_which(p: [*c]const Prim) [*c]u8;
pub extern fn evaluate(
    p: [*c]const Prim,
    tree: [*c]const context.Lextok,
    type_override: c_int,
    depth: c_int,
) c_int;
pub extern fn do_split(
    text: [*c]u8,
    target: [*c]const u8,
    separator: [*c]const u8,
    rv: [*c]Rtype,
    ix: c_int,
) c_int;

pub extern fn array_ix(name: [*c]const u8, index: c_int, ix: c_int) [*c]u8;
pub extern fn array_sz(name: [*c]const u8, ix: c_int) c_int;
pub extern fn array_sum_el(name: [*c]const u8, element: [*c]const u8) c_int;
pub extern fn array_unify(node: [*c]Node, ix: c_int) void;
pub extern fn eval_aname(
    ref_p: [*c][*c]Prim,
    q: [*c]Node,
    value: [*c]Rtype,
    ix: c_int,
) void;
pub extern fn set_aname(
    q: [*c]const context.Lextok,
    index: [*c]Rtype,
    rv: [*c]Rtype,
    ix: c_int,
) void;
pub extern fn rm_aname(name: [*c]const u8, one: c_int, ix: c_int) void;
pub extern fn rm_aname_el(ref_p: [*c][*c]Prim, q: [*c]Node, ix: c_int) void;
pub extern fn incr_aname_el(
    p: [*c]Node,
    string: [*c]Rtype,
    operator: c_int,
    rv: [*c]Rtype,
    ix: c_int,
) c_int;
pub extern fn is_aname(name: [*c]const u8, ix: c_int) c_int;
pub extern fn new_array(name: [*c]u8, ix: c_int) void;

pub extern fn clear_range(context_ptr: ?*anyopaque) ?*anyopaque;
pub extern fn fct_defs_range(context_ptr: ?*anyopaque) ?*anyopaque;
pub extern fn nr_marks_range(context_ptr: ?*anyopaque) ?*anyopaque;
pub extern fn restore_range(context_ptr: ?*anyopaque) ?*anyopaque;
pub extern fn save_range(context_ptr: ?*anyopaque) ?*anyopaque;

pub extern fn top(name: [*c]const u8, ix: c_int) [*c]Prim;
pub extern fn bot(name: [*c]const u8, ix: c_int) [*c]Prim;
pub extern fn obtain_el(ix: c_int) [*c]Prim;
pub extern fn release_el(p: [*c]Prim, ix: c_int) void;
pub extern fn pop_top(name: [*c]const u8, ix: c_int) void;
pub extern fn pop_bot(name: [*c]const u8, ix: c_int) void;
pub extern fn unlist(name: [*c]const u8, ix: c_int) void;
pub extern fn llength(name: [*c]const u8, ix: c_int) c_int;
pub extern fn add_top(name: [*c]const u8, p: [*c]Prim, ix: c_int) void;
pub extern fn add_bot(name: [*c]const u8, p: [*c]Prim, ix: c_int) void;

// --- Data the generated copy still defines --------------------------------

pub extern var Ncore: c_int;
pub extern var verbose: c_int;
pub extern var preserve: c_int;
pub extern var showprog: c_int;
pub extern var stream: c_int;
pub extern var stream_override: c_int;
pub extern var json_format: c_int;
pub extern var unnumbered: c_int;
pub extern var no_display: c_int;
pub extern var inverse: c_int;
pub extern var inside_range: c_int;
pub extern var and_mode: c_int;
pub extern var top_only: c_int;
pub extern var top_up: c_int;
pub extern var global_n: c_int;
pub extern var global_t: [*c]u8;
pub extern var track_fd: ?*FILE;
pub extern var prim: [*c]Prim;
pub extern var plst: [*c]Prim;
pub extern var tokrange: [*c]context.TokRange;
pub extern var flist: ?*anyopaque;
pub extern var CobraDot: [64]u8;
pub extern var FsmDot: [64]u8;
pub extern var ShowDot: [128]u8;
pub extern var ShowFsm: [128]u8;

/// `key[]`/`ops[]` live in the hand-written lexer tables; the debug printers
/// read them from there. This alias keeps the call sites short.
pub const token_tables = @import("zibra_parse").lexer_tables;
