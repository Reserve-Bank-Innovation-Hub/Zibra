// SPDX-License-Identifier: Apache-2.0

//! Python descriptor -- exact Cobra parity for the `python_t` tag.
//!
//! All 22 `python_t` rows of `c_name[]` appear here with their classes and
//! order. With `-python` the pinned lexer only classifies words carrying
//! `python_t`, so `if`, `for` and `while` are `ident` for Cobra today; that is
//! reproduced exactly rather than corrected, because rule scripts and JSON
//! consumers match on those classes.
//!
//! `-python` sets `no_cpp = 1`, so there is no preprocessor, `#` starts a line
//! comment and `directives` is empty. Triple-quoted strings are recognised
//! only in this mode (`triple_quoted()` in `cobra_lex.c`), hence
//! `triple_quotes = true` here and nowhere else.
//!
//! Python has no character type: `'x'` is a string, so `chars` is null while
//! `'` is a string delimiter. f-strings interpolate expressions, which is what
//! `interpolation` records.

const std = @import("std");
const lang = @import("language.zig");
const Language = lang.Language;
const Keyword = lang.Keyword;
const Advisory = lang.Advisory;
const ruleset = lang.ruleset;

pub const language: Language = .{
    .name = "python",
    .extensions = &.{ "py", "pyi", "pyw" },
    .keywords = &keyword_table,
    .directives = &.{},
    .line_comment = "#",
    .block_comment = null,
    .strings = .{
        .delimiters = &.{ "\"", "'" },
        .triple_quotes = true,
        .interpolation = true,
    },
    .chars = null,
    .case_sensitive = true,
    .members = .{ .dot = true },
    .advisories = &advisory_table,
    .tiger_style_ruleset = ruleset.tiger_style_python,
    .engine_flag = "-Python",
};

const keyword_table = [_]Keyword{
    .{ .text = "def", .class = .key },
    .{ .text = "del", .class = .key },
    .{ .text = "except", .class = .key },
    .{ .text = "exec", .class = .key },
    .{ .text = "from", .class = .key },
    .{ .text = "global", .class = .key },
    .{ .text = "lambda", .class = .key },
    .{ .text = "pass", .class = .key },
    .{ .text = "print", .class = .key },
    .{ .text = "elif", .class = .key },
    .{ .text = "is", .class = .key },
    .{ .text = "in", .class = .key },
    .{ .text = "raise", .class = .key },
    .{ .text = "and", .class = .key },
    .{ .text = "class", .class = .key },
    .{ .text = "not", .class = .key },
    .{ .text = "or", .class = .key },
    .{ .text = "try", .class = .key },
    .{ .text = "xor", .class = .key },
    .{ .text = "assert", .class = .key },
    .{ .text = "finally", .class = .key },
    .{ .text = "import", .class = .key },
};

const advisory_table = [_]Advisory{
    .{
        .label = "dynamic-no-preprocessor",
        .detail = "Python is dynamically typed and has no preprocessor, so C preprocessing, " ++
            "macro and static-type rules are not applicable.",
        .affects = &.{ ruleset.tiger_style, ruleset.cwe },
    },
};

test "descriptor is well formed" {
    try lang.validate(&language);
    try std.testing.expectEqualStrings("python", language.name);
    try std.testing.expect(language.hasKeyword("lambda"));
    // Pinned by `registry.zig` against `reference/upstream/src/cobra_lex.c`.
    try std.testing.expectEqual(@as(usize, 22), language.keywords.len);
}
