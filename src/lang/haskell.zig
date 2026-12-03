// SPDX-License-Identifier: Apache-2.0

//! Haskell descriptor: layout-sensitive, lazy, and without a preprocessor.
//!
//! `-- ` starts a line comment and `{- -}` a block comment, which nests. The
//! language has no braces, no preprocessor and no macro layer. Block structure
//! comes from indentation, so the lexer reports the indentation of the next
//! line the same way it does for Python. Qualified names use `.` (`Data.Map`),
//! so `members.dot` is set.
//!
//! The keywords below are the Haskell 2010 report's reserved words. Pragmas
//! (`{-# ... #-}`) are comments to the lexer, so `directives` is empty.

const std = @import("std");
const lang = @import("language.zig");
const Language = lang.Language;
const Keyword = lang.Keyword;
const Advisory = lang.Advisory;
const ruleset = lang.ruleset;

pub const language: Language = .{
    .name = "haskell",
    .extensions = &.{ "hs", "lhs" },
    .keywords = &keyword_table,
    .directives = &.{},
    .line_comment = "--",
    .block_comment = .{ .open = "{-", .close = "-}", .nested = true },
    .strings = .{ .delimiters = &.{"\""} },
    .chars = .{ .delimiter = "'" },
    .case_sensitive = true,
    .members = .{ .dot = true },
    .advisories = &advisory_table,
    .tiger_style_ruleset = ruleset.tiger_style_haskell,
};

const keyword_table = [_]Keyword{
    .{ .text = "case", .class = .key },
    .{ .text = "class", .class = .key },
    .{ .text = "data", .class = .key },
    .{ .text = "default", .class = .key },
    .{ .text = "deriving", .class = .key },
    .{ .text = "do", .class = .key },
    .{ .text = "else", .class = .key },
    .{ .text = "foreign", .class = .key },
    .{ .text = "if", .class = .key },
    .{ .text = "import", .class = .key },
    .{ .text = "in", .class = .key },
    .{ .text = "infix", .class = .key },
    .{ .text = "infixl", .class = .key },
    .{ .text = "infixr", .class = .key },
    .{ .text = "instance", .class = .key },
    .{ .text = "let", .class = .key },
    .{ .text = "module", .class = .key },
    .{ .text = "newtype", .class = .key },
    .{ .text = "of", .class = .key },
    .{ .text = "then", .class = .key },
    .{ .text = "type", .class = .key },
    .{ .text = "where", .class = .key },
};

const advisory_table = [_]Advisory{
    .{
        .label = "lazy-no-preprocessor",
        .detail = "Haskell is lazy and has no preprocessor or braces. Layout carries block " ++
            "structure, so preprocessing and brace rules are not applicable.",
        .affects = &.{ ruleset.tiger_style, ruleset.cwe },
    },
};

test "descriptor is well formed" {
    try lang.validate(&language);
    try std.testing.expectEqualStrings("haskell", language.name);
    try std.testing.expect(language.hasKeyword("where"));
}
