// SPDX-License-Identifier: Apache-2.0

const std = @import("std");
const assert = std.debug.assert;
const builtin = @import("builtin");

pub fn build(b: *std.Build) void {
    assert(b.graph.zig_exe.len > 0);
    // The tree targets Zig 0.17 only. The translated engine, the build logic
    // and every front end use the 0.17 standard-library API, so another
    // compiler must stop here with one message, not a page of type errors.
    if (builtin.zig_version.major != 0 or builtin.zig_version.minor != 17) {
        @panic("Zibra requires Zig 0.17 (the pinned toolchain is 0.17.1)");
    }
    const target = b.standardTargetOptions(.{ .default_target = .{
        .cpu_arch = .x86_64,
        .os_tag = .linux,
        .abi = .musl,
    } });
    const optimize = b.standardOptimizeOption(.{ .preferred_optimize_mode = .ReleaseSafe });
    if (target.result.os.tag == .macos and
        (target.result.cpu.arch == .x86_64 or target.result.cpu.arch == .aarch64))
    {
        @import("src/build/platforms.zig").build_darwin(b, target, optimize);
        return;
    }
    if (target.result.os.tag == .windows and
        target.result.cpu.arch == .x86_64 and target.result.abi == .gnu)
    {
        @import("src/build/platforms.zig").build_windows(b, target, optimize);
        return;
    }
    if (target.result.cpu.arch != .x86_64 or target.result.os.tag != .linux or
        target.result.abi != .musl)
        @panic("Supported Zibra build targets are x86_64-linux-musl, x86_64-macos, " ++
            "aarch64-macos and x86_64-windows-gnu");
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
    // The engine is one set of modules, shared with the auxiliary checkers.
    // `src/build/engine.zig` owns the wiring and explains why each module is a
    // module; this file only decides what runs on top of it.
    const engine = @import("src/build/engine.zig").add(b, target, optimize);
    const units = @import("src/build/units.zig");
    const shared = engine.shared;
    const profile = shared.profile;
    engine.attach_with_library(exe.root_module);
    engine.depend(&exe.step);
    const parse_check_lib = b.addLibrary(.{
        .name = "zibra_parse_check",
        .linkage = .static,
        .root_module = engine.parse,
    });
    const parse_check_step = b.step("parse-check", "Compile the hand-written inline-program parser");
    parse_check_step.dependOn(&parse_check_lib.step);
    // Focused smoke tests for the parser. They use a test-only pattern shim so
    // the parser can run without the evaluator or the pattern engine.
    const parse_shim = b.createModule(.{
        .root_source_file = b.path("src/parse_pattern_shim.zig"),
        .target = target,
        .optimize = optimize,
    });
    const parse_test_module = b.createModule(.{
        .root_source_file = b.path("src/parse_tests.zig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });
    parse_test_module.addImport("zibra_pattern", parse_shim);
    units.attach(parse_test_module, shared);
    const parse_test = b.addTest(.{ .root_module = parse_test_module });
    const parse_test_step = b.step("parse-test", "Run the hand-written parser's focused tests");
    parse_test_step.dependOn(&b.addRunArtifact(parse_test).step);
    const distribution = @import("src/build/distribution.zig").add_distribution(b, exe);
    distribution.dependOn(@import("src/build/editors.zig").add_editors(b, exe, shared));
    _ = @import("src/build/web.zig").add_web(b, exe, shared);
    _ = @import("src/build/sources.zig").add_src(b, exe, shared);
    const opts = b.addOptions();
    const refs = add_references(b, target, optimize, exe, opts);
    const reference = refs.reference;
    const trace = refs.trace;
    const launcher = refs.launcher;
    const tests = b.addTest(.{ .root_module = b.createModule(.{
        .root_source_file = b.path("src/testing/differential.zig"),
        .target = b.graph.host,
        .optimize = .ReleaseSafe,
    }) });
    tests.root_module.addOptions("paths", opts);
    const run = b.addRunArtifact(tests);
    // Recheck external fixtures and execution environment on every invocation.
    run.has_side_effects = true;
    run.setCwd(b.path(""));
    run.setEnvironmentVariable("C_BASE", "reference/upstream/rules");
    const test_step = b.step("test", "Differential tests against pinned original Cobra C");
    test_step.dependOn(&run.step);
    test_step.dependOn(parse_test_step);
    add_focused_tests(b, launcher, exe, reference);
    // The translation tools now target 0.17.1 like the rest of the tree. The
    // old name is kept as an override so a pinned compiler can still be tested.
    const tool_zig_help = "Zig executable used for translation-tool unit tests";
    const tool_zig = b.option([]const u8, "tool-zig", tool_zig_help) orelse b.graph.zig_exe;
    add_tools_step(b, test_step, tool_zig);
    add_style_gate(b, exe, test_step);
    add_ruleset_matrix(b, exe, test_step);
    add_schedules(
        b,
        target,
        optimize,
        launcher,
        trace,
        test_step,
        tool_zig,
        engine.pattern,
        engine.prim,
        engine.lexer,
        engine.eval,
        engine.output,
        engine.heap,
        engine.te,
        profile,
        engine.analysis,
        shared,
        .{
            .prog = engine.prog,
            .parse = engine.parse,
            .eval_prog = engine.eval_prog,
            .patch = engine.patches[3],
        },
    );
    const apps_step = b.step("apps", "Build every auxiliary checker and example");
    add_apps_step(b, target, optimize, distribution, opts, apps_step, engine);
}

/// Wires the Tiger Style gate as its own step and as a dependency of `test`.
///
/// The analysis is Zibra's own: the gate runs the binary this build produced
/// over the authored Zig sources with `reference/rules/main/tiger_zig.zibra`,
/// and `scripts/tiger_style.sh` turns the report into an exit status by
/// comparing it with the recorded baseline.
fn add_style_gate(
    b: *std.Build,
    exe: *std.Build.Step.Compile,
    test_step: *std.Build.Step,
) void {
    assert(exe.kind == .exe);
    assert(std.mem.eql(u8, exe.name, "zibra"));
    const help = "Tiger Style gate: zibra's rule set over the Zig sources";
    const step = b.step("style-gate", help);
    const run = b.addSystemCommand(&.{ "sh", "scripts/tiger_style.sh" });
    run.addArtifactArg(exe);
    run.addArg("reference/rules/main/tiger_zig.baseline");
    run.addArgs(&.{ "src", "tools", "web", "integrations" });
    run.setCwd(b.path(""));
    // The rule file is an explicit path, but the engine still wants the rule
    // library root for `.def` includes and prints a warning without it.
    run.setEnvironmentVariable("C_BASE", "reference/upstream/rules");
    step.dependOn(&run.step);
    test_step.dependOn(&run.step);
}

/// Wires the cross-language Tiger rule-set differential as its own step and as
/// a dependency of `test`.
///
/// `scripts/test_rulesets.sh` runs the shipped rule set of each language over
/// that language's translation of a C fixture the C set flags, and checks the
/// mapped id and the marked line. The C report is the reference for the rule,
/// not an implementation oracle for the other languages; see
/// `docs/evidence/ruleset-differential-2026-12-04.md`.
fn add_ruleset_matrix(
    b: *std.Build,
    exe: *std.Build.Step.Compile,
    test_step: *std.Build.Step,
) void {
    assert(exe.kind == .exe);
    assert(std.mem.eql(u8, exe.name, "zibra"));
    const help = "Cross-language Tiger rule-set matrix over the C fixtures";
    const step = b.step("test-rulesets", help);
    const run = b.addSystemCommand(&.{ "sh", "scripts/test_rulesets.sh" });
    run.addArtifactArg(exe);
    run.setCwd(b.path(""));
    // The rule files are explicit paths, but the engine still wants the rule
    // library root for `.def` includes and prints a warning without it.
    run.setEnvironmentVariable("C_BASE", "reference/upstream/rules");
    step.dependOn(&run.step);
    test_step.dependOn(&run.step);
}

/// Wires translation-tool unit tests, replay and platform-repair tests.
fn add_tools_step(b: *std.Build, test_step: *std.Build.Step, tool_zig: []const u8) void {
    assert(tool_zig.len <= 64 * 1024 * 1024);
    const tools_help = "Unit tests for the Zig translation tools";
    const tools_step = b.step("test-tools", tools_help);
    var previous: ?*std.Build.Step = null;
    const tool_units = [_][]const u8{
        "prepare", "lower", "fix", //
        "extend", "graph", "lexer_number", //
        "lexer_name", "split_output", "thread_limit", //
        "libc_scanners",               "ruleset_extension", "generated_entry_assertions", //
        "generated_return_assertions", "entry_name",        "patch_shims",
    };
    for (tool_units) |name| {
        const unit = b.addSystemCommand(&.{ tool_zig, "test" });
        unit.addFileArg(b.path(b.fmt("tools/{s}.zig", .{name})));
        unit.addArgs(&.{ "--global-cache-dir", "deps/cache14" });
        unit.setCwd(b.path(""));
        if (previous) |dependency| unit.step.dependOn(dependency);
        previous = &unit.step;
        tools_step.dependOn(&unit.step);
    }
    // The auxiliary-checker table against the tree it describes.
    const apps_unit = b.addSystemCommand(&.{ tool_zig, "test" });
    apps_unit.addFileArg(b.path("src/build/apps_tests.zig"));
    apps_unit.addArgs(&.{ "--global-cache-dir", "deps/cache14" });
    apps_unit.setCwd(b.path(""));
    if (previous) |dependency| apps_unit.step.dependOn(dependency);
    tools_step.dependOn(&apps_unit.step);
    // Runtime CPU probe and SIMD kernel dispatch.
    const cpu_unit = b.addSystemCommand(&.{ tool_zig, "test" });
    cpu_unit.addFileArg(b.path("src/platform/cpu.zig"));
    cpu_unit.addArgs(&.{ "--global-cache-dir", "deps/cache14" });
    cpu_unit.setCwd(b.path(""));
    if (previous) |dependency| cpu_unit.step.dependOn(dependency);
    tools_step.dependOn(&cpu_unit.step);
    const translator_build = b.addSystemCommand(&.{
        b.graph.zig_exe, "build", "--release=safe", "-j1",
    });
    translator_build.setCwd(b.path("deps/packages/translate-c"));
    if (previous) |dependency| translator_build.step.dependOn(dependency);
    const cf_args = &.{
        tool_zig,             "test",         "tools/control_flow_tests.zig", //
        "--global-cache-dir", "deps/cache14",
    };
    const execution = b.addSystemCommand(cf_args);
    execution.setCwd(b.path(""));
    execution.setEnvironmentVariable("ZIBRA_TOOL_ZIG", tool_zig);
    execution.setEnvironmentVariable("ZIBRA_ZIG17", b.graph.zig_exe);
    const lib17_help = "Zig 0.17 library directory for translation fixtures";
    // A system install puts the library at /usr/lib/zig, not beside the binary;
    // -Dzig17-lib overrides this for a local toolchain layout.
    const lib17 = b.option([]const u8, "zig17-lib", lib17_help) orelse "/usr/lib/zig";
    execution.setEnvironmentVariable("ZIBRA_LIB17", lib17);
    const translator_path = "./deps/packages/translate-c/zig-out/bin/translate-c";
    execution.setEnvironmentVariable("ZIBRA_TRANSLATE_C", translator_path);
    execution.step.dependOn(&translator_build.step);
    tools_step.dependOn(&execution.step);
    tools_step.dependOn(add_replay_tests(b, previous.?, tool_zig));
    const repairs = @import("src/build/platforms.zig").add_repair_tests;
    tools_step.dependOn(repairs(b, &execution.step, tool_zig, lib17));
    test_step.dependOn(tools_step);
}

/// The two halves of `cobra_prog.y` and the step that produces the generated
/// half's patched copy. The trace target compiles the same modules.
const ProgUnits = struct {
    prog: *std.Build.Module,
    parse: *std.Build.Module,
    eval_prog: *std.Build.Module,
    patch: *std.Build.Step,
};

/// Wires the diagnostic thread trace and the four forced worker assignments.
fn add_schedules(
    b: *std.Build,
    target: std.Build.ResolvedTarget,
    optimize: std.builtin.OptimizeMode,
    launcher: *std.Build.Step.Compile,
    trace: *std.Build.Step.Compile,
    test_step: *std.Build.Step,
    tool_zig: []const u8,
    pattern: *std.Build.Module,
    prim: *std.Build.Module,
    lexer: *std.Build.Module,
    eval: *std.Build.Module,
    output: *std.Build.Module,
    heap: *std.Build.Module,
    te: *std.Build.Module,
    profile: *std.Build.Module,
    analysis: *std.Build.Module,
    shared: @import("src/build/units.zig").Units,
    prog_units: ProgUnits,
) void {
    assert(tool_zig.len <= 64 * 1024 * 1024);
    assert(pattern.root_source_file != null);
    assert(prim.root_source_file != null);
    assert(lexer.root_source_file != null);
    assert(eval.root_source_file != null);
    assert(output.root_source_file != null);
    assert(heap.root_source_file != null);
    assert(te.root_source_file != null);
    assert(profile.root_source_file != null);
    assert(analysis.root_source_file != null);
    assert(shared.profile.root_source_file != null);
    assert(prog_units.prog.root_source_file != null);
    assert(prog_units.parse.root_source_file != null);
    assert(prog_units.eval_prog.root_source_file != null);
    assert(@intFromPtr(prog_units.patch) != 0);
    // The cache flag must precede the script path; after it, zig would treat it as
    // a program argument.
    const instrumentation = b.addSystemCommand(&.{
        tool_zig, "run", "--global-cache-dir", "deps/cache14", "tools/instrument.zig",
    });
    instrumentation.setCwd(b.path(""));
    instrumentation.has_side_effects = true;
    trace.step.dependOn(&instrumentation.step);
    const translated_trace = b.addExecutable(.{
        .name = "zibra-thread-trace",
        .linkage = .static,
        .root_module = b.createModule(.{
            .root_source_file = b.path("intermediate/thread-trace/main.zig"),
            .target = target,
            .optimize = optimize,
            .link_libc = true,
        }),
    });
    translated_trace.step.dependOn(&instrumentation.step);
    // The traced `main.zig` imports the same hand-written units; the traced
    // copy has no `src/pattern/` of its own by design (only `src/` trees the MCP
    // dispatch needs are copied), so the modules are attached here.
    translated_trace.root_module.addImport("zibra_pattern", pattern);
    translated_trace.root_module.addImport("zibra_prim", prim);
    translated_trace.root_module.addImport("zibra_lex", lexer);
    translated_trace.root_module.addImport("zibra_eval", eval);
    translated_trace.root_module.addImport("zibra_output", output);
    translated_trace.root_module.addImport("zibra_heap", heap);
    translated_trace.root_module.addImport("zibra_analysis", analysis);
    translated_trace.root_module.addImport("zibra_te", te);
    translated_trace.root_module.addImport("zibra_prog", prog_units.prog);
    translated_trace.root_module.addImport("zibra_parse", prog_units.parse);
    translated_trace.root_module.addImport("zibra_eval_prog", prog_units.eval_prog);
    translated_trace.step.dependOn(prog_units.patch);
    // The trace build keeps the generated pthread layer: the forced-schedule
    // tests rewrite pthread_create/join and need the original handoff. The
    // instrumented main.zig imports that file directly, so no named module is
    // attached here; the production build uses the hand-written pool.
    @import("src/build/units.zig").attach(translated_trace.root_module, shared);
    const paths = b.addOptions();
    paths.addOptionPath("launcher", launcher.getEmittedBin());
    paths.addOptionPath("reference", trace.getEmittedBin());
    paths.addOptionPath("candidate", translated_trace.getEmittedBin());
    const tests = b.addTest(.{ .root_module = b.createModule(.{
        .root_source_file = b.path("src/testing/schedules.zig"),
        .target = b.graph.host,
        .optimize = .ReleaseSafe,
    }) });
    tests.root_module.addOptions("paths", paths);
    const run = b.addRunArtifact(tests);
    run.has_side_effects = true;
    run.setCwd(b.path(""));
    run.setEnvironmentVariable("C_BASE", "reference/upstream/rules");
    const schedules_help = "Compare original and translated under four forced schedules";
    const step = b.step("test-schedules", schedules_help);
    step.dependOn(&run.step);
    test_step.dependOn(step);
}

/// Adds the four focused differential suites that share the path options.
fn add_focused_tests(
    b: *std.Build,
    launcher: *std.Build.Step.Compile,
    exe: *std.Build.Step.Compile,
    reference: *std.Build.Step.Compile,
) void {
    assert(b.graph.zig_exe.len > 0);
    assert(@intFromPtr(launcher) != 0);
    const paths = b.addOptions();
    paths.addOptionPath("launcher", launcher.getEmittedBin());
    paths.addOptionPath("candidate", exe.getEmittedBin());
    paths.addOptionPath("reference", reference.getEmittedBin());
    const boundary_desc = "CLI, lexer and interpreter regressions";
    const numeric_desc = "Numeric, state and string regressions";
    const mode_desc = "CLI mode and pattern regressions";
    const extension_desc = "Opt-in engine extensions with expected outcomes";
    const cases = [_]struct { filter: []const u8, step: []const u8, description: []const u8 }{
        .{ .filter = "boundary", .step = "test-boundaries", .description = boundary_desc },
        .{ .filter = "numeric-extension", .step = "test-numeric", .description = numeric_desc },
        .{ .filter = "mode-extension", .step = "test-modes", .description = mode_desc },
        .{ .filter = "zibra-extension", .step = "test-extensions", .description = extension_desc },
    };
    for (cases) |case| add_focused_suite(b, paths, case);
}

fn add_focused_suite(b: *std.Build, paths: *std.Build.Step.Options, case: anytype) void {
    assert(b.graph.zig_exe.len > 0);
    assert(@intFromPtr(paths) != 0);
    const tests = b.addTest(.{
        .filters = &.{case.filter},
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/testing/differential.zig"),
            .target = b.graph.host,
            .optimize = .ReleaseSafe,
        }),
    });
    tests.root_module.addOptions("paths", paths);
    const run = b.addRunArtifact(tests);
    run.setCwd(b.path(""));
    run.setEnvironmentVariable("C_BASE", "reference/upstream/rules");
    run.has_side_effects = true;
    b.step(case.step, case.description).dependOn(&run.step);
}

/// Builds the diagnostic pthread tracing C reference.
const trace_flags = [_][]const u8{
    "-DYY_NO_INPUT", "-std=c99", "-UNDEBUG", //
    "-O2", "-Dpthread_create=zibra_trace_pthread_create", //
    "-Dpthread_join=zibra_trace_pthread_join", //
};
const prep_flags = [_][]const u8{
    "-DYY_NO_INPUT", "-std=c99", "-UNDEBUG", //
    "-O2", "-Dpthread_create=zibra_trace_pthread_create", //
    "-Dpthread_join=zibra_trace_pthread_join", "-Dget_file=zibra_trace_get_file", //
};

fn add_trace_reference(b: *std.Build, target: std.Build.ResolvedTarget) *std.Build.Step.Compile {
    assert(b.graph.zig_exe.len > 0);
    const trace = b.addExecutable(.{
        .name = "cobra-thread-trace",
        .linkage = .static,
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/testing/reference_trace.zig"),
            .target = target,
            .optimize = .ReleaseFast,
            .link_libc = true,
        }),
    });
    // `src/testing/thread_trace.zig` reports on the C `stderr`, and this root is
    // in `src/testing/`, so it names the compat seam as a module. It is a second
    // instance of that module (the trace has its own graph); the seam holds no
    // state and exports no symbol, so the copy is inert.
    const units = @import("src/build/units.zig");
    trace.root_module.addImport("zibra_compat", units.add_compat(b, target, .ReleaseFast));
    trace.root_module.addIncludePath(b.path("reference/upstream/src"));
    trace.root_module.addCSourceFiles(.{ .files = &.{
        "reference/upstream/src/cobra_prim.c",
        "reference/upstream/src/cobra_heap.c",
        "reference/upstream/src/cobra_lib.c",
        "reference/upstream/src/cobra_fcg.c",
        "reference/upstream/src/cobra_lex.c",
        "reference/upstream/src/cobra_sym.c",
        "reference/upstream/src/cobra_cfg.c",
        "reference/upstream/src/cobra_links.c",
        "reference/upstream/src/cobra_array.c",
        "reference/upstream/src/cobra_list.c",
        "reference/upstream/src/cobra_eval.c",
        "reference/upstream/src/cobra_prog.c",
        "reference/upstream/src/cobra_json.c",
        "reference/upstream/src/cobra_te.c",
        "reference/upstream/src/cobra_match.c",
    }, .flags = &trace_flags });
    trace.root_module.addCSourceFile(.{
        .file = b.path("intermediate/thread-trace/cobra_prep.c"),
        .flags = &prep_flags,
    });
    const trace_help = "Build diagnostic-only C reference with pthread return-code tracing";
    const trace_step = b.step("trace-reference", trace_help);
    trace_step.dependOn(&b.addInstallArtifact(trace, .{
        .dest_dir = .{ .override = .{ .custom = "debug" } },
    }).step);
    return trace;
}

