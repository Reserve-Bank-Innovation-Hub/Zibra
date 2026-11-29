// SPDX-License-Identifier: Apache-2.0

//! The Windows and macOS builds, plus the original-C reference executables.
//!
//! `zibra` itself is the same hand-written program on every target: `main.zig`
//! on top of the engine modules `src/build/engine.zig` wires. Only the
//! auxiliary surface differs — the Windows runtime library and its regex
//! objects, and the C references that the native differential suite compares
//! against. Nothing here compiles `reference/generated/targets/**`: those
//! frozen translations are the replay oracle (`tools/replay.zig`) and are not
//! part of any artifact.
const std = @import("std");
const assert = std.debug.assert;

const translator_path = "./deps/packages/translate-c/zig-out/bin/translate-c";
const compat_header = "src/platform/windows/include/cobra_compat.h";
const regex_header = "src/platform/windows/include/regex_compat.h";

/// Installs a compiled artifact into the installed `reference/` or `tests/`
/// subdirectory (under the install prefix, not the source tree).
fn windows_flags(b: *std.Build, base: []const []const u8) []const []const u8 {
    assert(b.graph.zig_exe.len > 0);
    assert(base.len <= 64 * 1024 * 1024);
    const compat = b.root.joinString(b.allocator, compat_header) catch @panic("OOM");
    const extra = [_][]const u8{ "-DNO_SBRK", "-include", compat };
    return std.mem.concat(b.allocator, []const u8, &.{ base, &extra }) catch @panic("OOM");
}

fn install_file(
    b: *std.Build,
    step: *std.Build.Step,
    file: std.Build.LazyPath,
    name: []const u8,
) void {
    assert(name.len <= 64 * 1024 * 1024);
    step.dependOn(&b.addInstallFileWithDir(file, .{ .custom = "tests" }, name).step);
}

fn install_to(
    b: *std.Build,
    step: *std.Build.Step,
    exe: *std.Build.Step.Compile,
    sub: []const u8,
) void {
    assert(sub.len <= 64 * 1024 * 1024);
    step.dependOn(&b.addInstallArtifact(exe, .{
        .dest_dir = .{ .override = .{ .custom = sub } },
    }).step);
}

pub fn build_darwin(
    b: *std.Build,
    target: std.Build.ResolvedTarget,
    optimize: std.builtin.OptimizeMode,
) void {
    assert(b.graph.zig_exe.len > 0);
    build_cross(b, target, optimize);
}
pub fn build_windows(
    b: *std.Build,
    target: std.Build.ResolvedTarget,
    optimize: std.builtin.OptimizeMode,
) void {
    assert(b.graph.zig_exe.len > 0);
    build_cross(b, target, optimize);
}
fn source_module(
    b: *std.Build,
    path: []const u8,
    target: std.Build.ResolvedTarget,
    optimize: std.builtin.OptimizeMode,
    libc: bool,
) *std.Build.Module {
    assert(path.len <= 64 * 1024 * 1024);
    return b.createModule(.{
        .root_source_file = b.path(path),
        .target = target,
        .optimize = optimize,
        .link_libc = libc,
    });
}

/// Creates the C reference frontend library the C reference apps link.
///
/// Only the C side remains: the translated files under `reference/generated/`
/// are musl-header translations of the pinned C, so they are the oracle for
/// `test-replay`, not something a Windows or Darwin binary may contain. Every
/// auxiliary checker is hand-written now (`src/apps/`), so there is no Zig
/// frontend archive to build.
fn build_reference_frontend(
    b: *std.Build,
    target: std.Build.ResolvedTarget,
) *std.Build.Step.Compile {
    assert(b.graph.zig_exe.len > 0);
    const ref_module = b.createModule(.{
        .target = target, //
        .optimize = .ReleaseFast,
        .link_libc = true,
    });
    const ref_front = b.addLibrary(.{
        .name = "cobra-frontend-reference", //
        .linkage = .static,
        .root_module = ref_module,
    });
    ref_front.root_module.addIncludePath(b.path("reference/upstream/src"));
    for (front_parts) |part| add_c(b, ref_front.root_module, part);
    return ref_front;
}

