# Zibra

Zibra is an experimental Zig translation of Cobra 5.4, based on upstream revision
`eebff89637542b0bfdc76739fbad4f6a365c51ae`. This directory is a self-contained
project. It does not import the documentation checker or its build system.

All 56 Cobra C translation units are included: the main analyzer, generated Yacc
parsers, auxiliary checkers, JSON conversion, statement counting and sorting
examples. Original C and `.y` files are retained under `reference/upstream/` as translation
provenance and an independent differential-test reference. Production targets do
not compile or link that Cobra C. The complete pinned upstream distribution,
including its historical GUI, shell wrappers and manuals, is retained as a
reference. The `distribution` build installs command-line resources, editor
integrations, and original Cobra command names; the GUI launcher was removed.

The generated application code is Zig. Linux executables use statically linked
musl libc, including POSIX threads, regular expressions and standard I/O. macOS
executables use the operating system's `libSystem` runtime. Windows executables
use Windows system DLLs and statically linked MinGW compatibility/thread code;
their regex provider and authored OS adapters are Zig. This is not a libc-free port.

## Build and run

Use **Zig 0.17.1** from this directory:

```sh
zig build --release=safe -j1
zig build apps --release=safe -j1
zig build distribution --release=safe -j1
zig build test --release=safe -j1
zig build test-extensions --release=safe -j1
zig build test-boundaries --release=safe -j1
zig build test-modes --release=safe -j1
zig build test-tools -j1
zig build web test-web --release=safe -j1
C_BASE=reference/upstream/rules ./zig-out/bin/zibra -n -c 'm int; p' reference/upstream/src/cobra_sym.c
```

The `web` step builds the optional localhost web UI (`zibra-web`, a Zig HTTP
server plus a bundled static frontend) into its own install prefix, so a CLI-only
installation never includes it. `test-web` runs the live server against a node
test. Run `zig-out/bin/zibra-web --help` for host/port options; it finds the
engine (`zibra`) beside it.

`zig build` installs the main executable. `apps` installs the auxiliary checkers
and standalone utilities with `zibra-` names. `distribution` also installs original
Cobra executable names, `tgrep`, `flatten.sh`, `x_make`, the shared `zibra-lsp`
review server, manual pages, licenses, and the rule library under
`zig-out/share/zibra/`. Add `zig-out/bin` to `PATH` for auxiliary tools, and set
`C_BASE` to `zig-out/share/zibra/upstream/rules` for CLI rule-library queries.
Shell wrappers retain their upstream shell/tool dependencies. These additions
do not establish untested native macOS or Windows parity.

Code review now runs in editors. See [editor integration setup](integrations/README.md)
for VS Code/Cursor, Neovim, Zed, Helix, and other LSP clients. Build the shared
server with `zig build editors test-editors --release=safe -j1`. Human mode keeps
one prioritized batch of at most ten findings until fixed; agentic mode exposes
all detected findings in the reviewed documents. Memory issues come first,
followed by assertions, loop bounds, explicitness, and other checks.

The original geometric Zibra logo is available as [PNG](assets/zibra.png) and
[SVG](assets/zibra.svg), with a right-facing zebra and the Zig-inspired orange,
charcoal and cream palette. The SVG redraw uses editable paths and outlined
lettering. Alternate logo drafts have been removed.

The [Tiger Style ruleset](TIGER_STYLE.md) applies to implementation work, including
the translated engine. Run its C/C++ review patterns with
`zig-out/bin/zibra -n -f reference/rules/main/tiger_style.zibra file.c`.
These checks assist review; full Tiger Style conformance remains unfinished.

Zibra's own rulesets use the `.zibra` extension (`reference/rules/main/tiger_style.zibra`,
`reference/rules/tiger/*.zibra`, and the editor server's language scripts). The
pinned Cobra rules kept for provenance and reference parity stay `.cobra` under
`reference/upstream/rules/`. The resolver accepts both: a `-f` target that already ends in
`.zibra`, `.cobra` or `.def` is used as written, and anything else gets `.cobra`
appended exactly as before.

The translated engine also carries opt-in Zibra extensions that the pinned Cobra
lacks, applied by `tools/extend.zig` and off unless a rule script enables them.
`ticks on` makes a lone tick an operator token, so Rust lifetimes and labels and
Ada attributes lex correctly; `ticks off` restores Cobra's reading. A script
without the command runs exactly as under the pinned Cobra. The extension
expectations are checked by `zig build test-extensions`. See
[PROVENANCE.md](PROVENANCE.md) for the exact scope and the regeneration flow.

