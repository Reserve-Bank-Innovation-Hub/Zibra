// SPDX-License-Identifier: Apache-2.0

//! Which Tiger Style rule set applies to a source language.
//!
//! `-f main/tiger_style.zibra` names the C-family set. The same tree ships a
//! variant for languages whose grammar the C patterns misread (Rust lifetimes,
//! Python indentation, Java's type parameters). This table maps each supported
//! language and its extensions to the rule file that applies, so `-f` can pick
//! the variant instead of running C patterns over foreign syntax.
//!
//! The table is data: a new language is a row. `src/driver/main_body.zig` reads
//! it when the named rule file is the generic set, and `src/zibra.zig`'s tests
//! compare the extension lists with `src/lang/registry.zig` so the two cannot
//! drift.

const std = @import("std");
const assert = std.debug.assert;

/// Rule file relative to the rule library root (`C_BASE`).
pub const generic: []const u8 = "main/tiger_style.zibra";

/// The generic file's name, the only name this table rewrites.
pub const generic_name: []const u8 = "tiger_style.zibra";

pub const Row = struct {
    /// Language name, as `-L` spells it.
    name: []const u8,
    /// Extensions without the dot, as `src/lang/registry.zig` declares them.
    extensions: []const []const u8,
    /// Tiger Style rule file for this language, relative to the library root.
    rule: []const u8,
};

/// Every supported language. Languages that no variant covers keep the generic
/// set, which is why the last column repeats.
pub const rows = [_]Row{
    .{
        .name = "c",
        .extensions = &.{ "c", "h" },
        .rule = "tiger/tiger_style_c.zibra",
    },
    .{
        .name = "c++",
        .extensions = &.{ "cpp", "cc", "cxx", "hpp", "hh", "hxx", "c++", "h++", "cu", "cuh" },
        .rule = "tiger/tiger_style_cpp.zibra",
    },
    .{
        .name = "objective-c",
        .extensions = &.{ "m", "mm" },
        .rule = "tiger/tiger_style_c.zibra",
    },
    .{
        .name = "ada",
        .extensions = &.{ "ada", "ads", "adb" },
        .rule = "tiger/tiger_style_ada.zibra",
    },
    .{
        .name = "java",
        .extensions = &.{"java"},
        .rule = "tiger/tiger_style_java.zibra",
    },
    .{
        .name = "python",
        .extensions = &.{ "py", "pyi", "pyw" },
        .rule = "tiger/tiger_style_python.zibra",
    },
    .{
        .name = "rust",
        .extensions = &.{"rs"},
        .rule = "tiger/tiger_style_rust.zibra",
    },
    .{
        .name = "go",
        .extensions = &.{"go"},
        .rule = "tiger/tiger_style_go.zibra",
    },
    .{
        .name = "zig",
        .extensions = &.{"zig"},
        .rule = "main/tiger_style.zibra",
    },
    .{
        .name = "odin",
        .extensions = &.{"odin"},
        .rule = "tiger/tiger_style_odin.zibra",
    },
    .{
        .name = "d",
        .extensions = &.{ "d", "di" },
        .rule = "tiger/tiger_style_d.zibra",
    },
    .{
        .name = "haskell",
        .extensions = &.{ "hs", "lhs" },
        .rule = "tiger/tiger_style_haskell.zibra",
    },
    .{
        .name = "cython",
        .extensions = &.{ "pyx", "pxd", "pxi" },
        .rule = "tiger/tiger_style_cython.zibra",
    },
    .{
        .name = "csharp",
        .extensions = &.{"cs"},
        .rule = "tiger/tiger_style_csharp.zibra",
    },
    .{
        .name = "kotlin",
        .extensions = &.{ "kt", "kts" },
        .rule = "tiger/tiger_style_kotlin.zibra",
    },
    .{
        .name = "swift",
        .extensions = &.{"swift"},
        .rule = "tiger/tiger_style_swift.zibra",
    },
    .{
        .name = "javascript",
        .extensions = &.{ "js", "mjs", "cjs", "jsx" },
        .rule = "tiger/tiger_style_javascript.zibra",
    },
    .{
        .name = "typescript",
        .extensions = &.{ "ts", "mts", "cts", "tsx" },
        .rule = "tiger/tiger_style_typescript.zibra",
    },
    .{
        .name = "json",
        .extensions = &.{"json"},
        .rule = generic,
    },
    .{
        .name = "plain",
        .extensions = &.{ "txt", "text" },
        .rule = generic,
    },
};

