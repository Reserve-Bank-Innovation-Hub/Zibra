// SPDX-License-Identifier: Apache-2.0

//! The value and field model shared by the evaluator modules.
//!
//! `cobra_eval.c` is the expression evaluator used for pattern constraints and
//! the `with`/`eval` command.  Its values are plain C `int`s; the tree it walks
//! is the `Lextok` record owned by `pattern/abi.zig`, and the token it inspects
//! is the `Prim` record.  This module is the single declaration point for those
//! ABI aliases, the token and field numbers, and the C surface the evaluator
//! calls.  Nothing here computes an expression: it is the vocabulary the
//! operator and evaluation modules share, so the token numbers and the C
//! calling conventions exist exactly once.
//!
//! The token numbers are Bison's for `cobra_eval.y`; the field numbers are the
//! `enum` from the same file.  They are data, not control flow, because a
//! dotted field name is looked up by value in `field_type`.
//!
//! The extern surface is the C ABI: the evaluator only ever borrows these
//! pointers for the duration of one call, and every string is NUL-terminated and
//! owned by the engine.  `emalloc` is the engine heap; it never returns null
//! (it exits on exhaustion), so the branch below is a checked precondition.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("zibra_pattern").abi;
const c_stdio = @import("zibra_compat").stdio;

pub const Prim = abi.prim;
pub const Lextok = abi.lextok;

/// `cobra_eval.y` token numbers, unchanged so the parser and the evaluator
/// agree with the generated unit that remains the replay oracle.
pub const SIZE: c_int = 258;
pub const NR: c_int = 259;
pub const NAME: c_int = 260;
pub const EOE: c_int = 261;
pub const REGEX: c_int = 262;
pub const OR: c_int = 263;
pub const AND: c_int = 264;
pub const EQ: c_int = 265;
pub const NE: c_int = 266;
pub const GT: c_int = 267;
pub const LT: c_int = 268;
pub const GE: c_int = 269;
pub const LE: c_int = 270;
/// Never emitted: `UMIN` is only the precedence level Bison gave unary `-`.
pub const UMIN: c_int = 271;

/// The two punctuator tokens the grammar handles as prefix forms.
pub const DOT: c_int = '.';
pub const COLON: c_int = ':';

/// The field numbers of `enum { fnm_t, … }` in `cobra_eval.y`.
pub const fnm_t: c_int = 1;
pub const typ_t: c_int = 2;
pub const txt_t: c_int = 3;
pub const fct_t: c_int = 4;
pub const lnr_t: c_int = 10;
pub const seq_t: c_int = 11;
pub const mark_t: c_int = 12;
pub const curly_t: c_int = 13;
pub const round_t: c_int = 14;
pub const bracket_t: c_int = 15;
pub const len_t: c_int = 16;
pub const nxt_t: c_int = 20;
pub const prv_t: c_int = 21;
pub const bound_t: c_int = 22;
pub const jmp_t: c_int = 23;

/// A borrowed C string from a `Prim` field; null stays null.  The cast is
/// representation-preserving, which holds only while both pointer forms are
/// one word with the same alignment; the assertion states that ABI premise.
pub fn cstr(text: ?[*:0]u8) [*c]const u8 {
    assert(@sizeOf(@TypeOf(text)) == @sizeOf([*c]const u8));
    assert(@alignOf(@TypeOf(text)) == @alignOf([*c]const u8));
    return if (text) |value| @ptrCast(value) else null;
}

// The C surface.  These are declarations: the linker resolves them to the
// generated units and to libc, exactly as `cobra_eval.c` did.
pub extern fn emalloc(size: usize, caller: c_int) ?*anyopaque;
pub extern fn printf(format: [*c]const u8, ...) c_int;
pub extern fn fprintf(stream: ?*anyopaque, format: [*c]const u8, ...) c_int;
pub extern fn strcmp(a: [*c]const u8, b: [*c]const u8) c_int;
pub extern fn strncmp(a: [*c]const u8, b: [*c]const u8, n: usize) c_int;
pub extern fn strncpy(dest: [*c]u8, src: [*c]const u8, n: usize) [*c]u8;
pub extern fn strcpy(dest: [*c]u8, src: [*c]const u8) [*c]u8;
pub extern fn strlen(text: [*c]const u8) usize;
pub extern fn strchr(text: [*c]const u8, needle: c_int) [*c]u8;
pub extern fn atoi(text: [*c]const u8) c_int;
pub extern fn bound_prim(name: [*c]const u8, ix: c_int) [*c]Prim;
pub extern fn bound_text(name: [*c]const u8, ix: c_int) [*c]u8;
pub extern fn fct_which(token: [*c]const Prim) [*c]u8;
pub extern fn nr_marks(mark: c_int) c_int;
pub extern fn regex_match(slot: c_int, text: [*c]const u8) c_int;
pub extern fn set_regex(pattern: [*c]u8) void;

