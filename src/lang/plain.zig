// SPDX-License-Identifier: Apache-2.0

//! Plain-text fallback descriptor: no keywords, no syntax.
//!
//! `plain` is the language used when nothing better is known: every word is an
//! `ident`, every punctuation character is an `oper`, and no comment or string
//! syntax is claimed. That makes it useful for `-plain` sweeps over arbitrary
//! files and harmless as a default, because it can never misclassify a
//! keyword: `keyword()` is null for everything.
//!
//! `strings` is empty for the same reason; a lexer must treat an empty
//! delimiter list as "no string literals", not as a fallback to double quotes.

const std = @import("std");
const lang = @import("language.zig");
const Language = lang.Language;
const Keyword = lang.Keyword;
const Advisory = lang.Advisory;
const ruleset = lang.ruleset;

pub const language: Language = .{
    .name = "plain",
    .extensions = &.{ "txt", "text" },
    .keywords = &.{},
    .directives = &.{},
    .line_comment = null,
    .block_comment = null,
    .strings = .{ .delimiters = &.{}, .escapes = false },
    .chars = null,
    .case_sensitive = true,
    .members = .{},
    .advisories = &advisory_table,
    .tiger_style_ruleset = "",
};

const advisory_table = [_]Advisory{
    .{
        .label = "no-syntax",
        .detail = "Plain text has no keywords, comments or literal syntax and is lexed as " ++
            "identifiers and operators, so code rules are not applicable.",
    },
};

test "descriptor is well formed" {
    try lang.validate(&language);
    try std.testing.expectEqualStrings("plain", language.name);
    try std.testing.expectEqual(@as(usize, 0), language.keywords.len);
    try std.testing.expect(!language.hasKeyword("if"));
    try std.testing.expectEqual(@as(usize, 0), language.strings.delimiters.len);
}
