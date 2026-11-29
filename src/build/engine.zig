// SPDX-License-Identifier: Apache-2.0

//! The engine as one reusable set of modules.
//!
//! `zibra` and every auxiliary checker run the same engine: the checkers are
//! reached through the engine's own command line, exactly as the C sources in
//! `src_app/` were linked against the C engine. Until this module existed the
//! checker step compiled the *translated* units instead, so a ported checker
//! would still have run translated code. `add` therefore builds the modules
//! once, and `attach`/`depend` wire them into any root that has to run the
//! engine: `main.zig`, the trace target, and `src/apps/entry.zig`.
//!
//! Three modules are patched copies of generated units (`engine_lib`,
//! `engine_prep`, `prog`). Their bodies are replaced by `tools/patch_*.zig`
//! and their remaining declarations are the seam the hand-written code meets
//! the generated ABI at; `zibra` links the same three, so a checker binary
//! contains nothing `zibra` does not.
//!
//! A module may belong to only one module graph, so every module is created
//! here once per build and shared by reference. Creating a second instance for
//! an application would duplicate every exported symbol.
//!
//! | module | root | replaces |
//! |---|---|---|
//! | `zibra_pattern` | `src/pattern_entry.zig` | `cobra_list.c`, `cobra_match.c`, `cobra_array.c` |
//! | `zibra_prim` | `src/prim_entry.zig` | `cobra_prim.c` |
//! | `zibra_lex` | `src/lex_entry.zig` | `cobra_lex.c` |
//! | `zibra_eval` | `src/eval_entry.zig` | `cobra_eval.c` |
//! | `zibra_output` | `src/output_entry.zig` | `cobra_json.c` |
//! | `zibra_heap` | `src/heap_entry.zig` | `cobra_heap.c` |
//! | `zibra_driver` | `src/driver_entry.zig` | `cobra_prep.c`, driver half |
//! | `zibra_library` | `src/library_entry.zig` | `cobra_lib.c`, command layer |
//! | `zibra_analysis` | `src/analysis_entry.zig` | `cobra_links.c`, `cobra_cfg.c`, `cobra_fcg.c` |
//! | | | `cobra_sym.c` |
//! | `zibra_te` | `src/te_entry.zig` | `cobra_te.c` |
//! | `zibra_parse` | `src/parse_entry.zig` | `cobra_prog.y`, parser half |
//! | `zibra_eval_prog` | `src/eval_prog_entry.zig` | `cobra_prog.y`, evaluator half |
//! | `zibra_engine_lib` | `intermediate/generated/src/cobra_lib.zig` | `cobra_lib.c`, seam |
//! | `zibra_engine_prep` | `intermediate/generated/prep/cobra_prep.zig` | `cobra_prep.c`, seam |
//! | `zibra_prog` | `intermediate/generated/src_prog/cobra_prog.zig` | `cobra_prog.y`, seam |
//!
//! The hand-written roots sit in `src/` so their modules keep relative imports
//! (`../constants.zig`, `pattern/abi.zig`), and every one of them is a named
//! module rather than a relative path because the diagnostic trace target
//! recompiles a copy of `main.zig` from another directory, where `src/…` would
//! not resolve.

const std = @import("std");
const assert = std.debug.assert;
const Units = @import("units.zig").Units;

