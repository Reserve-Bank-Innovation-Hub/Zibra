// SPDX-License-Identifier: Apache-2.0

const std = @import("std");
const assert = std.debug.assert;

pub fn add_distribution(b: *std.Build, analyzer: *std.Build.Step.Compile) *std.Build.Step {
    assert(analyzer.kind == .exe);
    assert(std.mem.eql(u8, analyzer.name, "zibra"));
    const step = b.step("distribution", "Install tools, Cobra aliases, rules and manuals");
    add_application(b, step, analyzer, "cobra");
    add_resources(b, step);
    return step;
}

pub fn add_application(
    b: *std.Build,
    step: *std.Build.Step,
    application: *std.Build.Step.Compile,
    original_name: []const u8,
) void {
    assert(application.kind == .exe);
    assert(original_name.len > 0);
    const target = application.root_module.resolved_target.?.result;
    const suffix = if (target.os.tag == .windows) ".exe" else "";
    step.dependOn(&b.addInstallArtifact(application, .{}).step);
    // Preserve argv[0] dispatch and the names invoked by upstream rules and scripts.
    step.dependOn(&b.addInstallArtifact(application, .{
        .dest_sub_path = b.fmt("{s}{s}", .{ original_name, suffix }),
    }).step);
}

fn add_resources(b: *std.Build, step: *std.Build.Step) void {
    assert(b.graph.zig_exe.len > 0);
    assert(@intFromPtr(step) != 0);
    // Installed layout keeps the `share/zibra/upstream/...` contract; only the
    // in-tree source moved to `reference/upstream/`.
    const directories = [_]struct { source: []const u8, install: []const u8 }{
        .{ .source = "reference/upstream/rules", .install = "share/zibra/upstream/rules" },
        .{ .source = "reference/upstream/configs", .install = "share/zibra/upstream/configs" },
        .{ .source = "reference/upstream/doc", .install = "share/zibra/upstream/doc" },
        .{ .source = "LICENSES", .install = "share/zibra/LICENSES" },
    };
    for (directories) |directory| {
        step.dependOn(&b.addInstallDirectory(.{
            .source_dir = b.path(directory.source),
            .install_dir = .prefix,
            .install_subdir = directory.install,
        }).step);
    }
    for ([_][]const u8{ "LICENSE", "LICENSE-APACHE", "LICENSING.md", "TIGER_STYLE.md" }) |name| {
        step.dependOn(&b.addInstallFile(b.path(name), b.fmt("share/zibra/{s}", .{name})).step);
    }
    step.dependOn(&b.addInstallFile(
        b.path("reference/rules/main/tiger_style.zibra"),
        "share/zibra/upstream/rules/main/tiger_style.zibra",
    ).step);
    // The Zig variant the shipped hook selects for `.zig` files.
    step.dependOn(&b.addInstallFile(
        b.path("reference/rules/main/tiger_zig.zibra"),
        "share/zibra/upstream/rules/main/tiger_zig.zibra",
    ).step);
    // The hook a consumer installs in their own repository, and the rules file
    // that tells their agent to use it.
    step.dependOn(&b.addInstallFile(
        b.path("scripts/zibra_hook.sh"),
        "share/zibra/hooks/zibra_hook.sh",
    ).step);
    step.dependOn(&b.addInstallDirectory(.{
        .source_dir = b.path("integrations/hooks"),
        .install_dir = .prefix,
        .install_subdir = "share/zibra/hooks",
    }).step);
    // The Power of 10 review set, selected with `-f p10/p10.zibra`.
    step.dependOn(&b.addInstallDirectory(.{
        .source_dir = b.path("reference/rules/p10"),
        .install_dir = .prefix,
        .install_subdir = "share/zibra/upstream/rules/p10",
    }).step);
    // The per-language Tiger Style variants. `-f` picks one by extension, so
    // the installed rule library has to carry them beside `main/`.
    step.dependOn(&b.addInstallDirectory(.{
        .source_dir = b.path("reference/rules/tiger"),
        .install_dir = .prefix,
        .install_subdir = "share/zibra/upstream/rules/tiger",
    }).step);
    step.dependOn(&b.addInstallFile(b.path("assets/zibra.svg"), "share/zibra/zibra.svg").step);
    step.dependOn(&b.addInstallFile(b.path("assets/zibra.png"), "share/zibra/zibra.png").step);
    step.dependOn(&b.addInstallDirectory(.{
        .source_dir = b.path("reference/upstream/doc"),
        .install_dir = .prefix,
        .install_subdir = "share/man/man1",
        .include_extensions = &.{".1"},
    }).step);
    step.dependOn(&b.addInstallFile(
        b.path("reference/upstream/bin_tools/tgrep"),
        "share/zibra/upstream/bin_tools/tgrep",
    ).step);
    step.dependOn(&b.addInstallBinFile(b.path("scripts/tgrep"), "tgrep").step);
    for ([_][]const u8{ "flatten.sh", "x_make" }) |name| {
        const source = b.path(b.fmt("reference/upstream/bin_tools/{s}", .{name}));
        step.dependOn(&b.addInstallBinFile(source, name).step);
    }
}
