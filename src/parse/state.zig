// SPDX-License-Identifier: Apache-2.0

//! Recursive-descent parser state for the inline-program language.
//!
//! The C grammar is parsed by Bison with a single lookahead token. The
//! hand-written parser keeps the same one-token window: `tok` is the current
//! token and `peek` fills a second slot only when a production needs to look
//! past the current token (the `NAME ':' stmnt` label rule and the call rule).
//!
//! The lexer still owns the token stream: `src/parse/lexer.zig` reads one token
//! from `context.pfd` and leaves the record in `context.tok_lval`. The parser
//! only sequences those calls and builds the same `Lextok` tree the Bison
//! actions built.

const std = @import("std");
const assert = std.debug.assert;
const context = @import("context.zig");
const c = context;
const lexer = @import("lexer.zig");
const tree = @import("tree.zig");
const errors = @import("errors.zig");
const c_stdio = @import("zibra_compat").stdio;

extern var p_debug: c_int;

pub const Lexptr = c.Lexptr;

/// One-token lookahead over the C lexer.
pub const Parser = struct {
    /// The current token, exactly the number `prog_lex` returned.
    tok: c_int = 0,
    /// The current token's `Lextok` record.
    lval: Lexptr = null,
    /// The lookahead slot, filled by `peek`.
    next_tok: c_int = 0,
    next_lval: Lexptr = null,
    has_next: bool = false,
    /// Set once the parser has reported a syntax error.
    failed: bool = false,
    /// Set when the top-level block is complete. Bison's `all` action returns
    /// without reading another token, so the C parser never lexes what follows
    /// the final `}`; `-d` must not show that token either.
    finished: bool = false,

    /// True when the parse has been abandoned. Bison has no `error` rule in
    /// this grammar, so one syntax error ends the parse; the recursive-descent
    /// parser uses this to unwind without reporting a second error or acting
    /// on a token it never matched.
    pub fn stopped(self: *Parser) bool {
        assert(@intFromPtr(self) != 0);
        return self.failed or c.parse_failed;
    }

    const Fetched = struct { tok: c_int, lval: Lexptr };

    /// Lex one token and honour `-d`: the C `yylex` prints every token it
    /// returns when `p_debug == 1`, and that trace is part of Cobra's output.
    fn fetch(self: *Parser) Fetched {
        assert(@intFromPtr(self) != 0);
        const tp = lexer.next();
        const node = c.tok_lval;
        assert(node != null);
        assert(tp == node.*.typ);
        if (p_debug == 1) tree.tok2txt(node, c_stdio.stdout());
        return .{ .tok = tp, .lval = node };
    }

    /// Stop lexing: the program is complete.
    pub fn finish(self: *Parser) void {
        assert(@intFromPtr(self) != 0);
        self.finished = true;
    }

    /// Advance to the next token. Uses the lookahead slot when it is filled.
    pub fn advance(self: *Parser) void {
        assert(@intFromPtr(self) != 0);
        if (self.stopped() or self.finished) return;
        if (self.has_next) {
            self.tok = self.next_tok;
            self.lval = self.next_lval;
            self.has_next = false;
        } else {
            const fresh = self.fetch();
            self.tok = fresh.tok;
            self.lval = fresh.lval;
        }
        c.tok = self.tok;
        c.tok_lval = self.lval;
        c.xxchar = self.tok;
        c.xxlval = self.lval;
    }

    /// Return the next token without consuming the current one.
    pub fn peek(self: *Parser) c_int {
        assert(@intFromPtr(self) != 0);
        if (self.stopped()) return self.tok;
        if (!self.has_next) {
            const fresh = self.fetch();
            self.next_tok = fresh.tok;
            self.next_lval = fresh.lval;
            self.has_next = true;
        }
        return self.next_tok;
    }

    /// Return the next token's record without consuming the current one.
    pub fn peek_value(self: *Parser) Lexptr {
        assert(@intFromPtr(self) != 0);
        _ = self.peek();
        return self.next_lval;
    }

    /// True when the current token is the given token number.
    pub fn at(self: *Parser, tp: c_int) bool {
        assert(@intFromPtr(self) != 0);
        return self.tok == tp;
    }

    /// Consume the current token when it matches, returning its record.
    pub fn eat(self: *Parser, tp: c_int) ?Lexptr {
        assert(@intFromPtr(self) != 0);
        if (self.stopped()) return null;
        if (self.tok != tp) return null;
        const node = self.lval;
        self.advance();
        return node;
    }

    /// Consume the current token or report a syntax error.
    pub fn expect(self: *Parser, tp: c_int) Lexptr {
        if (self.stopped()) return null;
        if (self.tok != tp) {
            self.failed = true;
            errors.unexpected(tp);
            return null;
        }
        const node = self.lval;
        self.advance();
        return node;
    }
};

/// Token numbers that can begin a primary expression. Used by `args`, which
/// keeps consuming expressions until the statement terminator.
pub fn starts_primary(tp: c_int) bool {
    // EOF (-1) is the only negative token the parser can hold; it starts
    // nothing.
    assert(tp >= 0 or tp == -1);
    if (tp < 0) return false;
    return switch (tp) {
        c.NR,
        c.STRING,
        c.NAME,
        c.CP_PSET,
        c.HASH,
        c.HASHARRAY,
        c.IS_PATTERN,
        c.SUBSTR,
        c.OPEN,
        c.SPLIT,
        c.GSUB,
        c.STRSTR,
        c.STRRSTR,
        c.STRCMP,
        c.INT,
        c.FLOAT,
        c.LLENGTH,
        c.TOP,
        c.BOT,
        c.OBTAIN_EL,
        c.MARKS,
        c.STRLEN,
        c.SIZE,
        c.SUM,
        c.RETRIEVE,
        c.RE_MATCH,
        c.ITOSTR,
        c.ATOI,
        c.DISAMBIGUATE,
        c.BEGIN,
        c.END,
        c.FIRST_T,
        c.LAST_T,
        c.CPU,
        c.TERSE,
        c.VERBOSE,
        c.N_CORE,
        c.TRUE,
        c.FALSE,
        c.TYP,
        '(',
        '.',
        '@',
        '#',
        '!',
        '-',
        '~',
        '^',
        => true,
        else => false,
    };
}

/// Field names after a `.` in a `p_lhs`/`t_ref` path.
pub fn is_field(tp: c_int) bool {
    assert(tp >= 0);
    return switch (tp) {
        c.BOUND,
        c.MBND_D,
        c.MBND_R,
        c.BRACKET,
        c.CURLY,
        c.LEN,
        c.LNR,
        c.MARK,
        c.NXT,
        c.PRV,
        c.RANGE,
        c.ROUND,
        c.SEQ,
        c.TXT,
        c.TYP,
        => true,
        else => false,
    };
}

/// The `p_ref` productions: `BEGIN`, `END`, `FIRST_T`, `LAST_T`.
pub fn is_prim_ref(tp: c_int) bool {
    assert(tp >= 0);
    return tp == c.BEGIN or tp == c.END or tp == c.FIRST_T or tp == c.LAST_T;
}
