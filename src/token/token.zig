// SPDX-License-Identifier: Apache-2.0

//! One token: Cobra's C `Prim` record, reshaped for the rewrite.
//!
//! In Cobra the lexer, the pattern compiler and every analysis share one
//! record, `struct Prim` (`reference/upstream/src/cobra_prim.h`). A token is a
//! doubly linked list node that also stores its bracket nesting level and the
//! links (`jmp`, `bound`) that turn the flat list into a tree. This file names
//! that record `Token` and gives every field the same meaning it has in the C;
//! the field declaration order is the C declaration order so a reader can
//! compare the two side by side. It is not an `extern` struct: the C stores
//! `char *` and separately allocated bytes, while Zig stores slices borrowed
//! from the lexer's source buffer, so the ABI differs on purpose. See
//! `docs/stream1a.md` for the field-by-field mapping and where the numeric
//! values below are an interface.
//!
//! Why the bracket families live here rather than in `pattern/`: the nesting
//! counters on a token are written by the pattern layer but read by every
//! later pass (`cobra_cfg.c`, `cobra_eval.c`, `cobra_fcg.c`), and Cobra indexes
//! its opener tables by these exact numbers. Keeping the enum next to the
//! fields it describes means the CURLY_b values cannot drift between modules.

const std = @import("std");
const assert = std.debug.assert;
const constants = @import("../constants.zig");

/// Number of bracket families. Cobra's `BRACKET_b + 1`.
pub const operator_count: usize = 3;

/// Maximum nesting depth that can be linked. Cobra's `NDEPTH`
/// (`cobra_pre.h`), the size of each `Pre.lex_range` column. The C keeps
/// counting past this point but silently stops recording openers; the rewrite
/// returns `error.NestingTooDeep` instead (see `pattern/pattern.zig`).
pub const nesting_depth_max: usize = 256;

const nesting_depth_max_i16: i16 = @intCast(nesting_depth_max);

/// Bracket families, numbered exactly as Cobra's `CURLY_b` (0), `ROUND_b` (1)
/// and `BRACKET_b` (2). The C uses these values to index `Pre.lex_range` and to
/// set imbalance bits in `sanitycheck`, so the numbers are part of the data
/// layout rather than a local choice.
pub const Operator = enum(u2) {
    curly = 0,
    round = 1,
    bracket = 2,
};

/// Which end of a bracket pair a token is.
pub const Side = enum { open, close };

comptime {
    assert(@backingInt(Operator.curly) == 0);
    assert(@backingInt(Operator.round) == 1);
    assert(@backingInt(Operator.bracket) == 2);
    assert(operator_count == @typeInfo(Operator).@"enum".field_names.len);
    assert(operator_count <= @bitSizeOf(u8));
    assert(nesting_depth_max > 0);
    assert(std.math.maxInt(u16) >= nesting_depth_max);
}

/// The bracket class of a token, decided the way `cobra_prim.c:single` decides
/// it: by the first byte of the text. `single` switches on `buf[0]`, not on the
/// whole string, so this mirrors it exactly. `other` is every token that is not
/// one of the six bracket characters.
pub const Kind = enum(u3) {
    other,
    curly_open,
    curly_close,
    round_open,
    round_close,
    bracket_open,
    bracket_close,
};

