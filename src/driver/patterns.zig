// SPDX-License-Identifier: Apache-2.0

//! The `-e`/`-re`/`-regex` value, and the `-pe`/`-pattern` value, as the C
//! rewrites them.
//!
//! Two different expression syntaxes share one command line. `-e` takes a
//! regular expression, where `^` before a meta-symbol means "not this symbol",
//! so `check_negations` rewrites `^(`, `^)`… into escaped literals. `-pattern`
//! takes a token pattern, where `( | ) + ?` are literal unless escaped, and
//! `[`/`]`/`*` are meta only when spaced; `pattern()` inserts or removes the
//! escapes and spaces so the result is one regular expression, then refuses the
//! input if the parentheses do not balance.
//!
//! Both copy the caller's string, so ownership stays with the caller:
//! `check_negations` and `pattern` return a fresh `emalloc` buffer (caller ids
//! 110 and 26, as in the C) and only parse-time allocations remain.
//!
//! Byte-for-byte behaviour is the contract. `pattern()` compares the byte
//! before its own output and input cursors exactly where the C does (`*(p-1)`,
//! with `q` and `m` as the escape hatch the C uses), so the port keeps those
//! reads instead of "fixing" them: a fix would change which inputs report
//! unbalanced parentheses.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");

/// `isspace` in the C locale, as the C's `(uchar)` cast sees it.
fn is_space(symbol: u8) bool {
    assert(@as(c_int, symbol) >= 0);
    return symbol == ' ' or symbol == '\t' or symbol == '\n' or
        symbol == '\x0b' or symbol == '\x0c' or symbol == '\r';
}

/// True when `symbol` is one of the metas `^` may negate.
fn is_negatable(symbol: u8) bool {
    assert(symbol == 0 or @as(c_int, symbol) > 0);
    return switch (symbol) {
        '(', ')', '|', '.', '*', '+', '?' => true,
        else => false,
    };
}

/// Escapes a `^` that precedes a meta-symbol, so the expression means the
/// literal symbol. Returns `p` itself for the empty string.
pub fn check_negations(p: [*c]u8) [*c]u8 {
    assert(p != null);
    const length = abi.strlen(p);
    if (length == 0) return p;
    const out: [*c]u8 = @ptrCast(@alignCast(abi.emalloc(2 * length + 1, 110).?));
    assert(out != null);
    var source = p;
    var target = out;
    while (source.* != 0) {
        target[0] = source.*;
        target += 1;
        if (source.* == '^') {
            source += 1;
            if (is_negatable(source.*)) {
                target[0] = '\\';
                target[1] = source.*;
                target += 2;
            } else {
                source -= 1;
            }
        }
        source += 1;
    }
    target[0] = 0;
    return out;
}

/// Strips one pair of matching quotes and then applies `check_negations`.
pub fn unquoted(p: [*c]u8) [*c]u8 {
    assert(p != null);
    var text = p;
    const length = abi.strlen(text);
    assert(length <= std.math.maxInt(c_int));
    const last: usize = if (length == 0) 0 else length - 1;
    if ((text[0] == '\'' or text[0] == '"') and text[last] == text[0]) {
        text[last] = 0;
        text += 1;
    }
    return check_negations(text);
}

/// The byte before `text`, which the C's `*(p-1)` reads. It is called only
/// where the C called it; at the start of the pattern that is the byte before
/// the buffer, which is what the C read too (the module header explains why
/// this is kept).
fn previous(text: [*c]const u8) u8 {
    assert(text != null);
    return (text - 1)[0];
}

/// One token-pattern conversion: the C's locals `p`, `len`, `q` and `m`.
const Scan = struct {
    /// Next input byte (the C's `p`). Borrowed from the caller.
    p: [*c]u8,
    /// Input bytes left (the C's `len`).
    len: c_int,
    /// First input byte after whitespace and quotes (the C's `q`).
    start: [*c]u8,
    /// Next output byte (the C's `n`).
    out: [*c]u8,
    /// First output byte (the C's `m`).
    origin: [*c]u8,
    /// Bracket-range depth (the C's `inrange`).
    in_range: c_int,

    /// Appends one output byte.
    fn emit(self: *Scan, symbol: u8) void {
        assert(self.out != null);
        assert(self.out >= self.origin);
        self.out[0] = symbol;
        self.out += 1;
    }

    /// Shifts one input byte to the output.
    fn take(self: *Scan) void {
        assert(self.len > 0);
        self.emit(self.p[0]);
        self.p += 1;
    }

    /// Inserts a space unless the byte before the input cursor is one.
    fn space_before(self: *Scan) void {
        assert(self.p != null);
        if (previous(self.p) != ' ') self.emit(' ');
    }
};

