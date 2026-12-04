// SPDX-License-Identifier: Apache-2.0

//! Go descriptor: a representative, honest keyword set.
//!
//! Go has 25 keywords; all of them are here, classified `key`, plus the
//! predeclared identifiers that behave like types (`bool`, `int`, `string`,
//! `error`, ...) as `type`, and the predeclared constants `nil`, `true`,
//! `false` and `iota` as `key` (Cobra classifies C++ `true`/`false` the same
//! way).
//!
//! Go has no preprocessor, so `directives` is empty, and `//` plus `/* */` are
//! its only comments. Raw strings use backticks, which carry no escapes; the
//! descriptor lists the backtick delimiters the way a lexer needs them, and
//! the escape rule is the lexer's business (a backtick literal must be scanned
//! without backslash processing).

const std = @import("std");
const lang = @import("language.zig");
const Language = lang.Language;
const Keyword = lang.Keyword;
const Advisory = lang.Advisory;
const ruleset = lang.ruleset;

pub const language: Language = .{
    .name = "go",
    .extensions = &.{"go"},
    .keywords = &keyword_table,
    .directives = &.{},
    .line_comment = "//",
    .block_comment = .{ .open = "/*", .close = "*/" },
    .strings = .{ .delimiters = &.{ "\"", "`" } },
    .chars = .{ .delimiter = "'" },
    .case_sensitive = true,
    .members = .{ .dot = true },
    .advisories = &advisory_table,
    .tiger_style_ruleset = ruleset.tiger_style_go,
};

const keyword_table = [_]Keyword{
    .{ .text = "break", .class = .key },
    .{ .text = "case", .class = .key },
    .{ .text = "chan", .class = .key },
    .{ .text = "const", .class = .qualifier },
    .{ .text = "continue", .class = .key },
    .{ .text = "default", .class = .key },
    .{ .text = "defer", .class = .key },
    .{ .text = "else", .class = .key },
    .{ .text = "fallthrough", .class = .key },
    .{ .text = "for", .class = .key },
    .{ .text = "func", .class = .key },
    .{ .text = "go", .class = .key },
    .{ .text = "goto", .class = .key },
    .{ .text = "if", .class = .key },
    .{ .text = "import", .class = .key },
    .{ .text = "interface", .class = .key },
    .{ .text = "map", .class = .key },
    .{ .text = "package", .class = .key },
    .{ .text = "range", .class = .key },
    .{ .text = "return", .class = .key },
    .{ .text = "select", .class = .key },
    .{ .text = "struct", .class = .key },
    .{ .text = "switch", .class = .key },
    .{ .text = "type", .class = .key },
    .{ .text = "var", .class = .storage },
    .{ .text = "false", .class = .key },
    .{ .text = "iota", .class = .key },
    .{ .text = "nil", .class = .key },
    .{ .text = "true", .class = .key },
    .{ .text = "any", .class = .type },
    .{ .text = "bool", .class = .type },
    .{ .text = "byte", .class = .type },
    .{ .text = "complex64", .class = .type },
    .{ .text = "complex128", .class = .type },
    .{ .text = "error", .class = .type },
    .{ .text = "float32", .class = .type },
    .{ .text = "float64", .class = .type },
    .{ .text = "int", .class = .type },
    .{ .text = "int8", .class = .type },
    .{ .text = "int16", .class = .type },
    .{ .text = "int32", .class = .type },
    .{ .text = "int64", .class = .type },
    .{ .text = "rune", .class = .type },
    .{ .text = "string", .class = .type },
    .{ .text = "uint", .class = .type },
    .{ .text = "uint8", .class = .type },
    .{ .text = "uint16", .class = .type },
    .{ .text = "uint32", .class = .type },
    .{ .text = "uint64", .class = .type },
    .{ .text = "uintptr", .class = .type },
};

const advisory_table = [_]Advisory{
    .{
        .label = "gc-goroutines",
        .detail = "Go is garbage collected and runs goroutines, so allocation-lifetime and " ++
            "thread-ownership rules differ from the C rules.",
        .affects = &.{ ruleset.tiger_style, ruleset.tiger_style_go, ruleset.cwe },
    },
};

test "descriptor is well formed" {
    try lang.validate(&language);
    try std.testing.expectEqualStrings("go", language.name);
    try std.testing.expect(language.hasKeyword("func"));
}
