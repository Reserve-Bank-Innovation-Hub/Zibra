// SPDX-License-Identifier: Apache-2.0
//! Engine rule scripts per language, composed at compile time from the
//! fragments in rules/. Every language is analyzed by the Cobra engine.
const std = @import("std");
const assert = std.debug.assert;
const model = @import("model.zig");
const Language = model.Language;

const header =
    "# Built-in review candidates only. No includes, shells, or workspace-provided scripts.\n";

const c_memory = @embedFile("rules/c_memory.cobra");
const cpp_memory = @embedFile("rules/cpp_memory.cobra");
const objc_memory = @embedFile("rules/objc_memory.cobra");
const c_functions = @embedFile("rules/c_functions.cobra");
const c_loops = @embedFile("rules/c_loops.cobra");
const c_integers = @embedFile("rules/c_integers.cobra");
const objc_methods = @embedFile("rules/objc_methods.cobra");
const c_like_functions = @embedFile("rules/c_like_functions.cobra");
const csharp_integers = @embedFile("rules/csharp_integers.cobra");
const d_integers = @embedFile("rules/d_integers.cobra");

const c = header ++ c_memory ++ c_functions ++ c_loops ++ c_integers;
const cpp = c ++ cpp_memory;
const objective_c = c ++ objc_memory ++ objc_methods;
const objective_cpp = cpp ++ objc_memory ++ objc_methods;
const c_like = header ++ c_like_functions ++ c_loops;

pub fn text(language: Language) []const u8 {
    return switch (language) {
        .c => c,
        .cpp => cpp,
        .objective_c => objective_c,
        .objective_cpp => objective_cpp,
        .zig => header ++ @embedFile("rules/zig.cobra"),
        .ada => header ++ @embedFile("rules/ada.cobra"),
        .odin => header ++ @embedFile("rules/odin.cobra"),
        .rust => header ++ @embedFile("rules/rust.cobra"),
        .go => header ++ @embedFile("rules/go.cobra"),
        .d => c_like ++ d_integers,
        .java => c_like,
        .csharp => c_like ++ csharp_integers,
        .kotlin => header ++ @embedFile("rules/kotlin.cobra"),
        .swift => header ++ @embedFile("rules/swift.cobra"),
        .javascript, .typescript => c_like,
        .python => header ++ @embedFile("rules/python.cobra"),
    };
}

/// Whether a rule script can report `rule`: it names the rule's set in a
/// `ps json` command.
pub fn reports(script: []const u8, rule: model.Rule) bool {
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
    for (std.enums.values(Language)) |language| {
        const script = text(language);
        // The static-allocation exemption: only manual memory management reports it.
        assert(reports(script, .allocation) == (language.memory() == .manual));
        // Every reported set is a rule the server understands, and line width
        // stays outside the engine.
        assert(!reports(script, .line_width));
        assert(std.mem.indexOf(u8, script, "\r") == null);
        var lines = std.mem.splitScalar(u8, script, '\n');
        while (lines.next()) |line| {
            const command = "ps json ";
            if (!std.mem.startsWith(u8, line, command)) continue;
            const name = std.mem.trim(u8, line[command.len..], " ");
            assert(std.meta.stringToEnum(model.Rule, name) != null);
        }
    }
}
