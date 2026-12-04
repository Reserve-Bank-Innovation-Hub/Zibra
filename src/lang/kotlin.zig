// SPDX-License-Identifier: Apache-2.0

//! Kotlin descriptor: a curated, representative keyword set.
//!
//! Cobra has no Kotlin tag, so there is no C table to match byte for byte. The
//! set below is a curated subset of Kotlin's hard and soft keywords plus the
//! common types of `kotlin.*`, **not an exhaustive grammar**. `val`/`var` are
//! `storage` because they are declaration forms, declaration modifiers
//! (`data`, `inline`, `suspend`, `lateinit`, …) are `modifier`s, and the
//! visibility words are `specifier`s.
//!
//! Kotlin has no preprocessor, so `directives` is empty; annotations (`@Foo`)
//! are language syntax, not directives.
//!
//! Syntax: `//` and nested `/* */` comments; `"` strings, `"""` raw
//! (triple-quoted) strings, `$` interpolation; `'c'` character literals.

const std = @import("std");
const lang = @import("language.zig");
const Language = lang.Language;
const Keyword = lang.Keyword;
const Advisory = lang.Advisory;
const ruleset = lang.ruleset;

pub const language: Language = .{
    .name = "kotlin",
    .extensions = &.{ "kt", "kts" },
    .keywords = &keyword_table,
    // Kotlin has no preprocessor: annotations are not directives.
    .directives = &.{},
    .line_comment = "//",
    .block_comment = .{ .open = "/*", .close = "*/", .nested = true },
    .strings = .{
        .delimiters = &.{"\""},
        .triple_quotes = true,
        .interpolation = true,
    },
    .chars = .{ .delimiter = "'" },
    .case_sensitive = true,
    .members = .{ .dot = true },
    .advisories = &advisory_table,
    .tiger_style_ruleset = ruleset.tiger_style_kotlin,
};

const keyword_table = [_]Keyword{
    .{ .text = "as", .class = .key },
    .{ .text = "break", .class = .key },
    .{ .text = "class", .class = .key },
    .{ .text = "continue", .class = .key },
    .{ .text = "do", .class = .key },
    .{ .text = "else", .class = .key },
    .{ .text = "false", .class = .key },
    .{ .text = "for", .class = .key },
    .{ .text = "fun", .class = .key },
    .{ .text = "if", .class = .key },
    .{ .text = "in", .class = .key },
    .{ .text = "interface", .class = .key },
    .{ .text = "is", .class = .key },
    .{ .text = "null", .class = .key },
    .{ .text = "object", .class = .key },
    .{ .text = "package", .class = .key },
    .{ .text = "return", .class = .key },
    .{ .text = "super", .class = .key },
    .{ .text = "this", .class = .key },
    .{ .text = "throw", .class = .key },
    .{ .text = "true", .class = .key },
    .{ .text = "try", .class = .key },
    .{ .text = "typealias", .class = .key },
    .{ .text = "typeof", .class = .key },
    .{ .text = "when", .class = .key },
    .{ .text = "while", .class = .key },
    .{ .text = "abstract", .class = .modifier },
    .{ .text = "actual", .class = .modifier },
    .{ .text = "annotation", .class = .modifier },
    .{ .text = "companion", .class = .modifier },
    .{ .text = "const", .class = .modifier },
    .{ .text = "crossinline", .class = .modifier },
    .{ .text = "data", .class = .modifier },
    .{ .text = "enum", .class = .modifier },
    .{ .text = "expect", .class = .modifier },
    .{ .text = "external", .class = .modifier },
    .{ .text = "final", .class = .modifier },
    .{ .text = "infix", .class = .modifier },
    .{ .text = "inline", .class = .modifier },
    .{ .text = "inner", .class = .modifier },
    .{ .text = "lateinit", .class = .modifier },
    .{ .text = "noinline", .class = .modifier },
    .{ .text = "open", .class = .modifier },
    .{ .text = "operator", .class = .modifier },
    .{ .text = "override", .class = .modifier },
    .{ .text = "reified", .class = .modifier },
    .{ .text = "sealed", .class = .modifier },
    .{ .text = "suspend", .class = .modifier },
    .{ .text = "tailrec", .class = .modifier },
    .{ .text = "vararg", .class = .modifier },
    .{ .text = "internal", .class = .specifier },
    .{ .text = "private", .class = .specifier },
    .{ .text = "protected", .class = .specifier },
    .{ .text = "public", .class = .specifier },
    .{ .text = "val", .class = .storage },
    .{ .text = "var", .class = .storage },
    .{ .text = "Any", .class = .type },
    .{ .text = "Boolean", .class = .type },
    .{ .text = "Byte", .class = .type },
    .{ .text = "Char", .class = .type },
    .{ .text = "Double", .class = .type },
    .{ .text = "Float", .class = .type },
    .{ .text = "Int", .class = .type },
    .{ .text = "Long", .class = .type },
    .{ .text = "Nothing", .class = .type },
    .{ .text = "Short", .class = .type },
    .{ .text = "String", .class = .type },
    .{ .text = "Unit", .class = .type },
};

const advisory_table = [_]Advisory{
    .{
        .label = "jvm-gc",
        .detail = "Kotlin runs on the JVM and is garbage collected, so allocation-lifetime " ++
            "rules do not apply; it has no preprocessor.",
        .affects = &.{ ruleset.tiger_style, ruleset.tiger_style_kotlin, ruleset.cwe },
    },
};

test "descriptor is well formed" {
    try lang.validate(&language);
    try std.testing.expectEqualStrings("kotlin", language.name);
    try std.testing.expectEqual(@as(usize, 0), language.directives.len);
    try std.testing.expectEqual(@as(usize, 68), language.keywords.len);
    try std.testing.expect(language.hasKeyword("fun"));
    try std.testing.expectEqual(@as(usize, 1), language.advisories.len);
}