fn build_cross(
    b: *std.Build,
    target: std.Build.ResolvedTarget,
    optimize: std.builtin.OptimizeMode,
) void {
    assert(b.graph.zig_exe.len > 0);
    const windows = target.result.os.tag == .windows;
    const linkage: std.builtin.LinkMode = if (windows) .static else .dynamic;
    const tool_zig_help = "Zig executable used for translation-tool tests";
    const tool_zig = b.option([]const u8, "tool-zig", tool_zig_help) orelse b.graph.zig_exe;
    const lib17_help = "Zig 0.17 library directory for translation fixtures";
    const lib17 = b.option([]const u8, "zig17-lib", lib17_help) orelse
        b.pathJoin(&.{ std.fs.path.dirname(b.graph.zig_exe).?, "lib" });
    const translator = b.addSystemCommand(&.{ b.graph.zig_exe, "build", "--release=safe", "-j1" });
    translator.setCwd(b.path("deps/packages/translate-c"));
    _ = add_repair_tests(b, &translator.step, tool_zig, lib17);
    const runtime = if (windows) windows_runtime(b, target, optimize, false) else null;
    const reference_runtime = if (windows) windows_runtime(b, target, .ReleaseFast, true) else null;
    // `zibra` is the same program on every target: `main.zig` on the engine
    // modules, the same wiring the native build uses. The per-target
    // translations under `reference/generated/targets/` are not compiled here
    // or anywhere else; they are the replay oracle.
    const engine = @import("engine.zig").add(b, target, optimize);
    const exe_module = b.createModule(.{
        .root_source_file = b.path("main.zig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });
    engine.attach_with_library(exe_module);
    if (runtime) |library| exe_module.linkLibrary(library);
    const exe = b.addExecutable(.{
        .name = "zibra", //
        .root_module = exe_module,
        .linkage = linkage,
    });
    engine.depend(&exe.step);
    b.installArtifact(exe);
    const distribution = @import("distribution.zig").add_distribution(b, exe);
    distribution.dependOn(@import("editors.zig").add_editors(b, exe, engine.shared));
    const ref_help = "Build original C executables for native differential comparison";
    const reference_step = b.step("references", ref_help);
    const reference = c_reference(b, target, "cobra", &core_parts);
    if (reference_runtime) |library| reference.root_module.linkLibrary(library);
    install_to(b, reference_step, reference, "reference");
    const apps_step = b.step("apps", "Build all translated auxiliary executables for this target");
    const ref_front = build_reference_frontend(b, target);
    const checkers = @import("apps.zig").add(b, target, optimize, engine, linkage);
    for (programs) |program|
        add_cross_app(b, target, checkers, ref_front, //
            reference_runtime, distribution, apps_step, reference_step, program.name);
    add_cross_standalone(b, target, optimize, linkage, checkers, distribution, apps_step, //
        reference_step);
    if (runtime) |library|
        add_windows_runtime_tests(b, target, optimize, library, //
            reference_runtime.?, apps_step, reference_step);
}

/// Adds one auxiliary checker for the cross target.
///
/// The checker is the ported module `src/build/apps.zig` names — the same one
/// the native `apps` step builds, running the hand-written engine — and its C
/// reference is the pinned C unit, unchanged.
fn add_cross_app(
    b: *std.Build,
    target: std.Build.ResolvedTarget,
    checkers: @import("apps.zig").Apps,
    ref_front: *std.Build.Step.Compile,
    reference_runtime: ?*std.Build.Step.Compile,
    distribution: *std.Build.Step,
    apps_step: *std.Build.Step,
    reference_step: *std.Build.Step,
    name: []const u8,
) void {
    assert(name.len <= 64 * 1024 * 1024);
    // `reference_runtime` is non-null only on Windows, where the reference
    // C binaries link the ABI shims; it is optional by design.
    assert(checkers.find(name) != null);
    const app = if (std.mem.eql(u8, name, "find_taint"))
        checkers.add_family(b, name) //
    else
        checkers.add_port(b, name);
    assert(app.root_module.resolved_target != null);
    apps_step.dependOn(&b.addInstallArtifact(app, .{}).step);
    @import("distribution.zig").add_application(b, distribution, app, name);
    var parts: []const []const u8 = &cwe_parts;
    if (!std.mem.eql(u8, name, "cwe")) {
        parts = if (std.mem.eql(u8, name, "find_taint")) &taint_parts //
            else b.allocator.dupe([]const u8, &.{b.fmt("src_app/{s}", //
                .{name})}) catch @panic("OOM");
    }
    const ref_app = c_reference(b, target, name, parts);
    ref_app.root_module.linkLibrary(ref_front);
    if (reference_runtime) |library| ref_app.root_module.linkLibrary(library);
    install_to(b, reference_step, ref_app, "reference");
}

/// Adds the standalone utilities for the cross target.
///
/// A utility is its own module, exactly as on the native target: the same
/// `src/build/apps.zig` row the native `apps` step compiles, on the cross
/// target. No generated file is compiled for `json_convert`, `stmnt_per_line`,
/// `qsort` or `rand`; the files under `reference/generated/src_app/` and
/// `reference/generated/rules/` are the replay oracle.
fn add_cross_standalone(
    b: *std.Build,
    target: std.Build.ResolvedTarget,
    optimize: std.builtin.OptimizeMode,
    linkage: std.builtin.LinkMode,
    checkers: @import("apps.zig").Apps,
    distribution: *std.Build.Step,
    apps_step: *std.Build.Step,
    reference_step: *std.Build.Step,
) void {
    assert(b.graph.zig_exe.len > 0);
    assert(reference_step != apps_step);
    for (standalone_names) |part| {
        const name = std.fs.path.basename(part);
        const app_name = b.fmt("zibra-{s}", .{name});
        // Every utility row is hand-written; a name with no row is a table
        // defect, not a translated fallback.
        const root = checkers.find_utility(name) orelse
            @panic("standalone utility has no hand-written module");
        const app_module = b.createModule(.{
            .root_source_file = b.path(root),
            .target = target,
            .optimize = optimize,
            .link_libc = true,
        });
        const app = b.addExecutable(.{
            .name = app_name,
            .linkage = linkage,
            .root_module = app_module,
        });
        // A hand-written utility names the C streams and the C assertion entry
        // point, so it needs the compat seam on every target.
        if (checkers.find_utility(name) != null) {
            app_module.addImport("zibra_compat", checkers.engine.shared.compat);
        }
        apps_step.dependOn(&b.addInstallArtifact(app, .{}).step);
        @import("distribution.zig").add_application(b, distribution, app, name);
        const ref_app = c_reference(b, target, name, &.{part});
        install_to(b, reference_step, ref_app, "reference");
    }
}

/// Runs on the build host. These tests do not imply native Darwin execution.
pub fn add_repair_tests(
    b: *std.Build,
    dependency: *std.Build.Step,
    tool_zig: []const u8,
    lib17: []const u8,
) *std.Build.Step {
    assert(tool_zig.len <= 64 * 1024 * 1024);
    assert(lib17.len <= 64 * 1024 * 1024);
    const repairs_help = "Executed host repair regressions and Darwin object checks";
    const step = b.step("test-platform-repairs", repairs_help);
    const darwin_args = &.{
        tool_zig,             "test",         "tools/darwin_tests.zig", //
        "--global-cache-dir", "deps/cache14",
    };
    const tests = b.addSystemCommand(darwin_args);
    tests.setCwd(b.path(""));
    tests.setEnvironmentVariable("ZIBRA_ZIG17", b.graph.zig_exe);
    tests.setEnvironmentVariable("ZIBRA_LIB17", lib17);
    tests.setEnvironmentVariable("ZIBRA_TRANSLATE_C", translator_path);
    tests.step.dependOn(dependency);
    const macho_args = &.{
        tool_zig,             "test",         "tools/macho_audit.zig", //
        "--global-cache-dir", "deps/cache14",
    };
    const audit_tests = b.addSystemCommand(macho_args);
    audit_tests.setCwd(b.path(""));
    audit_tests.step.dependOn(&tests.step);
    const abi_args = &.{
        tool_zig,             "test",         "tools/windows_abi_tests.zig", //
        "--global-cache-dir", "deps/cache14",
    };
    const windows_tests = b.addSystemCommand(abi_args);
    windows_tests.setCwd(b.path(""));
    windows_tests.setEnvironmentVariable("ZIBRA_ZIG17", b.graph.zig_exe);
    windows_tests.setEnvironmentVariable("ZIBRA_LIB17", lib17);
    windows_tests.setEnvironmentVariable("ZIBRA_TRANSLATE_C", translator_path);
    windows_tests.step.dependOn(&audit_tests.step);
    const regex_args = &.{
        tool_zig,             "test",         "tools/regex_tests.zig", //
        "--global-cache-dir", "deps/cache14",
    };
    const regex_tests = b.addSystemCommand(regex_args);
    regex_tests.setCwd(b.path(""));
    regex_tests.setEnvironmentVariable("ZIBRA_ZIG17", b.graph.zig_exe);
    regex_tests.step.dependOn(&windows_tests.step);
    const pe_args = &.{
        tool_zig,             "test",         "tools/pe_audit.zig", //
        "--global-cache-dir", "deps/cache14",
    };
    const pe_tests = b.addSystemCommand(pe_args);
    pe_tests.setCwd(b.path(""));
    pe_tests.step.dependOn(&regex_tests.step);
    var previous: *std.Build.Step = &pe_tests.step;
    for ([_][]const u8{ "terminal", "timing", "semaphore" }) |name| {
        const path = b.fmt("src/platform/windows/{s}.zig", .{name});
        const unit = b.addSystemCommand(&.{ b.graph.zig_exe, "test", path });
        unit.setCwd(b.path(""));
        unit.step.dependOn(previous);
        previous = &unit.step;
    }
    const quoting = b.addSystemCommand(&.{
        b.graph.zig_exe, "test", "src/testing/windows_launch.zig",
    });
    quoting.setCwd(b.path(""));
    quoting.step.dependOn(previous);
    previous = &quoting.step;
    step.dependOn(previous);
    return step;
}
fn c_reference(
    b: *std.Build,
    target: std.Build.ResolvedTarget,
    name: []const u8,
    parts: []const []const u8,
) *std.Build.Step.Compile {
    assert(name.len <= 64 * 1024 * 1024);
    assert(parts.len <= 64 * 1024 * 1024);
    const windows_target = target.result.os.tag == .windows;
    const linkage: std.builtin.LinkMode = if (windows_target) .static else .dynamic;
    const exe_module = b.createModule(.{
        .target = target,
        .optimize = .ReleaseFast,
        .link_libc = true,
    });
    const exe = b.addExecutable(.{
        .name = name,
        .linkage = linkage,
        .root_module = exe_module,
    });
    exe.root_module.addIncludePath(b.path("reference/upstream/src"));
    for (parts) |part| add_c(b, exe.root_module, part);
    return exe;
}

fn add_c(b: *std.Build, module: *std.Build.Module, part: []const u8) void {
    assert(part.len <= 64 * 1024 * 1024);
    const windows = module.resolved_target.?.result.os.tag == .windows;
    if (windows) module.addIncludePath(b.path("src/platform/windows/include"));
    const rand_flags = [_][]const u8{ "-std=c99", "-UNDEBUG", "-O2", "-ffreestanding" };
    const c_flags = [_][]const u8{ "-DYY_NO_INPUT", "-std=c99", "-UNDEBUG", "-O2", "-fcommon" };
    const flags: []const []const u8 = if (std.mem.endsWith(u8, part, "/rand")) //
        &rand_flags
    else
        &c_flags;
    module.addCSourceFile(.{
        .file = b.path(b.fmt("reference/upstream/{s}.c", .{part})),
        .flags = if (windows) windows_flags(b, flags) else flags,
    });
}

fn windows_runtime(
    b: *std.Build,
    target: std.Build.ResolvedTarget,
    optimize: std.builtin.OptimizeMode,
    reference: bool,
) *std.Build.Step.Compile {
    assert(b.graph.zig_exe.len > 0);
    const lib_name = if (reference) "zibra-windows-reference-runtime" else "zibra-windows-runtime";
    const lib_mod = b.createModule(.{
        // `runtime.zig` is the root that makes the three adapters part of the
        // archive: it names `terminal.zig` (`tcgetattr`/`tcsetattr`),
        // `timing.zig` (`times`/`sysconf`) and `semaphore.zig` (the
        // `__zibra_sem_*` operations), so their `@export`s exist for the exe and
        // for the C reference to bind. Without a root the module is an empty
        // container of the regex objects and nothing answered `tcgetattr`.
        .root_source_file = b.path("src/platform/windows/runtime.zig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });
    const library = b.addLibrary(.{
        .name = lib_name,
        .linkage = .static,
        .root_module = lib_mod,
    });
    library.root_module.linkSystemLibrary("pthread", .{});
    library.root_module.linkSystemLibrary("advapi32", .{});
    library.root_module.linkSystemLibrary("kernel32", .{});
    for ([_][]const u8{ "regcomp", "regexec", "regerror", "tre-mem" }) |name| {
        if (reference) {
            library.root_module.addIncludePath(b.path("src/platform/windows/include"));
            const c_file = b.path(b.fmt("src/platform/windows/reference/regex/{s}.c", //
                .{name}));
            const inc = b.root.joinString(b.allocator, regex_header) catch @panic("OOM");
            const flags = [_][]const u8{ "-std=c99", "-O2", "-UNDEBUG", "-include", inc };
            library.root_module.addCSourceFile(.{ .file = c_file, .flags = &flags });
        } else {
            const re_mod = b.createModule(.{
                .root_source_file = b.path(b.fmt("src/platform/windows/generated/{s}.zig", //
                    .{name})),
                .target = target,
                .optimize = .ReleaseFast,
                .link_libc = true,
            });
            const re_name = b.fmt("windows-regex-{s}", .{name});
            const object = b.addObject(.{ .name = re_name, .root_module = re_mod });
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
    assert(b.graph.zig_exe.len > 0);
    assert(@intFromPtr(build_tests) != 0);
    const clock = b.addObject(.{ .name = "windows-test-clock", .root_module = b.createModule(.{
        .root_source_file = b.path("src/testing/windows_fixed_clock.zig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    }) });
    const rand_path = [_][]const u8{"rules/version5/parallel_sort/rand"};
    const original_rand = c_reference(b, target, "original-rand-fixed", &rand_path);
    original_rand.root_module.addObject(clock);
    const rand_mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });
    const candidate_rand = b.addExecutable(.{
        .name = "candidate-rand-fixed",
        .linkage = .static,
        .root_module = rand_mod,
    });
    candidate_rand.root_module.addObject(clock);
    for ([_]*std.Build.Step.Compile{ original_rand, candidate_rand }) |rand|
        install_file(b, build_tests, rand.getEmittedBin(), b.fmt("{s}.exe", .{rand.name}));
}

/// The three test binaries built for the Windows test suite.
const TestBinaries = struct {
    native: *std.Build.Step.Compile,
    reference: *std.Build.Step.Compile,
    child: *std.Build.Step.Compile,

    fn create(
        b: *std.Build,
        target: std.Build.ResolvedTarget,
        optimize: std.builtin.OptimizeMode,
        runtime: *std.Build.Step.Compile,
        reference_runtime: *std.Build.Step.Compile,
    ) TestBinaries {
        assert(b.graph.zig_exe.len > 0);
        assert(@intFromPtr(runtime) != 0);
        const runtime_module = b.createModule(.{
            .root_source_file = b.path("src/platform/windows/runtime_tests.zig"),
            .target = target,
            .optimize = optimize,
            .link_libc = true,
        });
        const native = b.addTest(.{
            .name = "zibra-windows-runtime-tests", //
            .root_module = runtime_module,
        });
        native.root_module.linkLibrary(runtime);
        const ref_module = b.createModule(.{
            .root_source_file = b.path("src/platform/windows/runtime_tests.zig"),
            .target = target,
            .optimize = optimize,
            .link_libc = true,
        });
        const reference = b.addTest(.{
            .name = "zibra-windows-reference-tests", //
            .root_module = ref_module,
        });
        reference.root_module.linkLibrary(reference_runtime);
        const child_mod = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
        });
        const child = b.addExecutable(.{
            .name = "zibra-semaphore-child",
            .linkage = .static,
            .root_module = child_mod,
        });
        child.root_module.linkLibrary(runtime);
        return .{ .native = native, .reference = reference, .child = child };
    }
};

fn add_windows_runtime_tests(
    b: *std.Build,
    target: std.Build.ResolvedTarget,
    optimize: std.builtin.OptimizeMode,
    runtime: *std.Build.Step.Compile,
    reference_runtime: *std.Build.Step.Compile,
    apps: *std.Build.Step,
    references: *std.Build.Step,
) void {
    assert(b.graph.zig_exe.len > 0);
    assert(@intFromPtr(runtime) != 0);
    const bins = TestBinaries.create(b, target, optimize, runtime, reference_runtime);
    const native = bins.native;
    const reference = bins.reference;
    const child = bins.child;
    const package = b.addWriteFiles();
    const tests = package.addCopyFile(native.getEmittedBin(), "zibra-windows-runtime-tests.exe");
    const ref_exe = reference.getEmittedBin();
    const reference_tests = package.addCopyFile(ref_exe, "zibra-windows-reference-tests.exe");
    const worker = package.addCopyFile(child.getEmittedBin(), "zibra-semaphore-child.exe");
    const tests_help = "Cross-build native Windows OS and regex tests";
    const build_tests = b.step("windows-runtime-tests", tests_help);
    build_tests.dependOn(apps);
    build_tests.dependOn(references);
    build_tests.dependOn(b.getInstallStep());
    install_file(b, build_tests, tests, "zibra-windows-runtime-tests.exe");
    install_file(b, build_tests, worker, "zibra-semaphore-child.exe");
    install_file(b, build_tests, reference_tests, "zibra-windows-reference-tests.exe");
    const launch_source = "src/testing/windows_launch.zig";
    const diff_source = "src/testing/windows_differential.zig";
    const launch_module = source_module(b, launch_source, target, optimize, false);
    const launcher = b.addExecutable(.{
        .name = "zibra-windows-launch", //
        .root_module = launch_module,
    });
    const diff_module = source_module(b, diff_source, target, optimize, true);
    const differential = b.addTest(.{
        .name = "zibra-windows-differential", //
        .root_module = diff_module,
    });
    install_file(b, build_tests, launcher.getEmittedBin(), "zibra-windows-launch.exe");
    install_file(b, build_tests, differential.getEmittedBin(), "zibra-windows-differential.exe");
    add_windows_rand_fixtures(b, target, optimize, build_tests);
    const run_reference = b.addRunFile(reference_tests);
    const run_tests = b.addRunFile(tests);
    run_tests.step.dependOn(&run_reference.step);
    const native_help = "Execute actual Windows OS adapter and regex tests";
    const native_step = b.step("test-native-windows", native_help);
    const diff_path = "tests/zibra-windows-differential.exe";
    const relative = std.Build.LazyPath{ .relative = .{
        .base = .install_prefix,
        .sub_path = diff_path,
    } };
    const run_differential = b.addRunFile(relative);
    run_differential.setCwd(b.path(""));
    run_differential.step.dependOn(build_tests);
    run_differential.step.dependOn(&run_tests.step);
    native_step.dependOn(&run_differential.step);
    b.step("test", "Execute native Windows tests for both runtimes").dependOn(native_step);
}

/// The translated units of the C reference: the pinned `cobra_prep.c` and the
/// engine below it, compiled as C for the differential comparison. Only
/// `c_reference` uses this list; no artifact compiles the Zig translations.
const core_parts = [_][]const u8{
    "src/cobra_prim", //
    "src/cobra_prep", //
    "src/cobra_heap", //
    "src/cobra_lib", //
    "src/cobra_fcg", //
    "src/cobra_lex", //
    "src/cobra_sym", //
    "src/cobra_cfg", //
    "src/cobra_links", //
    "src/cobra_array", //
    "src/cobra_list", //
    "src/cobra_eval", //
    "src/cobra_prog", //
    "src/cobra_json", //
    "src/cobra_te", //
    "src/cobra_match", //
};
const front_parts = [_][]const u8{
    "src/cobra_lex", //
    "src/cobra_prep", //
    "src/cobra_prim", //
    "src/cobra_heap", //
    "src/cobra_links", //
    "src/cobra_json", //
    "src/cobra_stub", //
    "src/cobra_match", //
    "src_app/c_util", //
};
/// The auxiliary checkers: one table for every target, owned by
/// `src/build/apps.zig`. Both the native `apps` step and this cross build run
/// the table's ported module roots; the C reference of each is below.
const programs = @import("apps.zig").programs;
const cwe_parts = [_][]const u8{
    "src_app/cwe", //
    "src_app/cwe_119", //
    "src_app/cwe_120", //
    "src_app/cwe_131", //
    "src_app/cwe_134", //
    "src_app/cwe_170", //
    "src_app/cwe_197", //
    "src_app/cwe_416", //
    "src_app/cwe_457", //
    "src_app/cwe_468", //
    "src_app/cwe_805", //
};
const taint_parts = [_][]const u8{
    "src_app/find_taint", "src_app/find_taint_tbl", "src_app/find_taint_cfg",
};
const standalone_names = [_][]const u8{
    "src_app/json_convert", // standalone util
    "src_app/stmnt_per_line", // standalone util
    "rules/version5/parallel_sort/qsort", // example
    "rules/version5/parallel_sort/rand", // example
};
