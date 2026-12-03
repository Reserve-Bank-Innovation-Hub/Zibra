// SPDX-License-Identifier: Apache-2.0
const std = @import("std");
const assert = std.debug.assert;

/// Builds and tests the Zig source tree under `src/` (core, MCP, languages,
/// stdx). The new tree compiles as one module rooted at `src/zibra.zig` so
/// relative imports across directories resolve without symlinks; macOS and
/// Windows checkouts therefore need no special git configuration.
pub fn add_src(
    b: *std.Build,
    engine: *std.Build.Step.Compile,
    shared: @import("units.zig").Units,
) *std.Build.Step {
    assert(shared.profile.root_source_file != null);
    assert(b.graph.zig_exe.len > 0);
    assert(engine.root_module.resolved_target != null);
    const step = b.step("src", "Build the Zig source tree artifacts (MCP server)");
    const mcp = b.addExecutable(.{
        .name = "zibra-mcp",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/mcp_entry.zig"),
            .target = engine.root_module.resolved_target.?,
            .optimize = .ReleaseSafe,
        }),
    });
    @import("units.zig").attach(mcp.root_module, shared);
    step.dependOn(&b.addInstallArtifact(mcp, .{}).step);

    const test_help = "Run the Zig source tree unit tests (core, MCP, languages, stdx)";
    const test_step = b.step("test-src", test_help);
    const tests = b.addTest(.{
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/zibra.zig"),
            .target = b.graph.host,
            .optimize = .ReleaseSafe,
        }),
    });
    // The profile and the token classes are modules of their own (`units.zig`
    // explains why); the test root names both.
    @import("units.zig").attach(tests.root_module, shared);
    const run = b.addRunArtifact(tests);
    run.setCwd(b.path(""));
    run.has_side_effects = true;
    test_step.dependOn(&run.step);
    // The heap is a named module in the engine build, so its tests live in a
    // root of their own: linking the engine globals into the source-tree test
    // binary would duplicate the generated engine's definitions. This root
    // defines the four globals the heap reads and links libc for the C calls.
    // The `-f` rule-set table is data in the driver module; this root sees it
    // and the language registry at once, which no other root may do.
    const ruleset_tests = b.addTest(.{ .root_module = b.createModule(.{
        .root_source_file = b.path("src/rulesets_test.zig"),
        .target = b.graph.host,
        .optimize = .ReleaseSafe,
    }) });
    @import("units.zig").attach(ruleset_tests.root_module, shared);
    const run_rulesets = b.addRunArtifact(ruleset_tests);
    run_rulesets.setCwd(b.path(""));
    run_rulesets.has_side_effects = true;
    test_step.dependOn(&run_rulesets.step);
    const heap_tests = b.addTest(.{ .root_module = b.createModule(.{
        .root_source_file = b.path("src/heap_test.zig"),
        .target = b.graph.host,
        .optimize = .ReleaseSafe,
        .link_libc = true,
    }) });
    // The unit names the C streams, so the root needs the compat
    // seam as a module of its own.
    @import("units.zig").attach(heap_tests.root_module, shared);
    const run_heap = b.addRunArtifact(heap_tests);
    run_heap.setCwd(b.path(""));
    run_heap.has_side_effects = true;
    test_step.dependOn(&run_heap.step);
    // The command layer is a named module in the engine build too; its tests
    // need the engine's globals and `emalloc`, which this root defines itself
    // rather than linking the engine.
    const library_tests = b.addTest(.{ .root_module = b.createModule(.{
        .root_source_file = b.path("src/library_test.zig"),
        .target = b.graph.host,
        .optimize = .ReleaseSafe,
        .link_libc = true,
    }) });
    // The unit names the C streams, so the root needs the compat
    // seam as a module of its own.
    @import("units.zig").attach(library_tests.root_module, shared);
    const run_library = b.addRunArtifact(library_tests);
    run_library.setCwd(b.path(""));
    run_library.has_side_effects = true;
    test_step.dependOn(&run_library.step);
    // The driver's pure parts (help table, expression rewrites, `-F` line
    // splitter) get their own root for the same reason: the engine globals are
    // a fixture here, so the option loop is not linked in. `driver_test.zig`
    // documents the fixture and its bounds.
    const driver_tests = b.addTest(.{ .root_module = b.createModule(.{
        .root_source_file = b.path("src/driver_test.zig"),
        .target = b.graph.host,
        .optimize = .ReleaseSafe,
        .link_libc = true,
    }) });
    // The unit names the C streams, so the root needs the compat
    // seam as a module of its own.
    @import("units.zig").attach(driver_tests.root_module, shared);
    const run_driver = b.addRunArtifact(driver_tests);
    run_driver.setCwd(b.path(""));
    run_driver.has_side_effects = true;
    test_step.dependOn(&run_driver.step);
    // The preprocessor layer's pure parts (the file hash, the C's mixed-width
    // reservation arithmetic, the recycle buckets and the capacities) import
    // none of the engine modules, so they are a root of their own as well;
    // `src/prim/prim_test.zig` also pins the capacities to `cobra_pre.h`.
    const prim_tests = b.addTest(.{ .root_module = b.createModule(.{
        .root_source_file = b.path("src/prim/prim_test.zig"),
        .target = b.graph.host,
        .optimize = .ReleaseSafe,
    }) });
    // The unit names the C streams, so the root needs the compat
    // seam as a module of its own.
    @import("units.zig").attach(prim_tests.root_module, shared);
    const run_prim = b.addRunArtifact(prim_tests);
    run_prim.setCwd(b.path(""));
    run_prim.has_side_effects = true;
    test_step.dependOn(&run_prim.step);
    return step;
}
