// SPDX-License-Identifier: Apache-2.0

//! Target-specific generated modules and independent original-C references.
const std = @import("std");

pub fn build_darwin(b: *std.Build, target: std.Build.ResolvedTarget, optimize: std.builtin.OptimizeMode) void {
    build_cross(b, target, optimize);
}
pub fn build_windows(b: *std.Build, target: std.Build.ResolvedTarget, optimize: std.builtin.OptimizeMode) void {
    build_cross(b, target, optimize);
}
fn build_cross(b: *std.Build, target: std.Build.ResolvedTarget, optimize: std.builtin.OptimizeMode) void {
    const windows = target.result.os.tag == .windows;
    const linkage: std.builtin.LinkMode = if (windows) .static else .dynamic;
    const zig14 = b.option([]const u8, "zig14", "Zig 0.14.1 executable for translation-tool tests") orelse "zig-0.14.1";
    const lib17 = b.option([]const u8, "zig17-lib", "Zig 0.17 library directory for translation fixtures") orelse
        b.pathJoin(&.{ std.fs.path.dirname(b.graph.zig_exe).?, "lib" });
    const translator = b.addSystemCommand(&.{ b.graph.zig_exe, "build", "--release=safe", "-j1" });
    translator.setCwd(b.path("tooling/packages/translate-c"));
    _ = add_repair_tests(b, &translator.step, zig14, lib17);
    const tag = if (windows) "x86_64-windows-gnu" else b.fmt("{s}-macos", .{@tagName(target.result.cpu.arch)});
    const root = b.fmt("generated/targets/{s}", .{tag});
    const outputs = b.addWriteFiles();
    _ = outputs.addCopyDirectory(b.path(root), "generated", .{});
    const main = aggregate(b, outputs, target, optimize, "main", &core_parts, true);
    const runtime = if (windows) windows_runtime(b, target, optimize, false) else null;
    const reference_runtime = if (windows) windows_runtime(b, target, .ReleaseFast, true) else null;
    if (runtime) |library| main.linkLibrary(library);
    const exe = b.addExecutable(.{ .name = "zibra", .root_module = main, .linkage = linkage });
    b.installArtifact(exe);
    const distribution = @import("build_distribution.zig").add_distribution(b, exe);
    distribution.dependOn(@import("build_editors.zig").add_editors(b, exe));
    const reference_step = b.step("references", "Build original C executables for native differential comparison");
    const reference = c_reference(b, target, "cobra", &core_parts);
    if (reference_runtime) |library| reference.root_module.linkLibrary(library);
    reference_step.dependOn(&b.addInstallArtifact(reference, .{ .dest_dir = .{ .override = .{ .custom = "reference" } } }).step);
    const apps = b.step("apps", "Build all translated auxiliary executables for this target");
    const front = b.addLibrary(.{ .name = "zibra-frontend", .linkage = .static, .root_module = b.createModule(.{
        .root_source_file = outputs.add("frontend.zig", ""),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    }) });
    const ref_front = b.addLibrary(.{ .name = "cobra-frontend-reference", .linkage = .static, .root_module = b.createModule(.{
        .target = target,
        .optimize = .ReleaseFast,
        .link_libc = true,
    }) });
    ref_front.root_module.addIncludePath(b.path("upstream/src"));
    for (front_parts) |part| {
        const object = b.addObject(.{ .name = std.fs.path.basename(part), .root_module = b.createModule(.{
            .root_source_file = b.path(b.fmt("{s}/{s}.zig", .{ root, part })),
            .target = target,
            .optimize = optimize,
            .link_libc = true,
        }) });
        front.root_module.addObject(object);
        add_c(b, ref_front.root_module, part);
    }
    for (app_names) |name|
        add_cross_app(b, target, optimize, linkage, outputs, front, ref_front, runtime, reference_runtime, distribution, apps, reference_step, name);
    add_cross_standalone(b, target, optimize, linkage, root, distribution, apps, reference_step);
    if (runtime) |library|
        add_windows_runtime_tests(b, target, optimize, library, reference_runtime.?, apps, reference_step);
}

