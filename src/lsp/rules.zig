// SPDX-License-Identifier: Apache-2.0
//! Engine invocation per language, composed at compile time from the
//! fragments in rules/. Every language is analyzed by the Cobra engine.
//!
//! This file holds no language list and no extension table: the reviewed
//! languages are the registry's (`src/lang/registry.zig`). What lives here is
//! only what the engine needs to review one descriptor — the default review
//! script and whether that script reports the static-allocation rule. The
//! token-map flag is the registry's too: `flag` reads it per document path, so
//! Objective-C++ (`.mm`) gets `-C++` while Objective-C (`.m`) keeps the C map.
//! A registry language without a row of its own gets `default_invocation`, so
//! adding a language to the registry still needs no LSP change; the rows exist
//! to give the C-family languages their real scripts.

const std = @import("std");
const assert = std.debug.assert;
const model = @import("model.zig");
const lang = @import("front").lang;

const Language = model.Language;

const header =
    "# Built-in review candidates only. No includes, shells, or workspace-provided scripts.\n";

const c_memory = @embedFile("rules/c_memory.zibra");
const cpp_memory = @embedFile("rules/cpp_memory.zibra");
const c_functions = @embedFile("rules/c_functions.zibra");
const c_loops = @embedFile("rules/c_loops.zibra");
const c_integers = @embedFile("rules/c_integers.zibra");
const c_like_functions = @embedFile("rules/c_like_functions.zibra");
const ada = @embedFile("rules/ada.zibra");
const go = @embedFile("rules/go.zibra");
const python = @embedFile("rules/python.zibra");
const rust = @embedFile("rules/rust.zibra");
// The seven languages the registry restored for the LSP: Objective-C, Zig,
// Odin, D, C#, Kotlin and Swift had per-language fragments all along; one row
// each below selects them again.
const objc_memory = @embedFile("rules/objc_memory.zibra");
const objc_methods = @embedFile("rules/objc_methods.zibra");
const zig = @embedFile("rules/zig.zibra");
const odin = @embedFile("rules/odin.zibra");
const d_integers = @embedFile("rules/d_integers.zibra");
const csharp_integers = @embedFile("rules/csharp_integers.zibra");
const kotlin = @embedFile("rules/kotlin.zibra");
const swift = @embedFile("rules/swift.zibra");

const c_script = header ++ c_memory ++ c_functions ++ c_loops ++ c_integers;
const cpp_script = c_script ++ cpp_memory;
const c_like = header ++ c_like_functions ++ c_loops;
/// Objective-C: C's manual-memory rules plus the method and property checks.
/// `.mm` sources share this descriptor (one registry language), so they get
/// the C-based script rather than the C++ one.
const objective_c_script = c_script ++ objc_memory ++ objc_methods;
/// No code rules: line width is checked outside the engine.
const no_rules =
    "# This language has no code rules; line width is checked outside the engine.\n";

/// What the engine needs to review one language.
pub const Invocation = struct {
    /// The rule script the engine runs for this language.
    script: []const u8,
    /// True when `script` reports the static-allocation rule. Reserve memory
    /// during initialization applies only to manual memory management, so
    /// ownership-managed and garbage-collected languages must not report it.
    allocation: bool = false,
};

/// The invocation for a registry language without a row: the C-like script and
/// the default C token map, which is what the engine uses for C syntax.
pub const default_invocation = Invocation{ .script = c_like };

