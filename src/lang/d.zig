// SPDX-License-Identifier: Apache-2.0

//! D descriptor: a curated, representative keyword set.
//!
//! Cobra has no D tag, so there is no C table to match byte for byte. The set
//! below is a curated subset of D's keywords, storage classes and basic types,
//! **not an exhaustive grammar**.
//!
//! D has no preprocessor: `version`, `debug` and `static if` are language
//! constructs, not directives, so `directives` is empty. `const`, `immutable`,
//! `shared`, `inout`, `scope` and `lazy` are `qualifier`s because they
//! constrain a value, storage classes (`static`, `extern`, `auto`) are
//! `storage`, and visibility words are `specifier`s.
//!
//! Syntax: `//` and `/* */` comments (D also has nesting `/+ +/` comments,
//! which a lexer must add deliberately), `"` and backtick strings, `'c'` chars.

const std = @import("std");
const lang = @import("language.zig");
const Language = lang.Language;
const Keyword = lang.Keyword;
const Advisory = lang.Advisory;
const ruleset = lang.ruleset;

pub const language: Language = .{
    .name = "d",
    .extensions = &.{ "d", "di" },
    .keywords = &keyword_table,
    // D has no preprocessor: `version`/`debug` are language constructs.
    .directives = &.{},
    .line_comment = "//",
    .block_comment = .{ .open = "/*", .close = "*/" },
    .strings = .{ .delimiters = &.{ "\"", "`" } },
    .chars = .{ .delimiter = "'" },
    .case_sensitive = true,
    .members = .{ .dot = true },
    .advisories = &advisory_table,
    .tiger_style_ruleset = ruleset.tiger_style_d,
};

const keyword_table = [_]Keyword{
    .{ .text = "alias", .class = .key },
    .{ .text = "align", .class = .key },
    .{ .text = "asm", .class = .key },
    .{ .text = "assert", .class = .key },
    .{ .text = "body", .class = .key },
    .{ .text = "break", .class = .key },
    .{ .text = "case", .class = .key },
    .{ .text = "cast", .class = .key },
    .{ .text = "catch", .class = .key },
    .{ .text = "class", .class = .key },
    .{ .text = "continue", .class = .key },
    .{ .text = "debug", .class = .key },
    .{ .text = "default", .class = .key },
    .{ .text = "delegate", .class = .key },
    .{ .text = "delete", .class = .key },
    .{ .text = "deprecated", .class = .key },
    .{ .text = "do", .class = .key },
    .{ .text = "else", .class = .key },
    .{ .text = "enum", .class = .key },
    .{ .text = "finally", .class = .key },
    .{ .text = "for", .class = .key },
    .{ .text = "foreach", .class = .key },
    .{ .text = "foreach_reverse", .class = .key },
    .{ .text = "function", .class = .key },
    .{ .text = "goto", .class = .key },
    .{ .text = "if", .class = .key },
    .{ .text = "import", .class = .key },
    .{ .text = "in", .class = .key },
    .{ .text = "interface", .class = .key },
    .{ .text = "invariant", .class = .key },
    .{ .text = "is", .class = .key },
    .{ .text = "macro", .class = .key },
    .{ .text = "mixin", .class = .key },
    .{ .text = "module", .class = .key },
    .{ .text = "new", .class = .key },
    .{ .text = "null", .class = .key },
    .{ .text = "out", .class = .key },
    .{ .text = "pragma", .class = .key },
    .{ .text = "return", .class = .key },
    .{ .text = "struct", .class = .key },
    .{ .text = "super", .class = .key },
    .{ .text = "switch", .class = .key },
    .{ .text = "synchronized", .class = .key },
    .{ .text = "template", .class = .key },
    .{ .text = "this", .class = .key },
    .{ .text = "throw", .class = .key },
    .{ .text = "try", .class = .key },
    .{ .text = "typeid", .class = .key },
    .{ .text = "typeof", .class = .key },
    .{ .text = "union", .class = .key },
    .{ .text = "unittest", .class = .key },
    .{ .text = "version", .class = .key },
    .{ .text = "while", .class = .key },
    .{ .text = "with", .class = .key },
    .{ .text = "false", .class = .key },
    .{ .text = "true", .class = .key },
    .{ .text = "abstract", .class = .modifier },
    .{ .text = "final", .class = .modifier },
    .{ .text = "nothrow", .class = .modifier },
    .{ .text = "override", .class = .modifier },
    .{ .text = "pure", .class = .modifier },
    .{ .text = "const", .class = .qualifier },
    .{ .text = "immutable", .class = .qualifier },
    .{ .text = "inout", .class = .qualifier },
    .{ .text = "lazy", .class = .qualifier },
    .{ .text = "ref", .class = .qualifier },
    .{ .text = "scope", .class = .qualifier },
    .{ .text = "shared", .class = .qualifier },
    .{ .text = "export", .class = .specifier },
    .{ .text = "package", .class = .specifier },
    .{ .text = "private", .class = .specifier },
    .{ .text = "protected", .class = .specifier },
    .{ .text = "public", .class = .specifier },
    .{ .text = "auto", .class = .storage },
    .{ .text = "extern", .class = .storage },
    .{ .text = "static", .class = .storage },
    .{ .text = "bool", .class = .type },
    .{ .text = "byte", .class = .type },
    .{ .text = "cdouble", .class = .type },
    .{ .text = "cent", .class = .type },
    .{ .text = "cfloat", .class = .type },
    .{ .text = "char", .class = .type },
    .{ .text = "creal", .class = .type },
    .{ .text = "dchar", .class = .type },
    .{ .text = "double", .class = .type },
    .{ .text = "float", .class = .type },
    .{ .text = "idouble", .class = .type },
    .{ .text = "ifloat", .class = .type },
    .{ .text = "int", .class = .type },
    .{ .text = "ireal", .class = .type },
    .{ .text = "long", .class = .type },
    .{ .text = "real", .class = .type },
    .{ .text = "short", .class = .type },
    .{ .text = "ubyte", .class = .type },
    .{ .text = "ucent", .class = .type },
    .{ .text = "uint", .class = .type },
    .{ .text = "ulong", .class = .type },
    .{ .text = "ushort", .class = .type },
    .{ .text = "void", .class = .type },
    .{ .text = "wchar", .class = .type },
};

const advisory_table = [_]Advisory{
    .{
        .label = "optional-gc",
        .detail = "D may run with or without its garbage collector while `free` stays " ++
            "manual, so allocation-lifetime rules may or may not apply.",
        .affects = &.{ ruleset.tiger_style, ruleset.tiger_style_d, ruleset.cwe },
    },
};

test "descriptor is well formed" {
    try lang.validate(&language);
    try std.testing.expectEqualStrings("d", language.name);
    try std.testing.expectEqual(@as(usize, 0), language.directives.len);
    try std.testing.expectEqual(@as(usize, 100), language.keywords.len);
    try std.testing.expect(language.hasKeyword("foreach_reverse"));
    try std.testing.expectEqual(@as(usize, 1), language.advisories.len);
}