/// Adds one auxiliary checker for the cross target.
fn add_cross_app(
    b: *std.Build,
    target: std.Build.ResolvedTarget,
    optimize: std.builtin.OptimizeMode,
    linkage: std.builtin.LinkMode,
    outputs: *std.Build.Step.WriteFile,
    front: *std.Build.Step.Compile,
    ref_front: *std.Build.Step.Compile,
    runtime: ?*std.Build.Step.Compile,
    reference_runtime: ?*std.Build.Step.Compile,
    distribution: *std.Build.Step,
    apps: *std.Build.Step,
    reference_step: *std.Build.Step,
    name: []const u8,
) void {
    const parts: []const []const u8 = if (std.mem.eql(u8, name, "cwe")) &cwe_parts else if (std.mem.eql(u8, name, "find_taint")) &taint_parts else b.allocator.dupe([]const u8, &.{b.fmt("src_app/{s}", .{name})}) catch @panic("OOM");
    const backend = aggregate(b, outputs, target, optimize, name, parts, false);
    backend.linkLibrary(front);
    if (runtime) |library| backend.linkLibrary(library);
    const app = b.addExecutable(.{ .name = b.fmt("zibra-{s}", .{name}), .root_module = backend, .linkage = linkage });
    apps.dependOn(&b.addInstallArtifact(app, .{}).step);
    @import("build_distribution.zig").add_application(b, distribution, app, name);
    const ref_app = c_reference(b, target, name, parts);
    ref_app.root_module.linkLibrary(ref_front);
    if (reference_runtime) |library| ref_app.root_module.linkLibrary(library);
    reference_step.dependOn(&b.addInstallArtifact(ref_app, .{ .dest_dir = .{ .override = .{ .custom = "reference" } } }).step);
}

/// Adds the standalone utilities for the cross target.
fn add_cross_standalone(
    b: *std.Build,
    target: std.Build.ResolvedTarget,
    optimize: std.builtin.OptimizeMode,
    linkage: std.builtin.LinkMode,
    root: []const u8,
    distribution: *std.Build.Step,
    apps: *std.Build.Step,
    reference_step: *std.Build.Step,
) void {
    for ([_][]const u8{ "src_app/json_convert", "src_app/stmnt_per_line", "rules/version5/parallel_sort/qsort", "rules/version5/parallel_sort/rand" }) |part| {
        const name = std.fs.path.basename(part);
        const app = b.addExecutable(.{ .name = b.fmt("zibra-{s}", .{name}), .linkage = linkage, .root_module = b.createModule(.{
            .root_source_file = b.path(b.fmt("{s}/{s}.zig", .{ root, part })),
            .target = target,
            .optimize = optimize,
            .link_libc = true,
        }) });
        apps.dependOn(&b.addInstallArtifact(app, .{}).step);
        @import("build_distribution.zig").add_application(b, distribution, app, name);
        const ref_app = c_reference(b, target, name, &.{part});
        reference_step.dependOn(&b.addInstallArtifact(ref_app, .{ .dest_dir = .{ .override = .{ .custom = "reference" } } }).step);
    }
}

