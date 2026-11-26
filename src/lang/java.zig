// SPDX-License-Identifier: Apache-2.0

//! Java descriptor -- exact Cobra parity for the `java_t` tag.
//!
//! All 27 `java_t` rows of `c_name[]` appear here with their classes and order.
//! That set is small on purpose: `cobra_lex.c` classifies a word in `-java`
//! mode only when it carries `java_t`, so `if`, `while` and `int` are `ident`
//! for Cobra in Java mode today. The descriptor reproduces that exactly; it
//! does not "improve" on it, because `-tok`, JSON and rule scripts match on
//! the result.
//!
//! `-java` sets `java = 1` and leaves `no_cpp` untouched in `cobra_prep.c`, so
//! the pinned binary still preprocesses Java sources (a `#include` line stays
//! a `cpp` token). Java itself has no preprocessor, so `directives` is empty
//! here and the divergence is reported instead of encoded.

const std = @import("std");
const lang = @import("language.zig");
const Language = lang.Language;
const Keyword = lang.Keyword;
const Advisory = lang.Advisory;
const ruleset = lang.ruleset;

pub const language: Language = .{
    .name = "java",
    .extensions = &.{"java"},
    .keywords = &keyword_table,
    .directives = &.{},
    .line_comment = "//",
    .block_comment = .{ .open = "/*", .close = "*/" },
    .strings = .{ .delimiters = &.{"\""} },
    .chars = .{ .delimiter = "'" },
    .case_sensitive = true,
    .members = .{ .dot = true },
    .advisories = &advisory_table,
    .tiger_style_ruleset = ruleset.tiger_style_java,
    .engine_flag = "-Java",
};

const keyword_table = [_]Keyword{
    .{ .text = "abstract", .class = .key },
    .{ .text = "catch", .class = .key },
    .{ .text = "class", .class = .key },
    .{ .text = "interface", .class = .key },
    .{ .text = "new", .class = .key },
    .{ .text = "package", .class = .key },
    .{ .text = "private", .class = .specifier },
    .{ .text = "protected", .class = .specifier },
    .{ .text = "public", .class = .specifier },
    .{ .text = "this", .class = .key },
    .{ .text = "throw", .class = .key },
    .{ .text = "try", .class = .key },
    .{ .text = "synchronized", .class = .key },
    .{ .text = "assert", .class = .key },
    .{ .text = "boolean", .class = .key },
    .{ .text = "byte", .class = .key },
    .{ .text = "extends", .class = .key },
    .{ .text = "finally", .class = .key },
    .{ .text = "final", .class = .key },
    .{ .text = "implements", .class = .key },
    .{ .text = "import", .class = .key },
    .{ .text = "instanceof", .class = .key },
    .{ .text = "native", .class = .key },
    .{ .text = "strictfp", .class = .key },
    .{ .text = "super", .class = .key },
    .{ .text = "throws", .class = .key },
    .{ .text = "transient", .class = .key },
};

const advisory_table = [_]Advisory{
    .{
        .label = "gc-memory-rules",
        .detail = "Java is garbage collected, so allocation-lifetime and " ++
            "free-after-init rules may not apply; use the available rulesets carefully.",
        .affects = &.{ ruleset.tiger_style, ruleset.cwe },
    },
};

test "descriptor is well formed" {
    try lang.validate(&language);
    try std.testing.expectEqualStrings("java", language.name);
    try std.testing.expect(language.hasKeyword("extends"));
    // Pinned by `registry.zig` against `reference/upstream/src/cobra_lex.c`.
    try std.testing.expectEqual(@as(usize, 27), language.keywords.len);
}
