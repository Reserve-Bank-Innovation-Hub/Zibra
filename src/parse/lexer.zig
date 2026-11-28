// SPDX-License-Identifier: Apache-2.0

//! Hand-written replacement for the inline-program lexer in `cobra_prog.y`.
//!
//! The C lexer is `prog_lex` plus the helpers `string`, `expect` and `fixstr`.
//! It reads one `FILE *` and returns one token number at a time; the semantic
//! value is a fresh `Lextok` allocated with `emalloc`. The parser mutates those
//! records in place, so the token text must be owned exactly as the C owns it.
//!
//! Three details are load-bearing and are copied from the C rather than
//! "cleaned up":
//!
//! * `yytext` is the process-wide pointer declared in `cobra_lib.c`, not a
//!   buffer owned by this unit. The C parser writes into it and the C library
//!   reads it; a private buffer would change the diagnostics.
//! * `#` is only a comment when followed by `#`, a newline or a space. A lone
//!   `#` is the token `#` (the address-of operator in the grammar).
//! * `fixstr` collapses `\\` and `\n` but leaves an unknown escape alone. It
//!   also rewrites a trailing `\n` without a following character.

const std = @import("std");
const assert = std.debug.assert;
const context = @import("context.zig");
const c = context;

pub const Lexeme = struct {
    typ: c_int,
    val: c_int,
    s: [*c]u8,
    lnr: c_int,
};

/// The spelling tables live in their own module; re-exported so callers that
/// used `lexer.keywords` / `lexer.operators` keep working.
const tables = @import("lexer_tables.zig");
pub const Keyword = tables.Keyword;
pub const keywords = tables.keywords;
pub const operators = tables.operators;

extern var yytext: [*c]u8;
extern fn fgetc(stream: ?*context.File) c_int;
extern fn ungetc(ch: c_int, stream: ?*context.File) c_int;
extern fn isspace(ch: c_int) c_int;
extern fn isdigit(ch: c_int) c_int;
extern fn isalpha(ch: c_int) c_int;
extern fn atoi(s: [*c]const u8) c_int;
extern fn strcmp(a: [*c]const u8, b: [*c]const u8) c_int;
extern fn strchr(s: [*c]const u8, ch: c_int) [*c]u8;
extern fn strlen(s: [*c]const u8) usize;
extern fn strcpy(dst: [*c]u8, src: [*c]const u8) [*c]u8;
extern fn memset(dst: ?*anyopaque, ch: c_int, n: usize) ?*anyopaque;
extern fn emalloc(size: usize, caller: c_int) ?*anyopaque;

var deferred_if: c_int = 0;

/// The C's `isspace` is locale-dependent; the pinned build uses ASCII.
fn is_space(ch: c_int) bool {
    return ch == ' ' or ch == '\t' or ch == '\n' or ch == '\r' or
        ch == 0x0b or ch == 0x0c;
}

fn is_digit(ch: c_int) bool {
    return ch >= '0' and ch <= '9';
}

fn is_alpha(ch: c_int) bool {
    return (ch >= 'a' and ch <= 'z') or (ch >= 'A' and ch <= 'Z');
}

fn is_alnum(ch: c_int) bool {
    return is_alpha(ch) or is_digit(ch);
}

fn char_ptr() [*c]u8 {
    return yytext;
}

/// `prog_lex()`: return the next token type and fill `context.tok_lval`.
pub fn next() c_int {
    const raw = emalloc(@sizeOf(c.Lextok), 77) orelse @panic("parse: out of memory");
    const node: c.Lexptr = @ptrCast(@alignCast(raw));
    node.* = std.mem.zeroes(c.Lextok);
    node.*.lnr = context.p_lnr;
    context.tok_lval = node;
    yytext[0] = 0;

    if (deferred_if != 0) {
        deferred_if = 0;
        const s = emalloc(3, 78) orelse @panic("parse: out of memory");
        const p: [*c]u8 = @ptrCast(@alignCast(s));
        _ = strcpy(p, "if");
        node.*.s = p;
        node.*.typ = c.IF;
        return node.*.typ;
    }

    while (true) {
        const ch = fgetc(context.pfd);
        if (ch == '\n') {
            context.p_lnr += 1;
            node.*.lnr += 1;
        }
        if (is_space(ch)) continue;

        if (is_digit(ch)) {
            read_number(ch, node);
        } else if (is_alpha(ch)) {
            read_name(ch, node);
        } else if (ch == '#') {
            const after = fgetc(context.pfd);
            if (after == '\n' or after == '\r') {
                context.p_lnr += 1;
                node.*.lnr += 1;
                continue;
            }
            if (after == '#' or is_space(after)) {
                while (true) {
                    const skip = fgetc(context.pfd);
                    if (skip == -1 or skip == '\n') break;
                }
                context.p_lnr += 1;
                node.*.lnr += 1;
                continue;
            }
            _ = ungetc(after, context.pfd);
            node.*.typ = '#';
        } else {
            read_punctuation(ch, node);
        }
        break;
    }
    return node.*.typ;
}

