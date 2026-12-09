// SPDX-License-Identifier: Apache-2.0

//! C++ descriptor -- exact Cobra parity for `-c++`.
//!
//! `cobra_lex.c` selects keywords for `-c++` with the test
//! `lang & (c_t | cpp_t)`, so the language is the *union*: 35 `c_t` rows plus
//! 64 `cpp_t` rows, 99 keywords, with no text shared between the two groups.
//! Listing only the `cpp_t` rows would lose `int`, `if`, `while`, `FILE` and
//! the rest of C, which Cobra still classifies in C++ mode.
//!
//! The union is spelled out rather than built with `c.keywords ++ cpp_t`, so
//! the parity test can compare the literal table against the C source.
//!
//! Note that `-c++` does *not* disable the preprocessor in the pinned source
//! (`case 'c'` sets `cplusplus` only): the directive table is complete.
//!
//! `strings` lists only what the pinned lexer already recognises (`"`); raw
//! string literals would be a lexer change, not a descriptor change.

const std = @import("std");
const lang = @import("language.zig");
const Language = lang.Language;
const Keyword = lang.Keyword;
const Advisory = lang.Advisory;
const ruleset = lang.ruleset;

pub const language: Language = .{
    .name = "c++",
    // `h++` is the historical header spelling and `cu`/`cuh` are CUDA, which
    // the engine lexes with this same `-C++` token map.
    .extensions = &.{ "cpp", "cc", "cxx", "hpp", "hh", "hxx", "c++", "h++", "cu", "cuh" },
    .keywords = &keyword_table,
    .directives = &directive_table,
    .line_comment = "//",
    .block_comment = .{ .open = "/*", .close = "*/" },
    .strings = .{ .delimiters = &.{"\""} },
    .chars = .{ .delimiter = "'" },
    .case_sensitive = true,
    .members = .{ .dot = true, .arrow = true, .scope = true },
    .advisories = &advisory_table,
    .tiger_style_ruleset = ruleset.tiger_style_cpp,
    .engine_flag = "-C++",
};

