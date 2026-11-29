// SPDX-License-Identifier: Apache-2.0
const std = @import("std");
const assert = std.debug.assert;

pub fn add_editors(
    b: *std.Build,
    engine: *std.Build.Step.Compile,
    shared: @import("units.zig").Units,
) *std.Build.Step {
    assert(b.graph.zig_exe.len > 0);
    assert(@intFromPtr(engine) != 0);
    assert(shared.profile.root_source_file != null);
    const step = b.step("editors", "Build the shared review server and editor integration sources");
    // `src/front.zig` is the one module holding the language registry and the
    // core; the language server lives in `src/lsp/`, so a relative import into
    // either would cross its module root. One module set for the server and one
    // for its tests, because a module is bound to a target.
    const target = engine.root_module.resolved_target.?;
    const server_front = b.createModule(.{
        .root_source_file = b.path("src/front.zig"),
        .target = target,
        .optimize = .ReleaseSafe,
    });
    @import("units.zig").attach(server_front, shared);
    const server = b.addExecutable(.{
        .name = "zibra-lsp",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/lsp/main.zig"),
            .target = target,
            .optimize = .ReleaseSafe,
            .imports = &.{.{ .name = "front", .module = server_front }},
        }),
    });
    step.dependOn(&b.addInstallArtifact(engine, .{}).step);
    step.dependOn(&b.addInstallArtifact(server, .{}).step);
    // Integration sources are not installed: they are repo content and are
    // published as editor packages, and copying the tree also copied
    // `integrations/zed/target/`, a Rust build directory that made the
    // installed prefix 663 MB larger than the binaries it ships.
    step.dependOn(&b.addInstallFile(
        b.path("integrations/README.md"),
        "share/zibra/integrations/README.md",
    ).step);
    const test_front = b.createModule(.{
        .root_source_file = b.path("src/front.zig"),
        .target = b.graph.host,
        .optimize = .ReleaseSafe,
    });
    @import("units.zig").attach(test_front, shared);
    const tests = b.addTest(.{ .root_module = b.createModule(.{
        .root_source_file = b.path("src/lsp/tests.zig"),
        .target = b.graph.host,
        .optimize = .ReleaseSafe,
        .imports = &.{.{ .name = "front", .module = test_front }},
    }) });
    const run = b.addRunArtifact(tests);
    b.step("test-editors", "Test review priority and fixed-batch semantics").dependOn(&run.step);
    return step;
}