fn read_number(first: c_int, node: c.Lexptr) void {
    var ch = first;
    var i: usize = 0;
    while (is_digit(ch) or ch == '.') {
        if (i < context.max_yytext - 1) {
            yytext[i] = @intCast(ch);
            i += 1;
        }
        ch = fgetc(context.pfd);
    }
    _ = ungetc(ch, context.pfd);
    yytext[i] = 0;
    if (strchr(yytext, '.') != null) {
        const n = strlen(yytext) + 1;
        const raw = emalloc(n, 78) orelse @panic("parse: out of memory");
        const s: [*c]u8 = @ptrCast(@alignCast(raw));
        _ = strcpy(s, yytext);
        node.*.s = s;
        node.*.typ = c.STRING;
    } else {
        node.*.val = atoi(yytext);
        node.*.typ = c.NR;
    }
}

fn read_name(first: c_int, node: c.Lexptr) void {
    var ch = first;
    var i: usize = 0;
    while (is_alnum(ch) or ch == '_') {
        if (i < context.max_yytext - 1) {
            yytext[i] = @intCast(ch);
            i += 1;
        }
        ch = fgetc(context.pfd);
    }
    _ = ungetc(ch, context.pfd);
    yytext[i] = 0;

    if (strcmp(yytext, "elif") == 0) {
        _ = strcpy(yytext, "else");
        deferred_if += 1;
    }

    const n = strlen(yytext) + 1;
    const raw = emalloc(n, 78) orelse @panic("parse: out of memory");
    const s: [*c]u8 = @ptrCast(@alignCast(raw));
    _ = strcpy(s, yytext);
    node.*.s = s;
    node.*.typ = c.NAME;
    for (keywords) |entry| {
        if (strcmp(s, entry.s) == 0) {
            node.*.typ = entry.t;
            break;
        }
    }
}

fn read_punctuation(ch: c_int, node: c.Lexptr) void {
    switch (ch) {
        '\\' => node.*.typ = fgetc(context.pfd),
        '"' => string(node),
        '>' => {
            const after = fgetc(context.pfd);
            if (after == '=') {
                node.*.typ = c.GE;
            } else if (after == '>') {
                node.*.typ = c.RSH;
            } else {
                _ = ungetc(after, context.pfd);
                node.*.typ = c.GT;
            }
        },
        '<' => {
            const after = fgetc(context.pfd);
            if (after == '=') {
                node.*.typ = c.LE;
            } else if (after == '<') {
                node.*.typ = c.LSH;
            } else {
                _ = ungetc(after, context.pfd);
                node.*.typ = c.LT;
            }
        },
        '=' => expect('=', c.EQ, '=', node),
        '!' => expect('=', c.NE, '!', node),
        '&' => expect('&', c.AND, c.B_AND, node),
        '|' => expect('|', c.OR, c.B_OR, node),
        '+' => expect('+', c.INCR, '+', node),
        '-' => expect('-', c.DECR, '-', node),
        '*' => expect('*', c.EXP, '*', node),
        else => node.*.typ = ch,
    }
}

/// `expect()`: consume `then_t` when the next character is `if_t`.
fn expect(if_t: c_int, then_t: c_int, else_t: c_int, node: c.Lexptr) void {
    const ch = fgetc(context.pfd);
    if (ch == if_t) {
        node.*.typ = then_t;
    } else {
        _ = ungetc(ch, context.pfd);
        node.*.typ = else_t;
    }
}

/// `string()`: read a quoted literal into `yytext` and copy it to the heap.
fn string(node: c.Lexptr) void {
    // The C sets the tag and an empty text *before* scanning so that an
    // `unterminated string` diagnostic renders the token the same way
    // (`tok2txt` of a STRING with no text prints one blank).
    node.*.typ = c.STRING;
    node.*.s = @ptrCast(@constCast(""));
    _ = memset(yytext, 0, context.max_yytext);
    var ch = fgetc(context.pfd);
    var i: usize = 0;
    while (ch != '"') {
        if (ch == '\\') {
            if (i < context.max_yytext - 1) {
                yytext[i] = @intCast(ch);
                i += 1;
            }
            ch = fgetc(context.pfd);
        }
        if (ch == -1 or i > 1024) {
            context.report_lexer_error("unterminated string");
            break;
        }
        if (i < context.max_yytext - 1) {
            yytext[i] = @intCast(ch);
            i += 1;
        }
        ch = fgetc(context.pfd);
    }
    yytext[i] = 0;
    const n = strlen(yytext) + 1;
    const raw = emalloc(n, 76) orelse @panic("parse: out of memory");
    const s: [*c]u8 = @ptrCast(@alignCast(raw));
    _ = strcpy(s, yytext);
    node.*.s = s;
    node.*.typ = c.STRING;
}

/// `fixstr()`: rewrite escapes in a parsed string literal in place.
///
/// The C leaves an unknown escape untouched and rewrites `\t`/`\n` in a way
/// that keeps the leading space: `\t` becomes " \t", a trailing `\n` becomes
/// a newline and a NUL, and an interior `\n` becomes " \n". This is not a
/// conventional unescape and the port keeps it byte for byte.
pub fn fixstr(t: c.Lexptr) void {
    assert(t != null);
    var p: [*c]u8 = t.*.s;
    if (p == null) return;
    while (p[0] != 0) {
        if (p[0] == '\\') {
            if (p[1] == 't') {
                p[0] = ' ';
                p += 1;
                p[0] = '\t';
            } else if (p[1] == '\\') {
                p += 1;
            } else if (p[1] == 'n') {
                if (p[2] == 0) {
                    p[0] = '\n';
                    p += 1;
                    p[0] = 0;
                } else {
                    p[0] = ' ';
                    p += 1;
                    p[0] = '\n';
                }
            }
        }
        p += 1;
    }
}
