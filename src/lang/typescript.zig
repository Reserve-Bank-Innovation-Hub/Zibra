// SPDX-License-Identifier: Apache-2.0

//! TypeScript descriptor: JavaScript plus its type-level keywords.
//!
//! The table is the JavaScript set extended with `abstract`, `declare`,
//! `satisfies`, `readonly`, `keyof` and the other type operators, so a `.ts`
//! file gets `type`/`interface`/`namespace` classified as `key` and
//! `readonly` as `qualifier`. It is deliberately a separate, literal table
//! rather than `javascript.language.keywords ++ extra`: descriptors are data,
//! and a table you can read is a table you can review.
//!
//! TypeScript has no preprocessor and is garbage collected, like JavaScript.

const std = @import("std");
const lang = @import("language.zig");
const Language = lang.Language;
const Keyword = lang.Keyword;
const Advisory = lang.Advisory;
const ruleset = lang.ruleset;

pub const language: Language = .{
    .name = "typescript",
    .extensions = &.{ "ts", "mts", "cts", "tsx" },
    .keywords = &keyword_table,
    .directives = &.{},
    .line_comment = "//",
    .block_comment = .{ .open = "/*", .close = "*/" },
    .strings = .{ .delimiters = &.{ "\"", "'", "`" }, .interpolation = true },
    .chars = null,
    .case_sensitive = true,
    .members = .{ .dot = true },
    .advisories = &advisory_table,
    .tiger_style_ruleset = ruleset.tiger_style_typescript,
};

const keyword_table = [_]Keyword{
    .{ .text = "abstract", .class = .modifier },
    .{ .text = "any", .class = .type },
    .{ .text = "as", .class = .key },
    .{ .text = "asserts", .class = .key },
    .{ .text = "async", .class = .key },
    .{ .text = "await", .class = .key },
    .{ .text = "bigint", .class = .type },
    .{ .text = "boolean", .class = .type },
    .{ .text = "break", .class = .key },
    .{ .text = "case", .class = .key },
    .{ .text = "catch", .class = .key },
    .{ .text = "class", .class = .key },
    .{ .text = "const", .class = .qualifier },
    .{ .text = "continue", .class = .key },
    .{ .text = "debugger", .class = .key },
    .{ .text = "declare", .class = .modifier },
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
    .{ .text = "infer", .class = .key },
    .{ .text = "instanceof", .class = .key },
    .{ .text = "interface", .class = .key },
    .{ .text = "keyof", .class = .key },
    .{ .text = "let", .class = .storage },
    .{ .text = "module", .class = .key },
    .{ .text = "namespace", .class = .key },
    .{ .text = "never", .class = .type },
    .{ .text = "new", .class = .key },
    .{ .text = "null", .class = .key },
    .{ .text = "number", .class = .type },
    .{ .text = "object", .class = .type },
    .{ .text = "of", .class = .key },
    .{ .text = "override", .class = .modifier },
    .{ .text = "package", .class = .key },
    .{ .text = "private", .class = .specifier },
    .{ .text = "protected", .class = .specifier },
    .{ .text = "public", .class = .specifier },
    .{ .text = "readonly", .class = .qualifier },
    .{ .text = "return", .class = .key },
    .{ .text = "satisfies", .class = .key },
    .{ .text = "static", .class = .storage },
    .{ .text = "string", .class = .type },
    .{ .text = "super", .class = .key },
    .{ .text = "switch", .class = .key },
    .{ .text = "symbol", .class = .type },
    .{ .text = "this", .class = .key },
    .{ .text = "throw", .class = .key },
    .{ .text = "true", .class = .key },
    .{ .text = "try", .class = .key },
    .{ .text = "type", .class = .key },
    .{ .text = "typeof", .class = .key },
    .{ .text = "undefined", .class = .type },
    .{ .text = "unique", .class = .key },
    .{ .text = "unknown", .class = .type },
    .{ .text = "var", .class = .storage },
    .{ .text = "void", .class = .key },
    .{ .text = "while", .class = .key },
    .{ .text = "with", .class = .key },
    .{ .text = "yield", .class = .key },
};

const advisory_table = [_]Advisory{
    .{
        .label = "gc-dynamic",
        .detail = "TypeScript is garbage collected and dynamic at run time once types are " ++
            "erased, so memory-lifetime and type-strictness rules differ from the C rules.",
        .affects = &.{ ruleset.tiger_style_typescript, ruleset.cwe },
    },
};

test "descriptor is well formed" {
    try lang.validate(&language);
    try std.testing.expectEqualStrings("typescript", language.name);
    try std.testing.expect(language.hasKeyword("readonly"));
}
