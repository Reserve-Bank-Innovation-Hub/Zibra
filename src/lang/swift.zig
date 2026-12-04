// SPDX-License-Identifier: Apache-2.0

//! Swift descriptor: a curated, representative keyword set.
//!
//! Cobra has no Swift tag, so there is no C table to match byte for byte. The
//! set below is a curated subset of Swift's declaration, statement,
//! expression and pattern keywords plus its standard types, **not an
//! exhaustive grammar**. Declaration modifiers (`lazy`, `override`, `weak`,
//! `unowned`, `mutating`, …) are `modifier`s, visibility words are
//! `specifier`s and `inout` is a `qualifier`.
//!
//! Swift has no preprocessor, so `directives` is empty; `#if`/`#available`
//! are conditional-compilation constructs over fixed words, not a macro
//! expander.
//!
//! Syntax: `//` and nested `/* */` comments; `"` strings, `"""` multiline
//! strings and `\(...)` interpolation. Swift has no character literal —
//! `Character` is written as a string — so `chars` is null.

const std = @import("std");
const lang = @import("language.zig");
const Language = lang.Language;
const Keyword = lang.Keyword;
const Advisory = lang.Advisory;
const ruleset = lang.ruleset;

pub const language: Language = .{
    .name = "swift",
    .extensions = &.{"swift"},
    .keywords = &keyword_table,
    // No macro preprocessor: `#if`/`#available` are fixed-word constructs.
    .directives = &.{},
    .line_comment = "//",
    .block_comment = .{ .open = "/*", .close = "*/", .nested = true },
    .strings = .{
        .delimiters = &.{"\""},
        .triple_quotes = true,
        .interpolation = true,
    },
    .chars = null,
    .case_sensitive = true,
    .members = .{ .dot = true },
    .advisories = &advisory_table,
    .tiger_style_ruleset = ruleset.tiger_style_swift,
};

const keyword_table = [_]Keyword{
    .{ .text = "as", .class = .key },
    .{ .text = "associatedtype", .class = .key },
    .{ .text = "break", .class = .key },
    .{ .text = "case", .class = .key },
    .{ .text = "catch", .class = .key },
    .{ .text = "continue", .class = .key },
    .{ .text = "default", .class = .key },
    .{ .text = "defer", .class = .key },
    .{ .text = "deinit", .class = .key },
    .{ .text = "do", .class = .key },
    .{ .text = "else", .class = .key },
    .{ .text = "enum", .class = .key },
    .{ .text = "extension", .class = .key },
    .{ .text = "fallthrough", .class = .key },
    .{ .text = "false", .class = .key },
    .{ .text = "for", .class = .key },
    .{ .text = "func", .class = .key },
    .{ .text = "guard", .class = .key },
    .{ .text = "if", .class = .key },
    .{ .text = "import", .class = .key },
    .{ .text = "in", .class = .key },
    .{ .text = "init", .class = .key },
    .{ .text = "is", .class = .key },
    .{ .text = "nil", .class = .key },
    .{ .text = "operator", .class = .key },
    .{ .text = "precedencegroup", .class = .key },
    .{ .text = "protocol", .class = .key },
    .{ .text = "repeat", .class = .key },
    .{ .text = "return", .class = .key },
    .{ .text = "rethrows", .class = .key },
    .{ .text = "self", .class = .key },
    .{ .text = "struct", .class = .key },
    .{ .text = "subscript", .class = .key },
    .{ .text = "super", .class = .key },
    .{ .text = "switch", .class = .key },
    .{ .text = "throw", .class = .key },
    .{ .text = "throws", .class = .key },
    .{ .text = "true", .class = .key },
    .{ .text = "try", .class = .key },
    .{ .text = "typealias", .class = .key },
    .{ .text = "where", .class = .key },
    .{ .text = "while", .class = .key },
    .{ .text = "actor", .class = .modifier },
    .{ .text = "any", .class = .modifier },
    .{ .text = "async", .class = .modifier },
    .{ .text = "convenience", .class = .modifier },
    .{ .text = "didSet", .class = .modifier },
    .{ .text = "dynamic", .class = .modifier },
    .{ .text = "final", .class = .modifier },
    .{ .text = "indirect", .class = .modifier },
    .{ .text = "lazy", .class = .modifier },
    .{ .text = "mutating", .class = .modifier },
    .{ .text = "nonmutating", .class = .modifier },
    .{ .text = "override", .class = .modifier },
    .{ .text = "required", .class = .modifier },
    .{ .text = "some", .class = .modifier },
    .{ .text = "static", .class = .modifier },
    .{ .text = "unowned", .class = .modifier },
    .{ .text = "weak", .class = .modifier },
    .{ .text = "willSet", .class = .modifier },
    .{ .text = "inout", .class = .qualifier },
    .{ .text = "fileprivate", .class = .specifier },
    .{ .text = "internal", .class = .specifier },
    .{ .text = "open", .class = .specifier },
    .{ .text = "package", .class = .specifier },
    .{ .text = "private", .class = .specifier },
    .{ .text = "public", .class = .specifier },
    .{ .text = "let", .class = .storage },
    .{ .text = "var", .class = .storage },
    .{ .text = "Any", .class = .type },
    .{ .text = "AnyObject", .class = .type },
    .{ .text = "Bool", .class = .type },
    .{ .text = "Character", .class = .type },
    .{ .text = "Double", .class = .type },
    .{ .text = "Float", .class = .type },
    .{ .text = "Int", .class = .type },
    .{ .text = "Int16", .class = .type },
    .{ .text = "Int32", .class = .type },
    .{ .text = "Int64", .class = .type },
    .{ .text = "Int8", .class = .type },
    .{ .text = "String", .class = .type },
    .{ .text = "UInt", .class = .type },
    .{ .text = "UInt16", .class = .type },
    .{ .text = "UInt32", .class = .type },
    .{ .text = "UInt64", .class = .type },
    .{ .text = "UInt8", .class = .type },
    .{ .text = "Void", .class = .type },
};

const advisory_table = [_]Advisory{
    .{
        .label = "arc-memory",
        .detail = "Swift manages memory with automatic reference counting, so manual " ++
            "free-after-init rules do not apply; it has no preprocessor.",
        .affects = &.{ ruleset.tiger_style, ruleset.tiger_style_swift, ruleset.cwe },
    },
};

test "descriptor is well formed" {
    try lang.validate(&language);
    try std.testing.expectEqualStrings("swift", language.name);
    try std.testing.expectEqual(@as(usize, 0), language.directives.len);
    try std.testing.expectEqual(@as(usize, 87), language.keywords.len);
    try std.testing.expect(language.hasKeyword("guard"));
    try std.testing.expectEqual(@as(usize, 1), language.advisories.len);
}