/// Runs on the build host. These tests do not imply native Darwin execution.
pub fn add_repair_tests(b: *std.Build, dependency: *std.Build.Step, zig14: []const u8, lib17: []const u8) *std.Build.Step {
    const step = b.step("test-platform-repairs", "Executed host repair regressions and both Darwin architectures' object checks");
    const tests = b.addSystemCommand(&.{ zig14, "test", "tools/darwin_tests.zig", "--global-cache-dir", "tooling/cache14" });
    tests.setCwd(b.path(""));
    tests.setEnvironmentVariable("ZIBRA_ZIG17", b.graph.zig_exe);
    tests.setEnvironmentVariable("ZIBRA_LIB17", lib17);
    tests.setEnvironmentVariable("ZIBRA_TRANSLATE_C", "./tooling/packages/translate-c/zig-out/bin/translate-c");
    tests.step.dependOn(dependency);
    const audit_tests = b.addSystemCommand(&.{ zig14, "test", "tools/macho_audit.zig", "--global-cache-dir", "tooling/cache14" });
    audit_tests.setCwd(b.path(""));
    audit_tests.step.dependOn(&tests.step);
    const windows_tests = b.addSystemCommand(&.{ zig14, "test", "tools/windows_abi_tests.zig", "--global-cache-dir", "tooling/cache14" });
    windows_tests.setCwd(b.path(""));
    windows_tests.setEnvironmentVariable("ZIBRA_ZIG17", b.graph.zig_exe);
    windows_tests.setEnvironmentVariable("ZIBRA_LIB17", lib17);
    windows_tests.setEnvironmentVariable("ZIBRA_TRANSLATE_C", "./tooling/packages/translate-c/zig-out/bin/translate-c");
    windows_tests.step.dependOn(&audit_tests.step);
    const regex_tests = b.addSystemCommand(&.{ zig14, "test", "tools/regex_tests.zig", "--global-cache-dir", "tooling/cache14" });
    regex_tests.setCwd(b.path(""));
    regex_tests.setEnvironmentVariable("ZIBRA_ZIG17", b.graph.zig_exe);
    regex_tests.step.dependOn(&windows_tests.step);
    const pe_tests = b.addSystemCommand(&.{ zig14, "test", "tools/pe_audit.zig", "--global-cache-dir", "tooling/cache14" });
    pe_tests.setCwd(b.path(""));
    pe_tests.step.dependOn(&regex_tests.step);
    var previous: *std.Build.Step = &pe_tests.step;
    for ([_][]const u8{ "terminal", "timing", "semaphore" }) |name| {
        const unit = b.addSystemCommand(&.{ b.graph.zig_exe, "test", b.fmt("runtime/windows/{s}.zig", .{name}) });
        unit.setCwd(b.path(""));
        unit.step.dependOn(previous);
        previous = &unit.step;
    }
    const quoting = b.addSystemCommand(&.{ b.graph.zig_exe, "test", "tests/windows_launch.zig" });
    quoting.setCwd(b.path(""));
    quoting.step.dependOn(previous);
    previous = &quoting.step;
    step.dependOn(previous);
    return step;
}

fn aggregate(b: *std.Build, outputs: *std.Build.Step.WriteFile, target: std.Build.ResolvedTarget, optimize: std.builtin.OptimizeMode, name: []const u8, parts: []const []const u8, is_main: bool) *std.Build.Module {
    var source: std.Io.Writer.Allocating = .init(b.allocator);
    source.writer.writeAll(if (is_main) "pub const main = @import(\"generated/src/cobra_prep.zig\").main;\n" else "pub extern fn main(c_int, [*c][*c]u8) c_int;\n") catch @panic("OOM");
    source.writer.writeAll("comptime {\n") catch @panic("OOM");
    const module = b.createModule(.{ .target = target, .optimize = optimize, .link_libc = true });
    for (parts) |part| {
        source.writer.print("    _ = @import(\"generated/{s}.zig\");\n", .{part}) catch @panic("OOM");
    }
    source.writer.writeAll("}\n") catch @panic("OOM");
    module.root_source_file = outputs.add(b.fmt("{s}.zig", .{name}), source.written());
    return module;
}

fn c_reference(b: *std.Build, target: std.Build.ResolvedTarget, name: []const u8, parts: []const []const u8) *std.Build.Step.Compile {
    const exe = b.addExecutable(.{ .name = name, .linkage = if (target.result.os.tag == .windows) .static else .dynamic, .root_module = b.createModule(.{
        .target = target,
        .optimize = .ReleaseFast,
        .link_libc = true,
    }) });
    exe.root_module.addIncludePath(b.path("upstream/src"));
    for (parts) |part| add_c(b, exe.root_module, part);
    return exe;
}

fn add_c(b: *std.Build, module: *std.Build.Module, part: []const u8) void {
    const windows = module.resolved_target.?.result.os.tag == .windows;
    if (windows) module.addIncludePath(b.path("runtime/windows/include"));
    const flags: []const []const u8 = if (std.mem.endsWith(u8, part, "/rand")) &.{ "-std=c99", "-UNDEBUG", "-O2", "-ffreestanding" } else &.{ "-DYY_NO_INPUT", "-std=c99", "-UNDEBUG", "-O2", "-fcommon" };
    module.addCSourceFile(.{
        .file = b.path(b.fmt("upstream/{s}.c", .{part})),
        .flags = if (windows) std.mem.concat(b.allocator, []const u8, &.{ flags, &.{ "-DNO_SBRK", "-include", b.root.joinString(b.allocator, "runtime/windows/include/cobra_compat.h") catch @panic("OOM") } }) catch @panic("OOM") else flags,
    });
}

