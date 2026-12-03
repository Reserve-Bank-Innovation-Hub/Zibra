// SPDX-License-Identifier: Apache-2.0

//! Zibra CLI entry point.
//!
//! `zibra mcp` serves the Model Context Protocol on stdio; every other
//! invocation is Cobra's own command line, unchanged.
//!
//! The dispatch is deliberately narrow so that the engine's behaviour stays
//! byte-identical: it triggers only when the first argument is exactly `mcp`
//! **and** no file of that name exists in the working directory. Cobra would
//! treat `mcp` as a source file, so whenever such a file exists we hand the
//! arguments straight to Cobra and behave exactly as before.

const std = @import("std");
const assert = std.debug.assert;
const registry = @import("src/lang/registry.zig");
const advisory = @import("src/lang/advisory.zig");

/// The translated engine's entry point, renamed from `main` by
/// `tools/entry_name.zig` so this file can own the process entry symbol.
/// `zibra_engine_prep` is the patched copy (`tools/patch_prep.zig`): its option
/// loop is hand-written (`zibra_driver`), the rest is still the translated code.
pub const engine_main = @import("zibra_engine_prep").zibra_engine_entry;

/// `cobra_main`: the C name the engine calls once the token list is built.
///
/// The interactive loop is `zibra_library`'s; this export is the only place the
/// CLI binds the C symbol, because an auxiliary checker binds the same name to
/// its own body (`apps_entry.zig`). Without a single owner the two definitions
/// would collide in any program that links both.
pub export fn cobra_main() callconv(.c) void {
    @import("zibra_library").main_loop.cobra_main();
}

comptime {
    _ = @import("zibra_prim"); // cobra_prim.c, hand-written
    _ = @import("zibra_heap"); // cobra_heap.c, hand-written
    _ = @import("zibra_engine_lib");
    _ = @import("zibra_library"); // cobra_lib.c's command layer, hand-written
    _ = @import("zibra_lex"); // cobra_lex.c, hand-written
    _ = @import("zibra_analysis"); // cobra_links.c, cobra_cfg.c, cobra_fcg.c and cobra_sym.c
    _ = @import("zibra_pattern"); // cobra_list.c, cobra_match.c and cobra_array.c, hand-written
    _ = @import("zibra_eval"); // cobra_eval.c, hand-written
    _ = @import("zibra_parse"); // cobra_prog.y parser half, hand-written
    _ = @import("zibra_eval_prog"); // cobra_prog.c evaluator half, hand-written
    _ = @import("zibra_prog"); // cobra_prog.y: the declarations the two halves meet at
    _ = @import("zibra_output"); // cobra_json.c, hand-written
    _ = @import("zibra_te"); // cobra_te.c, hand-written
}

/// Cobra sometimes dies by signal on malformed input (a missing option value
/// dereferences a null pointer, an integer division by zero traps). Zig's
/// start-up code installs a segfault handler that prints a trace and then
/// aborts, turning SIGSEGV into SIGABRT. Disabling it keeps the process's
/// termination signal identical to the original binary, which the differential
/// suite compares. Errors that Zig itself raises still panic as usual.
pub const std_options: std.Options = .{ .enable_segfault_handler = false };

/// The word that selects the MCP server instead of a source file.
pub const mcp_command = "mcp";

pub fn main(init: std.process.Init) !void {
    // The lexer reads one resolved language profile (`src/lex/profile.zig`).
    // The engine parses its own command line inside `engine_main`, so the
    // profile is resolved from the flags on the first token, not here.
    @import("zibra_lex").resolve_with(&profile_for_run);
    const arena = init.arena.allocator();
    const args = try init.minimal.args.toSlice(arena);
    assert(args.len >= 1);
    if (args.len >= 2 and std.mem.eql(u8, args[1], mcp_command) and !fileNamed(init.io, mcp_command)) {
        // Arguments after `mcp` belong to the server.
        return @import("src/mcp/main.zig").run(init, args[2..]);
    }
    // `-L <language>` is Zibra CLI sugar: it is rewritten into Cobra's own
    // flags before the engine sees the command line. Everything else is
    // forwarded untouched, so parity for existing invocations is exact.
    const outgoing = try rewriteLanguage(arena, init.io, args);
    // Cobra keeps its C entry contract (argc/argv, integer status) and its
    // stdio buffering: with libc linked, exit() flushes exactly as returning
    // from the original main did.
    const argv = try cArguments(arena, outgoing);
    const status = engine_main(@intCast(outgoing.len), argv);
    std.process.exit(@intCast(status));
}

