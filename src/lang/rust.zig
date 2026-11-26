// SPDX-License-Identifier: Apache-2.0

//! Rust descriptor: a representative, honest keyword set.
//!
//! Cobra has no Rust tag, so there is no C table to match byte for byte; the
//! set below is the Rust 2021 strict keyword list plus the reserved-for-future
//! words and the primitive types, classified with the same vocabulary Cobra
//! uses for C (`storage` for `static`/`extern`, `modifier` for `mut`,
//! `qualifier` for `const`/`unsafe`, `specifier` for `pub`, `type` for
//! primitives). It is a keyword table, not a grammar: lifetimes, raw strings
//! and macro invocations are the lexer's business.
//!
//! Syntax the descriptor records but that a lexer must be written for:
//! lifetimes (`'a`) start with the same character as a character literal, and
//! raw strings (`r"..."`, `r#"..."#`) carry a hash prefix. Both are noted here
//! so the lexer stage handles them deliberately instead of by accident.

const std = @import("std");
const lang = @import("language.zig");
const Language = lang.Language;
const Keyword = lang.Keyword;
const Advisory = lang.Advisory;
const ruleset = lang.ruleset;

pub const language: Language = .{
    .name = "rust",
    .extensions = &.{"rs"},
    .keywords = &keyword_table,
    .directives = &.{},
    .line_comment = "//",
    .block_comment = .{ .open = "/*", .close = "*/", .nested = true },
    .strings = .{ .delimiters = &.{ "\"", "r\"" } },
    .chars = .{ .delimiter = "'" },
    .case_sensitive = true,
    .members = .{ .dot = true, .scope = true },
    .advisories = &advisory_table,
    .tiger_style_ruleset = ruleset.tiger_style_rust,
};

const keyword_table = [_]Keyword{
    .{ .text = "Self", .class = .key },
    .{ .text = "abstract", .class = .key },
    .{ .text = "as", .class = .key },
    .{ .text = "async", .class = .key },
    .{ .text = "await", .class = .key },
    .{ .text = "become", .class = .key },
    .{ .text = "box", .class = .key },
    .{ .text = "break", .class = .key },
    .{ .text = "const", .class = .qualifier },
    .{ .text = "continue", .class = .key },
    .{ .text = "crate", .class = .key },
    .{ .text = "do", .class = .key },
    .{ .text = "dyn", .class = .key },
    .{ .text = "else", .class = .key },
    .{ .text = "enum", .class = .key },
    .{ .text = "extern", .class = .storage },
    .{ .text = "final", .class = .key },
    .{ .text = "false", .class = .key },
    .{ .text = "fn", .class = .key },
    .{ .text = "for", .class = .key },
    .{ .text = "if", .class = .key },
    .{ .text = "impl", .class = .key },
    .{ .text = "in", .class = .key },
    .{ .text = "let", .class = .key },
    .{ .text = "loop", .class = .key },
    .{ .text = "macro", .class = .key },
    .{ .text = "match", .class = .key },
    .{ .text = "mod", .class = .key },
    .{ .text = "move", .class = .key },
    .{ .text = "mut", .class = .modifier },
    .{ .text = "override", .class = .key },
    .{ .text = "priv", .class = .key },
    .{ .text = "pub", .class = .specifier },
    .{ .text = "ref", .class = .key },
    .{ .text = "return", .class = .key },
    .{ .text = "self", .class = .key },
    .{ .text = "static", .class = .storage },
    .{ .text = "struct", .class = .key },
    .{ .text = "super", .class = .key },
    .{ .text = "trait", .class = .key },
    .{ .text = "true", .class = .key },
    .{ .text = "try", .class = .key },
    .{ .text = "type", .class = .key },
    .{ .text = "typeof", .class = .key },
    .{ .text = "union", .class = .key },
    .{ .text = "unsized", .class = .key },
    .{ .text = "unsafe", .class = .qualifier },
    .{ .text = "use", .class = .key },
    .{ .text = "virtual", .class = .key },
    .{ .text = "where", .class = .key },
    .{ .text = "while", .class = .key },
    .{ .text = "yield", .class = .key },
    .{ .text = "bool", .class = .type },
    .{ .text = "char", .class = .type },
    .{ .text = "f32", .class = .type },
    .{ .text = "f64", .class = .type },
    .{ .text = "i8", .class = .type },
    .{ .text = "i16", .class = .type },
    .{ .text = "i32", .class = .type },
    .{ .text = "i64", .class = .type },
    .{ .text = "i128", .class = .type },
    .{ .text = "isize", .class = .type },
    .{ .text = "str", .class = .type },
    .{ .text = "u8", .class = .type },
    .{ .text = "u16", .class = .type },
    .{ .text = "u32", .class = .type },
    .{ .text = "u64", .class = .type },
    .{ .text = "u128", .class = .type },
    .{ .text = "usize", .class = .type },
};

const advisory_table = [_]Advisory{
    .{
        .label = "ownership-unsafe",
        .detail = "Rust enforces ownership and borrow checking and confines raw pointers to " ++
            "unsafe blocks, so raw-pointer and manual-free rules need review.",
        .affects = &.{ ruleset.tiger_style_rust, ruleset.cwe },
    },
};

test "descriptor is well formed" {
    try lang.validate(&language);
    try std.testing.expectEqualStrings("rust", language.name);
    try std.testing.expect(language.hasKeyword("unsafe"));
}
