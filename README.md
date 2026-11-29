<p align="center">
  <img src="assets/zibra.svg" alt="Zibra" width="220">
</p>

<h1 align="center">Zibra</h1>

<p align="center">
  <em>An interactive static source-code analyzer, written from scratch in Zig.</em>
</p>

<p align="center">
  <a href="https://github.com/Reserve-Bank-Innovation-Hub/Zibra/actions/workflows/ci.yml"><img src="https://github.com/Reserve-Bank-Innovation-Hub/Zibra/actions/workflows/ci.yml/badge.svg" alt="CI"></a>
  <a href="LICENSE-APACHE"><img src="https://img.shields.io/badge/license-Apache--2.0-blue.svg" alt="License"></a>
  <img src="https://img.shields.io/badge/zig-0.17.1-f7a41d.svg" alt="Zig 0.17.1">
  <img src="https://img.shields.io/badge/platforms-linux%20%7C%20macos%20%7C%20windows-lightgrey.svg" alt="Platforms">
</p>

---

Zibra is a Zig implementation of [Cobra](https://github.com/nimble-code/Cobra), the
interactive static analyzer that can probe and query millions of lines of code
without a compiler front end. It tokenizes C, C++, Java, Python, Ada, and other
C-like languages, then answers structural questions about the token stream:
where a name is declared, how a value reaches a sink, which functions exceed a
complexity budget, what a control-flow graph looks like.

The engine is a byte-compatible reimplementation of Cobra 5.4 (upstream revision
`eebff89`). The command line, rule scripts, diagnostics, output formats and exit
statuses are the same, and they are checked by running the pinned C build and the
Zig build side by side on every test run. Nothing from the C sources is compiled
into a Zibra binary; the C tree lives in `reference/upstream/` as the oracle.

## Why use Zibra?

Zibra is for teams that have a codebase worth improving and no realistic path to
replacing it.

1. **You have an existing codebase that needs refactoring or improvement.**
   Millions of lines that already ship, whose structure has drifted: functions
   nobody dares touch, allocation rules no one wrote down, control flow that has
   outgrown review.
2. **Rewriting it in Rust — or Bend, or whichever language is the current
   hotness — is not on the table.** The usual reasons are budget and people:
   - There is no unlimited token budget to translate a decade of accumulated
     code, no matter how good the new language is.
   - The team is already trained on a traditional language and knows this
     codebase; the rewrite would be their first large project in a language
     none of them ship today.
3. **Neither tests nor formal methods close the gap.** Unit and integration
   tests tell you whether behaviour you thought of is preserved — and an agent
   writing them will happily invent the assertion that passes. A rewrite or a
   formal proof is either impossible for the organisation or too slow for the
   schedule.

Zibra is the middle ground. It reads source as a token stream instead of
building it, so structural questions — who calls what, what allocates, which
loop has no bound, where a 400-line function begins — come back in seconds for
a tree that takes a compiler minutes to build. That is far faster than compiling
the program in a new language, and it does not require the program to compile at
all.

The speed is the point for agents: run Zibra on every commit, feed the findings
back, and the loop tightens — a long function gets split, an allocation moves
into initialization, an unbounded loop gets its bound stated. The agent climbs
the code-quality benchmark commit by commit, and the same findings stay
readable by the people reviewing it.

## Highlights

- **Source-level queries.** `zibra -n -c 'm int; p' src/main.c` builds the token
  stream and runs a query over it; no compiler, no build system, no includes.
- **Rule libraries.** `.cobra` and `.zibra` rule scripts select matches, walk
  expressions, follow call graph edges and print reports.
- **Deterministic parallelism.** Workers tokenize files concurrently and merge
  in submission order, so the scheduler does not decide what is printed first.
- **Bounded memory.** A fixed arena is reserved at startup and every buffer,
  pool and table is sized from it; the hot path never allocates, and exhaustion
  is a diagnostic abort rather than growth.
- **One static binary per platform.** Linux binaries are static musl and need no
  dynamic loader; macOS and Windows binaries need only the system runtime.
- **Tiger Style.** The engine is held to [Tiger Style](TIGER_STYLE.md): small
  functions, explicit bounds, assertions at every boundary, no recursion, no
  allocation after initialization.

## Installation

Prebuilt archives for the supported targets are attached to
[releases](https://github.com/Reserve-Bank-Innovation-Hub/Zibra/releases). A
Linux or macOS archive contains `bin/zibra`, the auxiliary checkers under
`bin/zibra-*`, the language server, the rule library under `share/zibra/` and
the license files. The Windows archive contains the engine and the language
server only; the auxiliary checkers do not cross-compile for Windows yet.

```sh
curl -LO https://github.com/Reserve-Bank-Innovation-Hub/Zibra/releases/latest/download/zibra-x86_64-linux-musl.tar.gz
tar xzf zibra-x86_64-linux-musl.tar.gz
export PATH="$PWD/zibra-x86_64-linux-musl/bin:$PATH"
export C_BASE="$PWD/zibra-x86_64-linux-musl/share/zibra/upstream/rules"
```

`C_BASE` points at the rule library and is only needed for rules that are named
rather than given as a path.

## Quick start

Tokenize a file and query the token stream:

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

Without `-c` or `-f`, the tool reads query commands from standard input, which
is how the editor integration drives it:

```sh
printf 'm int; p\n' | zibra -n src/main.c
```

Every command accepts `-N<n>` to set the worker count; `-v` (repeatable)
prints configuration, heap and timing detail.

## Building from source

Zibra builds with **Zig 0.17.1** and has no other build dependency.

```sh
zig build --release=safe -j1                     # zig-out/bin/zibra
zig build apps --release=safe -j1                # zig-out/bin/zibra-*
zig build distribution --release=safe -j1        # original command names, rules, man pages
```

`apps` builds the auxiliary checkers (`abstract`, `cfg`, `cwe`, `duplicates`,
`find_taint`, `scope_check`, `lf`, `igrep` and the rest of the Cobra set) plus
the standalone utilities `json_convert` and `stmnt_per_line`. `distribution`
additionally installs the upstream executable names, `tgrep`, `x_make`,
`flatten.sh`, the shared language server `zibra-lsp`, and the rule library under
`zig-out/share/zibra/`.

A C compiler is needed only for the `-cpp` preprocessing mode at run time; the
default tokenizer path never invokes one.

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

The differential step compiles the pinned C sources with the same Zig toolchain
and compares exit status, standard output and standard error **byte for byte**,
under fixed worker assignments. There is no normalization of finding order,
whitespace or numeric values. The same run is repeated with forced worker
assignments to cover both successful orderings and the upstream empty-worker
failure.

`test-replay` re-runs the translation tools and requires their output to match
`reference/generated/` on four targets, so the oracle in the tree cannot drift.
Its inputs — the prepared C, the translate-c output and the retained Windows
preprocessing — are checked in under `intermediate/` for exactly this reason.

Tests that execute the C reference require an x86_64 Linux host. Building for
another target does not require one.

## Platform support

| Target | Builds | Test suite executed | Notes |
|---|---|---|---|
| `x86_64-linux-musl` | yes | yes | static binary, no dynamic loader |
| `x86_64-macos` | yes | no | links against `libSystem` |
| `aarch64-macos` | yes | no | links against `libSystem` |
| `x86_64-windows-gnu` | yes | no | static MinGW runtime, Zig-authored OS adapters |

Only the Linux target runs the differential suite; macOS and Windows are
cross-compiled and the artifacts are audited, but native runs on those hosts are
not part of this repository's evidence. See [PLATFORMS.md](PLATFORMS.md).

## Roadmap

Shipped in `v0.1.0`:

- [x] A byte-compatible Cobra 5.4 engine in Zig — lexer, parser, evaluator, rule
      scripting, JSON/SARIF/JUnit output, query commands.
- [x] The whole auxiliary set: `abstract`, `binop`, `cfg`, `cwe`, `deref`,
      `duplicates`, `find_stats`, `find_taint`, `flatten`, `float`,
      `ident_check`, `ident_length`, `ifelseif`, `igrep`, `lf`, `misra2004`,
      `nomacros`, `nr_cases`, `rule23_rule31`, `scope_check`, `switch_default`,
      plus `json_convert` and `stmnt_per_line`.
- [x] A differential suite that compares exit status, stdout and stderr byte for
      byte against the pinned C build, including forced worker assignments.
- [x] A replay oracle: the translation tools must regenerate
      `reference/generated/` exactly, on four targets.
- [x] A deterministic Tiger Style gate that runs Zibra on Zibra's own sources
      (`zig build style-gate`) and fails on a count above the recorded baseline.
- [x] A language server and editor packages for VS Code/Cursor, Neovim, Zed,
      Helix and the agent harnesses.
- [x] A static musl Linux binary, cross-built macOS (Intel and Apple silicon)
      and Windows binaries, CI, and tagged releases with `SHA256SUMS`.

Next — deterministic first. Anything that can be decided from tokens or the
module graph should never need a model:

- [ ] Widen the deterministic rule set from Tiger Style to other published
      principles:
  - [ ] **SOLID** — single-responsibility proxies (file and type size, public
        surface per module), open/closed (a case table where a dispatcher would
        otherwise grow an `if` chain), dependency inversion (layering rules such
        as "nothing under `src/lang/` may import `src/build/`"), interface
        segregation (an explicit, small public surface).
  - [ ] **Clean Code** — parameter counts, boolean flag arguments, nesting
        depth, comment-to-code ratio, repeated call sequences, and names that
        are abbreviations of abbreviations.
  - [ ] **Naming tables** — case and length of identifiers, unit suffixes on
        constants (`_bytes`, `_ms`, `_max`), one name per concept across the
        tree.
  - [ ] **Codebase structure** as rules rather than prose: every module opens
        with the reason it exists, one concept per file, a type is declared
        once, process spawning and allocation are confined to named seams.
- [ ] Expose the security rule libraries that already ship (`cwe`, `cert_c`,
      `misra`, `jpl`) through the same gate, so one command can run a selected
      ruleset over the tree and diff the result against a baseline.
- [ ] Report the per-rule counts over time, so a trend is visible instead of a
      single number.

Later — the semantic engine. Some rules are real but not greppable: a variable
called `tmp2`, a constructor placed after the methods, a helper that duplicates
what another module already does. Token patterns cannot see them, and a
hand-written heuristic becomes noise quickly.

- [ ] A second analysis engine for fuzzy rules, built on small pinned NLP models
      (BERT-family sentence embeddings), covering:
  - [ ] **Naming conventions** — do identifiers follow the domain vocabulary the
        rest of the module uses, and does a function's name describe what its
        body does.
  - [ ] **Code placement** — member ordering against the project's convention,
        declarations near their first use, related blocks kept together.
  - [ ] **Semantic duplication** — two modules whose descriptions and
        identifier sets answer the same question.
- [ ] Keep the semantic engine reproducible even though the model is not:
      pinned model revision, hashed inputs, outputs cached as a checked-in
      fixture, quantised integer scores, and a human sign-off before a finding
      becomes an enforced rule. It proposes; it does not gate.
- [ ] Measure it — precision and recall on a labelled sample taken from the
      repository's own history, so "the model agrees with us" is a number.

## Repository layout

| Path | Contents |
|---|---|
| `main.zig` | entry point: argument handling, dispatch, one call into the engine |
| `src/` | the engine, hand-written: lexer, parser, evaluator, checkers, platform seams |
| `src/apps/` | the auxiliary checkers and utilities |
| `src/build/` | build logic, one module per concern |
| `tools/` | translation, replay, repair and audit tools |
| `reference/upstream/` | pinned Cobra C sources, rules and documentation (unchanged) |
| `reference/generated/` | translated tree used as the replay oracle |
| `docs/` | design notes, per-checker evidence, measurements |
| `integrations/` | editor and agent integrations (VS Code, Neovim, Zed, Helix, …) |

## Documentation

- [TIGER_STYLE.md](TIGER_STYLE.md) — the rules the implementation is held to.
- [PLATFORMS.md](PLATFORMS.md) — per-target build commands and verification scope.
- [PROVENANCE.md](PROVENANCE.md) — upstream revisions, translation stages, repairs.
- [docs/apps.md](docs/apps.md) — the checker table and its differential evidence.
- [reference/rules/main/tiger_zig.zibra](reference/rules/main/tiger_zig.zibra) — the
  Tiger Style rule set Zibra runs on its own sources, and
  [the rule inventory](docs/evidence/soft-rule-checks-2026-11-29.md).
- [docs/evidence/](docs/evidence/) — measurement records, one file per run.
- [integrations/README.md](integrations/README.md) — editor setup.

## Contributing

Read [AGENTS.md](AGENTS.md) and [TIGER_STYLE.md](TIGER_STYLE.md) before changing
code. Behaviour is defined by the pinned C sources: a change is correct when the
differential suite agrees with them, and the comparison is expected to be
byte-identical, not approximate.

```sh
zig build test --release=safe -j1
zig build test-replay --release=safe -j1
```

Keep functions under 70 lines and lines under 100 columns, assert your
preconditions, state your bounds, and add a test that can fail for every rule
you introduce. `reference/upstream/` is never edited.

`zig build style-gate` runs the Zibra binary this build produced over
`src/`, `tools/`, `web/` and `integrations/` with the Zig rule set, and fails
when a rule reports more matches than `reference/rules/main/tiger_zig.baseline`
records. Add a rule as a pattern in the rule file; when a count legitimately
grows, regenerate the baseline deliberately:

```sh
zig build style-gate --release=safe -j1
C_BASE=reference/upstream/rules scripts/tiger_style.sh \
    zig-out/bin/zibra reference/rules/main/tiger_zig.baseline --write \
    src tools web integrations
```

## License

Original Zibra work is released under [Apache-2.0](LICENSE-APACHE).
Cobra-derived material keeps its original terms in [LICENSE](LICENSE); bundled
third-party notices are in [LICENSES/](LICENSES). [LICENSING.md](LICENSING.md)
defines the boundaries.

Zibra is an independent derivative of Cobra and is not an upstream-endorsed
release. Cobra was developed at NASA/JPL and cleared for public release in 2016.
