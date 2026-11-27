// SPDX-License-Identifier: Apache-2.0

//! The constraint-expression lexer: C `eval_lex`, `yyerror` and `isregexp`.
//!
//! `cobra_eval.y` glues a hand-written lexer to a Bison grammar.  The lexer is
//! where most of the surface quirks live, and they are all preserved:
//!
//! * `/` starts a regular expression only when the previous token was `==` or
//!   `!=`, and the expression runs to the next blank, so the token's string can
//!   end in a space (`/abc/ x` yields `"/abc/ "`); the `emalloc` padding makes
//!   it NUL-terminated, which `set_regex` relies on.
//! * `|` and `&` are operators only when doubled; a lone one is returned as
//!   itself and the grammar rejects it.  `=` behaves the same way.
//! * `!` is `!=` when doubled with `=` and otherwise the unary negation.
//! * `>` and `<` are `>=`/`<=` when followed by `=`, and `GT`/`LT` otherwise.
//! * `{}[]` and a backslash escape are one-character names.
//! * a quoted string is copied out with the closing quote temporarily replaced
//!   by NUL and then restored, so `b_cmd` is unchanged on return.
//! * `size` is a keyword matched by prefix, so `sizex` lexes as `SIZE NAME`.
//! * a name may contain dots, which is how `:x.curly` keeps its field.
//! * any other byte prints `expr: cannot parse: '…'` and returns `?`.
//!
//! The state (`iscan`, `last_tok`, `yylval`) is file scope because that is what
//! the C had; `yychar`, `yylval` and `yynerrs` keep their C names as exported
//! symbols even though only the parser reads them.

const std = @import("std");
const assert = std.debug.assert;
const value = @import("value.zig");

const Operand = [*c]value.Lextok;

/// C's `yychar`, `yylval` and `yynerrs`, exported under those names.
pub export var yychar: c_int = 0;
pub export var yylval: Operand = null;
pub export var yynerrs: c_int = 0;

/// Bytes of `b_cmd` consumed by the current token.
pub var iscan: c_int = 0;
/// The previous token, which decides whether `/` starts a regular expression.
pub var last_tok: c_int = 0;

fn at(index: c_int) c_int {
    assert(index >= 0);
    return value.b_cmd[@intCast(index)];
}

fn is_space(c: c_int) bool {
    return c == ' ' or c == '\t' or c == '\n' or c == '\x0b' or c == '\x0c' or c == '\r';
}

fn is_digit(c: c_int) bool {
    return c >= '0' and c <= '9';
}

fn is_alpha(c: c_int) bool {
    return (c >= 'a' and c <= 'z') or (c >= 'A' and c <= 'Z');
}

/// The number of bytes of a regular expression at `text`, up to the first
/// blank, exactly the C `isregexp`.
pub fn isregexp(text: [*c]const u8) c_int {
    assert(text != null);
    var scan = text;
    while (scan[0] != 0 and !is_space(scan[0])) scan += 1;
    return @intCast(@intFromPtr(scan) - @intFromPtr(text));
}

/// The C `Expect` macro: a two-character operator, or the single character.
fn expect_pair(pair: u8, together: c_int, alone: c_int) c_int {
    assert(iscan >= 0);
    if (at(iscan + 1) == pair) {
        iscan += 2;
        yylval.*.typ = together;
        return together;
    }
    iscan += 1;
    yylval.*.typ = alone;
    return alone;
}

/// A one-character name from `{}[]` or a backslash escape.
fn single_char_name() c_int {
    assert(iscan >= 0);
    assert(yylval != null);
    yylval.*.s = value.alloc_bytes(2, 12);
    yylval.*.s[0] = value.b_cmd[@intCast(iscan)];
    iscan += 1;
    yylval.*.typ = value.NAME;
    return value.NAME;
}

/// A quoted string: copy its bytes out, blanking and restoring the closing
/// quote in place.  An unterminated string is the end of the expression.
fn quoted_name() c_int {
    assert(iscan >= 0);
    const start = iscan + 1;
    iscan = start;
    while (at(iscan) != '"' and at(iscan) != 0 and at(iscan) != '\n') {
        if (at(iscan) == '\\') iscan += 1;
        iscan += 1;
    }
    if (at(iscan) == 0 or at(iscan) == '\n') {
        yylval.*.typ = value.EOE;
        return value.EOE;
    }
    value.b_cmd[@intCast(iscan)] = 0;
    const text = value.b_cmd + @as(usize, @intCast(start));
    yylval.*.s = value.alloc_bytes(value.strlen(text) + 1, 13);
    _ = value.strcpy(yylval.*.s, text);
    value.b_cmd[@intCast(iscan)] = '"';
    iscan += 1;
    yylval.*.typ = value.NAME;
    return value.NAME;
}

