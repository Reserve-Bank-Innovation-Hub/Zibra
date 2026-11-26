// SPDX-License-Identifier: Apache-2.0

//! Objective-C descriptor: a curated, representative keyword set.
//!
//! Cobra has no Objective-C tag, so there is no C table to match byte for
//! byte. The set below is C's keywords (which Objective-C takes unchanged)
//! plus the `@`-declaration words and the ARC/nullability attributes,
//! **curated, not an exhaustive grammar**.
//!
//! The engine reviews `.m` files with the default C token map, so this table
//! documents the language for front ends; `model.zig` selects it by extension.
//!
//! Preprocessor: Objective-C adds no directives of its own, so `directives` is
//! empty; `#import`/`#define` are C's preprocessor, whose table lives in
//! `c.zig` and which the engine still runs for `.m` sources.
//!
//! Syntax: `//` and `/* */` comments; `"` C strings and `@"` object strings;
//! `'c'` chars. `!` is unary logical not as in C, and `nil`/`Nil` are the null
//! pointers, which is why the advisory separates nullability from C.

const std = @import("std");
const lang = @import("language.zig");
const Language = lang.Language;
const Keyword = lang.Keyword;
const Advisory = lang.Advisory;
const ruleset = lang.ruleset;

pub const language: Language = .{
    .name = "objective-c",
    .extensions = &.{ "m", "mm" },
    .extension_invocations = &.{.{ .extension = "mm", .flag = "-C++" }},
    .keywords = &keyword_table,
    // Objective-C adds no directives; C's preprocessor table is in `c.zig`.
    .directives = &.{},
    .line_comment = "//",
    .block_comment = .{ .open = "/*", .close = "*/" },
    .strings = .{ .delimiters = &.{ "\"", "@\"" } },
    .chars = .{ .delimiter = "'" },
    .case_sensitive = true,
    .members = .{ .dot = true, .arrow = true },
    .advisories = &advisory_table,
    .tiger_style_ruleset = ruleset.tiger_style_c,
};

const keyword_table = [_]Keyword{
    .{ .text = "break", .class = .key },
    .{ .text = "case", .class = .key },
    .{ .text = "catch", .class = .key },
    .{ .text = "continue", .class = .key },
    .{ .text = "default", .class = .key },
    .{ .text = "do", .class = .key },
    .{ .text = "else", .class = .key },
    .{ .text = "encode", .class = .key },
    .{ .text = "end", .class = .key },
    .{ .text = "enum", .class = .key },
    .{ .text = "finally", .class = .key },
    .{ .text = "for", .class = .key },
    .{ .text = "goto", .class = .key },
    .{ .text = "if", .class = .key },
    .{ .text = "implementation", .class = .key },
    .{ .text = "in", .class = .key },
    .{ .text = "interface", .class = .key },
    .{ .text = "inout", .class = .key },
    .{ .text = "out", .class = .key },
    .{ .text = "property", .class = .key },
    .{ .text = "protocol", .class = .key },
    .{ .text = "return", .class = .key },
    .{ .text = "selector", .class = .key },
    .{ .text = "sizeof", .class = .key },
    .{ .text = "struct", .class = .key },
    .{ .text = "super", .class = .key },
    .{ .text = "switch", .class = .key },
    .{ .text = "synchronized", .class = .key },
    .{ .text = "synthesize", .class = .key },
    .{ .text = "this", .class = .key },
    .{ .text = "throw", .class = .key },
    .{ .text = "try", .class = .key },
    .{ .text = "typedef", .class = .key },
    .{ .text = "union", .class = .key },
    .{ .text = "while", .class = .key },
    .{ .text = "Nil", .class = .key },
    .{ .text = "NO", .class = .key },
    .{ .text = "YES", .class = .key },
    .{ .text = "nil", .class = .key },
    .{ .text = "self", .class = .key },
    .{ .text = "atomic", .class = .modifier },
    .{ .text = "copy", .class = .modifier },
    .{ .text = "readonly", .class = .modifier },
    .{ .text = "readwrite", .class = .modifier },
    .{ .text = "nonatomic", .class = .modifier },
    .{ .text = "retain", .class = .modifier },
    .{ .text = "unsafe_unretained", .class = .modifier },
    .{ .text = "long", .class = .modifier },
    .{ .text = "short", .class = .modifier },
    .{ .text = "signed", .class = .modifier },
    .{ .text = "unsigned", .class = .modifier },
    .{ .text = "const", .class = .qualifier },
    .{ .text = "restrict", .class = .qualifier },
    .{ .text = "volatile", .class = .qualifier },
    .{ .text = "null_resettable", .class = .qualifier },
    .{ .text = "nullable", .class = .qualifier },
    .{ .text = "nonnull", .class = .qualifier },
    .{ .text = "oneway", .class = .qualifier },
    .{ .text = "package", .class = .specifier },
    .{ .text = "private", .class = .specifier },
    .{ .text = "protected", .class = .specifier },
    .{ .text = "public", .class = .specifier },
    .{ .text = "auto", .class = .storage },
    .{ .text = "extern", .class = .storage },
    .{ .text = "register", .class = .storage },
    .{ .text = "static", .class = .storage },
    .{ .text = "BOOL", .class = .type },
    .{ .text = "Class", .class = .type },
    .{ .text = "CGFloat", .class = .type },
    .{ .text = "FILE", .class = .type },
    .{ .text = "IMP", .class = .type },
    .{ .text = "NSInteger", .class = .type },
    .{ .text = "NSUInteger", .class = .type },
    .{ .text = "SEL", .class = .type },
    .{ .text = "char", .class = .type },
    .{ .text = "double", .class = .type },
    .{ .text = "float", .class = .type },
    .{ .text = "id", .class = .type },
    .{ .text = "instancetype", .class = .type },
    .{ .text = "int", .class = .type },
    .{ .text = "uint", .class = .type },
    .{ .text = "void", .class = .type },
};

const advisory_table = [_]Advisory{
    .{
        .label = "manual-retain-release",
        .detail = "Objective-C counts references manually and still calls malloc/free, " ++
            "so allocation rules apply, but `!` and nullability differ from C.",
        .affects = &.{ ruleset.tiger_style, ruleset.cwe },
    },
};

test "descriptor is well formed" {
    try lang.validate(&language);
    try std.testing.expectEqualStrings("objective-c", language.name);
    try std.testing.expectEqual(@as(usize, 0), language.directives.len);
    try std.testing.expectEqual(@as(usize, 82), language.keywords.len);
    try std.testing.expect(language.hasKeyword("implementation"));
    try std.testing.expect(!language.hasKeyword("int32_t"));
    try std.testing.expectEqual(@as(usize, 1), language.advisories.len);
}
