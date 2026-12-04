// SPDX-License-Identifier: Apache-2.0

//! Parses `-L <language><release>` selectors.
//!
//! A bare language name selects the descriptor's release (`-L java`). A name
//! with a release selects that release's keyword table: `-L java17`,
//! `-L java@17`, `-L python2.7`, `-L go1.21`. The `@` form is accepted because
//! a release such as `2.7` reads better with a separator.
//!
//! A release whose table is not verified is reported, never guessed. The
//! caller turns `unverified` into an error that names the release.

const std = @import("std");
const assert = std.debug.assert;
const lang = @import("language.zig");
const registry = @import("registry.zig");
const keyword_versions = @import("keyword_versions.zig");

pub const Selection = struct {
    language: *const lang.Language,
    release: []const u8,
    keywords: []const lang.Keyword,
};

pub const Result = union(enum) {
    /// The name is a bare language, a path, or an unknown word.
    none,
    /// A release with a verified keyword table.
    verified: Selection,
    /// A release that exists in the history but has no verified table.
    unverified: struct {
        language: *const lang.Language,
        release: []const u8,
    },
};

pub fn parse(name: []const u8) Result {
    assert(name.len > 0);
    assert(name.len <= std.fs.max_path_bytes);
    for (&keyword_versions.all) |*history| {
        const language = registry.byName(history.language) orelse continue;
        for (history.releases) |*release| {
            if (matches(language.name, release.name, name)) {
                if (release.status == .verified and release.keywords.len > 0) {
                    return .{ .verified = .{
                        .language = language,
                        .release = release.name,
                        .keywords = release.keywords,
                    } };
                }
                return .{ .unverified = .{
                    .language = language,
                    .release = release.name,
                } };
            }
        }
    }
    return .none;
}

fn matches(language: []const u8, release: []const u8, name: []const u8) bool {
    assert(language.len > 0);
    assert(release.len > 0);
    var buffer: [256]u8 = undefined;
    const joined = std.fmt.bufPrint(&buffer, "{s}{s}", .{ language, release }) catch return false;
    if (std.ascii.eqlIgnoreCase(joined, name)) return true;
    const separated = std.fmt.bufPrint(&buffer, "{s}@{s}", .{ language, release }) catch
        return false;
    return std.ascii.eqlIgnoreCase(separated, name);
}

test "version selectors resolve both spellings" {
    const java_17 = parse("java17");
    try std.testing.expect(java_17 == .verified);
    try std.testing.expectEqualStrings("java", java_17.verified.language.name);
    try std.testing.expectEqualStrings("17", java_17.verified.release);
    try std.testing.expect(java_17.verified.keywords.len > 0);

    const java_at = parse("JAVA@17");
    try std.testing.expect(java_at == .verified);
    try std.testing.expectEqualStrings("17", java_at.verified.release);

    const py = parse("python2.7");
    try std.testing.expect(py == .verified);
    try std.testing.expectEqualStrings("2.7", py.verified.release);

    const go = parse("go1.21");
    try std.testing.expect(go == .verified);
}

test "bare languages and unknown names are not selectors" {
    try std.testing.expect(parse("java") == .none);
    try std.testing.expect(parse("go") == .none);
    try std.testing.expect(parse("java7") == .none);
    try std.testing.expect(parse("python2.6") == .none);
    try std.testing.expect(parse("klingon") == .none);
}

test "a recorded release resolves to unverified" {
    // Every release in the table is verified today. The mechanism still has to
    // report a recorded release, so the test walks the table and checks the
    // mapping the selector would produce for each recorded row.
    for (&keyword_versions.all) |*history| {
        for (history.releases) |*release| {
            if (release.status != .recorded) continue;
            var buffer: [128]u8 = undefined;
            const joined = std.fmt.bufPrint(&buffer, "{s}{s}", .{ history.language, release.name }) catch return;
            const parsed = parse(joined);
            try std.testing.expect(parsed == .unverified);
            try std.testing.expectEqualStrings(release.name, parsed.unverified.release);
        }
    }
}

test "the newly verified releases resolve" {
    try std.testing.expect(parse("rust2024") == .verified);
    try std.testing.expect(parse("c99") == .verified);
    try std.testing.expect(parse("c++20") == .verified);
    try std.testing.expect(parse("java26") == .verified);
    try std.testing.expect(parse("python3.15") == .verified);
    try std.testing.expect(parse("go1.27") == .verified);
    try std.testing.expect(parse("kotlin2.5") == .verified);
    try std.testing.expect(parse("swift6.4") == .verified);
    try std.testing.expect(parse("d2.114") == .verified);
    try std.testing.expect(parse("typescript7.0") == .verified);
    try std.testing.expect(parse("ada2022") == .verified);
    try std.testing.expect(parse("cython3.3") == .verified);
    try std.testing.expect(parse("haskell2010") == .verified);
    try std.testing.expect(parse("zig0.16") == .verified);
}