/// A run of digits as `NR`, accumulating in the C `int` with two's-complement
/// wrap, as the reference binary does on x86_64.
fn number() c_int {
    assert(iscan >= 0);
    assert(yylval != null);
    while (is_digit(at(iscan))) {
        yylval.*.val *%= 10;
        yylval.*.val +%= at(iscan) - '0';
        iscan += 1;
    }
    yylval.*.typ = value.NR;
    return value.NR;
}

/// A name: letters, digits, underscores and dots, starting with a letter or an
/// underscore.  (`isalpha && !isspace` is redundant in C and kept as written.)
fn name() c_int {
    assert(iscan >= 0);
    assert(yylval != null);
    const start = iscan;
    while ((is_alpha(at(iscan)) and !is_space(at(iscan))) or
        is_digit(at(iscan)) or at(iscan) == '_' or at(iscan) == '.')
    {
        iscan += 1;
    }
    const text = value.b_cmd + @as(usize, @intCast(start));
    yylval.*.s = value.alloc_bytes(@intCast(iscan - start + 1), 14);
    _ = value.strncpy(yylval.*.s, text, @intCast(iscan - start));
    yylval.*.typ = value.NAME;
    return value.NAME;
}

/// The next token from `b_cmd`, C `eval_lex`.
pub fn eval_lex() c_int {
    assert(iscan >= 0);
    assert(value.b_cmd != null);
    yylval = value.alloc_token();
    while (is_space(at(iscan))) iscan += 1;
    yylval.*.s = @constCast("");
    const c = at(iscan);
    yylval.*.typ = c;
    switch (c) {
        '/' => {
            if (last_tok == value.EQ or last_tok == value.NE) {
                const p = isregexp(value.b_cmd + @as(usize, @intCast(iscan)));
                if (p > 0) {
                    yylval.*.s = value.alloc_bytes(@as(usize, @intCast(p)) + 1, 11);
                    _ = value.strncpy(
                        yylval.*.s,
                        value.b_cmd + @as(usize, @intCast(iscan)),
                        @intCast(p + 1),
                    );
                    yylval.*.typ = value.REGEX;
                    iscan += p;
                    return value.REGEX;
                }
            }
            const single = at(iscan);
            iscan += 1;
            return single;
        },
        '*', '+', '-', '%', '.', '(', ')', ':' => {
            const single = at(iscan);
            iscan += 1;
            return single;
        },
        '\\' => {
            iscan += 1;
            if (at(iscan) == '|' and at(iscan + 1) == '\\' and at(iscan + 2) == '|') {
                iscan += 3;
                yylval.*.typ = value.OR;
                return value.OR;
            }
            return single_char_name();
        },
        '{', '}', '[', ']' => return single_char_name(),
        '"' => return quoted_name(),
        '\n', 0 => {
            yylval.*.typ = value.EOE;
            return value.EOE;
        },
        '|' => return expect_pair('|', value.OR, '|'),
        '&' => return expect_pair('&', value.AND, '&'),
        '=' => return expect_pair('=', value.EQ, '='),
        '!' => return expect_pair('=', value.NE, '!'),
        '>' => return expect_pair('=', value.GE, value.GT),
        '<' => return expect_pair('=', value.LE, value.LT),
        else => {},
    }

    if (is_digit(at(iscan))) return number();
    const start = value.b_cmd + @as(usize, @intCast(iscan));
    if (value.strncmp(start, "size", 4) == 0) {
        iscan += 4;
        yylval.*.typ = value.SIZE;
        return value.SIZE;
    }
    if (is_alpha(at(iscan)) or at(iscan) == '_') return name();

    _ = value.printf("expr: cannot parse: '%s'\n", start);
    return '?';
}

/// C `yyerror`: the message, the source expression, a caret at `iscan`, and the
/// byte there; then the scan position resets and the error is counted.
pub fn yyerror(message: [*c]const u8) void {
    assert(message != null);
    assert(value.yytext != null);
    _ = value.printf("expr: %s\n%s\n", message, value.yytext);
    var i: c_int = 0;
    while (i < iscan) : (i += 1) {
        _ = value.printf(" ");
    }
    const character: c_int = @as(i8, @bitCast(value.yytext[@intCast(iscan)]));
    _ = value.printf("^\n<%d>", character);
    iscan = 0;
}
