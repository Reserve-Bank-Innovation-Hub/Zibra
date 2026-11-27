// SPDX-License-Identifier: Apache-2.0

//! The shared engine types: one declaration each, imported by every module.
//!
//! TigerBeetle keeps `Account`, `Transfer`, … in the root file and every other
//! module imports them; a second declaration of the same concept is a defect
//! even when it compiles. Stream 1a had no such file, so the token record, the
//! bracket families and the pattern chain root were declared in the first
//! module that needed them and re-exported by the next. This file is the single
//! declaration point: `grep -c "pub const Token = struct" src/` is one, and the
//! same for `Pattern`.
//!
//! What belongs here: the data every pass shares, with the invariants the field
//! types cannot express (`validate`, `is_valid`, `kind`, `depth`) and the C's
//! macro accessors. What does not: the opener stack, the pools and the lexer.
//!
//! Ownership is not decided here. Every slice and pointer field below has a row
//! in `src/owner.zig`'s table saying who keeps it alive and for how long, and a
//! comptime check in `src/types_tests.zig` fails to build when a reference
//! field is added without a row. The C mapping is in `docs/stream1a.md`; the
//! shared layer and its ratio are in `docs/stream05.md`.

const std = @import("std");
const assert = std.debug.assert;
const constants = @import("constants.zig");

/// Cobra's `NDEPTH`; the value lives in `constants.zig` with the capacities.
pub const nesting_depth_max: usize = constants.nesting_depth_max;

/// Number of bracket families: Cobra's `BRACKET_b + 1`.
pub const operator_count: usize = @typeInfo(Operator).@"enum".field_names.len;

/// Bracket families, numbered exactly as Cobra's `CURLY_b` (0), `ROUND_b` (1)
/// and `BRACKET_b` (2). The C indexes `Pre.lex_range` by them and sets
/// `sanitycheck` imbalance bits from them, so the numbers are data layout.
pub const Operator = enum(u2) {
    curly = 0,
    round = 1,
    bracket = 2,
};

/// Which end of a bracket pair a token is.
pub const Side = enum { open, close };

const nesting_depth_max_i16: i16 = @intCast(nesting_depth_max);

comptime {
    assert(@backingInt(Operator.curly) == 0);
    assert(@backingInt(Operator.round) == 1);
    assert(@backingInt(Operator.bracket) == 2);
    assert(operator_count == 3);
    assert(operator_count <= @bitSizeOf(u8));
    assert(nesting_depth_max > 0);
    assert(nesting_depth_max <= std.math.maxInt(i16));
}

/// The bracket class of a token, decided the way `cobra_prim.c:single` decides
/// it: by the first byte of the text. `single` switches on `buf[0]`, not on the
/// whole string, so this mirrors it exactly.
pub const Kind = enum(u3) {
    other,
    curly_open,
    curly_close,
    round_open,
    round_close,
    bracket_open,
    bracket_close,
};