/// Options that already select what to run; with one of these present an
/// implicit `-f` from `-L` would override the user's explicit choice.
const rule_options = [_][]const u8{
    "-f",    "-F",  "-c",   "-e",       "-re",   "-regex",
    "-expr", "-pe", "-pat", "-pattern", "-view",
};

/// Options that consume the following argument, mirroring Cobra's own parser,
/// so a value that happens to read `-L` is never mistaken for the flag.
const value_options = [_][]const u8{
    "-c",         "-e",      "-re",  "-regex",   "-expr", "-f",
    "-F",         "-MaxMem", "-pat", "-pattern", "-pe",   "-configure",
    "-recursive", "-seed",   "-var", "-n",
};

/// The language named by `-L`, when it has no engine token map of its own.
/// Cobra maps C, C++, Java, Python, Ada, HTML and plain text; the other
/// descriptors (Rust, Go, Zig, ...) only exist in Zibra, so `-L` selects their
/// syntax here instead of forwarding a flag the engine does not have.
var selected_language: ?*const @import("src/lang/language.zig").Language = null;

/// The keyword table of the release named by `-L java17` and its siblings.
/// Null keeps the descriptor's table.
var selected_keywords: ?[]const @import("src/lang/language.zig").Keyword = null;

/// The lexer's profile: the engine token map by default, the chosen
/// descriptor when `-L` named a language without one. The default path is the
/// C behaviour, so a run without `-L` tokenizes exactly as before.
fn profile_for_run() @import("zibra_profile").Profile {
    if (selected_language) |language| {
        if (selected_keywords) |keywords| {
            // A version selector replaces the keyword table, not the syntax.
            var versioned = language.*;
            versioned.keywords = keywords;
            return @import("src/lang/engine_map.zig").descriptor_profile(&versioned);
        }
        return @import("src/lang/engine_map.zig").descriptor_profile(language);
    }
    return @import("src/lang/engine_map.zig").engine_profile();
}

/// Replaces `-L <language>` with the language's engine token-map flag and, when
/// the user selected no rules themselves, its Tiger Style ruleset.
fn rewriteLanguage(
    arena: std.mem.Allocator,
    io: std.Io,
    args: []const []const u8,
) ![]const []const u8 {
    assert(args.len >= 1);
    const found = try selectedLanguage(io, args);
    if (found == null) return args;
    const language = found.?.language;
    // The flag may depend on the file's extension (Objective-C++ `.mm` needs
    // the C++ map); use the first file argument when the command line has one.
    const flag = if (firstPath(args)) |path|
        registry.engineFlagFor(language, path)
    else
        registry.engineFlag(language);
    // A language with no engine flag is tokenized from its own descriptor.
    if (registry.engineFlag(language) == null) selected_language = language;
    const wanted: std.ArrayList([]const u8) = .empty;
    var out = wanted;
    try out.append(arena, args[0]);
    // A version selector carries the whole syntax profile, keywords included.
    // Forwarding the engine flag as well would let the engine's own map put
    // the descriptor's keyword table back.
    if (selected_keywords == null) {
        if (flag) |value| try out.append(arena, value);
    }
    if (!hasRuleOption(args)) {
        if (registry.tigerStyleRuleset(language)) |ruleset| {
            const path = try std.fmt.allocPrint(arena, "reference/rules/tiger/{s}.zibra", .{ruleset});
            try out.append(arena, "-f");
            try out.append(arena, path);
        }
    }
    // Everything except the `-L` option and its value is forwarded verbatim.
    var index: usize = 1;
    while (index < args.len) : (index += 1) {
        if (index == found.?.at) {
            index += found.?.width - 1;
            continue;
        }
        try out.append(arena, args[index]);
    }
    assert(out.items.len + found.?.width >= args.len);
    return out.items;
}