/// The rule file for a language name, compared case-insensitively.
pub fn forLanguage(name: []const u8) ?[]const u8 {
    assert(name.len > 0);
    assert(name.len <= 64);
    for (&rows) |*row| {
        if (std.ascii.eqlIgnoreCase(row.name, name)) return row.rule;
    }
    return null;
}

/// The rule file for a file path, from its extension. A path with no extension,
/// or one no row claims, returns null and keeps the named file.
pub fn forPath(path: []const u8) ?[]const u8 {
    assert(path.len > 0);
    assert(path.len <= std.fs.max_path_bytes);
    const dot = std.mem.lastIndexOfScalar(u8, path, '.') orelse return null;
    const slash = std.mem.lastIndexOfScalar(u8, path, '/');
    if (slash) |index| {
        if (index > dot) return null;
    }
    const extension = path[dot + 1 ..];
    if (extension.len == 0 or extension.len > 16) return null;
    for (&rows) |*row| {
        for (row.extensions) |candidate| {
            if (std.ascii.eqlIgnoreCase(candidate, extension)) return row.rule;
        }
    }
    return null;
}

/// The last path component, so a caller can test whether `-f` named the generic
/// file without caring about the directory it came from.
pub fn baseName(path: []const u8) []const u8 {
    assert(path.len > 0);
    const slash = std.mem.lastIndexOfScalar(u8, path, '/');
    return path[if (slash) |index| index + 1 else 0..];
}

/// True when `path` names the generic set this table is allowed to rewrite.
pub fn isGenericRule(path: []const u8) bool {
    assert(path.len > 0);
    return std.mem.eql(u8, baseName(path), generic_name);
}

test "the generic name is recognized whatever the directory" {
    try std.testing.expect(isGenericRule("tiger_style.zibra"));
    try std.testing.expect(isGenericRule("reference/rules/main/tiger_style.zibra"));
    try std.testing.expect(!isGenericRule("tiger/tiger_style_rust.zibra"));
}

test "extensions pick the language variant" {
    try std.testing.expectEqualStrings("tiger/tiger_style_rust.zibra", forPath("src/lib.rs").?);
    try std.testing.expectEqualStrings("tiger/tiger_style_python.zibra", forPath("a/b.py").?);
    try std.testing.expectEqualStrings("tiger/tiger_style_java.zibra", forPath("Main.java").?);
    try std.testing.expectEqualStrings(generic, forPath("build.zig").?);
    try std.testing.expectEqualStrings("tiger/tiger_style_c.zibra", forPath("x.c").?);
    try std.testing.expectEqualStrings("tiger/tiger_style_cpp.zibra", forPath("x.cpp").?);
    try std.testing.expectEqualStrings("tiger/tiger_style_cpp.zibra", forPath("a/b.cu").?);
    try std.testing.expectEqualStrings("tiger/tiger_style_go.zibra", forPath("x.go").?);
    try std.testing.expectEqualStrings("tiger/tiger_style_kotlin.zibra", forPath("a.kt").?);
    try std.testing.expectEqualStrings("tiger/tiger_style_csharp.zibra", forPath("a.cs").?);
    try std.testing.expectEqualStrings("tiger/tiger_style_haskell.zibra", forPath("a.hs").?);
    try std.testing.expectEqualStrings("tiger/tiger_style_cython.zibra", forPath("a.pyx").?);
    try std.testing.expectEqualStrings("tiger/tiger_style_swift.zibra", forPath("a.swift").?);
    try std.testing.expectEqualStrings("tiger/tiger_style_d.zibra", forPath("a.d").?);
    try std.testing.expectEqualStrings("tiger/tiger_style_d.zibra", forPath("a.di").?);
    try std.testing.expectEqualStrings("tiger/tiger_style_odin.zibra", forPath("a.odin").?);
    try std.testing.expectEqualStrings("tiger/tiger_style_javascript.zibra", forPath("a.js").?);
    try std.testing.expectEqualStrings("tiger/tiger_style_typescript.zibra", forPath("a.ts").?);
    try std.testing.expectEqualStrings("tiger/tiger_style_ada.zibra", forPath("a.adb").?);
    try std.testing.expect(forPath("Makefile") == null);
    try std.testing.expect(forPath("notes.") == null);
}

test "language names are matched without case" {
    try std.testing.expectEqualStrings("tiger/tiger_style_rust.zibra", forLanguage("Rust").?);
    try std.testing.expectEqualStrings("tiger/tiger_style_c.zibra", forLanguage("C").?);
    try std.testing.expectEqualStrings("tiger/tiger_style_cpp.zibra", forLanguage("C++").?);
    try std.testing.expect(forLanguage("cobol") == null);
}