/// Every module the engine is made of, plus the steps that patch the copies.
pub const Engine = struct {
    pattern: *std.Build.Module,
    prim: *std.Build.Module,
    lexer: *std.Build.Module,
    eval: *std.Build.Module,
    output: *std.Build.Module,
    heap: *std.Build.Module,
    driver: *std.Build.Module,
    library: *std.Build.Module,
    analysis: *std.Build.Module,
    te: *std.Build.Module,
    engine_lib: *std.Build.Module,
    engine_prep: *std.Build.Module,
    prog: *std.Build.Module,
    parse: *std.Build.Module,
    eval_prog: *std.Build.Module,
    shared: Units,
    /// The four patch tools. They write `intermediate/`, so every artifact
    /// that imports a patched copy has to depend on them.
    patches: [4]*std.Build.Step,

    /// Makes `module` import the engine under the names `main.zig` uses.
    ///
    /// The command layer (`library`) is deliberately not attached: it defines
    /// the interactive `cobra_main`, and an auxiliary checker supplies its own.
    pub fn attach(self: Engine, module: *std.Build.Module) void {
        assert(self.pattern.root_source_file != null);
        assert(self.prog.root_source_file != null);
        // A root that names a language profile (`main.zig`, the checkers'
        // entry) reaches these two, and a module that does not is unaffected.
        @import("units.zig").attach(module, self.shared);
        module.addImport("zibra_pattern", self.pattern);
        module.addImport("zibra_prim", self.prim);
        module.addImport("zibra_lex", self.lexer);
        module.addImport("zibra_eval", self.eval);
        module.addImport("zibra_output", self.output);
        module.addImport("zibra_heap", self.heap);
        module.addImport("zibra_driver", self.driver);
        module.addImport("zibra_analysis", self.analysis);
        module.addImport("zibra_te", self.te);
        module.addImport("zibra_engine_lib", self.engine_lib);
        module.addImport("zibra_engine_prep", self.engine_prep);
        module.addImport("zibra_prog", self.prog);
        module.addImport("zibra_parse", self.parse);
        module.addImport("zibra_eval_prog", self.eval_prog);
    }

    /// Attaches every module including the command layer, for the CLI.
    pub fn attach_with_library(self: Engine, module: *std.Build.Module) void {
        assert(self.library.root_source_file != null);
        self.attach(module);
        module.addImport("zibra_library", self.library);
    }

    /// Makes `step` wait for the patch tools that write `intermediate/`.
    pub fn depend(self: Engine, step: *std.Build.Step) void {
        assert(self.patches.len == 4);
        for (self.patches) |patch| {
            assert(@intFromPtr(patch) != 0);
            step.dependOn(patch);
        }
    }
};

/// The modules that read and interpret source: the token list, the lexer, the
/// evaluator, the JSON writer, the heap and the driver.
const Reading = struct {
    pattern: *std.Build.Module,
    prim: *std.Build.Module,
    lexer: *std.Build.Module,
    eval: *std.Build.Module,
    output: *std.Build.Module,
    heap: *std.Build.Module,
    driver: *std.Build.Module,
};

/// The modules that answer commands: the worker pool behind the generated
/// `cobra_lib` copy, that copy, and the hand-written command layer.
const Commanding = struct {
    engine_lib: *std.Build.Module,
    library: *std.Build.Module,
    engine_prep: *std.Build.Module,
};

/// The two halves of `cobra_prog.y` and the Thompson-NFA engine.
const Interpreting = struct {
    prog: *std.Build.Module,
    parse: *std.Build.Module,
    eval_prog: *std.Build.Module,
    te: *std.Build.Module,
};

