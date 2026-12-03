![Zibra](assets/zibra.svg)

# Zibra

An interactive static source-code analyzer, written from scratch in Zig.

[![CI](https://github.com/Reserve-Bank-Innovation-Hub/Zibra/actions/workflows/ci.yml/badge.svg)](https://github.com/Reserve-Bank-Innovation-Hub/Zibra/actions/workflows/ci.yml)
[![License](https://img.shields.io/badge/license-Apache--2.0-blue.svg)](LICENSE-APACHE)
![Zig](https://img.shields.io/badge/zig-0.17.1-f7a41d.svg)
![Platforms](https://img.shields.io/badge/platforms-linux%20%7C%20macos%20%7C%20windows-lightgrey.svg)

Zibra is a Zig implementation of Cobra. Cobra is an interactive static analyzer
for large codebases. It reads source as a token stream and needs no compiler
front end. It handles C, C++, Java, Python, Ada and other C-like languages.
It answers structural questions about that token stream. Examples are where a
name is declared, how a value reaches a sink, and which functions are too large.

The engine is a byte-compatible reimplementation of Cobra 5.4. The upstream
revision is `eebff89`. The command line, the rule scripts, the diagnostics and
the exit statuses are the same. Every test run compares the pinned C build with
the Zig build. No C source is compiled into a Zibra binary. The C tree stays in
`reference/upstream/` and is the oracle.

## Supported languages

Zibra ships one descriptor for each language below. A descriptor sets the
keywords, the comment and string syntax, the preprocessor directives and the
rule set that applies.

| Language | Extensions | Advisory |
|---|---|---|
| C | `.c`, `.h` | Manual memory management. |
| C++ | `.cpp`, `.cc`, `.cxx`, `.hpp`, `.hh`, `.hxx`, `.c++`, `.h++`, `.cu`, `.cuh` | Manual memory management. |
| Objective-C | `.m`, `.mm` | Manual retain and release. |
| Ada | `.ada`, `.ads`, `.adb` | No preprocessor, strong types. |
| Java | `.java` | Managed memory. |
| Python | `.py`, `.pyi`, `.pyw` | Dynamic typing, no preprocessor. |
| Rust | `.rs` | Ownership checks and unsafe blocks. |
| Go | `.go` | Garbage collected, goroutines. |
| Zig | `.zig` | Explicit allocators, no preprocessor. |
| Odin | `.odin` | Manual memory with a context. |
| D | `.d`, `.di` | Optional garbage collector. |
| C# | `.cs` | Managed runtime. |
| Kotlin | `.kt`, `.kts` | JVM runtime. |
| Swift | `.swift` | Automatic reference counting. |
| JavaScript | `.js`, `.mjs`, `.cjs`, `.jsx` | Garbage collected, dynamic typing. |
| TypeScript | `.ts`, `.mts`, `.cts`, `.tsx` | Types are erased at run time. |
| Haskell | `.hs`, `.lhs` | Lazy, layout-sensitive, no preprocessor. |
| Cython | `.pyx`, `.pxd`, `.pxi` | Python superset with C pointers and a GIL. |
| JSON | `.json` | Data only, so code rules do not apply. |
| Plain text | `.txt`, `.text` | No keywords, comments or literals. |

The language comes from `-L <name>`, from the file extension, or from a flag
such as `-C++`, `-Java`, `-Python` or `-Ada`.

### Rule sets follow the file extension

`-f main/tiger_style.zibra` names the C-family set, and Zibra now picks the
variant for the language of the first source file. A `.rs` file runs
`tiger/tiger_style_rust.zibra`, a `.py` file runs the Python set, and a `.c`
file keeps the C patterns. The table lives in `src/driver/rulesets.zig` and
lists every language and extension the registry knows. `-v` prints the selected
file.

`-L <language>` also selects that language's keywords and syntax. Cobra has a
token map only for these languages:

- C, C++ and Objective-C.
- Java and Ada.
- Python.
- HTML and plain text.

The other descriptors, such as Rust, Go and Zig, are Zibra's own. For those,
`-L rust` reads the Rust descriptor instead of forwarding a flag the engine
does not have. A run without `-L` keeps the default C token map.

### Caveats

- **Rust and Ada use the tick for more than a character literal.** The pinned C
  lexer reads a lone tick as the start of a character literal, so `'a` in a
  Rust lifetime becomes a `chr` token. The `ticks on` extension makes a lone
  tick an operator token instead. That reads Rust lifetimes and labels, and Ada
  attributes, as tokens.
- **Objective-C.** The `.mm` extension selects the C++ variant. A `.h` file
  belongs to C, because the extension table gives `.h` to C.
- **Python has no braces.** The lexer reports the indentation of the next line,
  so a rule that matches a block must match that report.
- **Most languages have no C preprocessor.** That covers Ada, Python, Zig, Odin,
  D, C#, Kotlin, Swift, JavaScript and TypeScript. Preprocessing rules are
  reported as not applicable.
- **Go has a garbage collector and goroutines.** Go frees heap memory by
  itself. The set covers loops, goroutines and panics. It does not ask about
  allocation lifetime.
- **Kotlin and C# run on a managed runtime.** The sets cover loop bounds, the
  not-null assertion, `async void`, locks and `GC.Collect`. They do not ask
  about allocation lifetime.
- **Haskell is lazy and uses layout.** The set asks about partial functions,
  `fromJust`, `error` and the unsafe escapes. A token analyzer cannot prove
  that a function is total.
- **Cython adds C pointers to Python.** The set asks about C allocation, the
  GIL boundary and reference counts. It cannot prove that every error path
  decrements a reference.
- **JSON and plain text accept any file.** No code rule applies to them. Plain
  text treats every word as an identifier and every punctuation mark as an
  operator.
- **An advisory is reported, never applied.** The table above summarizes the
  advisory of each descriptor. Zibra prints it and does not change a rule
  because of it.

## Why use Zibra?

Zibra is for teams that have a codebase worth improving and no realistic path
to replacing it.

1. **You have an existing codebase that needs refactoring or improvement.**
   Millions of lines already ship, and their structure has drifted. Functions
   are too large to touch. Allocation rules are unwritten. Control flow has
   outgrown review.
2. **A rewrite in Rust, Bend or another new language is not available.** The
   usual reasons are budget and people. No unlimited token budget exists for a
   decade of accumulated code. The team is trained on a traditional language
   and knows this codebase, and a rewrite would be their first large project in
   the new language.
3. **Tests alone do not close the gap.** Unit and integration tests check only
   the behavior you thought of. An agent that writes them can invent the
   assertion that passes. A rewrite or a formal proof is either impossible for
   the organization or too slow for the schedule.

Zibra is the middle ground. It reads source as tokens and does not build it.
Structural questions come back in seconds for a tree that a compiler takes
minutes to build. That is much faster than compiling the program in a new
language. It does not require the program to compile at all.

The speed matters for agents. Run Zibra on every commit and feed the findings
back. The loop then tightens. A long function gets split. An allocation moves
into initialization. An unbounded loop gets its bound stated.

The agent climbs the code-quality benchmark commit by commit. People who review
the same commits can read the findings.

## Highlights

- **Source-level queries.** `zibra -n -c 'm int; p' src/main.c` builds the token
  stream and runs a query over it. No compiler, build system or includes.
- **Rule libraries.** `.cobra` and `.zibra` rule scripts select matches, walk
  expressions, follow call-graph edges and print reports.
- **Deterministic parallelism.** Workers tokenize files at the same time. They
  merge results in submission order, so the scheduler does not decide the
  output order.
- **Bounded memory.** A fixed arena is reserved at startup. Every buffer, pool
  and table is sized from it. The hot path never allocates. Exhaustion is a
  diagnostic abort, not growth.
- **One static binary for each platform.** Linux binaries are static musl and
  need no dynamic loader. The macOS and Windows binaries need only the system runtime.
- **Tiger Style.** The engine follows [Tiger Style](TIGER_STYLE.md). Functions
  are small, bounds are explicit and every boundary asserts its input. The
  tree has no recursion, and no allocation after initialization.

## Roadmap

Shipped in `v0.1.0`:

- [X] A byte-compatible Cobra 5.4 engine in Zig. It covers the lexer, the
      parser, the evaluator, rule scripting and the JSON, SARIF and JUnit
      output modes.
- [X] The full auxiliary set: `abstract`, `binop`, `cfg`, `cwe`, `deref`,
      `duplicates`, `find_stats`, `find_taint`, `flatten`, `float`,
      `ident_check`, `ident_length`, `ifelseif`, `igrep`, `lf`, `misra2004`,
      `nomacros`, `nr_cases`, `rule23_rule31`, `scope_check`, `switch_default`,
      plus `json_convert` and `stmnt_per_line`.
- [X] A differential suite. It compares exit status, standard output and
      standard error byte for byte with the pinned C build. It also forces
      worker assignments.
- [X] A replay oracle. The translation tools must regenerate
      `reference/generated/` exactly, on four targets.
- [X] A Tiger Style gate that runs Zibra on Zibra's own sources. It is called
      `zig build style-gate` and fails when a count passes the recorded
      baseline.
- [X] A language server and editor packages. The editors are VS Code, Cursor,
      Neovim, Zed, Helix and the agent harnesses.
- [X] A static musl Linux binary and cross-built macOS and Windows binaries.
      CI and tagged releases carry `SHA256SUMS`.

Next, in deterministic order. Anything that tokens or the module graph can
decide should never need a model:

- [ ] Widen the rule set from Tiger Style to other published principles.
- [ ] **SOLID.** Single-responsibility proxies: file and type size, and the
      public surface of a module. Open/closed: a case table where a dispatcher
      would otherwise grow an `if` chain. Dependency inversion: layering rules,
      such as "nothing under `src/lang/` imports `src/build/`". Interface
      segregation: a small and explicit public surface.
- [ ] **Clean Code.** Parameter counts, boolean flag arguments, nesting depth,
      comment-to-code ratio, repeated call sequences, and names that abbreviate
      other names.
- [ ] **Naming tables.** Case and length of identifiers. Unit suffixes on
      constants, such as `_bytes`, `_ms` and `_max`. One name for each concept
      across the tree.
- [ ] **Codebase structure.** Every module opens with the reason it exists. One
      concept in each file. A type is declared once. Process spawning and
      allocation stay inside named seams.
- [ ] Expose the security rule libraries that already ship (`cwe`, `cert_c`,
      `misra`, `jpl`) through the same gate. One command could then run a
      selected rule set over the tree and compare the result with a baseline.
- [ ] Record the per-rule counts over time, so a trend is visible and not only
      one number.

Later, the semantic engine. Some rules are real but not greppable. Examples are
a variable called `tmp2`, a constructor placed after the methods, and a helper
that duplicates another module. Token patterns cannot see them. A hand-written
heuristic becomes noise quickly.

- [ ] A second analysis engine for fuzzy rules. It uses small pinned NLP models,
      which are BERT-family sentence embeddings.
- [ ] **Naming conventions.** Do identifiers follow the vocabulary of the
      module? Does a function name describe what the body does?
- [ ] **Code placement.** Does member order follow the convention of the
      project? Are declarations near first use? Do related blocks stay
      together?
- [ ] **Semantic duplication.** Two modules answer the same question.
- [ ] Keep the semantic engine reproducible although the model is not. Pin the
      model revision, hash the inputs and cache the outputs as a checked-in
      fixture. Use quantized integer scores. Require human sign-off before a
      finding becomes a rule. The engine proposes, and it does not gate.
- [ ] Measure it. Report precision and recall on a labelled sample from this
      repository's history, so "the model agrees with us" becomes a number.

## Installation

Download an archive from the
[releases page](https://github.com/Reserve-Bank-Innovation-Hub/Zibra/releases).
A Linux or macOS archive holds these items:

- The `bin/zibra` binary and the auxiliary checkers under `bin/zibra-*`.
- The language server.
- The rule library under `share/zibra/`.
- The license files.

The Windows archive holds the engine and the language server. The auxiliary
checkers do not cross-compile for Windows yet.

```sh
curl -LO https://github.com/Reserve-Bank-Innovation-Hub/Zibra/releases/latest/download/zibra-x86_64-linux-musl.tar.gz
tar xzf zibra-x86_64-linux-musl.tar.gz
export PATH="$PWD/zibra-x86_64-linux-musl/bin:$PATH"
export C_BASE="$PWD/zibra-x86_64-linux-musl/share/zibra/upstream/rules"
```

`C_BASE` points at the rule library. You need it only for rules that you name
instead of giving as a path.

## Container

The image `ghcr.io/reserve-bank-innovation-hub/zibra` is built on alpine and
carries the analyzer, the auxiliary checkers, the language server and the MCP
server as stripped static binaries. The web UI is an optional build argument,
`--build-arg WITH_WEB=1`. The first argument selects a mode.

| Task | Command |
|---|---|
| Analyze the working tree | `docker run --rm -v "$PWD:/work" -w /work ghcr.io/reserve-bank-innovation-hub/zibra -n -c 'm int; p' src/main.c` |
| Language server over stdio | `docker run -i --rm -v "$PWD:/work" -w /work ghcr.io/reserve-bank-innovation-hub/zibra lsp --stdio` |
| MCP server over stdio | `docker run -i --rm ghcr.io/reserve-bank-innovation-hub/zibra mcp` |
| Web UI on port 8080 (needs `WITH_WEB=1`) | `docker run --rm -p 8080:8080 ghcr.io/reserve-bank-innovation-hub/zibra web` |
| Shell in the image | `docker run --rm -it ghcr.io/reserve-bank-innovation-hub/zibra shell` |

`docker compose` starts the same image for local work. The file
`docker-compose.yml` mounts the repository at `/work` and exposes the web UI on
port 8080. Use `docker compose run --rm zibra -n src/main.c` for a single query.

The image sets three variables. `C_BASE` points at the rule library, so a rule
can be named instead of given as a path. `ZIBRA_ENGINE` is the analyzer that the
language server, the MCP server and the web UI call. `ZIBRA_PORT` selects the
port for the web UI.

The `Container` workflow publishes the images. The tags are `latest` for
`main`, the release version for a `v*` tag, and `sha-<commit>` for every build.

### Target a language version

Zibra targets Zig 0.17. The build stops with one message on any other Zig
release. The analyzer also reads older releases of a language when the selector
names one release as one string:

```sh
zibra -L java17 -n -tok src/Main.java       # Java 17 keywords
zibra -L java@17 -n -tok src/Main.java      # the same selector
zibra -L python2.7 -n -tok old.py           # Python 2.7 keywords
zibra -L zig0.13 -n -tok old.zig            # Zig 0.13 keywords
zibra -L zig0.17 -n -tok new.zig            # Zig 0.17 keywords
```

The version is part of the selector, so `zig0.17` is one name for one keyword
list. Keyword lists repeat across releases on purpose: a release can add or
drop a word, and each release keeps its own table. `-L zig0.13` reads `async`
as a keyword, and `-L zig0.17` reads it as an identifier. A selector also
replaces the table for a language that has an engine token map, so
`-L python2.7` reads `print` as a keyword and `-L python3.14` does not. The
descriptor still supplies the syntax.

A release is available only when its table was checked against the official
reference. A release that is listed but not checked stops the run with a clear
message instead of a guessed table. [docs/keywords.md](docs/keywords.md) lists
the verified releases, the recorded ones and their sources.

### NASA's Power of 10

`reference/rules/p10/p10.zibra` checks the ten rules of Holzmann's Power of 10
against C and C++. It reports what tokens can decide:

- Reports `goto`, `setjmp`, `longjmp` and direct recursion.
- Reports unbounded loops, and `for` loops with no comparison or no step.
- Reports allocation sites, function length, and assertion presence.
- Reports preprocessor use, token pasting, dereference chains and function
  pointers.
- Reports single letter globals, dropped return values, unchecked pointer
  parameters, typedef-hidden pointers and three-level dereference chains.

```sh
zibra -n -f p10/p10.zibra src/*.c
```

It does not claim what needs a call graph, a scope model or a compiler. That
list covers indirect recursion, loop bound proofs, statement layout, scope,
return-value checks and warnings. A finding is a review candidate, not a
conformance result. [docs/tiger-coverage.md](docs/tiger-coverage.md) records
the full mapping.

### Install the hook

Have your agent read [integrations/hooks/AGENTS.md](integrations/hooks/AGENTS.md)
and then do what that file says. The short version:

```sh
zibra_hook.sh --install
```

The installer copies the hook into `.git/hooks`. Before each commit, the hook
runs Zibra on the changed files of the supported languages. It reports the
findings and lets the commit pass. Add `--strict` to block a commit on a
finding.

The hook reads the rule set from the file extension. A `.c` change runs the C
set. A `.rs` change runs the Rust set. A `.py` change runs the Python set.
Files with no Tiger Style set are skipped. See
[integrations/hooks/README.md](integrations/hooks/README.md) for the table and
for the JSON form an agent hook can call.

## Quick start

Read a token stream or query it:

```sh
zibra -tok src/main.c                      # the token stream, with line numbers
zibra -n -c 'm int; p' src/main.c          # every `int` token, with context
zibra -n -pe 'int' -json src/main.c        # pattern matches as JSON
```

Apply a rule file from the library (`C_BASE`) or by path:

```sh
zibra -n -f main/basic.cobra src/*.c
zibra -n -f reference/rules/main/tiger_style.zibra src/main.c
```

Without `-c` or `-f` the tool reads query commands from standard input. The
editor integration drives it this way:

```sh
printf 'm int; p\n' | zibra -n src/main.c
```

Use `-N<n>` to set the worker count. Use `-v` to print configuration, heap and
timing detail. Repeat `-v` for more detail.

## Building from source

Zibra builds with **Zig 0.17.1**. There is no other build dependency.

```sh
zig build --release=safe -j1                     # zig-out/bin/zibra
zig build apps --release=safe -j1                # zig-out/bin/zibra-*
zig build distribution --release=safe -j1        # original names, rules, man pages
```

The `apps` step builds the auxiliary checkers. The set includes `abstract`,
`cfg`, `cwe`, `duplicates`, `find_taint`, `scope_check`, `lf` and `igrep`. It
also builds the utilities `json_convert` and `stmnt_per_line`.

The `distribution` step also installs the upstream executable names, `tgrep`,
`x_make`, `flatten.sh`, the language server `zibra-lsp` and the rule library
under `zig-out/share/zibra/`.

A C compiler is necessary only for the `-cpp` preprocessing mode at run time.
The default tokenizer path never starts one.

## Testing

```sh
zig build test --release=safe -j1            # differential suite against the C build
zig build test-boundaries --release=safe -j1 # CLI and numeric edge cases
zig build test-modes --release=safe -j1      # output modes, grep, JSON, preprocessing
zig build test-numeric --release=safe -j1    # conversions, shifts, remainder, strings
zig build test-extensions --release=safe -j1 # opt-in `.zibra` extensions
zig build test-tools --release=safe -j1      # translation and repair tools
zig build test-replay --release=safe -j1     # regenerated sources match the tree
zig build test-src --release=safe -j1        # authored unit tests
zig build test-editors --release=safe -j1    # editor transport and protocol
zig build test-web --release=safe -j1        # local web UI
```

The differential step compiles the pinned C sources with the same Zig
toolchain. It compares exit status, standard output and standard error byte for
byte. The comparison also forces worker assignments. It normalizes nothing:
not finding order, not whitespace and not numeric values.

The `test-replay` step re-runs the translation tools. Their output must match
`reference/generated/` on four targets, so the oracle in the tree cannot drift.
Its inputs are checked in under `intermediate/`.

Tests that run the C reference need an x86_64 Linux host. Building for another
target does not.

## Platform support

| Target | Builds | Test suite run | Notes |
|---|---|---|---|
| `x86_64-linux-musl` | yes | yes | static binary, no dynamic loader |
| `x86_64-macos` | yes | no | links against `libSystem` |
| `aarch64-macos` | yes | no | links against `libSystem` |
| `x86_64-windows-gnu` | yes | no | static MinGW runtime, Zig OS adapters |

Only the Linux target runs the differential suite. The macOS and Windows
artifacts are cross-compiled and audited. Native runs on those hosts are not
part of this repository's evidence. See [PLATFORMS.md](PLATFORMS.md).

## Repository layout

| Path | Contents |
|---|---|
| `main.zig` | entry point: argument handling, dispatch, one call into the engine |
| `src/` | the hand-written engine: lexer, parser, evaluator, checkers, platform seams |
| `src/apps/` | the auxiliary checkers and utilities |
| `src/build/` | build logic, one module for each concern |
| `tools/` | translation, replay, repair and audit tools |
| `reference/upstream/` | pinned Cobra C sources, rules and documentation, unchanged |
| `reference/generated/` | translated tree that is the replay oracle |
| `docs/` | design notes, per-checker evidence and measurements |
| `integrations/` | editor and agent integrations |

## Documentation

| Document | Contents |
|---|---|
| [TIGER_STYLE.md](TIGER_STYLE.md) | The rules the implementation follows. |
| [PLATFORMS.md](PLATFORMS.md) | Build commands for each target, and verification scope. |
| [PROVENANCE.md](PROVENANCE.md) | Upstream revisions, translation stages and repairs. |
| [docs/apps.md](docs/apps.md) | The checker table and its differential evidence. |
| [docs/evidence/](docs/evidence/) | Measurement records, one file for each run. |
| [integrations/README.md](integrations/README.md) | Editor setup. |
| `reference/rules/main/tiger_zig.zibra` | The rule set Zibra runs on its own sources. |

## Contributing

Read [AGENTS.md](AGENTS.md) and [TIGER_STYLE.md](TIGER_STYLE.md) before you
change code. The pinned C sources define the behavior. A change is correct when
the differential suite agrees with them. The comparison must be byte-identical
and not approximate.

```sh
zig build test --release=safe -j1
zig build test-replay --release=safe -j1
```

Keep functions under 70 lines and lines under 100 columns. Assert your
preconditions and state your bounds. Add a test that can fail for every rule you
introduce. Never edit `reference/upstream/`.

The `zig build style-gate` step runs the Zibra binary from the same build over
`src/`, `tools/`, `web/` and `integrations/`. It uses the Zig rule set. The step
fails when a rule reports more matches than
`reference/rules/main/tiger_zig.baseline` records. Add a rule as a pattern in
the rule file. When a count must grow, regenerate the baseline on purpose:

```sh
zig build style-gate --release=safe -j1
C_BASE=reference/upstream/rules scripts/tiger_style.sh \
    zig-out/bin/zibra reference/rules/main/tiger_zig.baseline --write \
    src tools web integrations
```

The prose in this tree is checked with `nozlop` and `docs/nozlop.conf`.

## License

Original Zibra work is released under [Apache-2.0](LICENSE-APACHE).
Cobra-derived material keeps its original terms in [LICENSE](LICENSE). Bundled
third-party notices are in [LICENSES/](LICENSES). [LICENSING.md](LICENSING.md)
defines the boundaries.

Zibra is an independent derivative of Cobra. It is not an upstream-endorsed
release. Cobra was developed at NASA/JPL and cleared for public release in 2016.