pub extern var Ncore: c_int;
pub extern var b_cmd: [*c]u8;
pub extern var yytext: [*c]u8;
/// The C `stderr`, through the compat seam.
pub fn stderr() ?*anyopaque {
    return c_stdio.stderr();
}

/// Allocates one zeroed `Lextok` from the engine heap.  `emalloc` exits rather
/// than return null, so the null branch is a panic that cannot be reached.
pub fn alloc_token() *Lextok {
    const raw = emalloc(@sizeOf(Lextok), 10) orelse @panic("eval: emalloc returned null");
    return @ptrCast(@alignCast(raw));
}

/// Allocates zeroed bytes from the engine heap for one token string.
pub fn alloc_bytes(bytes: usize, caller: c_int) [*c]u8 {
    assert(bytes > 0);
    assert(caller >= 0);
    const raw = emalloc(bytes, caller) orelse @panic("eval: emalloc returned null");
    return @ptrCast(@alignCast(raw));
}

/// Maps a dotted field name to its field number; 0 means "not a field".
pub fn field_type(text: [*c]const u8) c_int {
    assert(text != null);
    return switch (text[0]) {
        'b' => if (strcmp(text, "bound") == 0)
            bound_t
        else if (strcmp(text, "bracket") == 0)
            bracket_t
        else
            0,
        'c' => if (strcmp(text, "curly") == 0) curly_t else 0,
        'f' => if (strcmp(text, "fct") == 0)
            fct_t
        else if (strcmp(text, "fnm") == 0)
            fnm_t
        else
            0,
        'j' => if (strcmp(text, "jmp") == 0) jmp_t else 0,
        'l' => if (strcmp(text, "len") == 0)
            len_t
        else if (strcmp(text, "lnr") == 0)
            lnr_t
        else
            0,
        'm' => if (strcmp(text, "mark") == 0) mark_t else 0,
        'n' => if (strcmp(text, "nxt") == 0) nxt_t else 0,
        'p' => if (strcmp(text, "prv") == 0) prv_t else 0,
        'r' => if (strcmp(text, "round") == 0) round_t else 0,
        's' => if (strcmp(text, "seq") == 0) seq_t else 0,
        't' => if (strcmp(text, "txt") == 0)
            txt_t
        else if (strncmp(text, "typ", 3) == 0)
            typ_t
        else
            0,
        else => 0,
    };
}

/// The string a dotted field derives from `q`: the file name, text, class or
/// enclosing function, with text as the fallback.
pub fn dot_derive(q: [*c]const Prim, e: c_int) [*c]u8 {
    assert(q != null);
    return switch (e) {
        fnm_t => q.*.fnm orelse @panic("eval: null file name"),
        txt_t => q.*.txt orelse @panic("eval: null token text"),
        typ_t => q.*.typ orelse @panic("eval: null token class"),
        fct_t => fct_which(q),
        else => q.*.txt orelse @panic("eval: null token text"),
    };
}

/// Reads one integer field of the current token.  `.txt` and `.fnm` are
/// handled by `dot_match`, exactly as the C comment says.
pub fn lookup(q: [*c]const Prim, text: [*c]const u8) c_int {
    assert(q != null);
    assert(text != null);
    if (strcmp(text, "lnr") == 0) return q.*.lnr;
    if (strcmp(text, "curly") == 0) return q.*.curly;
    if (strcmp(text, "round") == 0) return q.*.round;
    if (strcmp(text, "bracket") == 0) return q.*.bracket;
    if (strcmp(text, "len") == 0) return q.*.len;
    if (strcmp(text, "seq") == 0) return q.*.seq;
    if (strcmp(text, "mark") == 0) return q.*.mark;
    if (strcmp(text, "range") == 0) {
        if (q.*.bound != null or q.*.jmp != null) {
            const dest = if (q.*.bound) |bound| bound else q.*.jmp.?;
            if (strcmp(cstr(dest.fnm), cstr(q.*.fnm)) == 0) {
                return dest.lnr - q.*.lnr;
            }
        }
        return 0;
    }
    _ = printf("expr: unknown symbol .%s\n", text);
    return 0;
}
