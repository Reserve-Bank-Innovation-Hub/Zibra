// SPDX-License-Identifier: Apache-2.0

//! C# descriptor: a curated, representative keyword set.
//!
//! Cobra has no C# tag, so there is no C table to match byte for byte. The set
//! below is a curated subset of C#'s reserved and contextual keywords plus its
//! built-in types, **not an exhaustive grammar**. Contextual words that change
//! a declaration (`async`, `partial`, `required`, `record`, `yield`) are
//! `modifier`s; `readonly`/`volatile` are `qualifier`s; visibility words are
//! `specifier`s; `const`/`static` are `storage`.
//!
//! C# has no C-style preprocessor macros: `#if`/`#region` are compiler
//! directives over a fixed word set, not a macro expander, so `directives` is
//! empty here and the advisory says so.
//!
//! Syntax: `//` and `/* */` comments; `"` regular strings, `@"` verbatim
//! strings and `"""` raw strings; `$"` interpolates; `'c'` chars.

const std = @import("std");
const lang = @import("language.zig");
const Language = lang.Language;
const Keyword = lang.Keyword;
const Advisory = lang.Advisory;
const ruleset = lang.ruleset;

pub const language: Language = .{
    .name = "csharp",
    .extensions = &.{"cs"},
    .keywords = &keyword_table,
    // No macro preprocessor: `#if`/`#region` are fixed compiler directives.
    .directives = &.{},
    .line_comment = "//",
    .block_comment = .{ .open = "/*", .close = "*/" },
    .strings = .{
        .delimiters = &.{ "\"", "@\"", "\"\"\"", "$\"" },
        .triple_quotes = true,
        .interpolation = true,
    },
    .chars = .{ .delimiter = "'" },
    .case_sensitive = true,
    .members = .{ .dot = true },
    .advisories = &advisory_table,
    .tiger_style_ruleset = ruleset.tiger_style_csharp,
};

const keyword_table = [_]Keyword{
    .{ .text = "as", .class = .key },
    .{ .text = "base", .class = .key },
    .{ .text = "break", .class = .key },
    .{ .text = "case", .class = .key },
    .{ .text = "catch", .class = .key },
    .{ .text = "checked", .class = .key },
    .{ .text = "class", .class = .key },
    .{ .text = "continue", .class = .key },
    .{ .text = "default", .class = .key },
    .{ .text = "delegate", .class = .key },
    .{ .text = "do", .class = .key },
    .{ .text = "else", .class = .key },
    .{ .text = "enum", .class = .key },
    .{ .text = "event", .class = .key },
    .{ .text = "false", .class = .key },
    .{ .text = "finally", .class = .key },
    .{ .text = "fixed", .class = .key },
    .{ .text = "for", .class = .key },
    .{ .text = "foreach", .class = .key },
    .{ .text = "goto", .class = .key },
    .{ .text = "if", .class = .key },
    .{ .text = "in", .class = .key },
    .{ .text = "interface", .class = .key },
    .{ .text = "is", .class = .key },
    .{ .text = "lock", .class = .key },
    .{ .text = "namespace", .class = .key },
    .{ .text = "new", .class = .key },
    .{ .text = "null", .class = .key },
    .{ .text = "operator", .class = .key },
    .{ .text = "out", .class = .key },
    .{ .text = "params", .class = .key },
    .{ .text = "return", .class = .key },
    .{ .text = "sizeof", .class = .key },
    .{ .text = "stackalloc", .class = .key },
    .{ .text = "struct", .class = .key },
    .{ .text = "switch", .class = .key },
    .{ .text = "this", .class = .key },
    .{ .text = "throw", .class = .key },
    .{ .text = "true", .class = .key },
    .{ .text = "try", .class = .key },
    .{ .text = "typeof", .class = .key },
    .{ .text = "unchecked", .class = .key },
    .{ .text = "using", .class = .key },
    .{ .text = "while", .class = .key },
    .{ .text = "abstract", .class = .modifier },
    .{ .text = "async", .class = .modifier },
    .{ .text = "explicit", .class = .modifier },
    .{ .text = "extern", .class = .modifier },
    .{ .text = "implicit", .class = .modifier },
    .{ .text = "override", .class = .modifier },
    .{ .text = "partial", .class = .modifier },
    .{ .text = "record", .class = .modifier },
    .{ .text = "required", .class = .modifier },
    .{ .text = "sealed", .class = .modifier },
    .{ .text = "unsafe", .class = .modifier },
    .{ .text = "virtual", .class = .modifier },
    .{ .text = "yield", .class = .modifier },
    .{ .text = "readonly", .class = .qualifier },
    .{ .text = "ref", .class = .qualifier },
    .{ .text = "volatile", .class = .qualifier },
    .{ .text = "internal", .class = .specifier },
    .{ .text = "private", .class = .specifier },
    .{ .text = "protected", .class = .specifier },
    .{ .text = "public", .class = .specifier },
    .{ .text = "const", .class = .storage },
    .{ .text = "static", .class = .storage },
    .{ .text = "bool", .class = .type },
    .{ .text = "byte", .class = .type },
    .{ .text = "char", .class = .type },
    .{ .text = "decimal", .class = .type },
    .{ .text = "double", .class = .type },
    .{ .text = "dynamic", .class = .type },
    .{ .text = "float", .class = .type },
    .{ .text = "int", .class = .type },
    .{ .text = "long", .class = .type },
    .{ .text = "nint", .class = .type },
    .{ .text = "nuint", .class = .type },
    .{ .text = "object", .class = .type },
    .{ .text = "sbyte", .class = .type },
    .{ .text = "short", .class = .type },
    .{ .text = "string", .class = .type },
    .{ .text = "uint", .class = .type },
    .{ .text = "ulong", .class = .type },
    .{ .text = "ushort", .class = .type },
    .{ .text = "var", .class = .type },
    .{ .text = "void", .class = .type },
};

const advisory_table = [_]Advisory{
    .{
        .label = "managed-runtime",
        .detail = "C# runs on a managed, garbage-collected runtime and has no C-style " ++
            "preprocessor macros, so allocation-lifetime and macro rules do not apply.",
        .affects = &.{ ruleset.tiger_style, ruleset.tiger_style_csharp, ruleset.cwe },
    },
};

test "descriptor is well formed" {
    try lang.validate(&language);
    try std.testing.expectEqualStrings("csharp", language.name);
    try std.testing.expectEqual(@as(usize, 0), language.directives.len);
    try std.testing.expectEqual(@as(usize, 86), language.keywords.len);
    try std.testing.expect(language.hasKeyword("stackalloc"));
    try std.testing.expectEqual(@as(usize, 1), language.advisories.len);
}
