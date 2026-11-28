// SPDX-License-Identifier: Apache-2.0

const std = @import("std");
const assert = std.debug.assert;

pub fn build(b: *std.Build) void {
    assert(b.graph.zig_exe.len > 0);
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
    // `cobra_list.c`, `cobra_match.c` and `cobra_array.c` are hand-written now.
    // They are reached through a named module instead of a relative path because
    // the diagnostic trace step recompiles a copy of `main.zig` from another
    // directory, where `src/pattern/...` would not resolve; the module keeps
    // both trees on the same sources.
    const pattern = b.createModule(.{
        .root_source_file = b.path("src/pattern_entry.zig"),
        .target = target,
        .optimize = optimize,
    });
    exe.root_module.addImport("zibra_pattern", pattern);
    // `cobra_lex.c` is hand-written now, wired the same way and for the same
    // reason: the trace target has no `src/` tree of its own. The profile the
    // lexer reads is its own module, because the descriptor side and the lexer
    // are two modules and a Zig file belongs to one.
    // The two shared modules: the engine's token classes and the lexer's
    // profile, each a file that more than one module names.
    const units = @import("src/build/units.zig");
    const shared = units.add(b, target, optimize);
    const profile = shared.profile;
    const lexer = b.createModule(.{
        .root_source_file = b.path("src/lex_entry.zig"),
        .target = target,
        .optimize = optimize,
    });
    units.attach(lexer, shared);
    exe.root_module.addImport("zibra_lex", lexer);
    // `cobra_eval.c` is hand-written now. The evaluator walks the pattern ABI
    // records, so the module imports `zibra_pattern`; the trace target gets the
    // same module so the traced `main.zig` can import it from its copy.
    const eval = b.createModule(.{
        .root_source_file = b.path("src/eval_entry.zig"),
        .target = target,
        .optimize = optimize,
    });
    eval.addImport("zibra_pattern", pattern);
    units.attach(eval, shared);
    exe.root_module.addImport("zibra_eval", eval);
    // `cobra_json.c` is hand-written now. It is a leaf: it declares the engine
    // records and globals it reads and exports the JSON writer symbols, so it
    // travels as its own module to the executable and the trace target.
    const output = b.createModule(.{
        .root_source_file = b.path("src/output_entry.zig"),
        .target = target,
        .optimize = optimize,
    });
    output.addImport("zibra_pattern", pattern);
    units.attach(output, shared);
    exe.root_module.addImport("zibra_output", output);
    // `cobra_heap.c` is hand-written now. It is a leaf: it declares the engine
    // globals it reads and exports the allocator, lock and timer symbols, so it
    // travels as its own module to the executable and the trace target. The
    // module root sits in `src/` so `memory/heap.zig` can keep its relative
    // imports; the fixed arena is reserved in the module's `.bss`.
    const heap = b.createModule(.{
        .root_source_file = b.path("src/heap_entry.zig"),
        .target = target,
        .optimize = optimize,
    });
    exe.root_module.addImport("zibra_heap", heap);
    // `cobra_prep.c`'s driver half is hand-written now. The module reads the
    // lexer's `Pre` record and the pattern ABI it walks, so both travel with
    // it; the translated unit is copied under `intermediate/` and patched to
    // delegate to this module (`tools/patch_prep.zig`), which is why the
    // reference tree stays byte-identical for replay.
    const driver = b.createModule(.{
        .root_source_file = b.path("src/driver_entry.zig"),
        .target = target,
        .optimize = optimize,
    });
    driver.addImport("zibra_pattern", pattern);
    driver.addImport("zibra_lex", lexer);
    exe.root_module.addImport("zibra_driver", driver);
    const patch_prep = b.addSystemCommand(&.{
        b.graph.zig_exe,        "run", "--global-cache-dir", "deps/cache14",
        "tools/patch_prep.zig",
    });
    patch_prep.setCwd(b.path(""));
    patch_prep.has_side_effects = true;
    exe.step.dependOn(&patch_prep.step);
    units.attach(exe.root_module, shared);
    // `cobra_lib.c`'s threading layer is hand-written now. The generated unit
    // is copied under `intermediate/` and only `run_threads` is replaced; the
    // reference tree stays byte-identical for replay. The copy is a module of
    // its own so the named worker module can be attached without changing the
    // generated file's relative imports.
    const workers = b.createModule(.{
        .root_source_file = b.path("src/workers_entry.zig"),
        .target = target,
        .optimize = optimize,
    });
    const engine_lib = b.createModule(.{
        .root_source_file = b.path("intermediate/generated/src/cobra_lib.zig"),
        .target = target,
        .optimize = optimize,
    });
    engine_lib.addImport("zibra_workers", workers);
    // `cobra_lib.c`'s command layer is hand-written now: the answer table, the
    // dispatcher, the line scanner, the help text and the output-oriented
    // commands live in `src/library/`. The generated copy calls them through
    // `extern` declarations, so the module is attached beside the engine unit.
    const library = b.createModule(.{
        .root_source_file = b.path("src/library_entry.zig"),
        .target = target,
        .optimize = optimize,
    });
    library.addImport("zibra_pattern", pattern);
    units.attach(library, shared);
    exe.root_module.addImport("zibra_library", library);
    exe.root_module.addImport("zibra_engine_lib", engine_lib);
    // `cobra_prep.zig`'s patched copy is a module of its own for the same
    // reason: the generated `c_builtins.zig` may belong to one module, and the
    // lib copy above already claims it. The copy's delegations reach the
    // hand-written driver through `zibra_driver`.
    const engine_prep = b.createModule(.{
        .root_source_file = b.path("intermediate/generated/prep/cobra_prep.zig"),
        .target = target,
        .optimize = optimize,
    });
    engine_prep.addImport("zibra_driver", driver);
    exe.root_module.addImport("zibra_engine_prep", engine_prep);
    const patch_workers = b.addSystemCommand(&.{
        b.graph.zig_exe,           "run", "--global-cache-dir", "deps/cache14",
        "tools/patch_workers.zig",
    });
    patch_workers.setCwd(b.path(""));
    patch_workers.has_side_effects = true;
    // The library patch runs on the copy the worker patch just wrote: it
    // removes the ported definitions, turns the moved state into `extern`, and
    // gives the remaining handlers external linkage. The reference tree is
    // untouched, so `test-replay` still compares the generator's own output.
    const patch_library = b.addSystemCommand(&.{
        b.graph.zig_exe,           "run", "--global-cache-dir", "deps/cache14",
        "tools/patch_library.zig",
    });
    patch_library.setCwd(b.path(""));
    patch_library.has_side_effects = true;
    patch_library.step.dependOn(&patch_workers.step);
    exe.step.dependOn(&patch_library.step);
    // The hand-written inline-program parser (`src/parse/`, `zibra_parse`) and
    // the evaluator half of `cobra_prog.y` (`zibra_prog`) are two halves of one
    // C unit that share one set of file-scope statics. The parser module owns
    // their definitions; the generated copy declares them `extern` and no
    // longer defines `xxparse` or the five parser-side globals. The copy is
    // produced mechanically by `tools/patch_prog.zig` so the reference tree
    // stays byte-identical for replay.
    const patch_prog = b.addSystemCommand(&.{
        b.graph.zig_exe,        "run", "--global-cache-dir", "deps/cache14",
        "tools/patch_prog.zig",
    });
    patch_prog.setCwd(b.path(""));
    patch_prog.has_side_effects = true;
    const prog = b.createModule(.{
        .root_source_file = b.path("intermediate/generated/src_prog/cobra_prog.zig"),
        .target = target,
        .optimize = optimize,
    });
    prog.addImport("zibra_pattern", pattern);
    units.attach(prog, shared);
    exe.root_module.addImport("zibra_prog", prog);
    exe.step.dependOn(&patch_prog.step);
    const zibra_parse = b.createModule(.{
        .root_source_file = b.path("src/parse_entry.zig"),
        .target = target,
        .optimize = optimize,
    });
    zibra_parse.addImport("zibra_pattern", pattern);
    units.attach(zibra_parse, shared);
    exe.root_module.addImport("zibra_parse", zibra_parse);
    // The evaluator half of the same unit is hand-written too (`src/eval_prog/`,
    // module `zibra_eval_prog`). It imports `zibra_parse` for the shared tree,
    // variable and block state and `zibra_pattern` for the expression ABI; the
    // generated copy declares its exports `extern`, so the two halves meet at
    // the same symbols the C had.
    const zibra_eval_prog = b.createModule(.{
        .root_source_file = b.path("src/eval_prog_entry.zig"),
        .target = target,
        .optimize = optimize,
    });
    zibra_eval_prog.addImport("zibra_pattern", pattern);
    zibra_eval_prog.addImport("zibra_parse", zibra_parse);
    units.attach(zibra_eval_prog, shared);
    exe.root_module.addImport("zibra_eval_prog", zibra_eval_prog);
    const parse_check_lib = b.addLibrary(.{
        .name = "zibra_parse_check",
        .linkage = .static,
        .root_module = zibra_parse,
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
    // `cobra_links.c`, `cobra_cfg.c`, `cobra_fcg.c` and `cobra_sym.c` are
    // hand-written now. The module is platform-independent and reaches the ABI
    // types through `src/pattern/abi.zig`, so the trace target needs the same
    // import the executable uses.
    const analysis = b.createModule(.{
        .root_source_file = b.path("src/analysis_entry.zig"),
        .target = target,
        .optimize = optimize,
    });
    analysis.addImport("zibra_pattern", pattern);
    // The analysis units reach the token ABI through `zibra_pattern`; attaching
    // the two shared modules keeps this module wired like the lexer, even though
    // the analysis sources name neither directly.
    units.attach(analysis, shared);
    exe.root_module.addImport("zibra_analysis", analysis);
    // The Thompson-NFA engine is a named module for the same reason as the
    // pattern and lexer units: its ABI types live in `zibra_pattern`, and the
    // trace target needs the same module without a `src/pattern/` tree of its
    // own. `main.zig` imports it as `zibra_te`.
    const te = b.createModule(.{
        .root_source_file = b.path("src/te_entry.zig"),
        .target = target,
        .optimize = optimize,
    });
    te.addImport("zibra_pattern", pattern);
    exe.root_module.addImport("zibra_te", te);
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
    add_style_gate(b, tool_zig, test_step);
    add_schedules(
        b,
        target,
        optimize,
        launcher,
        trace,
        test_step,
        tool_zig,
        pattern,
        lexer,
        eval,
        output,
        heap,
        te,
        profile,
        analysis,
        shared,
        .{
            .prog = prog,
            .parse = zibra_parse,
            .eval_prog = zibra_eval_prog,
            .patch = &patch_prog.step,
        },
    );
    const apps_step = b.step("apps", "Build every translated auxiliary application and example");
    add_apps_step(b, target, optimize, distribution, opts, apps_step);
}

/// Wires the Tiger Style input-validation gate as its own step and as a
/// dependency of `test`. Every public function that takes parameters must
/// assert its inputs; the gate fails the build when one does not.
fn add_style_gate(b: *std.Build, tool_zig: []const u8, test_step: *std.Build.Step) void {
    assert(tool_zig.len <= 64 * 1024 * 1024);
    const help = "Tiger Style gate: every public function validates its inputs";
    const step = b.step("style-gate", help);
    const run = b.addSystemCommand(&.{
        tool_zig, "run", "--global-cache-dir", "deps/cache14", //
        "tools/tiger_style_scan.zig", "--",           "--gate", "src", //
        "web",                        "integrations", "tools",  "main.zig",
    });
    run.setCwd(b.path(""));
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
        "generated_return_assertions", "entry_name",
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
    fixed_candidate.root_module.addImport("subject", b.createModule(.{
        .root_source_file = b.path("reference/generated/rules/version5/parallel_sort/rand.zig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    }));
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
/// The archive's `main`, forwarding to the translated engine entry.
const frontend_entry =
    "const entry = @extern(*const fn (c_int, [*c][*c]u8) callconv(.c) c_int, " ++
    ".{ .name = \"zibra_engine_entry\" });\n" ++
    "pub export fn main(argc: c_int, argv: [*c][*c]u8) c_int {\n" ++
    "    return entry(argc, argv);\n" ++
    "}\n";

fn add_apps_step(
    b: *std.Build,
    target: std.Build.ResolvedTarget,
    optimize: std.builtin.OptimizeMode,
    distribution: *std.Build.Step,
    opts: *std.Build.Step.Options,
    apps_step: *std.Build.Step,
) void {
    assert(b.graph.zig_exe.len > 0);
    assert(@intFromPtr(distribution) != 0);
    const outputs = b.addWriteFiles();
    const front = b.addLibrary(.{
        .name = "zibra-frontend",
        .linkage = .static,
        .root_module = b.createModule(.{
            // Auxiliary applications that reuse Cobra's `main` resolve it from
            // this archive. The engine entry is exported as
            // `zibra_engine_entry` (tools/entry_name.zig) so the CLI can own
            // `main` and dispatch `zibra mcp`, so the archive re-exports the
            // C entry under the name those applications expect.
            .root_source_file = outputs.add("empty.zig", frontend_entry),
            .target = target,
            .optimize = optimize,
            .link_libc = true,
        }),
    });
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
    const frontend_parts = [_][]const u8{
        "src/cobra_lex",   "src/cobra_prep", "src/cobra_prim", "src/cobra_heap",
        "src/cobra_links", "src/cobra_json", "src/cobra_stub", "src/cobra_match",
        "src_app/c_util",
    };
    for (frontend_parts) |part| {
        const part_module = b.createModule(.{
            .root_source_file = b.path(b.fmt("reference/generated/{s}.zig", .{part})),
            .target = target,
            .optimize = optimize,
            .link_libc = true,
        });
        const part_name = std.fs.path.basename(part);
        const object = b.addObject(.{ .name = part_name, .root_module = part_module });
        front.root_module.addObject(object);
        ref_front.root_module.addCSourceFile(.{
            .file = b.path(b.fmt("reference/upstream/{s}.c", .{part})),
            .flags = &.{ "-DYY_NO_INPUT", "-std=c99", "-UNDEBUG", "-O2", "-fcommon" },
        });
    }
    for (app_names) |name| {
        add_aux_app(b, target, optimize, distribution, opts, apps_step, //
            outputs, front, ref_front, name);
    }
    for (standalone_names) |name|
        add_standalone_app(b, target, optimize, distribution, opts, apps_step, name);
}

/// Adds one auxiliary checker with its C reference.
fn add_aux_app(
    b: *std.Build,
    target: std.Build.ResolvedTarget,
    optimize: std.builtin.OptimizeMode,
    distribution: *std.Build.Step,
    opts: *std.Build.Step.Options,
    apps_step: *std.Build.Step,
    outputs: *std.Build.Step.WriteFile,
    front: *std.Build.Step.Compile,
    ref_front: *std.Build.Step.Compile,
    name: []const u8,
) void {
    assert(name.len <= 64 * 1024 * 1024);
    const module = b.createModule(.{ .target = target, .optimize = optimize, .link_libc = true });
    var source_path: []const u8 = "cwe.zig";
    if (!std.mem.eql(u8, name, "cwe")) {
        source_path = if (std.mem.eql(u8, name, "find_taint")) "taint.zig" //
            else b.fmt("reference/generated/src_app/{s}.zig", .{name});
    }
    module.addImport("backend", b.createModule(.{
        .root_source_file = b.path(source_path),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    }));
    var source: std.Io.Writer.Allocating = .init(b.allocator);
    source.writer.writeAll(
        "pub extern fn main(c_int, [*c][*c]u8) c_int;\n" ++
            "comptime { _ = @import(\"backend\");\n",
    ) catch @panic("OOM");
    source.writer.writeAll("}\n") catch @panic("OOM");
    module.root_source_file = outputs.add(b.fmt("{s}.zig", .{name}), source.written());
    module.linkLibrary(front);
    const app = b.addExecutable(.{
        .name = b.fmt("zibra-{s}", .{name}),
        .root_module = module,
        .linkage = .static,
    });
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
    name: []const u8,
) void {
    assert(name.len <= 64 * 1024 * 1024);
    const short = std.fs.path.basename(name);
    const app = b.addExecutable(.{
        .name = b.fmt("zibra-{s}", .{short}),
        .root_module = b.createModule(.{
            .root_source_file = b.path(b.fmt("reference/generated/{s}.zig", .{name})),
            .target = target,
            .optimize = optimize,
            .link_libc = true,
        }),
        .linkage = .static,
    });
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

const standalone_names = [_][]const u8{
    "src_app/json_convert",               "src_app/stmnt_per_line",
    "rules/version5/parallel_sort/qsort", "rules/version5/parallel_sort/rand",
};

const app_names = [_][]const u8{
    "abstract", //
    "binop", //
    "cfg", //
    "deref", //
    "fct_param_counts", //
    "find_stats", //
    "flatten", //
    "float", //
    "ident_check", //
    "ident_length", //
    "ifelseif", //
    "igrep", //
    "lf", //
    "misra2004", //
    "nomacros", //
    "nr_cases", //
    "rule23_rule31", //
    "scope_check", //
    "switch_default", //
    "cwe", //
    "find_taint", //
    "duplicates", //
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
