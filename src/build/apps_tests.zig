// SPDX-License-Identifier: Apache-2.0

//! Checks the auxiliary-checker table against the tree it describes.
//!
//! `src/build/apps.zig` is the single record of which checker runs hand-written
//! code and which still runs the translated unit. A table that drifts is a
//! silent loss of parity: a row whose root does not exist fails the build, but
//! a checker missing from the table fails nothing. These tests make both a
//! build failure.
//!
//! Run with `zig test src/build/apps_tests.zig` from the repository root;
//! `zig build test-tools` does it.

const std = @import("std");
const assert = std.debug.assert;
const apps = @import("apps.zig");

/// The test I/O implementation the other suites use.
const io = std.testing.io;

/// The 22 checkers `zig build apps` installs, as `reference/upstream/src_app/`
/// names them. Kept here independently of the table so a dropped row is caught.
const expected = [_][]const u8{
    "abstract",         "binop",        "cfg",            "deref",
    "fct_param_counts", "find_stats",   "flatten",        "float",
    "ident_check",      "ident_length", "ifelseif",       "igrep",
    "lf",               "misra2004",    "nomacros",       "nr_cases",
    "rule23_rule31",    "scope_check",  "switch_default", "cwe",
    "find_taint",       "duplicates",
};

test "every installed checker has exactly one table row" {
    try std.testing.expectEqual(expected.len, apps.programs.len);
    for (expected) |name| {
        var found: usize = 0;
        for (apps.programs) |program| {
            if (std.mem.eql(u8, program.name, name)) found += 1;
        }
        try std.testing.expectEqual(@as(usize, 1), found);
    }
}

test "every ported program names a file that exists" {
    var ported: usize = 0;
    for (apps.programs) |program| {
        const root = program.root orelse continue;
        ported += 1;
        try std.testing.expect(std.mem.endsWith(u8, root, ".zig"));
        const source = try std.Io.Dir.cwd().readFileAlloc(io, root, //
            std.testing.allocator, .limited(64 * 1024));
        defer std.testing.allocator.free(source);
        // A checker port exports `run` and nothing else: `apps_entry.zig`
        // calls it. A *family* port does not: its C `cobra_main` is the
        // program, the patched copy keeps the export, and `apps_entry.zig`'s
        // `cobra_main` would collide with it (see `docs/apps.md` §7).
        if (is_family(program.name)) {
            try std.testing.expect(std.mem.indexOf(u8, source, "pub const") != null);
            continue;
        }
        try std.testing.expect(std.mem.indexOf(u8, source, "pub fn run() void") != null);
    }
    try std.testing.expect(ported > 0);
}

/// The programs that link the translated front end out of the app and keep
/// their own `cobra_main` exports: `src_app/find_taint*.c` was one program.
fn is_family(name: []const u8) bool {
    assert(name.len > 0);
    return std.mem.eql(u8, name, "find_taint");
}

test "every ported standalone utility names a file that exists" {
    var ported: usize = 0;
    for (apps.utilities) |utility| {
        const root = utility.root orelse continue;
        ported += 1;
        const source = try std.Io.Dir.cwd().readFileAlloc(io, root, //
            std.testing.allocator, .limited(64 * 1024));
        defer std.testing.allocator.free(source);
        // A utility owns its `main`; it does not run the engine.
        try std.testing.expect(std.mem.indexOf(u8, source, "pub fn main(") != null);
    }
    try std.testing.expect(ported > 0);
}

test "the translated unit of every unported program is still there" {
    for (apps.programs) |program| {
        assert(program.name.len > 0);
        if (program.root != null) continue;
        const path = try std.fmt.allocPrint(std.testing.allocator, //
            "reference/generated/src_app/{s}.zig", .{program.name});
        defer std.testing.allocator.free(path);
        try std.Io.Dir.cwd().access(io, path, .{});
    }
}