/// Builds the fixed-clock random fixtures used by the differential suite.
fn add_rand_fixtures(
    b: *std.Build,
    target: std.Build.ResolvedTarget,
    optimize: std.builtin.OptimizeMode,
    opts: *std.Build.Step.Options,
) void {
    assert(b.graph.zig_exe.len > 0);
    assert(@intFromPtr(opts) != 0);
    const fixed_reference = b.addExecutable(.{
        .name = "rand-fixed-reference",
        .linkage = .static,
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/testing/rand_reference.zig"),
            .target = target,
            .optimize = .ReleaseFast,
            .link_libc = true,
        }),
    });
    fixed_reference.root_module.addCSourceFile(.{
        .file = b.path("reference/upstream/rules/version5/parallel_sort/rand.c"),
        .flags = &.{ "-std=c99", "-UNDEBUG", "-O2", "-ffreestanding" },
    });
    const fixed_candidate = b.addExecutable(.{
        .name = "rand-fixed-candidate",
        .linkage = .static,
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/testing/rand_candidate.zig"),
            .target = target,
            .optimize = optimize,
            .link_libc = true,
        }),
    });
    // The candidate is the hand-written example, not the translated unit: this
    // fixture is what compares the port against the pinned C program under one
    // clock, so it has to compile the code `apps` installs. The example names
    // the C streams through the compat seam, exactly as `apps` gives it.
    const subject = b.createModule(.{
        .root_source_file = b.path("src/examples/rand.zig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });
    subject.addImport("zibra_compat", //
        @import("src/build/units.zig").add_compat(b, target, optimize));
    fixed_candidate.root_module.addImport("subject", subject);
    opts.addOptionPath("reference_rand_fixed", fixed_reference.getEmittedBin());
    opts.addOptionPath("candidate_rand_fixed", fixed_candidate.getEmittedBin());
}

/// Builds the C reference, diagnostic trace, launcher and fixed-clock rand
/// fixtures used by the differential suite.
const References = struct {
    reference: *std.Build.Step.Compile,
    launcher: *std.Build.Step.Compile,
    trace: *std.Build.Step.Compile,
};

fn add_references(
    b: *std.Build,
    target: std.Build.ResolvedTarget,
    optimize: std.builtin.OptimizeMode,
    exe: *std.Build.Step.Compile,
    opts: *std.Build.Step.Options,
) References {
    assert(b.graph.zig_exe.len > 0);
    assert(@intFromPtr(exe) != 0);
    const fast_module = b.createModule(.{
        .target = target,
        .optimize = .ReleaseFast,
        .link_libc = true,
    });
    const reference = b.addExecutable(.{
        .name = "cobra-reference",
        .root_module = fast_module,
        .linkage = .static,
    });
    reference.root_module.addIncludePath(b.path("reference/upstream/src"));
    reference.root_module.addCSourceFiles(.{ .files = &.{
        "reference/upstream/src/cobra_prim.c",  "reference/upstream/src/cobra_prep.c", "reference/upstream/src/cobra_heap.c",
        "reference/upstream/src/cobra_lib.c",   "reference/upstream/src/cobra_fcg.c",  "reference/upstream/src/cobra_lex.c",
        "reference/upstream/src/cobra_sym.c",   "reference/upstream/src/cobra_cfg.c",  "reference/upstream/src/cobra_links.c",
        "reference/upstream/src/cobra_array.c", "reference/upstream/src/cobra_list.c", "reference/upstream/src/cobra_eval.c",
        "reference/upstream/src/cobra_prog.c",  "reference/upstream/src/cobra_json.c", "reference/upstream/src/cobra_te.c",
        "reference/upstream/src/cobra_match.c",
    }, .flags = &.{ "-DYY_NO_INPUT", "-std=c99", "-UNDEBUG", "-O2" } });
    const trace = add_trace_reference(b, target);
    const launcher_module = b.createModule(.{
        .root_source_file = b.path("src/testing/launch.zig"),
        .target = b.graph.host,
        .optimize = .ReleaseSafe,
    });
    const launcher = b.addExecutable(.{
        .name = "zibra-test-launch",
        .root_module = launcher_module,
    });
    opts.addOptionPath("launcher", launcher.getEmittedBin());
    opts.addOptionPath("candidate", exe.getEmittedBin());
    opts.addOptionPath("reference", reference.getEmittedBin());
    add_rand_fixtures(b, target, optimize, opts);
    return .{ .reference = reference, .launcher = launcher, .trace = trace };
}

/// Wires the auxiliary checkers, standalone utilities and their C references.
fn add_apps_step(
    b: *std.Build,
    target: std.Build.ResolvedTarget,
    optimize: std.builtin.OptimizeMode,
    distribution: *std.Build.Step,
    opts: *std.Build.Step.Options,
    apps_step: *std.Build.Step,
    engine: @import("src/build/engine.zig").Engine,
) void {
    assert(b.graph.zig_exe.len > 0);
    assert(@intFromPtr(distribution) != 0);
    const ref_front = b.addLibrary(.{
        .name = "cobra-frontend-reference",
        .linkage = .static,
        .root_module = b.createModule(.{
            .target = target,
            .optimize = .ReleaseFast,
            .link_libc = true,
        }),
    });
    ref_front.root_module.addIncludePath(b.path("reference/upstream/src"));
    // Only the C reference archive is built here. The Zig frontend archive that
    // existed for translated checkers is gone with the last one: every row names
    // a hand-written module, so no step may compile a file under
    // `reference/generated/` any more.
    const frontend_parts = [_][]const u8{
        "src/cobra_lex",   "src/cobra_prep", "src/cobra_prim", "src/cobra_heap",
        "src/cobra_links", "src/cobra_json", "src/cobra_stub", "src/cobra_match",
        "src_app/c_util",
    };
    for (frontend_parts) |part| {
        ref_front.root_module.addCSourceFile(.{
            .file = b.path(b.fmt("reference/upstream/{s}.c", .{part})),
            .flags = &.{ "-DYY_NO_INPUT", "-std=c99", "-UNDEBUG", "-O2", "-fcommon" },
        });
    }
    // Every checker is ported; `src/build/apps.zig` owns the table.
    const ported = @import("src/build/apps.zig");
    const apps = ported.add(b, target, optimize, engine, .static);
    for (ported.programs) |program| {
        add_aux_app(b, target, distribution, opts, apps_step, //
            ref_front, apps, program.name);
    }
    for (standalone_names) |name|
        add_standalone_app(b, target, optimize, distribution, opts, apps_step, apps, name);
}

/// Adds one auxiliary checker with its C reference.
fn add_aux_app(
    b: *std.Build,
    target: std.Build.ResolvedTarget,
    distribution: *std.Build.Step,
    opts: *std.Build.Step.Options,
    apps_step: *std.Build.Step,
    ref_front: *std.Build.Step.Compile,
    apps: @import("src/build/apps.zig").Apps,
    name: []const u8,
) void {
    assert(name.len <= 64 * 1024 * 1024);
    // `src/build/apps_tests.zig` fails when a checker row has no hand-written
    // module, so there is no translated unit to fall back to.
    assert(apps.find(name) != null);
    const app = if (std.mem.eql(u8, name, "find_taint"))
        apps.add_family(b, name) //
    else
        apps.add_port(b, name);
    apps_step.dependOn(&b.addInstallArtifact(app, .{}).step);
    @import("src/build/distribution.zig").add_application(b, distribution, app, name);
    const ref_app = b.addExecutable(.{
        .name = name,
        .linkage = .static,
        .root_module = b.createModule(.{
            .target = target,
            .optimize = .ReleaseFast,
            .link_libc = true,
        }),
    });
    ref_app.root_module.addIncludePath(b.path("reference/upstream/src"));
    ref_app.root_module.addCSourceFile(.{
        .file = b.path(b.fmt("reference/upstream/src_app/{s}.c", .{name})),
        .flags = &.{ "-DYY_NO_INPUT", "-std=c99", "-UNDEBUG", "-O2", "-fcommon" },
    });
    const taint_parts = [_][]const u8{ "find_taint_tbl", "find_taint_cfg" };
    const extra: []const []const u8 = if (std.mem.eql(u8, name, "cwe")) &cwe_parts //
        else if (std.mem.eql(u8, name, "find_taint")) &taint_parts //
        else &.{};
    for (extra) |part| ref_app.root_module.addCSourceFile(.{
        .file = b.path(b.fmt("reference/upstream/src_app/{s}.c", .{part})),
        .flags = &.{ "-DYY_NO_INPUT", "-std=c99", "-UNDEBUG", "-O2", "-fcommon" },
    });
    ref_app.root_module.linkLibrary(ref_front);
    opts.addOptionPath(b.fmt("candidate_{s}", .{name}), app.getEmittedBin());
    opts.addOptionPath(b.fmt("reference_{s}", .{name}), ref_app.getEmittedBin());
}

/// Adds one standalone utility with its C reference.
fn add_standalone_app(
    b: *std.Build,
    target: std.Build.ResolvedTarget,
    optimize: std.builtin.OptimizeMode,
    distribution: *std.Build.Step,
    opts: *std.Build.Step.Options,
    apps_step: *std.Build.Step,
    apps: @import("src/build/apps.zig").Apps,
    name: []const u8,
) void {
    assert(name.len <= 64 * 1024 * 1024);
    const short = std.fs.path.basename(name);
    // Every utility in the table is hand-written, so this is its own module (no
    // engine). A name with no row is a table defect, not a translated fallback:
    // no step may compile `reference/generated/`.
    const root = apps.find_utility(short) orelse
        @panic("standalone utility has no hand-written module");
    const app = b.addExecutable(.{
        .name = b.fmt("zibra-{s}", .{short}),
        .root_module = b.createModule(.{
            .root_source_file = b.path(root),
            .target = target,
            .optimize = optimize,
            .link_libc = true,
        }),
        .linkage = .static,
    });
    // A hand-written utility names the C streams and the C assertion entry
    // point, so it needs the compat seam; the translated units do not.
    if (apps.find_utility(short) != null) {
        app.root_module.addImport("zibra_compat", apps.engine.shared.compat);
    }
    apps_step.dependOn(&b.addInstallArtifact(app, .{}).step);
    @import("src/build/distribution.zig").add_application(b, distribution, app, short);
    const ref_app = b.addExecutable(.{
        .name = short,
        .linkage = .static,
        .root_module = b.createModule(.{
            .target = target,
            .optimize = .ReleaseFast,
            .link_libc = true,
        }),
    });
    const rand_flags: []const []const u8 = if (std.mem.eql(u8, short, "rand"))
        &.{ "-std=c99", "-UNDEBUG", "-O2", "-ffreestanding" }
    else
        &.{ "-std=c99", "-UNDEBUG", "-O2" };
    ref_app.root_module.addCSourceFile(.{
        .file = b.path(b.fmt("reference/upstream/{s}.c", .{name})),
        .flags = rand_flags,
    });
    opts.addOptionPath(b.fmt("candidate_{s}", .{short}), app.getEmittedBin());
    opts.addOptionPath(b.fmt("reference_{s}", .{short}), ref_app.getEmittedBin());
}

/// The standalone utilities and rule examples, by their pinned C path:
/// `reference/upstream/<name>.c` is the reference, and
/// `src/build/apps.zig`'s `utilities` table names the hand-written module that
/// replaces it. No entry compiles a translated unit; the two examples' files
/// under `reference/generated/rules/` are the replay oracle only.
const standalone_names = [_][]const u8{
    "src_app/json_convert",               "src_app/stmnt_per_line",
    "rules/version5/parallel_sort/qsort", "rules/version5/parallel_sort/rand",
};

const cwe_parts = [_][]const u8{
    "cwe_119", //
    "cwe_120", //
    "cwe_131", //
    "cwe_134", //
    "cwe_170", //
    "cwe_197", //
    "cwe_416", //
    "cwe_457", //
    "cwe_468", //
    "cwe_805", //
};

/// Replays the post-translation tool stages on retained intermediates for all
/// four targets and requires byte-identical `reference/generated/` output. This checks
/// tool refactors without the pinned translation compiler. The Linux and macOS
/// prepare stages preprocess again with the running Zig, and the Windows stage
/// needs `clang` on PATH for its AST input.
fn add_replay_tests(b: *std.Build, dependency: *std.Build.Step, tool_zig: []const u8) *std.Build.Step {
    assert(tool_zig.len <= 64 * 1024 * 1024);
    assert(b.graph.zig_exe.len > 0);
    const replay_help = "Replay translation-tool stages against reference/generated/ for all targets";
    const step = b.step("test-replay", replay_help);
    var previous = dependency;
    const replay_targets = [_][]const u8{
        "x86_64-linux-musl", "x86_64-macos", "aarch64-macos", "x86_64-windows-gnu",
    };
    for (replay_targets) |target| {
        const replay_args = &.{
            tool_zig, "run", "-O", "ReleaseSafe", //
            "tools/replay.zig", "--global-cache-dir", //
            "deps/cache14", "--", target, "--prepare", //
        };
        const replay = b.addSystemCommand(replay_args);
        replay.setCwd(b.path(""));
        replay.setEnvironmentVariable("ZIBRA_ZIG", b.graph.zig_exe);
        replay.has_side_effects = true;
        replay.step.dependOn(previous);
        previous = &replay.step;
    }
    step.dependOn(previous);
    return step;
}