const keyword_table = [_]Keyword{
    .{ .text = "auto", .class = .storage },
    .{ .text = "extern", .class = .storage },
    .{ .text = "register", .class = .storage },
    .{ .text = "static", .class = .storage },
    .{ .text = "signed", .class = .modifier },
    .{ .text = "unsigned", .class = .modifier },
    .{ .text = "long", .class = .modifier },
    .{ .text = "short", .class = .modifier },
    .{ .text = "const", .class = .qualifier },
    .{ .text = "volatile", .class = .qualifier },
    .{ .text = "FILE", .class = .type },
    .{ .text = "char", .class = .type },
    .{ .text = "double", .class = .type },
    .{ .text = "float", .class = .type },
    .{ .text = "int", .class = .type },
    .{ .text = "void", .class = .type },
    .{ .text = "enum", .class = .key },
    .{ .text = "struct", .class = .key },
    .{ .text = "union", .class = .key },
    .{ .text = "typedef", .class = .key },
    .{ .text = "break", .class = .key },
    .{ .text = "case", .class = .key },
    .{ .text = "continue", .class = .key },
    .{ .text = "default", .class = .key },
    .{ .text = "do", .class = .key },
    .{ .text = "else", .class = .key },
    .{ .text = "for", .class = .key },
    .{ .text = "goto", .class = .key },
    .{ .text = "if", .class = .key },
    .{ .text = "return", .class = .key },
    .{ .text = "sizeof", .class = .key },
    .{ .text = "switch", .class = .key },
    .{ .text = "uint", .class = .type },
    .{ .text = "while", .class = .key },
    .{ .text = "alignas", .class = .key },
    .{ .text = "alignof", .class = .key },
    .{ .text = "and_eq", .class = .key },
    .{ .text = "asm", .class = .key },
    .{ .text = "bitand", .class = .key },
    .{ .text = "bitor", .class = .key },
    .{ .text = "bool", .class = .key },
    .{ .text = "char8_t", .class = .type },
    .{ .text = "char16_t", .class = .type },
    .{ .text = "char32_t", .class = .type },
    .{ .text = "compl", .class = .key },
    .{ .text = "concept", .class = .key },
    .{ .text = "constexpr", .class = .key },
    .{ .text = "const_cast", .class = .key },
    .{ .text = "decltype", .class = .key },
    .{ .text = "delete", .class = .key },
    .{ .text = "dynamic_cast", .class = .key },
    .{ .text = "explicit", .class = .key },
    .{ .text = "export", .class = .key },
    .{ .text = "false", .class = .key },
    .{ .text = "friend", .class = .key },
    .{ .text = "inline", .class = .key },
    .{ .text = "int8_t", .class = .type },
    .{ .text = "int16_t", .class = .type },
    .{ .text = "int32_t", .class = .type },
    .{ .text = "int64_t", .class = .type },
    .{ .text = "mutable", .class = .key },
    .{ .text = "namespace", .class = .key },
    .{ .text = "noexcept", .class = .specifier },
    .{ .text = "not_eq", .class = .key },
    .{ .text = "nullptr", .class = .key },
    .{ .text = "operator", .class = .key },
    .{ .text = "or_eq", .class = .key },
    .{ .text = "reinterpret_cast", .class = .key },
    .{ .text = "requires", .class = .key },
    .{ .text = "static_assert", .class = .key },
    .{ .text = "static_cast", .class = .key },
    .{ .text = "template", .class = .key },
    .{ .text = "thread_local", .class = .key },
    .{ .text = "true", .class = .key },
    .{ .text = "typeid", .class = .key },
    .{ .text = "typename", .class = .key },
    .{ .text = "uchar_t", .class = .type },
    .{ .text = "uint8_t", .class = .type },
    .{ .text = "uint16_t", .class = .type },
    .{ .text = "uint32_t", .class = .type },
    .{ .text = "uint64_t", .class = .type },
    .{ .text = "using", .class = .key },
    .{ .text = "virtual", .class = .key },
    .{ .text = "wchar_t", .class = .type },
    .{ .text = "xor_eq", .class = .key },
    .{ .text = "elif", .class = .key },
    .{ .text = "and", .class = .key },
    .{ .text = "catch", .class = .key },
    .{ .text = "class", .class = .key },
    .{ .text = "new", .class = .key },
    .{ .text = "not", .class = .key },
    .{ .text = "or", .class = .key },
    .{ .text = "private", .class = .specifier },
    .{ .text = "protected", .class = .specifier },
    .{ .text = "public", .class = .specifier },
    .{ .text = "this", .class = .key },
    .{ .text = "throw", .class = .key },
    .{ .text = "try", .class = .key },
    .{ .text = "xor", .class = .key },
};

/// `directive[]` order: the index plus one is the code `isdirective()` returns.
const directive_table = [_][]const u8{
    "define", "elif",  "else",   "endif",   "error",  "ident",
    "if",     "ifdef", "ifndef", "include", "pragma", "undef",
};

const advisory_table = [_]Advisory{
    .{
        .label = "manual-memory",
        .detail = "C++ allocates and frees manually and performs no bounds checking, " ++
            "so allocation, lifetime and free-after-init rules apply in full.",
        // The C set cannot see `new`; the C++ set reports it alongside the
        // C allocation calls, the smart-pointer factories and container growth.
        .affects = &.{ ruleset.tiger_style_c, ruleset.tiger_style_cpp },
    },
};

test "descriptor is well formed" {
    try lang.validate(&language);
    try std.testing.expectEqualStrings("c++", language.name);
    try std.testing.expect(language.hasKeyword("constexpr"));
    // Pinned by `registry.zig` against `reference/upstream/src/cobra_lex.c`.
    try std.testing.expectEqual(@as(usize, 99), language.keywords.len);
}