/// One token: Cobra's C `Prim` record, reshaped for the rewrite.
///
/// Not an `extern` struct: the C stores `char *` and separately allocated bytes,
/// while Zig stores slices that keep their length, so the ABI differs on
/// purpose. The field order is the C order, and `types_tests.zig` checks it.
pub const Token = struct {
    /// C `fnm`: source file, null when Cobra would print `""`. Owned by the
    /// name table (`owner.Holder.interned`), like the C's shared `Files.s`.
    filename: ?[]const u8 = null,
    /// C `typ`: token class string (`ident`, `oper`, `key`, ...). Interned.
    class: []const u8 = "",
    /// C `txt`: token text, borrowed from the lexer's source buffer (`""` is a
    /// static literal). `src/owner.zig` records the owner and the lifetime.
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

    /// Builds a token with the text/class/location the caller supplies. The C
    /// `new_prim` copies the text into `hmalloc`; here the slices are borrowed
    /// and must outlive the token. `owner.intern_token` is the production path.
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
    /// text buffers; Zig derives it from the slice and cannot disagree.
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
    /// panic. The two must stay in sync.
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
    /// must be bidirectional in kind and opposite in side; Cobra's stale-opener
    /// rule can make two closers share one opener, so `jump.jump` symmetry is
    /// deliberately not asserted (see `docs/stream1a.md`).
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

/// C `prim` + `plst` + `count` + `cur`: one chain, its ends, its length and the
/// walk cursor. The C keeps these as globals; one `Pattern` per worker keeps
/// them from leaking between workers while preserving the same shape.
///
/// The root is owned by `pattern/pattern_pool.zig`; the tokens it links are
/// owned by `token/token_pool.zig`. Destroying a root never walks the chain.
pub const Pattern = struct {
    /// C `prim`: first token of the chain.
    first: ?*Token = null,
    /// C `plst`: last token of the chain.
    last: ?*Token = null,
    /// C `cur`: the walk cursor.
    cursor: ?*Token = null,
    /// C `count`: tokens in the chain.
    count: u32 = 0,

    pub fn init() Pattern {
        assert(nesting_depth_max > 0);
        const pattern = Pattern{};
        assert(pattern.count == 0);
        assert(pattern.first == null and pattern.last == null);
        return pattern;
    }

    /// C `new_prim`'s list half: link the token after `plst`, or make it the
    /// first token. `new_prim` also resets `nxt`, `jmp` and `bound`, which is
    /// repeated here so a recycled token cannot smuggle old links in.
    pub fn append(pattern: *Pattern, token: *Token) void {
        assert(pattern.count < std.math.maxInt(u32));
        assert(token.next == null);
        token.previous = pattern.last;
        token.jump = null;
        token.bound = null;
        if (pattern.last) |last| {
            assert(last.next == null);
            last.next = token;
        } else {
            assert(pattern.first == null);
            pattern.first = token;
        }
        pattern.last = token;
        pattern.count += 1;
        assert(pattern.last == token);
    }

    pub fn current(pattern: *const Pattern) ?*Token {
        assert(pattern.count <= std.math.maxInt(u32));
        assert(pattern.cursor == null or pattern.first != null);
        return pattern.cursor;
    }

    /// C `cobra_nxt`: advance one token, false at the end.
    pub fn next(pattern: *Pattern) bool {
        assert(pattern.count <= std.math.maxInt(u32));
        assert(pattern.cursor == null or pattern.last != null);
        pattern.cursor = if (pattern.cursor) |token| token.next else null;
        assert(pattern.cursor == null or pattern.count != 0);
        return pattern.cursor != null;
    }

    /// C `cobra_prv`: step back one token, false at the start.
    pub fn previous(pattern: *Pattern) bool {
        assert(pattern.count <= std.math.maxInt(u32));
        assert(pattern.cursor == null or pattern.first != null);
        pattern.cursor = if (pattern.cursor) |token| token.previous else null;
        assert(pattern.cursor == null or pattern.count != 0);
        return pattern.cursor != null;
    }

    /// C `cobra_rewind`: put the cursor back on the first token.
    pub fn rewind(pattern: *Pattern) bool {
        assert(pattern.first != null or pattern.count == 0);
        pattern.cursor = pattern.first;
        assert((pattern.cursor != null) == (pattern.count != 0));
        return pattern.cursor != null;
    }

    /// C `cobra_txt`: the current token's text, `""` when there is no cursor.
    pub fn text(pattern: *const Pattern) []const u8 {
        assert(pattern.count <= std.math.maxInt(u32));
        assert(pattern.cursor == null or pattern.cursor.?.text.len <= constants.token_text_max);
        return if (pattern.cursor) |token| token.text else "";
    }

    /// C `cobra_fnm`: the current token's file, `""` when unknown.
    pub fn filename(pattern: *const Pattern) []const u8 {
        assert(pattern.count <= std.math.maxInt(u32));
        assert(pattern.cursor == null or pattern.first != null);
        const token = pattern.cursor orelse return "";
        return token.filename orelse "";
    }

    /// C `cobra_lnr`: the current token's line, 0 without a cursor.
    pub fn line(pattern: *const Pattern) i32 {
        assert(pattern.count <= std.math.maxInt(u32));
        assert(pattern.cursor == null or pattern.cursor.?.line >= 0);
        return if (pattern.cursor) |token| token.line else 0;
    }

    /// C `cobra_typ`: the current token's class, `""` without a cursor.
    pub fn class_name(pattern: *const Pattern) []const u8 {
        assert(pattern.count <= std.math.maxInt(u32));
        assert(pattern.cursor == null or pattern.cursor.?.text.len <= constants.token_text_max);
        return if (pattern.cursor) |token| token.class else "";
    }

    /// C `cobra_lnr`'s sibling for the sequence number, used by `-tok` output.
    pub fn sequence(pattern: *const Pattern) i32 {
        assert(pattern.count <= std.math.maxInt(u32));
        assert(pattern.cursor == null or pattern.cursor.?.sequence >= 0);
        return if (pattern.cursor) |token| token.sequence else 0;
    }

    /// Checks the chain Cobra assumes: ends, length, back links and the
    /// non-decreasing `seq` order `post_process` relies on.
    pub fn validate(pattern: *const Pattern) void {
        assert(pattern.count <= std.math.maxInt(u32));
        if (pattern.first) |first| {
            assert(first.previous == null);
        } else {
            assert(pattern.last == null);
            assert(pattern.count == 0);
        }
        var seen: u32 = 0;
        var prior: ?*Token = null;
        var cursor = pattern.first;
        while (cursor) |token| {
            token.validate();
            assert(token.previous == prior);
            if (prior) |before| {
                assert(before.next == token);
                assert(before.sequence <= token.sequence);
            }
            prior = token;
            cursor = token.next;
            seen += 1;
            assert(seen <= pattern.count);
        }
        assert(seen == pattern.count);
        assert(prior == pattern.last);
    }
};

/// The C name for the same object (`Prim`): an alias, never a second type.
pub const Prim = Pattern;