/// Creates every engine module for one target and optimisation mode.
pub fn add(
    b: *std.Build,
    target: std.Build.ResolvedTarget,
    optimize: std.builtin.OptimizeMode,
) Engine {
    assert(b.graph.zig_exe.len > 0);
    const shared = @import("units.zig").add(b, target, optimize);
    const reading = add_reading(b, target, optimize, shared);
    const patch_prep = patch_step(b, "tools/patch_prep.zig", null);
    const commanding = add_commanding(b, target, optimize, shared, reading);
    const patch_workers = patch_step(b, "tools/patch_workers.zig", null);
    const patch_library = patch_step(b, "tools/patch_library.zig", patch_workers);
    const patch_prog = patch_step(b, "tools/patch_prog.zig", null);
    const interpreting = add_interpreting(b, target, optimize, shared, reading.pattern);
    // `cobra_links.c`, `cobra_cfg.c`, `cobra_fcg.c` and `cobra_sym.c` are
    // hand-written and platform-independent: they reach the token ABI through
    // `src/pattern/abi.zig`, so they need the pattern module and nothing else.
    const analysis = named_module(b, "src/analysis_entry.zig", target, optimize);
    analysis.addImport("zibra_pattern", reading.pattern);
    @import("units.zig").attach(analysis, shared);
    // Postcondition: every stage produced a root module, or `attach` below
    // would add an import of an empty module.
    assert(interpreting.parse.root_source_file != null);
    return .{
        .pattern = reading.pattern,
        .prim = reading.prim,
        .lexer = reading.lexer,
        .eval = reading.eval,
        .output = reading.output,
        .heap = reading.heap,
        .driver = reading.driver,
        .library = commanding.library,
        .analysis = analysis,
        .te = interpreting.te,
        .engine_lib = commanding.engine_lib,
        .engine_prep = commanding.engine_prep,
        .prog = interpreting.prog,
        .parse = interpreting.parse,
        .eval_prog = interpreting.eval_prog,
        .shared = shared,
        .patches = .{ patch_prep, patch_workers, patch_library, patch_prog },
    };
}

/// The reading modules. Each is a named module because the trace target
/// recompiles a copy of `main.zig` from another directory, where a relative
/// `src/` path would not resolve.
fn add_reading(
    b: *std.Build,
    target: std.Build.ResolvedTarget,
    optimize: std.builtin.OptimizeMode,
    shared: Units,
) Reading {
    assert(b.graph.zig_exe.len > 0);
    const pattern = named_module(b, "src/pattern_entry.zig", target, optimize);
    // The pattern unit prints its diagnostics through the C streams
    // (`src/pattern/array.zig`, `list.zig`, `match.zig`), so it needs the
    // compat seam as well as the language data the other units share.
    @import("units.zig").attach(pattern, shared);
    const lexer = named_module(b, "src/lex_entry.zig", target, optimize);
    @import("units.zig").attach(lexer, shared);
    // The preprocessor layer speaks both records: `Prim`/`Files` from the
    // pattern unit and `Pre` from the lexer. Its six string primitives are the
    // engine's own page-safe vector scanners — the same text
    // `tools/libc_scanners.zig` injects into the translated units — so that
    // implementation is a module of its own rather than a third copy.
    const prim = named_module(b, "src/prim_entry.zig", target, optimize);
    const scanners = named_module(b, "tools/libc_scanners_impl.zig", target, optimize);
    prim.addImport("zibra_libc_scanners", scanners);
    prim.addImport("zibra_pattern", pattern);
    prim.addImport("zibra_lex", lexer);
    @import("units.zig").attach(prim, shared);
    const eval = named_module(b, "src/eval_entry.zig", target, optimize);
    eval.addImport("zibra_pattern", pattern);
    @import("units.zig").attach(eval, shared);
    const output = named_module(b, "src/output_entry.zig", target, optimize);
    output.addImport("zibra_pattern", pattern);
    @import("units.zig").attach(output, shared);
    const heap = named_module(b, "src/heap_entry.zig", target, optimize);
    // `src/memory/heap.zig` reports on the C `stderr` and the driver's ABI
    // (`src/driver/abi.zig`) names all three streams; both reach them through
    // the compat seam.
    @import("units.zig").attach(heap, shared);
    const driver = named_module(b, "src/driver_entry.zig", target, optimize);
    @import("units.zig").attach(driver, shared);
    driver.addImport("zibra_pattern", pattern);
    driver.addImport("zibra_lex", lexer);
    assert(driver.root_source_file != null);
    return .{
        .pattern = pattern,
        .prim = prim,
        .lexer = lexer,
        .eval = eval,
        .output = output,
        .heap = heap,
        .driver = driver,
    };
}

