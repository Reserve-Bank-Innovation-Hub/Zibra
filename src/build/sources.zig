// SPDX-License-Identifier: Apache-2.0
const std = @import("std");
const assert = std.debug.assert;

/// Builds and tests the Zig source tree under `src/` (core, MCP, languages,
/// stdx). The new tree compiles as one module rooted at `src/zibra.zig` so
/// relative imports across directories resolve without symlinks; macOS and
/// Windows checkouts therefore need no special git configuration.
pub fn add_src(b: *std.Build, engine: *std.Build.Step.Compile) *std.Build.Step {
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
    const run = b.addRunArtifact(tests);
    run.setCwd(b.path(""));
    run.has_side_effects = true;
    test_step.dependOn(&run.step);
    return step;
}
