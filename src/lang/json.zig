// SPDX-License-Identifier: Apache-2.0

//! JSON descriptor: the minimal, data-only language.
//!
//! JSON has no comments, no preprocessor, no character literals and no
//! keywords in the Cobrasense; only strings with `"` and the three word
//! literals `true`, `false` and `null`, which are classified `key` so that
//! pattern rules can still name them. Code rules are not applicable, which the
//! advisory states rather than leaving a reader to infer it from empty tables.
//!
//! `tiger_style_ruleset` is empty: there is no Tiger Style ruleset for data.

const std = @import("std");
const lang = @import("language.zig");
const Language = lang.Language;
const Keyword = lang.Keyword;
const Advisory = lang.Advisory;
const ruleset = lang.ruleset;

pub const language: Language = .{
    .name = "json",
    .extensions = &.{"json"},
    .keywords = &keyword_table,
    .directives = &.{},
    .line_comment = null,
    .block_comment = null,
    .strings = .{ .delimiters = &.{"\""} },
    .chars = null,
    .case_sensitive = true,
    .members = .{},
    .advisories = &advisory_table,
    .tiger_style_ruleset = "",
};

const keyword_table = [_]Keyword{
    .{ .text = "true", .class = .key },
    .{ .text = "false", .class = .key },
    .{ .text = "null", .class = .key },
};

const advisory_table = [_]Advisory{
    .{
        .label = "data-only",
        .detail = "JSON carries data, not code, so allocation, control-flow and " ++
            "type-strictness rules are not applicable.",
    },
};

test "descriptor is well formed" {
    try lang.validate(&language);
    try std.testing.expectEqualStrings("json", language.name);
    try std.testing.expect(language.hasKeyword("null"));
}
