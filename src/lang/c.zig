// SPDX-License-Identifier: Apache-2.0

//! C descriptor -- exact Cobra parity for the `c_t` tag.
//!
//! Every row of `reference/upstream/src/cobra_lex.c` `c_name[]` carrying `c_t` (35 rows)
//! appears here with the same class, in the same order, and no other row does.
//! `registry.zig` re-reads that C file and proves both directions.
//!
//! Cobra also accepts `//` line comments in every non-HTML mode and always
//! strips `/* */`; both are C syntax, so they are stated plainly here.
//!
//! The Tiger Style caveat for C is unconditional, so `affects` is empty
//! (empty means "every ruleset").

const std = @import("std");
const lang = @import("language.zig");
const Language = lang.Language;
const Keyword = lang.Keyword;
const Advisory = lang.Advisory;
const ruleset = lang.ruleset;

pub const language: Language = .{
    .name = "c",
    .extensions = &.{ "c", "h" },
    .keywords = &keyword_table,
    .directives = &directive_table,
    .line_comment = "//",
    .block_comment = .{ .open = "/*", .close = "*/" },
    .strings = .{ .delimiters = &.{"\""} },
    .chars = .{ .delimiter = "'" },
    .case_sensitive = true,
    .members = .{ .dot = true, .arrow = true },
    .advisories = &advisory_table,
    .tiger_style_ruleset = ruleset.tiger_style_c,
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
    .{ .text = "elif", .class = .key },
};

/// `directive[]` order: the index plus one is the code `isdirective()` returns,
/// which `-prune` and `-eof` depend on.
const directive_table = [_][]const u8{
    "define", "elif",  "else",   "endif",   "error",  "ident",
    "if",     "ifdef", "ifndef", "include", "pragma", "undef",
};

const advisory_table = [_]Advisory{
    .{
        .label = "manual-memory",
        .detail = "C allocates and frees manually and performs no bounds checking, " ++
            "so allocation, lifetime and free-after-init rules apply in full.",
    },
};

test "descriptor is well formed" {
    try lang.validate(&language);
    try std.testing.expectEqualStrings("c", language.name);
    try std.testing.expect(language.hasKeyword("static"));
    // Pinned by `registry.zig` against `reference/upstream/src/cobra_lex.c`.
    try std.testing.expectEqual(@as(usize, 35), language.keywords.len);
}
