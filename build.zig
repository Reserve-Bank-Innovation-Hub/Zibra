// SPDX-License-Identifier: Apache-2.0

const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{ .default_target = .{
        .cpu_arch = .x86_64,
        .os_tag = .linux,
        .abi = .musl,
    } });
    const optimize = b.standardOptimizeOption(.{ .preferred_optimize_mode = .ReleaseSafe });
    if (target.result.os.tag == .macos and (target.result.cpu.arch == .x86_64 or target.result.cpu.arch == .aarch64)) {
        @import("build_platforms.zig").buildDarwin(b, target, optimize);
        return;
    }
    if (target.result.os.tag == .windows and target.result.cpu.arch == .x86_64 and target.result.abi == .gnu) {
        @import("build_platforms.zig").buildWindows(b, target, optimize);
        return;
    }
    if (target.result.cpu.arch != .x86_64 or target.result.os.tag != .linux or target.result.abi != .musl)
        @panic("Supported Zibra build targets are x86_64-linux-musl, x86_64-macos, aarch64-macos and x86_64-windows-gnu");
    const exe = b.addExecutable(.{
        .name = "zibra",
        .root_module = b.createModule(.{
            .root_source_file = b.path("main.zig"),
            .target = target,
            .optimize = optimize,
            .link_libc = true,
        }),
        .linkage = .static,
    });
    b.installArtifact(exe);
    const distribution = @import("build_distribution.zig").add_distribution(b, exe);
    distribution.dependOn(@import("build_editors.zig").add_editors(b, exe));
    _ = @import("build_web.zig").add_web(b, exe);
    const reference = b.addExecutable(.{
        .name = "cobra-reference",
        .root_module = b.createModule(.{ .target = target, .optimize = .ReleaseFast, .link_libc = true }),
        .linkage = .static,
    });
    reference.root_module.addIncludePath(b.path("upstream/src"));
    reference.root_module.addCSourceFiles(.{ .files = &.{
        "upstream/src/cobra_prim.c",  "upstream/src/cobra_prep.c", "upstream/src/cobra_heap.c",
        "upstream/src/cobra_lib.c",   "upstream/src/cobra_fcg.c",  "upstream/src/cobra_lex.c",
        "upstream/src/cobra_sym.c",   "upstream/src/cobra_cfg.c",  "upstream/src/cobra_links.c",
        "upstream/src/cobra_array.c", "upstream/src/cobra_list.c", "upstream/src/cobra_eval.c",
        "upstream/src/cobra_prog.c",  "upstream/src/cobra_json.c", "upstream/src/cobra_te.c",
        "upstream/src/cobra_match.c",
    }, .flags = &.{ "-DYY_NO_INPUT", "-std=c99", "-UNDEBUG", "-O2" } });
    const trace = b.addExecutable(.{ .name = "cobra-thread-trace", .linkage = .static, .root_module = b.createModule(.{ .root_source_file = b.path("tests/reference_trace.zig"), .target = target, .optimize = .ReleaseFast, .link_libc = true }) });
    trace.root_module.addIncludePath(b.path("upstream/src"));
    trace.root_module.addCSourceFiles(.{ .files = &.{
        "upstream/src/cobra_prim.c",  "upstream/src/cobra_heap.c", "upstream/src/cobra_lib.c",   "upstream/src/cobra_fcg.c",
        "upstream/src/cobra_lex.c",   "upstream/src/cobra_sym.c",  "upstream/src/cobra_cfg.c",   "upstream/src/cobra_links.c",
        "upstream/src/cobra_array.c", "upstream/src/cobra_list.c", "upstream/src/cobra_eval.c",  "upstream/src/cobra_prog.c",
        "upstream/src/cobra_json.c",  "upstream/src/cobra_te.c",   "upstream/src/cobra_match.c",
    }, .flags = &.{ "-DYY_NO_INPUT", "-std=c99", "-UNDEBUG", "-O2", "-Dpthread_create=zibra_trace_pthread_create", "-Dpthread_join=zibra_trace_pthread_join" } });
    trace.root_module.addCSourceFile(.{ .file = b.path("intermediate/thread-trace/cobra_prep.c"), .flags = &.{ "-DYY_NO_INPUT", "-std=c99", "-UNDEBUG", "-O2", "-Dpthread_create=zibra_trace_pthread_create", "-Dpthread_join=zibra_trace_pthread_join", "-Dget_file=zibra_trace_get_file" } });
    const trace_step = b.step("trace-reference", "Build diagnostic-only C reference with pthread return-code tracing");
    trace_step.dependOn(&b.addInstallArtifact(trace, .{ .dest_dir = .{ .override = .{ .custom = "debug" } } }).step);
    const opts = b.addOptions();
    const launcher = b.addExecutable(.{ .name = "zibra-test-launch", .root_module = b.createModule(.{
        .root_source_file = b.path("tests/launch.zig"),
        .target = b.graph.host,
        .optimize = .ReleaseSafe,
    }) });
    opts.addOptionPath("launcher", launcher.getEmittedBin());
    opts.addOptionPath("candidate", exe.getEmittedBin());
    opts.addOptionPath("reference", reference.getEmittedBin());
    const fixed_reference = b.addExecutable(.{ .name = "rand-fixed-reference", .linkage = .static, .root_module = b.createModule(.{ .root_source_file = b.path("tests/rand_reference.zig"), .target = target, .optimize = .ReleaseFast, .link_libc = true }) });
    fixed_reference.root_module.addCSourceFile(.{ .file = b.path("upstream/rules/version5/parallel_sort/rand.c"), .flags = &.{ "-std=c99", "-UNDEBUG", "-O2", "-ffreestanding" } });
    const fixed_candidate = b.addExecutable(.{ .name = "rand-fixed-candidate", .linkage = .static, .root_module = b.createModule(.{ .root_source_file = b.path("tests/rand_candidate.zig"), .target = target, .optimize = optimize, .link_libc = true }) });
    fixed_candidate.root_module.addImport("subject", b.createModule(.{
        .root_source_file = b.path("generated/rules/version5/parallel_sort/rand.zig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    }));
    opts.addOptionPath("reference_rand_fixed", fixed_reference.getEmittedBin());
    opts.addOptionPath("candidate_rand_fixed", fixed_candidate.getEmittedBin());
    const tests = b.addTest(.{ .root_module = b.createModule(.{
        .root_source_file = b.path("tests/differential.zig"),
        .target = b.graph.host,
        .optimize = .ReleaseSafe,
    }) });
    tests.root_module.addOptions("paths", opts);
    const run = b.addRunArtifact(tests);
    run.has_side_effects = true; // Recheck external fixtures and execution environment on every invocation.
    run.setCwd(b.path(""));
    run.setEnvironmentVariable("C_BASE", "upstream/rules");
    const test_step = b.step("test", "Differential tests against pinned original Cobra C");
    test_step.dependOn(&run.step);
    const boundary_opts = b.addOptions();
    boundary_opts.addOptionPath("launcher", launcher.getEmittedBin());
    boundary_opts.addOptionPath("candidate", exe.getEmittedBin());
    boundary_opts.addOptionPath("reference", reference.getEmittedBin());
    const boundary_tests = b.addTest(.{
        .filters = &.{"boundary"},
        .root_module = b.createModule(.{ .root_source_file = b.path("tests/differential.zig"), .target = b.graph.host, .optimize = .ReleaseSafe }),
    });
    boundary_tests.root_module.addOptions("paths", boundary_opts);
    const boundary_run = b.addRunArtifact(boundary_tests);
    boundary_run.setCwd(b.path(""));
    boundary_run.setEnvironmentVariable("C_BASE", "upstream/rules");
    boundary_run.has_side_effects = true;
    b.step("test-boundaries", "Focused CLI, lexer and interpreter differential regressions").dependOn(&boundary_run.step);
    const numeric_tests = b.addTest(.{
        .filters = &.{"numeric-extension"},
        .root_module = b.createModule(.{ .root_source_file = b.path("tests/differential.zig"), .target = b.graph.host, .optimize = .ReleaseSafe }),
    });
    numeric_tests.root_module.addOptions("paths", boundary_opts);
    const numeric_run = b.addRunArtifact(numeric_tests);
    numeric_run.setCwd(b.path(""));
    numeric_run.setEnvironmentVariable("C_BASE", "upstream/rules");
    numeric_run.has_side_effects = true;
    b.step("test-numeric", "Focused numeric, state and string differential regressions").dependOn(&numeric_run.step);
    const mode_tests = b.addTest(.{
        .filters = &.{"mode-extension"},
        .root_module = b.createModule(.{ .root_source_file = b.path("tests/differential.zig"), .target = b.graph.host, .optimize = .ReleaseSafe }),
    });
    mode_tests.root_module.addOptions("paths", boundary_opts);
    const mode_run = b.addRunArtifact(mode_tests);
    mode_run.setCwd(b.path(""));
    mode_run.setEnvironmentVariable("C_BASE", "upstream/rules");
    mode_run.has_side_effects = true;
    b.step("test-modes", "CLI mode, pattern and script-parameter differential regressions").dependOn(&mode_run.step);
    const extension_tests = b.addTest(.{
        .filters = &.{"zibra-extension"},
        .root_module = b.createModule(.{ .root_source_file = b.path("tests/differential.zig"), .target = b.graph.host, .optimize = .ReleaseSafe }),
    });
    extension_tests.root_module.addOptions("paths", boundary_opts);
    const extension_run = b.addRunArtifact(extension_tests);
    extension_run.setCwd(b.path(""));
    extension_run.setEnvironmentVariable("C_BASE", "upstream/rules");
    extension_run.has_side_effects = true;
    b.step("test-extensions", "Opt-in Zibra engine extensions with explicit expected outcomes").dependOn(&extension_run.step);
    const zig14 = b.option([]const u8, "zig14", "Zig 0.14.1 executable for translation-tool unit tests") orelse "zig-0.14.1";
    const tools_step = b.step("test-tools", "Unit tests for the Zig translation tools (requires Zig 0.14.1)");
    var previous: ?*std.Build.Step = null;
    for ([_][]const u8{ "prepare", "lower", "fix", "extend", "graph" }) |name| {
        const unit = b.addSystemCommand(&.{ zig14, "test" });
        unit.addFileArg(b.path(b.fmt("tools/{s}.zig", .{name})));
        unit.addArgs(&.{ "--global-cache-dir", "tooling/cache14" });
        unit.setCwd(b.path(""));
        if (previous) |dependency| unit.step.dependOn(dependency);
        previous = &unit.step;
        tools_step.dependOn(&unit.step);
    }
    const translator_build = b.addSystemCommand(&.{ b.graph.zig_exe, "build", "--release=safe", "-j1" });
    translator_build.setCwd(b.path("tooling/packages/translate-c"));
    if (previous) |dependency| translator_build.step.dependOn(dependency);
    const execution = b.addSystemCommand(&.{ zig14, "test", "tools/control_flow_tests.zig", "--global-cache-dir", "tooling/cache14" });
    execution.setCwd(b.path(""));
    execution.setEnvironmentVariable("ZIBRA_ZIG14", zig14);
    execution.setEnvironmentVariable("ZIBRA_ZIG17", b.graph.zig_exe);
    const lib17 = b.option([]const u8, "zig17-lib", "Zig 0.17 library directory for translation fixtures") orelse
        b.pathJoin(&.{ std.fs.path.dirname(b.graph.zig_exe).?, "lib" });
    execution.setEnvironmentVariable("ZIBRA_LIB17", lib17);
    execution.setEnvironmentVariable("ZIBRA_TRANSLATE_C", "./tooling/packages/translate-c/zig-out/bin/translate-c");
    execution.step.dependOn(&translator_build.step);
    tools_step.dependOn(&execution.step);
    tools_step.dependOn(add_replay_tests(b, previous.?, zig14));
    tools_step.dependOn(@import("build_platforms.zig").addRepairTests(b, &execution.step, zig14, lib17));
    test_step.dependOn(tools_step);
    const instrumentation = b.addSystemCommand(&.{ zig14, "run", "tools/instrument.zig", "--global-cache-dir", "tooling/cache14" });
    instrumentation.setCwd(b.path(""));
    instrumentation.has_side_effects = true;
    trace.step.dependOn(&instrumentation.step);
    const translated_trace = b.addExecutable(.{ .name = "zibra-thread-trace", .linkage = .static, .root_module = b.createModule(.{ .root_source_file = b.path("intermediate/thread-trace/main.zig"), .target = target, .optimize = optimize, .link_libc = true }) });
    translated_trace.step.dependOn(&instrumentation.step);
    const schedule_paths = b.addOptions();
    schedule_paths.addOptionPath("launcher", launcher.getEmittedBin());
    schedule_paths.addOptionPath("reference", trace.getEmittedBin());
    schedule_paths.addOptionPath("candidate", translated_trace.getEmittedBin());
    const schedule_tests = b.addTest(.{ .root_module = b.createModule(.{
        .root_source_file = b.path("tests/schedules.zig"),
        .target = b.graph.host,
        .optimize = .ReleaseSafe,
    }) });
    schedule_tests.root_module.addOptions("paths", schedule_paths);
    const schedule_run = b.addRunArtifact(schedule_tests);
    schedule_run.has_side_effects = true;
    schedule_run.setCwd(b.path(""));
    schedule_run.setEnvironmentVariable("C_BASE", "upstream/rules");
    const schedule_step = b.step("test-schedules", "Compare original and translated code under four forced worker assignments");
    schedule_step.dependOn(&schedule_run.step);
    test_step.dependOn(schedule_step);
    const apps_step = b.step("apps", "Build every translated auxiliary application and example");
    const outputs = b.addWriteFiles();
    const front = b.addLibrary(.{ .name = "zibra-frontend", .linkage = .static, .root_module = b.createModule(.{ .root_source_file = outputs.add("empty.zig", ""), .target = target, .optimize = optimize, .link_libc = true }) });
    const ref_front = b.addLibrary(.{ .name = "cobra-frontend-reference", .linkage = .static, .root_module = b.createModule(.{ .target = target, .optimize = .ReleaseFast, .link_libc = true }) });
    ref_front.root_module.addIncludePath(b.path("upstream/src"));
    for ([_][]const u8{ "src/cobra_lex", "src/cobra_prep", "src/cobra_prim", "src/cobra_heap", "src/cobra_links", "src/cobra_json", "src/cobra_stub", "src/cobra_match", "src_app/c_util" }) |part| {
        const object = b.addObject(.{ .name = std.fs.path.basename(part), .root_module = b.createModule(.{
            .root_source_file = b.path(b.fmt("generated/{s}.zig", .{part})),
            .target = target,
            .optimize = optimize,
            .link_libc = true,
        }) });
        front.root_module.addObject(object);
        ref_front.root_module.addCSourceFile(.{ .file = b.path(b.fmt("upstream/{s}.c", .{part})), .flags = &.{ "-DYY_NO_INPUT", "-std=c99", "-UNDEBUG", "-O2", "-fcommon" } });
    }
    for (app_names) |name| {
        const module = b.createModule(.{ .target = target, .optimize = optimize, .link_libc = true });
        const source_path = if (std.mem.eql(u8, name, "cwe")) "cwe.zig" else if (std.mem.eql(u8, name, "find_taint")) "taint.zig" else b.fmt("generated/src_app/{s}.zig", .{name});
        module.addImport("backend", b.createModule(.{ .root_source_file = b.path(source_path), .target = target, .optimize = optimize, .link_libc = true }));
        var source: std.Io.Writer.Allocating = .init(b.allocator);
        source.writer.writeAll("pub extern fn main(c_int, [*c][*c]u8) c_int;\ncomptime { _ = @import(\"backend\");\n") catch @panic("OOM");
        source.writer.writeAll("}\n") catch @panic("OOM");
        module.root_source_file = outputs.add(b.fmt("{s}.zig", .{name}), source.written());
        module.linkLibrary(front);
        const app = b.addExecutable(.{ .name = b.fmt("zibra-{s}", .{name}), .root_module = module, .linkage = .static });
        apps_step.dependOn(&b.addInstallArtifact(app, .{}).step);
        @import("build_distribution.zig").add_application(b, distribution, app, name);
        const ref_app = b.addExecutable(.{ .name = name, .linkage = .static, .root_module = b.createModule(.{ .target = target, .optimize = .ReleaseFast, .link_libc = true }) });
        ref_app.root_module.addIncludePath(b.path("upstream/src"));
        ref_app.root_module.addCSourceFile(.{ .file = b.path(b.fmt("upstream/src_app/{s}.c", .{name})), .flags = &.{ "-DYY_NO_INPUT", "-std=c99", "-UNDEBUG", "-O2", "-fcommon" } });
        const extra: []const []const u8 = if (std.mem.eql(u8, name, "cwe")) &cwe_parts else if (std.mem.eql(u8, name, "find_taint")) &.{ "find_taint_tbl", "find_taint_cfg" } else &.{};
        for (extra) |part| ref_app.root_module.addCSourceFile(.{
            .file = b.path(b.fmt("upstream/src_app/{s}.c", .{part})),
            .flags = &.{ "-DYY_NO_INPUT", "-std=c99", "-UNDEBUG", "-O2", "-fcommon" },
        });
        ref_app.root_module.linkLibrary(ref_front);
        opts.addOptionPath(b.fmt("candidate_{s}", .{name}), app.getEmittedBin());
        opts.addOptionPath(b.fmt("reference_{s}", .{name}), ref_app.getEmittedBin());
    }
    for ([_][]const u8{ "src_app/json_convert", "src_app/stmnt_per_line", "rules/version5/parallel_sort/qsort", "rules/version5/parallel_sort/rand" }) |name| {
        const app = b.addExecutable(.{ .name = b.fmt("zibra-{s}", .{std.fs.path.basename(name)}), .root_module = b.createModule(.{ .root_source_file = b.path(b.fmt("generated/{s}.zig", .{name})), .target = target, .optimize = optimize, .link_libc = true }), .linkage = .static });
        apps_step.dependOn(&b.addInstallArtifact(app, .{}).step);
        const short = std.fs.path.basename(name);
        @import("build_distribution.zig").add_application(b, distribution, app, short);
        const ref_app = b.addExecutable(.{ .name = short, .linkage = .static, .root_module = b.createModule(.{ .target = target, .optimize = .ReleaseFast, .link_libc = true }) });
        ref_app.root_module.addCSourceFile(.{ .file = b.path(b.fmt("upstream/{s}.c", .{name})), .flags = if (std.mem.eql(u8, short, "rand")) &.{ "-std=c99", "-UNDEBUG", "-O2", "-ffreestanding" } else &.{ "-std=c99", "-UNDEBUG", "-O2" } });
        opts.addOptionPath(b.fmt("candidate_{s}", .{short}), app.getEmittedBin());
        opts.addOptionPath(b.fmt("reference_{s}", .{short}), ref_app.getEmittedBin());
    }
}

const app_names = [_][]const u8{
    "abstract",      "binop",        "cfg",            "deref", "fct_param_counts", "find_stats", "flatten",  "float",
    "ident_check",   "ident_length", "ifelseif",       "igrep", "lf",               "misra2004",  "nomacros", "nr_cases",
    "rule23_rule31", "scope_check",  "switch_default", "cwe",   "find_taint",       "duplicates",
};
const cwe_parts = [_][]const u8{
    "cwe_119", "cwe_120", "cwe_131", "cwe_134", "cwe_170", "cwe_197", "cwe_416", "cwe_457", "cwe_468", "cwe_805",
};

/// Replays the post-translation tool stages on retained intermediates for all
/// four targets and requires byte-identical `generated/` output. This checks
/// tool refactors without the pinned translation compiler. The Linux and macOS
/// prepare stages preprocess again with the running Zig, and the Windows stage
/// needs `clang` on PATH for its AST input.
fn add_replay_tests(b: *std.Build, dependency: *std.Build.Step, zig14: []const u8) *std.Build.Step {
    const step = b.step("test-replay", "Replay translation-tool stages against generated/ for all targets");
    var previous = dependency;
    for ([_][]const u8{ "x86_64-linux-musl", "x86_64-macos", "aarch64-macos", "x86_64-windows-gnu" }) |target| {
        const replay = b.addSystemCommand(&.{ zig14, "run", "-O", "ReleaseSafe", "tools/replay.zig", "--global-cache-dir", "tooling/cache14", "--", target, "--prepare" });
        replay.setCwd(b.path(""));
        replay.setEnvironmentVariable("ZIBRA_ZIG", b.graph.zig_exe);
        replay.has_side_effects = true;
        replay.step.dependOn(previous);
        previous = &replay.step;
    }
    step.dependOn(previous);
    return step;
}
