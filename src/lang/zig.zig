// SPDX-License-Identifier: Apache-2.0

//! Zig descriptor: a curated, representative keyword set.
//!
//! Cobra has no Zig tag, so there is no C table to match byte for byte. The
//! set below is a curated subset of Zig's keywords plus its primitive types,
//! **not an exhaustive grammar**: a word missing here is lexed `ident`, which
//! is what the engine does today in C mode anyway.
//!
//! Zig has no preprocessor and no `#` directives, so `directives` is empty.
//! `comptime` is a `qualifier` (it constrains how a value is computed, like C's
//! `const` constrains how it may be modified), and `const`/`var` are `storage`
//! because they are declaration storage classes.
//!
//! Syntax: `//` line comments only, no block comments (Zig removed `/* */`);
//! `"` strings with backslash escapes, and `'c'` character literals. Zig's
//! multiline string form (`\\`) and `@`-prefixed builtins are lexer work, not
//! keyword-table work.

const std = @import("std");
const lang = @import("language.zig");
const Language = lang.Language;
const Keyword = lang.Keyword;
const Advisory = lang.Advisory;
const ruleset = lang.ruleset;

pub const language: Language = .{
    .name = "zig",
    .extensions = &.{"zig"},
    .keywords = &keyword_table,
    // Zig has no preprocessor: `#` is not a directive introducer.
    .directives = &.{},
    .line_comment = "//",
    .block_comment = null,
    .strings = .{ .delimiters = &.{"\""} },
    .chars = .{ .delimiter = "'" },
    .case_sensitive = true,
    .members = .{ .dot = true },
    .advisories = &advisory_table,
    .tiger_style_ruleset = ruleset.tiger_style,
};

const keyword_table = [_]Keyword{
    .{ .text = "addrspace", .class = .key },
    .{ .text = "align", .class = .key },
    .{ .text = "allowzero", .class = .key },
    .{ .text = "and", .class = .key },
    .{ .text = "anyframe", .class = .key },
    .{ .text = "anytype", .class = .key },
    .{ .text = "asm", .class = .key },
    .{ .text = "async", .class = .key },
    .{ .text = "await", .class = .key },
    .{ .text = "break", .class = .key },
    .{ .text = "callconv", .class = .key },
    .{ .text = "catch", .class = .key },
    .{ .text = "comptime", .class = .qualifier },
    .{ .text = "continue", .class = .key },
    .{ .text = "defer", .class = .key },
    .{ .text = "else", .class = .key },
    .{ .text = "enum", .class = .key },
    .{ .text = "errdefer", .class = .key },
    .{ .text = "error", .class = .key },
    .{ .text = "fn", .class = .key },
    .{ .text = "for", .class = .key },
    .{ .text = "if", .class = .key },
    .{ .text = "inline", .class = .modifier },
    .{ .text = "linksection", .class = .key },
    .{ .text = "noalias", .class = .key },
    .{ .text = "noinline", .class = .modifier },
    .{ .text = "nosuspend", .class = .key },
    .{ .text = "opaque", .class = .key },
    .{ .text = "or", .class = .key },
    .{ .text = "orelse", .class = .key },
    .{ .text = "packed", .class = .modifier },
    .{ .text = "resume", .class = .key },
    .{ .text = "return", .class = .key },
    .{ .text = "struct", .class = .key },
    .{ .text = "suspend", .class = .key },
    .{ .text = "switch", .class = .key },
    .{ .text = "test", .class = .key },
    .{ .text = "threadlocal", .class = .modifier },
    .{ .text = "try", .class = .key },
    .{ .text = "union", .class = .key },
    .{ .text = "unreachable", .class = .key },
    .{ .text = "usingnamespace", .class = .key },
    .{ .text = "volatile", .class = .modifier },
    .{ .text = "while", .class = .key },
    .{ .text = "const", .class = .storage },
    .{ .text = "export", .class = .storage },
    .{ .text = "extern", .class = .storage },
    .{ .text = "var", .class = .storage },
    .{ .text = "pub", .class = .specifier },
    .{ .text = "anyerror", .class = .type },
    .{ .text = "bool", .class = .type },
    .{ .text = "c_char", .class = .type },
    .{ .text = "c_int", .class = .type },
    .{ .text = "c_long", .class = .type },
    .{ .text = "c_longdouble", .class = .type },
    .{ .text = "c_longlong", .class = .type },
    .{ .text = "c_short", .class = .type },
    .{ .text = "c_uint", .class = .type },
    .{ .text = "c_ulong", .class = .type },
    .{ .text = "c_ulonglong", .class = .type },
    .{ .text = "c_ushort", .class = .type },
    .{ .text = "c_void", .class = .type },
    .{ .text = "comptime_float", .class = .type },
    .{ .text = "comptime_int", .class = .type },
    .{ .text = "f128", .class = .type },
    .{ .text = "f16", .class = .type },
    .{ .text = "f32", .class = .type },
    .{ .text = "f64", .class = .type },
    .{ .text = "f80", .class = .type },
    .{ .text = "i128", .class = .type },
    .{ .text = "i16", .class = .type },
    .{ .text = "i32", .class = .type },
    .{ .text = "i64", .class = .type },
    .{ .text = "i8", .class = .type },
    .{ .text = "isize", .class = .type },
    .{ .text = "noreturn", .class = .type },
    .{ .text = "type", .class = .type },
    .{ .text = "u128", .class = .type },
    .{ .text = "u16", .class = .type },
    .{ .text = "u32", .class = .type },
    .{ .text = "u64", .class = .type },
    .{ .text = "u8", .class = .type },
    .{ .text = "usize", .class = .type },
    .{ .text = "void", .class = .type },
};

const advisory_table = [_]Advisory{
    .{
        .label = "allocator-memory",
        .detail = "Zig manages memory through explicit allocators and has no preprocessor, " ++
            "so allocation-lifetime rules apply but preprocessing rules do not.",
        .affects = &.{ ruleset.tiger_style, ruleset.cwe },
    },
};

test "descriptor is well formed" {
    try lang.validate(&language);
    try std.testing.expectEqualStrings("zig", language.name);
    try std.testing.expectEqual(@as(usize, 0), language.directives.len);
    try std.testing.expectEqual(@as(usize, 84), language.keywords.len);
    try std.testing.expect(language.hasKeyword("comptime"));
    try std.testing.expectEqual(@as(usize, 1), language.advisories.len);
}