fn windows_runtime(b: *std.Build, target: std.Build.ResolvedTarget, optimize: std.builtin.OptimizeMode, reference: bool) *std.Build.Step.Compile {
    const library = b.addLibrary(.{ .name = if (reference) "zibra-windows-reference-runtime" else "zibra-windows-runtime", .linkage = .static, .root_module = b.createModule(.{
        .root_source_file = b.path("runtime/windows/runtime.zig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    }) });
    library.root_module.linkSystemLibrary("pthread", .{});
    library.root_module.linkSystemLibrary("advapi32", .{});
    library.root_module.linkSystemLibrary("kernel32", .{});
    for ([_][]const u8{ "regcomp", "regexec", "regerror", "tre-mem" }) |name| {
        if (reference) {
            library.root_module.addIncludePath(b.path("runtime/windows/include"));
            library.root_module.addCSourceFile(.{ .file = b.path(b.fmt("runtime/windows/reference/regex/{s}.c", .{name})), .flags = &.{ "-std=c99", "-O2", "-UNDEBUG", "-include", b.root.joinString(b.allocator, "runtime/windows/include/regex_compat.h") catch @panic("OOM") } });
        } else {
            const object = b.addObject(.{ .name = b.fmt("windows-regex-{s}", .{name}), .root_module = b.createModule(.{
                .root_source_file = b.path(b.fmt("runtime/windows/generated/{s}.zig", .{name})),
                .target = target,
                .optimize = optimize,
                .link_libc = true,
            }) });
            library.root_module.addObject(object);
        }
    }
    return library;
}

/// Builds the fixed-clock random fixtures for the Windows test suite.
fn add_windows_rand_fixtures(
    b: *std.Build,
    target: std.Build.ResolvedTarget,
    optimize: std.builtin.OptimizeMode,
    build_tests: *std.Build.Step,
) void {
    const clock = b.addObject(.{ .name = "windows-test-clock", .root_module = b.createModule(.{
        .root_source_file = b.path("tests/windows_fixed_clock.zig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    }) });
    const original_rand = c_reference(b, target, "original-rand-fixed", &.{"rules/version5/parallel_sort/rand"});
    original_rand.root_module.addObject(clock);
    const candidate_rand = b.addExecutable(.{ .name = "candidate-rand-fixed", .linkage = .static, .root_module = b.createModule(.{
        .root_source_file = b.path("generated/targets/x86_64-windows-gnu/rules/version5/parallel_sort/rand.zig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    }) });
    candidate_rand.root_module.addObject(clock);
    for ([_]*std.Build.Step.Compile{ original_rand, candidate_rand }) |rand|
        build_tests.dependOn(&b.addInstallFileWithDir(rand.getEmittedBin(), .{ .custom = "tests" }, b.fmt("{s}.exe", .{rand.name})).step);
}

fn add_windows_runtime_tests(b: *std.Build, target: std.Build.ResolvedTarget, optimize: std.builtin.OptimizeMode, runtime: *std.Build.Step.Compile, reference_runtime: *std.Build.Step.Compile, apps: *std.Build.Step, references: *std.Build.Step) void {
    const native = b.addTest(.{ .name = "zibra-windows-runtime-tests", .root_module = b.createModule(.{
        .root_source_file = b.path("runtime/windows/runtime_tests.zig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    }) });
    native.root_module.linkLibrary(runtime);
    const reference = b.addTest(.{ .name = "zibra-windows-reference-tests", .root_module = b.createModule(.{
        .root_source_file = b.path("runtime/windows/runtime_tests.zig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    }) });
    reference.root_module.linkLibrary(reference_runtime);
    const child = b.addExecutable(.{ .name = "zibra-semaphore-child", .linkage = .static, .root_module = b.createModule(.{
        .root_source_file = b.path("runtime/windows/semaphore_child.zig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    }) });
    child.root_module.linkLibrary(runtime);
    const package = b.addWriteFiles();
    const tests = package.addCopyFile(native.getEmittedBin(), "zibra-windows-runtime-tests.exe");
    const reference_tests = package.addCopyFile(reference.getEmittedBin(), "zibra-windows-reference-tests.exe");
    const worker = package.addCopyFile(child.getEmittedBin(), "zibra-semaphore-child.exe");
    const build_tests = b.step("windows-runtime-tests", "Cross-build native Windows OS and regex tests against both implementations; does not execute them");
    build_tests.dependOn(apps);
    build_tests.dependOn(references);
    build_tests.dependOn(b.getInstallStep());
    build_tests.dependOn(&b.addInstallFileWithDir(tests, .{ .custom = "tests" }, "zibra-windows-runtime-tests.exe").step);
    build_tests.dependOn(&b.addInstallFileWithDir(worker, .{ .custom = "tests" }, "zibra-semaphore-child.exe").step);
    build_tests.dependOn(&b.addInstallFileWithDir(reference_tests, .{ .custom = "tests" }, "zibra-windows-reference-tests.exe").step);
    const launcher = b.addExecutable(.{ .name = "zibra-windows-launch", .root_module = b.createModule(.{
        .root_source_file = b.path("tests/windows_launch.zig"),
        .target = target,
        .optimize = optimize,
    }) });
    const differential = b.addTest(.{ .name = "zibra-windows-differential", .root_module = b.createModule(.{
        .root_source_file = b.path("tests/windows_differential.zig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    }) });
    build_tests.dependOn(&b.addInstallFileWithDir(launcher.getEmittedBin(), .{ .custom = "tests" }, "zibra-windows-launch.exe").step);
    build_tests.dependOn(&b.addInstallFileWithDir(differential.getEmittedBin(), .{ .custom = "tests" }, "zibra-windows-differential.exe").step);
    add_windows_rand_fixtures(b, target, optimize, build_tests);
    const run_reference = b.addRunFile(reference_tests);
    const run_tests = b.addRunFile(tests);
    run_tests.step.dependOn(&run_reference.step);
    const native_step = b.step("test-native-windows", "Execute actual Windows OS adapter and regex tests; requires a working Windows runtime");
    const run_differential = b.addRunFile(.{ .relative = .{ .base = .install_prefix, .sub_path = "tests/zibra-windows-differential.exe" } });
    run_differential.setCwd(b.path(""));
    run_differential.step.dependOn(build_tests);
    run_differential.step.dependOn(&run_tests.step);
    native_step.dependOn(&run_differential.step);
    b.step("test", "Execute native Windows tests for both runtimes").dependOn(native_step);
}

const core_parts = [_][]const u8{
    "src/cobra_prim",  "src/cobra_prep",  "src/cobra_heap", "src/cobra_lib",  "src/cobra_fcg",  "src/cobra_lex",  "src/cobra_sym", "src/cobra_cfg",
    "src/cobra_links", "src/cobra_array", "src/cobra_list", "src/cobra_eval", "src/cobra_prog", "src/cobra_json", "src/cobra_te",  "src/cobra_match",
};
const front_parts = [_][]const u8{
    "src/cobra_lex", "src/cobra_prep", "src/cobra_prim", "src/cobra_heap", "src/cobra_links", "src/cobra_json", "src/cobra_stub", "src/cobra_match", "src_app/c_util",
};
const app_names = [_][]const u8{
    "abstract", "binop", "cfg",       "deref",    "fct_param_counts", "find_stats",    "flatten",     "float",          "ident_check", "ident_length", "ifelseif",
    "igrep",    "lf",    "misra2004", "nomacros", "nr_cases",         "rule23_rule31", "scope_check", "switch_default", "cwe",         "find_taint",   "duplicates",
};
const cwe_parts = [_][]const u8{
    "src_app/cwe",     "src_app/cwe_119", "src_app/cwe_120", "src_app/cwe_131", "src_app/cwe_134", "src_app/cwe_170", "src_app/cwe_197",
    "src_app/cwe_416", "src_app/cwe_457", "src_app/cwe_468", "src_app/cwe_805",
};
const taint_parts = [_][]const u8{ "src_app/find_taint", "src_app/find_taint_tbl", "src_app/find_taint_cfg" };
