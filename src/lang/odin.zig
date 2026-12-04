// SPDX-License-Identifier: Apache-2.0

//! Odin descriptor: a curated, representative keyword set.
//!
//! Cobra has no Odin tag, so there is no C table to match byte for byte. The
//! set below is a curated subset of Odin's keywords, predeclared types and
//! predeclared constants, **not an exhaustive grammar**.
//!
//! Odin has no preprocessor, so `directives` is empty. `context` is
//! predeclared and threaded implicitly through every procedure, which is why
//! it is classified `qualifier`: it qualifies the call rather than naming an
//! entity. `using`, `distinct` and `dynamic` are `modifier`s because they
//! change the meaning of the declaration that follows, and `nil`/`true`/`false`
//! are `key`s, as C++ `true`/`false` are in Cobra.
//!
//! Syntax: `//` line comments, nested `/* */` block comments, `"` strings and
//! backtick raw strings, `'r'` rune literals.

const std = @import("std");
const lang = @import("language.zig");
const Language = lang.Language;
const Keyword = lang.Keyword;
const Advisory = lang.Advisory;
const ruleset = lang.ruleset;

pub const language: Language = .{
    .name = "odin",
    .extensions = &.{"odin"},
    .keywords = &keyword_table,
    // Odin has no preprocessor: there is no directive introducer at all.
    .directives = &.{},
    .line_comment = "//",
    .block_comment = .{ .open = "/*", .close = "*/", .nested = true },
    .strings = .{ .delimiters = &.{ "\"", "`" } },
    .chars = .{ .delimiter = "'" },
    .case_sensitive = true,
    .members = .{ .dot = true },
    .advisories = &advisory_table,
    .tiger_style_ruleset = ruleset.tiger_style_odin,
};

const keyword_table = [_]Keyword{
    .{ .text = "asm", .class = .key },
    .{ .text = "auto_cast", .class = .key },
    .{ .text = "bit_field", .class = .key },
    .{ .text = "break", .class = .key },
    .{ .text = "case", .class = .key },
    .{ .text = "cast", .class = .key },
    .{ .text = "cond", .class = .key },
    .{ .text = "context", .class = .qualifier },
    .{ .text = "continue", .class = .key },
    .{ .text = "defer", .class = .key },
    .{ .text = "do", .class = .key },
    .{ .text = "else", .class = .key },
    .{ .text = "enum", .class = .key },
    .{ .text = "fallthrough", .class = .key },
    .{ .text = "for", .class = .key },
    .{ .text = "foreign", .class = .key },
    .{ .text = "if", .class = .key },
    .{ .text = "import", .class = .key },
    .{ .text = "in", .class = .key },
    .{ .text = "map", .class = .key },
    .{ .text = "matrix", .class = .key },
    .{ .text = "not_in", .class = .key },
    .{ .text = "or_else", .class = .key },
    .{ .text = "or_return", .class = .key },
    .{ .text = "package", .class = .key },
    .{ .text = "proc", .class = .key },
    .{ .text = "return", .class = .key },
    .{ .text = "scalar", .class = .key },
    .{ .text = "sizeof", .class = .key },
    .{ .text = "struct", .class = .key },
    .{ .text = "switch", .class = .key },
    .{ .text = "transmute", .class = .key },
    .{ .text = "typeid", .class = .key },
    .{ .text = "union", .class = .key },
    .{ .text = "when", .class = .key },
    .{ .text = "where", .class = .key },
    .{ .text = "distinct", .class = .modifier },
    .{ .text = "dynamic", .class = .modifier },
    .{ .text = "using", .class = .modifier },
    .{ .text = "false", .class = .key },
    .{ .text = "nil", .class = .key },
    .{ .text = "true", .class = .key },
    .{ .text = "b16", .class = .type },
    .{ .text = "b32", .class = .type },
    .{ .text = "b64", .class = .type },
    .{ .text = "b8", .class = .type },
    .{ .text = "bool", .class = .type },
    .{ .text = "byte", .class = .type },
    .{ .text = "complex128", .class = .type },
    .{ .text = "complex32", .class = .type },
    .{ .text = "complex64", .class = .type },
    .{ .text = "cstring", .class = .type },
    .{ .text = "f16", .class = .type },
    .{ .text = "f32", .class = .type },
    .{ .text = "f64", .class = .type },
    .{ .text = "i128", .class = .type },
    .{ .text = "i16", .class = .type },
    .{ .text = "i32", .class = .type },
    .{ .text = "i64", .class = .type },
    .{ .text = "i8", .class = .type },
    .{ .text = "int", .class = .type },
    .{ .text = "quaternion128", .class = .type },
    .{ .text = "rawptr", .class = .type },
    .{ .text = "rune", .class = .type },
    .{ .text = "string", .class = .type },
    .{ .text = "u128", .class = .type },
    .{ .text = "u16", .class = .type },
    .{ .text = "u32", .class = .type },
    .{ .text = "u64", .class = .type },
    .{ .text = "u8", .class = .type },
    .{ .text = "uint", .class = .type },
    .{ .text = "uintptr", .class = .type },
};

const advisory_table = [_]Advisory{
    .{
        .label = "manual-memory-context",
        .detail = "Odin frees memory manually and threads an implicit `context` through " ++
            "calls, so allocation rules apply; it has no preprocessor.",
        .affects = &.{ ruleset.tiger_style, ruleset.tiger_style_odin, ruleset.cwe },
    },
};

test "descriptor is well formed" {
    try lang.validate(&language);
    try std.testing.expectEqualStrings("odin", language.name);
    try std.testing.expectEqual(@as(usize, 0), language.directives.len);
    try std.testing.expectEqual(@as(usize, 72), language.keywords.len);
    try std.testing.expect(language.hasKeyword("proc"));
    try std.testing.expectEqual(@as(usize, 1), language.advisories.len);
}
