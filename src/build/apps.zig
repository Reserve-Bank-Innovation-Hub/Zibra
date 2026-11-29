// SPDX-License-Identifier: Apache-2.0

//! The auxiliary checkers, one table row per program.
//!
//! `zibra-abstract`, `zibra-cwe`, `zibra-find_taint` and the rest are Cobra's
//! own engine with a different `cobra_main`. The C kept that split by linking
//! `src_app/<name>.c` against the engine; the rewrite keeps it by compiling
//! `src/apps/<name>.zig` against the hand-written engine
//! (`src/build/engine.zig`) and a shared process entry (`apps_entry.zig`,
//! `main.zig`'s sibling at the repository root, because a module root may not
//! reach outside its own directory and the entry needs `src/lang/`).
//!
//! A row names the program and, when it has been ported, the module that owns
//! its `cobra_main`. `null` means the program still runs the translated unit
//! from `reference/generated/src_app/`, which is the reference tree and must
//! stay byte-identical for replay. The table is the progress record: adding a
//! row is what retires a translated unit. `src/build/apps_tests.zig` fails when
//! a checker is missing from the table, when a ported row names no file, or when
//! an unported row's translated unit has gone; `zig build test-tools` runs it.

const std = @import("std");
const assert = std.debug.assert;
const Engine = @import("engine.zig").Engine;

/// One auxiliary checker.
pub const Program = struct {
    /// The C file's base name in `reference/upstream/src_app/` and the suffix
    /// of the installed `zibra-<name>` program.
    name: []const u8,
    /// The module root that owns `cobra_main`, or null while translated.
    root: ?[]const u8,
};

/// Every auxiliary checker `zig build apps` installs, in C order.
pub const programs = [_]Program{
    .{ .name = "abstract", .root = "src/apps/abstract.zig" },
    .{ .name = "binop", .root = "src/apps/binop.zig" },
    .{ .name = "cfg", .root = "src/apps/cfg.zig" },
    .{ .name = "deref", .root = "src/apps/deref.zig" },
    .{ .name = "fct_param_counts", .root = "src/apps/fct_param_counts.zig" },
    .{ .name = "find_stats", .root = "src/apps/find_stats.zig" },
    .{ .name = "flatten", .root = "src/apps/flatten.zig" },
    .{ .name = "float", .root = "src/apps/float.zig" },
    .{ .name = "ident_check", .root = "src/apps/ident_check.zig" },
    .{ .name = "ident_length", .root = "src/apps/ident_length.zig" },
    .{ .name = "ifelseif", .root = "src/apps/ifelseif.zig" },
    .{ .name = "igrep", .root = "src/apps/igrep.zig" },
    .{ .name = "lf", .root = "src/apps/lf.zig" },
    .{ .name = "misra2004", .root = "src/apps/misra2004.zig" },
    .{ .name = "nomacros", .root = "src/apps/nomacros.zig" },
    .{ .name = "nr_cases", .root = "src/apps/nr_cases.zig" },
    .{ .name = "rule23_rule31", .root = "src/apps/rule23_rule31.zig" },
    .{ .name = "scope_check", .root = "src/apps/scope_check.zig" },
    .{ .name = "switch_default", .root = "src/apps/switch_default.zig" },
    .{ .name = "cwe", .root = "src/apps/cwe.zig" },
    .{ .name = "find_taint", .root = "src/apps/find_taint.zig" },
    .{ .name = "duplicates", .root = "src/apps/duplicates.zig" },
};

/// The standalone utilities and rule examples: their own `main`, no engine.
/// All four are hand-written; the last two are `parallel_sort`'s examples,
/// which the C built from `rules/version5/parallel_sort/*.c`.
pub const utilities = [_]Program{
    .{ .name = "json_convert", .root = "src/apps/json_convert.zig" },
    .{ .name = "stmnt_per_line", .root = "src/apps/stmnt_per_line.zig" },
    .{ .name = "qsort", .root = "src/examples/qsort.zig" },
    .{ .name = "rand", .root = "src/examples/rand.zig" },
};

