// SPDX-License-Identifier: Apache-2.0
const std = @import("std");
const assert = std.debug.assert;

pub fn add_editors(b: *std.Build, engine: *std.Build.Step.Compile) *std.Build.Step {
    assert(b.graph.zig_exe.len > 0);
    assert(@intFromPtr(engine) != 0);
    const step = b.step("editors", "Build the shared review server and editor integration sources");
    const server = b.addExecutable(.{
        .name = "zibra-lsp",
        .root_module = b.createModule(.{
            .root_source_file = b.path("integrations/server/main.zig"),
            .target = engine.root_module.resolved_target.?,
            .optimize = .ReleaseSafe,
        }),
    });
    step.dependOn(&b.addInstallArtifact(engine, .{}).step);
    step.dependOn(&b.addInstallArtifact(server, .{}).step);
    step.dependOn(&b.addInstallDirectory(.{
        .source_dir = b.path("integrations"),
        .install_dir = .prefix,
        .install_subdir = "share/zibra/integrations",
        .exclude_extensions = &.{".vsix"},
    }).step);
    const tests = b.addTest(.{ .root_module = b.createModule(.{
        .root_source_file = b.path("integrations/server/tests.zig"),
        .target = b.graph.host,
        .optimize = .ReleaseSafe,
    }) });
    const run = b.addRunArtifact(tests);
    b.step("test-editors", "Test review priority and fixed-batch semantics").dependOn(&run.step);
    return step;
}
