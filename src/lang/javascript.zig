// SPDX-License-Identifier: Apache-2.0

//! JavaScript descriptor: a representative, honest keyword set.
//!
//! The set is the ECMAScript 2023 reserved and contextual keywords, including
//! the strict-mode reserved words (`enum`, `implements`, `interface`,
//! `package`, `private`, `protected`, `public`). Declaration words whose C
//! counterpart Cobra already classifies keep that class: `let`, `var` and
//! `static` are `storage`, `const` is `qualifier`, and the access words are
//! `specifier`.
//!
//! Template literals interpolate, so `interpolation` is true and the backtick
//! is a delimiter. JavaScript has no preprocessor and no character literal:
//! `'x'` is a string, so `chars` is null and `'` is a string delimiter.

const std = @import("std");
const lang = @import("language.zig");
const Language = lang.Language;
const Keyword = lang.Keyword;
const Advisory = lang.Advisory;
const ruleset = lang.ruleset;

pub const language: Language = .{
    .name = "javascript",
    .extensions = &.{ "js", "mjs", "cjs", "jsx" },
    .keywords = &keyword_table,
    .directives = &.{},
    .line_comment = "//",
    .block_comment = .{ .open = "/*", .close = "*/" },
    .strings = .{ .delimiters = &.{ "\"", "'", "`" }, .interpolation = true },
    .chars = null,
    .case_sensitive = true,
    .members = .{ .dot = true },
    .advisories = &advisory_table,
    .tiger_style_ruleset = ruleset.tiger_style_javascript,
};

const keyword_table = [_]Keyword{
    .{ .text = "as", .class = .key },
    .{ .text = "async", .class = .key },
    .{ .text = "await", .class = .key },
    .{ .text = "break", .class = .key },
    .{ .text = "case", .class = .key },
    .{ .text = "catch", .class = .key },
    .{ .text = "class", .class = .key },
    .{ .text = "const", .class = .qualifier },
    .{ .text = "continue", .class = .key },
    .{ .text = "debugger", .class = .key },
    .{ .text = "default", .class = .key },
    .{ .text = "delete", .class = .key },
    .{ .text = "do", .class = .key },
    .{ .text = "else", .class = .key },
    .{ .text = "enum", .class = .key },
    .{ .text = "export", .class = .key },
    .{ .text = "extends", .class = .key },
    .{ .text = "false", .class = .key },
    .{ .text = "finally", .class = .key },
    .{ .text = "for", .class = .key },
    .{ .text = "from", .class = .key },
    .{ .text = "function", .class = .key },
    .{ .text = "if", .class = .key },
    .{ .text = "implements", .class = .key },
    .{ .text = "import", .class = .key },
    .{ .text = "in", .class = .key },
    .{ .text = "instanceof", .class = .key },
    .{ .text = "interface", .class = .key },
    .{ .text = "let", .class = .storage },
    .{ .text = "new", .class = .key },
    .{ .text = "null", .class = .key },
    .{ .text = "of", .class = .key },
    .{ .text = "package", .class = .key },
    .{ .text = "private", .class = .specifier },
    .{ .text = "protected", .class = .specifier },
    .{ .text = "public", .class = .specifier },
    .{ .text = "return", .class = .key },
    .{ .text = "static", .class = .storage },
    .{ .text = "super", .class = .key },
    .{ .text = "switch", .class = .key },
    .{ .text = "this", .class = .key },
    .{ .text = "throw", .class = .key },
    .{ .text = "true", .class = .key },
    .{ .text = "try", .class = .key },
    .{ .text = "typeof", .class = .key },
    .{ .text = "var", .class = .storage },
    .{ .text = "void", .class = .key },
    .{ .text = "while", .class = .key },
    .{ .text = "with", .class = .key },
    .{ .text = "yield", .class = .key },
};

const advisory_table = [_]Advisory{
    .{
        .label = "gc-dynamic",
        .detail = "JavaScript is garbage collected and dynamically typed, so memory-lifetime " ++
            "and type-strictness rules differ from the C rules.",
        .affects = &.{ ruleset.tiger_style_javascript, ruleset.cwe },
    },
};

test "descriptor is well formed" {
    try lang.validate(&language);
    try std.testing.expectEqualStrings("javascript", language.name);
    try std.testing.expect(language.hasKeyword("function"));
}