/// The state one checker build needs: the engine and the shared helpers.
pub const Apps = struct {
    engine: Engine,
    target: std.Build.ResolvedTarget,
    optimize: std.builtin.OptimizeMode,
    /// `zibra_checkers`: the cursor and helper module every port imports.
    checkers: *std.Build.Module,
    /// How each checker executable links. The native target and the Windows
    /// cross target are static; a Darwin executable is dynamically linked
    /// because Mach-O has no fully static form.
    linkage: std.builtin.LinkMode,

    /// The module root of a ported program, or null while it is translated.
    pub fn find(self: Apps, name: []const u8) ?[]const u8 {
        assert(self.checkers.root_source_file != null);
        for (programs) |program| {
            if (std.mem.eql(u8, program.name, name)) return program.root;
        }
        return null;
    }

    /// The module root of a hand-written standalone utility, or null.
    pub fn find_utility(self: Apps, name: []const u8) ?[]const u8 {
        assert(self.checkers.root_source_file != null);
        for (utilities) |utility| {
            if (std.mem.eql(u8, utility.name, name)) return utility.root;
        }
        return null;
    }

    /// Builds one ported checker as `zibra-<name>`, not yet installed.
    pub fn add_port(self: Apps, b: *std.Build, name: []const u8) *std.Build.Step.Compile {
        assert(name.len > 0);
        const root = self.find(name) orelse @panic("checker has no ported module");
        const checker = b.createModule(.{
            .root_source_file = b.path(root),
            .target = self.target,
            .optimize = self.optimize,
            .link_libc = true,
        });
        checker.addImport("zibra_checkers", self.checkers);
        self.engine.attach(checker);
        const entry = b.createModule(.{
            .root_source_file = b.path("apps_entry.zig"),
            .target = self.target,
            .optimize = self.optimize,
            .link_libc = true,
        });
        @import("units.zig").attach(entry, self.engine.shared);
        // The command layer is needed: the engine's own reaches
        // `run_threads`, the ranges and the pattern commands, exactly as for
        // `zibra`. Only its `cobra_main` would collide, and the library no
        // longer exports that name.
        self.engine.attach_with_library(entry);
        entry.addImport("checker", checker);
        const app = b.addExecutable(.{
            .name = b.fmt("zibra-{s}", .{name}),
            .root_module = entry,
            .linkage = self.linkage,
        });
        self.engine.depend(&app.step);
        return app;
    }

    /// Builds `zibra-find_taint` while its family is under port.
    ///
    /// The taint family is three units that were one program, and its own
    /// `cobra_main` is the program: `apps_entry.zig` cannot supply it. So the
    /// app compiles the patched copies (`tools/patch_taint.zig` writes them as
    /// one module, `intermediate/generated/taint/taint.zig`) plus an entry that
    /// defines only `main` (`find_taint_entry.zig`). The module that
    /// owns the port is attached to the copies as `zibra_taint`, so the
    /// delegations the tool wrote resolve.
    pub fn add_family(self: Apps, b: *std.Build, name: []const u8) *std.Build.Step.Compile {
        assert(name.len > 0);
        assert(self.find(name) != null);
        // The copies are build products: they must exist before the modules
        // below are compiled, and the tool that writes them has side effects.
        const patch = b.addSystemCommand(&.{
            b.graph.zig_exe, "run", "--global-cache-dir", "deps/cache14", "tools/patch_taint.zig",
        });
        patch.setCwd(b.path(""));
        patch.has_side_effects = true;
        const port = b.createModule(.{
            .root_source_file = b.path(self.find(name).?),
            .target = self.target,
            .optimize = self.optimize,
            .link_libc = true,
        });
        port.addImport("zibra_checkers", self.checkers);
        self.engine.attach(port);
        const family = b.createModule(.{
            .root_source_file = b.path("intermediate/generated/taint/taint.zig"),
            .target = self.target,
            .optimize = self.optimize,
            .link_libc = true,
        });
        family.addImport("zibra_taint", port);
        const entry = b.createModule(.{
            .root_source_file = b.path("find_taint_entry.zig"),
            .target = self.target,
            .optimize = self.optimize,
            .link_libc = true,
        });
        self.engine.attach_with_library(entry);
        @import("units.zig").attach(entry, self.engine.shared);
        entry.addImport("backend", family);
        const app = b.addExecutable(.{
            .name = b.fmt("zibra-{s}", .{name}),
            .root_module = entry,
            .linkage = self.linkage,
        });
        self.engine.depend(&app.step);
        app.step.dependOn(&patch.step);
        return app;
    }
};

/// Creates the shared checker module for one target.
pub fn add(
    b: *std.Build,
    target: std.Build.ResolvedTarget,
    optimize: std.builtin.OptimizeMode,
    engine: Engine,
    linkage: std.builtin.LinkMode,
) Apps {
    assert(b.graph.zig_exe.len > 0);
    const checkers = b.createModule(.{
        .root_source_file = b.path("src/apps/common_entry.zig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });
    checkers.addImport("zibra_pattern", engine.pattern);
    // The ported checkers print on the C `stderr` and two of them raise the
    // C's own assertion, so the shared checker module names the compat seam.
    // `Engine.attach` does not reach a checker root.
    @import("units.zig").attach(checkers, engine.shared);
    assert(engine.pattern.root_source_file != null);
    return .{
        .engine = engine,
        .target = target,
        .optimize = optimize,
        .checkers = checkers,
        .linkage = linkage,
    };
}