/// Rows keyed by registry name; the comptime check below rejects a name the
/// registry does not have.
const rows = [_]struct { name: []const u8, invocation: Invocation }{
    .{ .name = "c", .invocation = .{ .script = c_script, .allocation = true } },
    .{
        .name = "c++",
        .invocation = .{ .script = cpp_script, .allocation = true },
    },
    // Objective-C, Zig and Odin free memory manually: the static-allocation
    // rule applies, and the engine's default C token map covers their syntax.
    .{
        .name = "objective-c",
        .invocation = .{ .script = objective_c_script, .allocation = true },
    },
    .{
        .name = "zig",
        .invocation = .{ .script = header ++ zig, .allocation = true },
    },
    .{
        .name = "odin",
        .invocation = .{ .script = header ++ odin, .allocation = true },
    },
    .{
        .name = "ada",
        .invocation = .{ .script = header ++ ada, .allocation = true },
    },
    .{ .name = "java", .invocation = .{ .script = c_like } },
    .{ .name = "python", .invocation = .{ .script = header ++ python } },
    .{ .name = "rust", .invocation = .{ .script = header ++ rust } },
    .{ .name = "go", .invocation = .{ .script = header ++ go } },
    // Optional or absent garbage collection: allocation-lifetime rules do not
    // apply, so these scripts must not report the allocation set.
    .{ .name = "d", .invocation = .{ .script = c_like ++ d_integers } },
    .{ .name = "csharp", .invocation = .{ .script = c_like ++ csharp_integers } },
    .{ .name = "kotlin", .invocation = .{ .script = header ++ kotlin } },
    .{ .name = "swift", .invocation = .{ .script = header ++ swift } },
    .{ .name = "javascript", .invocation = .{ .script = c_like } },
    .{ .name = "typescript", .invocation = .{ .script = c_like } },
    .{ .name = "json", .invocation = .{ .script = no_rules } },
    .{ .name = "plain", .invocation = .{ .script = no_rules } },
};

/// The engine invocation for a reviewed language.
pub fn invocation(language: *const Language) Invocation {
    assert(language.name.len > 0);
    for (rows) |row| {
        if (std.mem.eql(u8, row.name, language.name)) return row.invocation;
    }
    return default_invocation;
}

/// The engine's token-map flag for `language` reading `path`. The registry
/// descriptor decides, from the path's own extension: Objective-C++ (`.mm`)
/// takes the C++ map (`-C++`) and Objective-C (`.m`) keeps the engine's default
/// C map. Null keeps that default; no table here spells a flag.
pub fn flag(language: *const Language, path: []const u8) ?[]const u8 {
    assert(language.name.len > 0);
    assert(path.len > 0);
    return lang.registry.engineFlagFor(language, path);
}

/// The default review script for a reviewed language.
pub fn text(language: *const Language) []const u8 {
    assert(language.name.len > 0);
    return invocation(language).script;
}

/// Whether a rule script can report `rule`: it names the rule's set in a
/// `ps json` command.
pub fn reports(script: []const u8, rule: model.Rule) bool {
    assert(script.len > 0);
    var lines = std.mem.splitScalar(u8, script, '\n');
    while (lines.next()) |line| {
        const command = "ps json ";
        if (!std.mem.startsWith(u8, line, command)) continue;
        const name = std.mem.trim(u8, line[command.len..], " ");
        if (std.mem.eql(u8, name, @tagName(rule))) return true;
    }
    return false;
}

comptime {
    @setEvalBranchQuota(1_000_000);
    // Every row names a language the registry has: a misspelt key cannot
    // silently fall back to the default script.
    for (rows) |row| assert(lang.registry.byName(row.name) != null);
    // No row is repeated, so the first match is the only match.
    for (rows, 0..) |row, index| {
        for (rows[0..index]) |earlier| assert(!std.mem.eql(u8, earlier.name, row.name));
    }
    for (&lang.registry.all) |*descriptor| {
        const selected = invocation(descriptor);
        // The static-allocation exemption: only manual memory management reports it.
        assert(reports(selected.script, .allocation) == selected.allocation);
        // Line width stays outside the engine.
        assert(!reports(selected.script, .line_width));
        assert(std.mem.indexOf(u8, selected.script, "\r") == null);
        var lines = std.mem.splitScalar(u8, selected.script, '\n');
        while (lines.next()) |line| {
            const command = "ps json ";
            if (!std.mem.startsWith(u8, line, command)) continue;
            const name = std.mem.trim(u8, line[command.len..], " ");
            assert(std.meta.stringToEnum(model.Rule, name) != null);
        }
    }
}
