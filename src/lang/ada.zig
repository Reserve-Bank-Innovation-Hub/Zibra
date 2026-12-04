// SPDX-License-Identifier: Apache-2.0

//! Ada descriptor -- exact Cobra parity for the `ada_t` tag.
//!
//! All 64 `ada_t` rows of `c_name[]` appear here with their classes and order.
//! `-ada` sets `no_cpp = 1` in `cobra_prep.c`, so the language has no
//! preprocessor and `directives` is empty; `#` is therefore an ordinary
//! operator character for Ada, as it is in the pinned lexer.
//!
//! `case_sensitive` is false because Ada identifiers are case-insensitive. The
//! pinned lexer still matches keyword text with `strcmp` unless `-i` is given,
//! so the lexer stage must keep that behaviour for parity instead of folding
//! case from this flag on day one; the flag records the language, and the gap
//! is reported rather than hidden.
//!
//! Comments: Ada uses `--`. The pinned lexer also accepts `//` in every
//! non-HTML mode (see `case '/'` in `cobra_lex.c`), which is Cobra behaviour,
//! not Ada syntax, so `line_comment` names `--` only.
//! Ada has no block comment: `block_comment` is null even though Cobra's
//! `c_comment()` would strip `/* */` in any mode.
//!
//! Strings escape a quote by doubling it (`"a""b"`), which is what
//! `doubled_quote_escape` records; backslash is not an escape.

const std = @import("std");
const lang = @import("language.zig");
const Language = lang.Language;
const Keyword = lang.Keyword;
const Advisory = lang.Advisory;
const ruleset = lang.ruleset;

pub const language: Language = .{
    .name = "ada",
    .extensions = &.{ "ada", "ads", "adb" },
    .keywords = &keyword_table,
    .directives = &.{},
    .line_comment = "--",
    .block_comment = null,
    .strings = .{ .delimiters = &.{"\""}, .escapes = false, .doubled_quote_escape = true },
    .chars = .{ .delimiter = "'", .escapes = false },
    .case_sensitive = false,
    .members = .{ .dot = true },
    .advisories = &advisory_table,
    .tiger_style_ruleset = ruleset.tiger_style_ada,
    .engine_flag = "-Ada",
};

const keyword_table = [_]Keyword{
    .{ .text = "abort", .class = .key },
    .{ .text = "abs", .class = .key },
    .{ .text = "accept", .class = .key },
    .{ .text = "access", .class = .key },
    .{ .text = "aliased", .class = .key },
    .{ .text = "all", .class = .key },
    .{ .text = "array", .class = .key },
    .{ .text = "at", .class = .key },
    .{ .text = "begin", .class = .key },
    .{ .text = "body", .class = .key },
    .{ .text = "constant", .class = .key },
    .{ .text = "declare", .class = .key },
    .{ .text = "delay", .class = .key },
    .{ .text = "delta", .class = .key },
    .{ .text = "digits", .class = .key },
    .{ .text = "elsif", .class = .key },
    .{ .text = "end", .class = .key },
    .{ .text = "entry", .class = .key },
    .{ .text = "exception", .class = .key },
    .{ .text = "exit", .class = .key },
    .{ .text = "function", .class = .key },
    .{ .text = "generic", .class = .key },
    .{ .text = "is", .class = .key },
    .{ .text = "in", .class = .key },
    .{ .text = "limited", .class = .key },
    .{ .text = "loop", .class = .key },
    .{ .text = "mod", .class = .key },
    .{ .text = "null", .class = .key },
    .{ .text = "of", .class = .key },
    .{ .text = "others", .class = .key },
    .{ .text = "out", .class = .key },
    .{ .text = "overriding", .class = .key },
    .{ .text = "procedure", .class = .key },
    .{ .text = "range", .class = .key },
    .{ .text = "record", .class = .key },
    .{ .text = "raise", .class = .key },
    .{ .text = "rem", .class = .key },
    .{ .text = "renames", .class = .key },
    .{ .text = "requeue", .class = .key },
    .{ .text = "reverse", .class = .key },
    .{ .text = "select", .class = .key },
    .{ .text = "separate", .class = .key },
    .{ .text = "some", .class = .key },
    .{ .text = "subtype", .class = .key },
    .{ .text = "tagged", .class = .key },
    .{ .text = "task", .class = .key },
    .{ .text = "terminate", .class = .key },
    .{ .text = "then", .class = .key },
    .{ .text = "type", .class = .key },
    .{ .text = "until", .class = .key },
    .{ .text = "use", .class = .key },
    .{ .text = "with", .class = .key },
    .{ .text = "when", .class = .key },
    .{ .text = "abstract", .class = .key },
    .{ .text = "and", .class = .key },
    .{ .text = "interface", .class = .key },
    .{ .text = "new", .class = .key },
    .{ .text = "not", .class = .key },
    .{ .text = "or", .class = .key },
    .{ .text = "package", .class = .key },
    .{ .text = "private", .class = .specifier },
    .{ .text = "protected", .class = .specifier },
    .{ .text = "synchronized", .class = .key },
    .{ .text = "xor", .class = .key },
};

const advisory_table = [_]Advisory{
    .{
        .label = "no-preprocessor",
        .detail = "Ada has no C preprocessor and is strongly typed, so preprocessing, " ++
            "macro and implicit-conversion rules are not applicable.",
        .affects = &.{ ruleset.tiger_style_ada, ruleset.cwe },
    },
};

test "descriptor is well formed" {
    try lang.validate(&language);
    try std.testing.expectEqualStrings("ada", language.name);
    try std.testing.expect(language.hasKeyword("begin"));
    // Pinned by `registry.zig` against `reference/upstream/src/cobra_lex.c`.
    try std.testing.expectEqual(@as(usize, 64), language.keywords.len);
}