`test` builds the original C reference
executables and compares their exit status, standard output and standard error
with Zibra. A Zig `execve` launcher supplies identical `argv[0]` to both programs
because Cobra uses that value for dispatch and allocation accounting. It also
checks and applies the same permitted single-CPU affinity to both processes,
retaining `-N2` where requested. Status,
standard output and standard error are then compared byte for byte, with no
normalization of finding order, whitespace, numeric values or failure statuses.
Core authored tests are Zig; editor transport and protocol tests use Node.js.
`test` includes executable comparisons, forced worker
assignments, translation-tool unit tests, and executed C-to-Zig translation
regressions. The translation tools, the application and the differential tests all
build with the same Zig 0.17 toolchain; there is no second compiler to install.
Test executions are rerun on every invocation.

The original accepted differential checkpoint is recorded in
`docs/evidence/validation.md`; later signed-byte and boundary coverage is recorded in
`docs/evidence/char-validation.md`. The focused `test-boundaries` step runs 203
additional whole-application comparisons without rebuilding the auxiliary tools.
Cobra can reorder findings with unrestricted scheduling, and can lose all tokens
when worker 0 receives no files. Diagnostic builds recorded successful thread
creation and joins during these failures; the defect is in upstream token-list
merging. Production code retains that behavior. The default suite compares raw
outputs under the controlled CPU environment and separately forces four work
assignments, including both successful finding orders and worker-0-empty failure.
Unrestricted failure captures remain in `docs/evidence/strict-n2-failure/` and the
`repeat-*` records. This establishes tested observations under specified conditions,
not equivalence under every possible scheduler trace.

Executed whole-application differential testing is available for **x86_64 Linux
musl**. All 27 tools and 27 original C references also cross-build for **x86_64
macOS** and **aarch64 macOS**, using separate official target translations. Their
actual function bodies, ABI repairs and imported system symbols are audited.
Native macOS differential execution has not been performed. All 27 Windows tools
and C references also cross-build with separate target translations, along with
native test executables. Host-executed Windows ABI/regex repair tests pass; native
Windows execution remains pending because Wine cannot start in the sandbox.
See [PLATFORMS.md](PLATFORMS.md) for commands and exact verification scope.
macOS artifacts are individual
command-line executables linked to the operating system's `libSystem`, rather than
fully static executables.

The Linux binary has no dynamic-library loader dependency. The engine no longer
displays graphs externally, so it does not invoke Graphviz `dot`. Preprocessing
(`-cpp`), terminal controls, recursive file discovery and explicit rule-program
shell commands retain Cobra's external program dependencies, including `gcc`,
`stty`, `find` and a shell. Ordinary `-n` tokenization and queries need no
C compiler at runtime. Rules remain files under `reference/upstream/rules`; set `C_BASE` to
that directory when moving the tool.

## Regeneration

The official **translate-c 2.0.1 package** and Aro are pinned under
`tooling/packages/`. Their revisions are recorded in `docs/evidence/`. The package's Aro
dependency is changed to a local relative path, so the translator build is offline.

translate-c does not translate C goto statements directly. Authored Zig tools:

1. Preprocess the original C for the requested target with the pinned Zig 0.17 C
   compiler and headers, using C99, `-O2`, `-UNDEBUG` and `-DYY_NO_INPUT`.
   Reference executables use the same effective flags; `rand.c` also needs
   `-ffreestanding` for its original `void main` signature.
2. Replace goto edges and labels with temporary marker calls while respecting
   comments, strings, token boundaries and conditional-expression colons.
3. Run the official translate-c package for types, expressions and function bodies.
4. Parse the translated Zig AST and lower marked statement control flow to a
   function-local program-counter state machine. Locals get distinct names and
   initialization remains at its original execution point.
5. Apply count-checked Zig fixes for C string decay in conditional/variadic expressions,
   integer conversions, signed-byte input/hash promotions, an allocator sentinel comparison, shared tentative globals
   and recognition of the renamed main executable. A narrow `find_stats` adjustment
   preserves an upstream null-dereference crash instead of introducing a Zig panic.
6. Remove the external graph display (`tools/graph.zig`): the engine keeps graph
   computation (nodes, edges, cyclomatic complexity, DOT file writes) but no
   longer shells out to `dot` or `window.tcl`.
7. Apply the opt-in Zibra extensions (`tools/extend.zig`), off unless a rule
   script enables them, as the last stage of each unit.
8. Reject function-body demotions or leftover goto markers.

This is source translation, not a wrapper around a hidden Cobra executable.
The control-flow pass remains experimental; successful translation does not prove
equivalence.

```sh
cd tooling/packages/translate-c
zig build --release=safe -j1
cd ../../..
zig build-exe tools/regenerate.zig -femit-bin=tooling/regenerate
./tooling/regenerate /path/to/zig-0.17 \
  ./tooling/packages/translate-c/zig-out/bin/translate-c /path/to/zig-0.17/lib
```