/// The command modules. `engine_lib` and `engine_prep` are the patched copies
/// `tools/patch_*.zig` writes; they meet the hand-written code at the same
/// exported symbols the C had, which is why they stay in the link.
fn add_commanding(
    b: *std.Build,
    target: std.Build.ResolvedTarget,
    optimize: std.builtin.OptimizeMode,
    shared: Units,
    reading: Reading,
) Commanding {
    assert(b.graph.zig_exe.len > 0);
    const workers = named_module(b, "src/workers_entry.zig", target, optimize);
    // The copy of the translated command layer names the worker layer nowhere
    // any more (`run_threads` moved to `src/library/workers.zig`), so the pool
    // is attached to the hand-written layer alone.
    const engine_lib = named_module(b, "intermediate/generated/src/cobra_lib.zig", //
        target, optimize);
    const library = named_module(b, "src/library_entry.zig", target, optimize);
    library.addImport("zibra_pattern", reading.pattern);
    library.addImport("zibra_workers", workers);
    @import("units.zig").attach(library, shared);
    const engine_prep = named_module(b, "intermediate/generated/prep/cobra_prep.zig", //
        target, optimize);
    engine_prep.addImport("zibra_driver", reading.driver);
    assert(engine_prep.root_source_file != null);
    return .{ .engine_lib = engine_lib, .library = library, .engine_prep = engine_prep };
}

/// The inline-program parser, the evaluator and the NFA engine.
fn add_interpreting(
    b: *std.Build,
    target: std.Build.ResolvedTarget,
    optimize: std.builtin.OptimizeMode,
    shared: Units,
    pattern: *std.Build.Module,
) Interpreting {
    assert(b.graph.zig_exe.len > 0);
    const prog = named_module(b, "intermediate/generated/src_prog/cobra_prog.zig", //
        target, optimize);
    prog.addImport("zibra_pattern", pattern);
    @import("units.zig").attach(prog, shared);
    const parse = named_module(b, "src/parse_entry.zig", target, optimize);
    parse.addImport("zibra_pattern", pattern);
    @import("units.zig").attach(parse, shared);
    const eval_prog = named_module(b, "src/eval_prog_entry.zig", target, optimize);
    eval_prog.addImport("zibra_pattern", pattern);
    eval_prog.addImport("zibra_parse", parse);
    @import("units.zig").attach(eval_prog, shared);
    const te = named_module(b, "src/te_entry.zig", target, optimize);
    te.addImport("zibra_pattern", pattern);
    // `src/te/abi.zig` declares the three C streams for the NFA engine's
    // reports, so the compat seam is attached here too.
    @import("units.zig").attach(te, shared);
    assert(te.root_source_file != null);
    return .{ .prog = prog, .parse = parse, .eval_prog = eval_prog, .te = te };
}

/// One module rooted at `path`, with libc linked and no imports attached.
fn named_module(
    b: *std.Build,
    path: []const u8,
    target: std.Build.ResolvedTarget,
    optimize: std.builtin.OptimizeMode,
) *std.Build.Module {
    assert(path.len > 0);
    assert(std.mem.endsWith(u8, path, ".zig"));
    return b.createModule(.{
        .root_source_file = b.path(path),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });
}

/// A patch tool that rewrites a generated copy under `intermediate/`.
///
/// The tools have side effects: they write files the build then compiles, so
/// they must run before any artifact that imports a patched copy.
fn patch_step(
    b: *std.Build,
    path: []const u8,
    dependency: ?*std.Build.Step,
) *std.Build.Step {
    assert(path.len > 0);
    assert(std.mem.endsWith(u8, path, ".zig"));
    const step = b.addSystemCommand(&.{
        b.graph.zig_exe, "run", "--global-cache-dir", "deps/cache14", path,
    });
    step.setCwd(b.path(""));
    step.has_side_effects = true;
    if (dependency) |previous| {
        assert(@intFromPtr(previous) != 0);
        step.step.dependOn(previous);
    }
    return &step.step;
}