/// Converts one byte of the pattern; the C's inner `switch`.
fn translate_one(scan: *Scan) void {
    assert(scan.len > 0);
    assert(scan.p != null);
    switch (scan.p[0]) {
        '\\' => {
            // `\(`, `\)`, `\|`, `\+` and `\?` lose the escape: in a token
            // pattern they are the meta-symbols, not literals.
            if (is_negatable(scan.p[1])) scan.p += 1 else scan.take();
            scan.emit(scan.p[0]);
            scan.p += 1;
            scan.len -= 2;
        },
        '{', '}' => {
            scan.space_before();
            scan.take();
            if (scan.p[0] != ' ') scan.emit(' ');
            scan.len -= 1;
        },
        '(', ')', '|', '+', '?' => {
            if (scan.p[0] == '(' or scan.p[0] == ')' or scan.p[0] == '|') scan.space_before();
            // The C falls through to here for `(`, `)` and `|`, so the escape
            // is governed by the range depth for all five symbols.
            if (scan.in_range == 0) scan.emit('\\');
            scan.take();
            if (scan.p[0] != ' ') scan.emit(' ');
            scan.len -= 1;
        },
        ']' => {
            if (scan.p == scan.start or previous(scan.p) == ' ') {
                scan.emit('\\');
            } else {
                scan.in_range -= 1;
            }
            scan.take();
            scan.len -= 1;
        },
        '*' => {
            if (scan.p == scan.start or (previous(scan.p) == ' ' and scan.in_range == 0)) {
                scan.emit('\\');
            }
            scan.take();
            scan.len -= 1;
        },
        '[' => {
            if (scan.p[1] == ' ') {
                scan.emit('\\');
            } else {
                scan.in_range += 1;
            }
            scan.take();
            scan.len -= 1;
        },
        else => {
            scan.take();
            scan.len -= 1;
        },
    }
}

/// Converts the whole pattern while bytes remain.
fn translate(scan: *Scan) void {
    assert(scan.out != null);
    while (scan.len > 0) translate_one(scan);
}

/// The unescaped parenthesis counts of the rewritten expression, ignoring
/// brackets and escapes exactly as the C's final scan does.
const Parens = struct { opens: c_int, closes: c_int };

fn count_parens(text: [*c]u8, origin: [*c]u8) Parens {
    assert(text != null);
    assert(origin != null);
    var in_range: c_int = 0;
    var counts: Parens = .{ .opens = 0, .closes = 0 };
    var q = text;
    while (q[0] != 0) {
        if (q[0] == '[' and previous(q) != '\\') {
            in_range += 1;
        } else if (q[0] == ']' and previous(q) != '\\') {
            in_range -= 1;
        }
        if (in_range == 0 and (q[0] == '(' or q[0] == ')') and
            (q == origin or previous(q) != '\\'))
        {
            if (q[0] == '(') counts.opens += 1 else counts.closes += 1;
        }
        q += 1;
    }
    return counts;
}

/// Builds the regular expression for a token pattern, or null after the C's
/// unbalanced-parenthesis diagnostic.
pub fn pattern(p: [*c]u8) [*c]u8 {
    assert(p != null);
    const allocation = 2 * abi.strlen(p) + 1;
    assert(allocation >= 1);
    const buffer: [*c]u8 = @ptrCast(@alignCast(abi.emalloc(allocation, 26).?));
    assert(buffer != null);
    const original = p;
    var text = p;
    while (is_space(text[0])) text += 1;
    var len: c_int = @bitCast(@as(c_uint, @truncate(abi.strlen(text))));
    const last: usize = if (len > 0) @intCast(len - 1) else 0;
    if ((text[0] == '\'' or text[0] == '"') and text[last] == text[0]) {
        text[last] = 0;
        text += 1;
        len -= 2;
    }
    var scan: Scan = .{
        .p = text,
        .len = len,
        .start = text,
        .out = buffer,
        .origin = buffer,
        .in_range = 0,
    };
    translate(&scan);
    const counts = count_parens(buffer, buffer);
    if (counts.opens != counts.closes) {
        _ = abi.fprintf(
            abi.stderr(),
            "error: the number of \\( (%d) and \\) (%d) meta-symbols don't match\n",
            counts.opens,
            counts.closes,
        );
        _ = abi.fprintf(abi.stderr(), "input: %s\n", original);
        return null;
    }
    return buffer;
}