An optional final argument selects `x86_64-macos`, `aarch64-macos` or
`x86_64-windows-gnu`; their outputs
are kept separately under `reference/generated/targets/`. Darwin repair tests are part of
`test-tools` and `test`. These host-executed regressions currently require x86_64
Linux with glibc, Clang, GNU `objcopy`, `llvm-objcopy` and `llvm-nm`, in addition to
the pinned Zig distribution. Windows regex regeneration is a separate four-unit
step documented in `PLATFORMS.md`. The
installed application binaries do not depend on these development tools.

The AST development tools use the Zig 0.17 standard library API, as do the
generated application and the differential suite: one compiler covers regeneration
and every test layer. Running the binaries requires no compiler at all.

## Validation limits

The Zig differential suite covers token queries, expressions, JSON, multiple files,
worker assignments, upstream parser/interpreter programs, CLI errors, configured
memory rejection, auxiliary checkers, and standalone utilities. It includes actual
taint propagation with the bundled configuration, graph construction, identifier
and function extraction, positive string substitution, JUnit/SARIF conversion,
statement-count assertion boundaries, stdin streaming, command sessions and `-cpp`.
The additional boundary cases exercise missing CLI values, zero divisors,
short-circuit evaluation, negative shifts/remainders, float rounding, recursive
functions, array deletion, string/list operations, language-specific tokenization,
Python EOF pushback, 8,192-byte read-buffer edges, high bytes, file lists and paths
containing spaces, signed-byte diagnostics and typedef nesting limits. Successful cases require positive results; error cases require
their expected diagnostics and termination, in addition to raw C/Zig equality.
`zig build test-modes --release=safe` adds 26 strict comparisons for case folding,
grep exits, output modes, script parameter substitution, bounded stdin streams,
cross-file patterns, JSON seed import, preprocessing options and recursive
discovery. Each also has a concrete result oracle;
the input fixtures are verified unchanged. See
[`docs/evidence/mode-validation.md`](docs/evidence/mode-validation.md).
`zig build test-numeric --release=safe` runs 63 strict comparisons with explicit
outcome oracles for numeric conversion/formatting, shifts, remainder, array
overflow, interpreter state, strings, regex operations and 96 generated integer
expressions. The numeric repair
record, raw pre-repair differences and compiler/runtime scope are documented in
[`docs/evidence/numeric-validation.md`](docs/evidence/numeric-validation.md).
The real random-generator CLI is compared at three fixed clock values over
36 count/modulus combinations and an output-failure path, including its original
exit statuses. Clock replacement exists only in the test binaries.

Executed translation fixtures cover forward/backward goto, nested loops,
continue/break, switch fallthrough, shadowed locals, static locals, jumps across
initialization, and actual quicksort boundaries. `tools/coverage.zig` uses Clang
only to audit the regenerated preprocessed C AST against actual Zig function
bodies. Additional executed fixtures compare all 256 lexer bytes, EOF/read errors,
and 4,608 rows of unchanged upstream hash functions across byte and length
boundaries. Parser-diagnostic and typedef-depth fixtures check another 256 and
1,025 observations with independent expected values.
Three numeric fixtures add 170 scalar conversions, 1,024 operator rows and 88
steps through the unchanged array-update function. Each also executes a negative
control that must fail without the corresponding repair.
`docs/evidence/function-coverage.tsv` lists the body matches. Ordinary builds and
the default test suite do not require this additional audit tool.

Adversarial corpora, fuzzing, terminal-emulator tests, broader external-command rules,
native macOS/Windows runs and broader differential cases remain necessary before
publication as a production replacement. Consult the actual `docs/evidence/` logs for
pass/fail status; the existence of a test is not evidence that it passed.

The [2026-11-08 parity and Tiger Style review](docs/evidence/parity-style-review-2026-11-08.md)
records the checked compatibility scope, remaining platform/distribution gaps,
and measured style violations in authored code.

## Licensing

Original Zibra code, tests, tools, build configuration and documentation are
licensed under [Apache-2.0](LICENSE-APACHE). Cobra-derived code retains the
original redistribution conditions in [LICENSE](LICENSE). Other third-party
components retain their own licenses, including the copied translate-c helpers
and musl/TRE code. [LICENSING.md](LICENSING.md) defines these boundaries.

Inherited Cobra output strings and the version banner remain for compatibility.
Zibra is an independent derivative, not an upstream-endorsed release.
[PROVENANCE.md](PROVENANCE.md) identifies source revisions, generated-parser
notices, runtime dependencies and translation repairs. Include `LICENSE`,
`LICENSE-APACHE`, `LICENSING.md` and `LICENSES/` with binary distributions.
