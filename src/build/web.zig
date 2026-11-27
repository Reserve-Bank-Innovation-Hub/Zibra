// SPDX-License-Identifier: Apache-2.0
const std = @import("std");
const assert = std.debug.assert;

/// Builds the optional localhost web UI as a separate artifact set. The
/// default `install` and `distribution` builds remain CLI-only; this step
/// produces `zibra-web` (and its bundled frontend) for people who want the
/// web review interface.
pub fn add_web(
    b: *std.Build,
    engine: *std.Build.Step.Compile,
    shared: @import("units.zig").Units,
) *std.Build.Step {
    assert(b.graph.zig_exe.len > 0);
    assert(@intFromPtr(engine) != 0);
    assert(shared.profile.root_source_file != null);
    const step = b.step("web", "Build the localhost web UI (separate artifact set)");
    step.dependOn(&b.addInstallArtifact(engine, .{}).step);
    const front_module = b.createModule(.{
        .root_source_file = b.path("src/front.zig"),
        .target = b.graph.host,
        .optimize = .ReleaseSafe,
    });
    @import("units.zig").attach(front_module, shared);
    const backend_module = b.createModule(.{
        .root_source_file = b.path("src/lsp/backend.zig"),
        .target = b.graph.host,
        .optimize = .ReleaseSafe,
        // The one language registry and the one core, as one module: the web
        // UI shares the language server's review backend, which imports both.
        .imports = &.{.{ .name = "front", .module = front_module }},
    });
    const server = b.addExecutable(.{
        .name = "zibra-web",
        .root_module = b.createModule(.{
            .root_source_file = b.path("web/server.zig"),
            .target = engine.root_module.resolved_target.?,
            .optimize = .ReleaseSafe,
            .imports = &.{
                .{ .name = "backend", .module = backend_module },
                .{ .name = "front", .module = front_module },
            },
        }),
    });
    step.dependOn(&b.addInstallArtifact(server, .{}).step);
    step.dependOn(&b.addInstallDirectory(.{
        .source_dir = b.path("web/static"),
        .install_dir = .prefix,
        .install_subdir = "share/zibra/web/static",
        .include_extensions = &.{ ".html", ".css", ".js" },
    }).step);
    const test_help = "Run the web UI integration test against the built server";
    const test_step = b.step("test-web", test_help);
    const run = b.addSystemCommand(&.{ "node", "--test", "web/test.js" });
    run.setCwd(b.path(""));
    run.has_side_effects = true;
    run.step.dependOn(&b.addInstallArtifact(server, .{}).step);
    // The parity tests shell out to the installed engine beside zibra-web.
    run.step.dependOn(&b.addInstallArtifact(engine, .{}).step);
    test_step.dependOn(&run.step);
    return step;
}