/// One token. Field order follows `struct Prim`.
pub const Token = struct {
    /// C `fnm`: source file, null when Cobra would print `""`.
    filename: ?[]const u8 = null,
    /// C `typ`: token class string (`ident`, `oper`, `key`, ...).
    class: []const u8 = "",
    /// C `txt`: token text, borrowed from the lexer's source buffer.
    text: []const u8 = "",
    /// C `lnr`: 1-based source line.
    line: i32 = 0,
    /// C `seq`: monotonically increasing position in the stream.
    sequence: i32 = 0,
    /// C `mark`: user-definable bit set; pattern sets use it.
    mark: i32 = 0,
    /// C `curly`: `{}` nesting level, 0 at top level.
    curly: i16 = 0,
    /// C `round`: `()` nesting level.
    round: i16 = 0,
    /// C `bracket`: `[]` nesting level.
    bracket: i16 = 0,
    /// C `nxt`: next token in stream order.
    next: ?*Token = null,
    /// C `prv`: previous token in stream order.
    previous: ?*Token = null,
    /// C `mset[4]`: four independent mark sets; slot 0 is "undo".
    marks: [4]i16 = @splat(0),
    /// C `mbnd[4]`: four independent bounds matching `marks`.
    bounds: [4]?*Token = @splat(null),
    /// C `bound`: bound symbol chosen by evaluation.
    bound: ?*Token = null,
    /// C `jmp`: matching bracket, or the far end of a jump pair.
    jump: ?*Token = null,

    /// Builds a token with the text/class/location the lexer supplies. The C
    /// `new_prim` also copies the text into `hmalloc`; here the text is
    /// borrowed and must outlive the token (the lexer owns the buffer).
    pub fn init(
        text: []const u8,
        class: []const u8,
        filename: ?[]const u8,
        line: i32,
        sequence: i32,
    ) Token {
        assert(text.len <= constants.token_text_max);
        assert(line >= 0);
        assert(sequence >= 0);
        const token = Token{
            .text = text,
            .class = class,
            .filename = filename,
            .line = line,
            .sequence = sequence,
        };
        assert(token.length() == text.len);
        return token;
    }

    /// C `len`. The C stores it in a `short` beside the text because it reuses
    /// text buffers; Zig derives it from the borrowed slice and cannot let the
    /// two disagree.
    pub fn length(token: *const Token) usize {
        assert(token.text.len <= constants.token_text_max);
        assert(token.text.len <= std.math.maxInt(u16));
        return token.text.len;
    }

    /// C classification: `single` on `text[0]`.
    pub fn kind(token: *const Token) Kind {
        assert(token.text.len <= constants.token_text_max);
        if (token.text.len == 0) return .other;
        const result: Kind = switch (token.text[0]) {
            '{' => .curly_open,
            '}' => .curly_close,
            '(' => .round_open,
            ')' => .round_close,
            '[' => .bracket_open,
            ']' => .bracket_close,
            else => .other,
        };
        assert(result == .other or token.text.len >= 1);
        return result;
    }

    /// Nesting level for one bracket family.
    pub fn depth(token: *const Token, op: Operator) i16 {
        assert(@backingInt(op) < operator_count);
        const value: i16 = switch (op) {
            .curly => token.curly,
            .round => token.round,
            .bracket => token.bracket,
        };
        assert(value >= 0);
        return value;
    }

    /// Sets the nesting level for one bracket family.
    pub fn set_depth(token: *Token, op: Operator, value: i16) void {
        assert(@backingInt(op) < operator_count);
        assert(value >= 0 and value <= nesting_depth_max_i16);
        switch (op) {
            .curly => token.curly = value,
            .round => token.round = value,
            .bracket => token.bracket = value,
        }
        assert(token.depth(op) == value);
    }

    /// Non-fatal form of `validate`, for callers that must inspect rather than
    /// panic (tests, fuzzing, diagnostics). The two must stay in sync.
    pub fn is_valid(token: *const Token) bool {
        assert(token.marks.len == 4);
        assert(token.bounds.len == 4);
        if (token.text.len > constants.token_text_max) return false;
        if (token.line < 0 or token.sequence < 0) return false;
        if (token.curly < 0 or token.curly > nesting_depth_max_i16) return false;
        if (token.round < 0 or token.round > nesting_depth_max_i16) return false;
        if (token.bracket < 0 or token.bracket > nesting_depth_max_i16) return false;
        if (token.next) |next| {
            if (next.previous != token) return false;
        }
        if (token.previous) |previous| {
            if (previous.next != token) return false;
        }
        if (token.jump) |jump| {
            if (jump == token) return false;
            const own = operator_of(token.kind()) orelse return false;
            if (own != operator_of(jump.kind())) return false;
            if (side_of(token.kind()) == side_of(jump.kind())) return false;
        }
        return true;
    }

    /// Asserts every invariant the C relies on but never states. A jump link
    /// must be bidirectional in kind and opposite in side; note that Cobra's
    /// stale-opener rule can make two closers share one opener, so symmetry of
    /// `jump.jump` is deliberately not asserted (see `docs/stream1a.md`).
    pub fn validate(token: *const Token) void {
        assert(token.text.len <= constants.token_text_max);
        assert(token.line >= 0);
        assert(token.sequence >= 0);
        assert(token.curly >= 0 and token.curly <= nesting_depth_max_i16);
        assert(token.round >= 0 and token.round <= nesting_depth_max_i16);
        assert(token.bracket >= 0 and token.bracket <= nesting_depth_max_i16);
        if (token.next) |next| assert(next.previous == token);
        if (token.previous) |previous| assert(previous.next == token);
        if (token.jump) |jump| {
            assert(jump != token);
            const own = operator_of(token.kind());
            assert(own != null);
            assert(own == operator_of(jump.kind()));
            assert(side_of(token.kind()) != side_of(jump.kind()));
        }
        assert(token.is_valid());
    }
};

/// The bracket family of a kind, or null for `other`.
pub fn operator_of(kind: Kind) ?Operator {
    const result: ?Operator = switch (kind) {
        .curly_open, .curly_close => .curly,
        .round_open, .round_close => .round,
        .bracket_open, .bracket_close => .bracket,
        .other => null,
    };
    assert(result == null or @backingInt(result.?) < operator_count);
    assert((result == null) == (kind == .other));
    return result;
}

/// Which end of the pair a kind is, or null for `other`.
pub fn side_of(kind: Kind) ?Side {
    const result: ?Side = switch (kind) {
        .curly_open, .round_open, .bracket_open => .open,
        .curly_close, .round_close, .bracket_close => .close,
        .other => null,
    };
    assert((result == null) == (kind == .other));
    assert(result != .open or kind != .other);
    return result;
}