/// Resolves a `-L` value: a release selector (`java17`) sets the versioned
/// keyword table, and a bare language keeps the descriptor. A release without
/// a verified table stops the run: the alternative is a guessed table.
fn resolveName(io: std.Io, name: []const u8) *const @import("src/lang/language.zig").Language {
    assert(name.len > 0);
    assert(name.len <= std.fs.max_path_bytes);
    switch (@import("src/lang/selectors.zig").parse(name)) {
        .none => return advisory.lookup(name) orelse usageLanguage(io, name),
        .verified => |selection| {
            selected_keywords = selection.keywords;
            // The release profile is derived from the descriptor, so the
            // descriptor must be the active language even when it also has an
            // engine token map.
            selected_language = selection.language;
            return selection.language;
        },
        .unverified => |unverified| {
            // The run is refused, so the diagnostic is the whole result.
            std.debug.print(
                "error: -L {s}: release {s}{s} has no verified keyword table; " ++
                    "see docs/keywords.md\n",
                .{ name, unverified.language.name, unverified.release },
            );
            std.process.exit(2);
        },
    }
}

/// The language named by a leading `-L` option, or null when there is none.
/// Only the leading option region is scanned, exactly where Cobra parses
/// options; a later `-L` is a file name and is left alone.
const Selected = struct {
    language: *const registry.Language,
    /// Index of the `-L` argument in the original vector.
    at: usize,
    /// How many arguments the option occupies: 2 for `-L <name>`, 1 for `-L<name>`.
    width: usize,
};

fn selectedLanguage(io: std.Io, args: []const []const u8) !?Selected {
    assert(args.len >= 1);
    var index: usize = 1;
    while (index < args.len) : (index += 1) {
        const argument = args[index];
        if (!std.mem.startsWith(u8, argument, "-")) break;
        if (std.mem.eql(u8, argument, "-L")) {
            if (index + 1 == args.len) usageLanguage(io, null);
            return .{ .language = resolveName(io, args[index + 1]), .at = index, .width = 2 };
        }
        if (std.mem.startsWith(u8, argument, "-L")) {
            return .{ .language = resolveName(io, argument[2..]), .at = index, .width = 1 };
        }
        if (takesValue(argument)) index += 1;
    }
    return null;
}

/// The first non-option argument, which is the file the engine will read.
fn firstPath(args: []const []const u8) ?[]const u8 {
    var index: usize = 1;
    while (index < args.len) : (index += 1) {
        const argument = args[index];
        if (!std.mem.startsWith(u8, argument, "-")) return argument;
        if (takesValue(argument)) index += 1;
    }
    return null;
}

fn takesValue(argument: []const u8) bool {
    for (value_options) |option| {
        if (std.mem.eql(u8, argument, option)) return true;
    }
    return false;
}

fn hasRuleOption(args: []const []const u8) bool {
    for (args) |argument| {
        for (rule_options) |option| {
            if (std.mem.eql(u8, argument, option) or
                (option.len > 2 and std.mem.startsWith(u8, argument, option))) return true;
        }
    }
    return false;
}

/// Reports an unusable `-L` the way Cobra reports a usage error, and exits 1.
fn usageLanguage(io: std.Io, name: ?[]const u8) noreturn {
    const stderr = std.Io.File.stderr();
    stderr.writeStreamingAll(io, "error: usage -L <language>\n") catch {};
    if (name) |value| {
        var buffer: [256]u8 = undefined;
        const detail = std.fmt.bufPrint(&buffer, "unknown language '{s}'\n", .{value}) catch "";
        stderr.writeStreamingAll(io, detail) catch {};
    }
    std.process.exit(1);
}

/// True when `name` exists in the working directory, in which case Cobra must
/// see the argument so a source file called `mcp` keeps working.
fn fileNamed(io: std.Io, name: []const u8) bool {
    assert(name.len > 0);
    std.Io.Dir.cwd().access(io, name, .{}) catch return false;
    return true;
}

/// Null-terminated C argv for the engine. The arena owns every string, so the
/// engine never sees memory that outlives it.
fn cArguments(arena: std.mem.Allocator, args: []const []const u8) ![*c][*c]u8 {
    assert(args.len > 0);
    const vector = try arena.allocSentinel(?[*:0]u8, args.len, null);
    for (args, 0..) |argument, index| {
        vector[index] = (try arena.dupeSentinel(u8, argument, 0)).ptr;
    }
    return @ptrCast(vector.ptr);
}

test "the mcp word is the only dispatched command" {
    // Any other first argument reaches Cobra untouched.
    try std.testing.expect(!std.mem.eql(u8, "-n", mcp_command));
    try std.testing.expectEqualStrings("mcp", mcp_command);
}
