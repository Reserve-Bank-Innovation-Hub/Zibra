# Soft-rule checks: inventory, techniques, prototype (2026-11-29)

Scope: `TIGER_STYLE.md` at HEAD `125460f3`, the rules that are not covered by
`tools/tiger_style_scan.zig`'s numeric gate. This is an evidence record, not a
conformance claim. Every number below is a count of review candidates produced
by a deterministic command; a zero means "this heuristic found none", not
"the rule holds".

Worktree: `/home/a/.local/share/opencode/worktree/544560/rw-soft-checks`
(branch `rw-soft-checks`). Pinned `reference/**` was not modified.

## 1. Rule inventory

Classification:

- **A** — already checked by an existing tool. The tool and the exact check are
  named.
- **B** — mechanically checkable with a deterministic heuristic. "impl" means
  this change implements it in `tools/structure_scan.zig`; "proposal" means the
  check is specified here but not built in this prototype.
- **C** — only partially checkable, or needs a human/model judgement.

Several A rows are *measured but not gated*: `tools/tiger_style_scan.zig` only
exits non-zero for `unvalidated` (`tools/tiger_style_scan.zig:280`). The other
counts are printed in the `SUMMARY` row but do not fail the build.

| # | Rule (TIGER_STYLE.md) | Class | Existing check / deterministic check | Current number |
|---|---|---|---|---|
| 1 | Functions <= 70 physical lines (l.10) | A | `tiger_style_scan.zig:161` `len > 70` -> `over_len`; not gated | 12 |
| 2 | Lines <= 100 columns (l.10) | A | `tiger_style_scan.zig:164,209` -> `over_cols`, `lines_over_cols`; not gated | 46 functions / 101 lines |
| 3 | Four spaces, `snake_case`, `zig fmt` (l.11) | A/B | `tiger_style_scan.zig:163` flags uppercase *function names* only. No `zig fmt --check` step exists in `build.zig` or `src/build/*.zig` | 133 uppercase; fmt unenforced |
| 4 | Simple control flow; replace recursion (l.12-13) | B proposal | Zig call graph over `Ast` nodes: self-call and SCCs of the local call graph. The C analyzer catches direct recursion only (`TIGER_STYLE.md:54-60`) | not implemented |
| 5 | Bound loops, queues, input sizes; state exhaustion (l.13-15) | B/C | Deterministic part: flag `while (true)`, `for (0..)`, unbounded `while` without a constant/comptime bound. Exhaustion behaviour needs reading the error path | not implemented |
| 6 | Allocate during initialization (l.16-17) | B impl + A | `structure_scan.zig` `ALLOC` (growth calls outside init-like functions). Ownership/capacity rows are compile-checked by `src/owner.zig:154` via `src/types_tests.zig:175-186`; sizing by `src/owner_tests.zig:147-156` | 14 rows |
| 7 | >= 2 meaningful assertions per function (l.18-20) | A | `tiger_style_scan.zig:162` -> `low_assert`; not gated | 1392 |
| 8 | Validate external inputs with errors (l.19-20) | A | `tiger_style_scan.zig:169-183` flags public functions with parameters and no assertion; `--gate` exits 1 (`:280`). Only enforced style check | 0 (`unvalidated=0`) |
| 9 | Handle every error (l.21) | B/C | Deterministic part: list `catch {}`, `catch unreachable`, `catch \|_\|`, and discarded `!void` results. Whether handling is correct is judgement | not implemented |
| 10 | State changes centralized; helpers small (l.21-22) | B/C | `FILE_LEN` + `PUB_SURFACE` are proxies; fan-in/fan-out outliers are a proposal | 50 / 42 |
| 11 | Explain why a constraint exists (l.22) | B/C | `DOC_MISSING`, `DOC_THIN` (fixed keyword list); whether the reason is true is judgement | 13 / 79 |
| 12 | Plan memory/CPU; batch work (l.23-24) | C | No mechanical proxy that is not noise | — |
| 13 | Avoid new dependencies; Zig for core/tooling (l.24) | B proposal | Parse `build.zig`/`src/build/*.zig` `addImport`/`addCSourceFile` names; inventory `deps/`. A whitelist with a recorded baseline | not implemented |
| 14 | Preserve Cobra behaviour (l.26-38) | A/C | Differential suite (`build.zig:95-97`, `src/testing/differential.zig`), forced schedules (`build.zig:314-317`, `src/testing/schedules.zig:97-530`). Completeness is judgement | suite exists |
| 15 | Generated code not exempt; reference unchanged (l.28-33) | B/C | `tools/inventory.zig` can emit a manifest of paths and hashes; no build step runs it. Git already records the pinned tree | not wired |
| 15a | Vendored reference notices retained (l.40-44) | A | `tools/platform_notices.zig` extracts exact copyright/license comments and records header hashes | tool exists |
| 16 | Differential test for every rewritten behaviour (l.35-38) | A/C | `tools/coverage.zig` maps C functions to translated bodies; `src/testing/differential.zig`. "Every behaviour" is judgement | tool exists |
| 17 | Run C review patterns (l.46-60) | A | `zibra -n -f reference/rules/main/tiger_style.zibra file.c` (external command, not this repo's Zig tooling) | manual |
| 18 | One concept per file, <= 400 lines (l.72-76) | B/C | `FILE_LEN` (`lines > 400`) | 50 |
| 19 | Types in one root file; no second declaration (l.78-82) | B/C | `DUP_TYPE` (same top-level container name in >1 file) | 50 name groups |
| 20 | Thin entry point, one `run` (l.84-87) | B/C | `--stats` prints lines/decls/pub per file; `main.zig` = 238 lines, 22 decls, 5 pub. "Calls one run" needs a call-graph check (proposal) | informational |
| 21 | All limits in one file, unit suffix, comptime assert; knobs in one struct (l.89-94) | B proposal + A | Proposal: limit-like names (`_max`, `_min`, `_bytes`, `_ms`, `_ns`, `_count`, `_limit`) outside `src/constants.zig`; suffix check inside it; count comptime asserts. Existing: `src/config.zig` `validate()`, constants sizing tests | 70 limit-like names outside `constants.zig`; 23 pub consts / 1 comptime block in it |
| 22 | Allocation impossible after startup (l.96-101) | B impl + A | `ALLOC` candidate rows. The hard behaviour is covered by `src/static_allocator.zig` and pool tests, not by this scan | 14 rows |
| 23 | Fixed-capacity buckets beat growing structures (l.103-107) | B/C | Proposal: list `ArrayList`/`HashMap` in engine hot paths and compare with pool use. "Hot path" needs the control/data-plane map | not implemented |
| 24 | Every module opens with the reason it exists (l.109-113) | B impl | `DOC_MISSING` (no `//!`) and `DOC_THIN` (<120 chars or no fixed constraint word) | 13 / 79 |
| 25 | Companion tests beside the module (l.115-119) | B/C | Same-stem `foo_tests.zig` / `foo_test.zig` heuristic. This tree intentionally uses area tests, so the heuristic is not gateable (325/371 modules have no same-stem companion) | 325 by crude name rule |
| 26 | Tables are the interface, not conditionals (l.121-126) | B/C + A | Proposal: repeated `switch`/`if` chains over the same enum. Existing parity test: `src/lang/registry.zig:141` compares the keyword table with pinned C | not implemented |
| 27 | Adding a case must not require editing a dispatcher (l.128-131) | C | Needs review of the diff and the table shape; a diff heuristic (new enum tag + edited switch) is possible but noisy | — |
| 28 | Compile-time configuration preferred (l.133-137) | B/C | Proposal: runtime `builtin.os`/`cpu` probes and `std.process.getEnvMap` outside named seams | not implemented |
| 29 | Interfaces explicit and small (l.139-143) | B impl | `PUB_SURFACE` (`pub` top-level decls > 12), with ABI mirror/table/entry exemptions | 42 |
| 30 | One owner per resource; borrowed slice documented (l.145-148) | A partial + C | `owner.require_complete` (`src/owner.zig:154`, called at `src/types_tests.zig:176-177`) refuses to compile when a reference field has no ownership row. Documentation quality is judgement | compile-checked for `Token`/`Pattern` |
| 31 | Every function validates its own inputs (l.150-163) | A | `tiger_style_scan.zig` `unvalidated` + `--gate` | gate |
| 32 | Process spawning / I/O confined to named seams (l.165-168) | B impl + C | `SPAWN` reports non-test files using `std.process.run`, `std.process.Child`, `posix.exec*`. Network seam is a prefix proposal | 1 violation candidate (`src/mcp/engine.zig`); allowed `engine_backend.zig` exempt |
| 33 | Determinism is part of correctness (l.170-173) | A + B/C | Forced schedules (`build.zig:314`, `src/testing/schedules.zig`), ordered merge tests. Proposal: flag hash-map iteration in output paths. Proof is empirical | suite exists |
| 34 | Signal, never spin (l.175-178) | B proposal | Grep/AST for `Thread.yield`, `Thread.sleep`, timestamp polling inside loops. A raw grep currently finds no `Thread.yield`/`sleep` in `src/` | 0 raw grep hits |
| 35 | Control plane and data plane separate (l.180-187) | C | Identifying a hot loop and per-element assertions needs design knowledge; assertion-inside-loop count is a noisy proxy | — |
| 36 | Every rule has a test that can fail (l.189-193) | B meta/C | `tools/structure_scan.zig` has 18 tests, each seeding a violation and a clean case. Whether every *style* rule has such a test is not yet true | 18 tests |
| 37 | Build logic is code, one concern per file (l.195-198) | A partial + B | `src/build/apps_tests.zig:32-86` checks the checker table. `FILE_LEN`/`DOC` apply to `src/build/*.zig`; there is no build-module ownership check | 5 build modules missing `//!` |
| 38 | Historical records are append-only (l.200-204) | C | Git history and review; a file-mtime/diff check would be a policy, not a structural fact | — |

## 2. Technique survey and determinism

### 2.1 Zig AST analysis (`std.zig.Ast`)

The parser is deterministic for a fixed source and compiler revision, but the
AST API is not stable across Zig versions. During this work, `@typeInfo(E).@"enum".fields`
became `field_names`, and `std.mem.trimLeft` became `trimStart` between the
documented examples and 0.17.1. A checker must therefore record the toolchain
(`zig version`) in its evidence file. The tree pins 0.17.1.

Checks that are exact over the AST:

- import edges: token scan for `@import("...zig")`. Comments and string contents
  are tokenised away, so prose cannot create an edge. Limitation: the argument
  must be a literal; `@import(name)` and build-time `addImport` names are
  invisible.
- top-level `pub` count: exact for `simple_var_decl`/`fn_decl` roots.
- type ownership: exact for `const Name = struct/enum/union/opaque`. Aliases
  (`pub const X = Y`) and namespaces are not declarations of a new type, so they
  are correctly not counted; the check cannot tell whether two same-named types
  are the same concept or two legitimate local concepts.
- allocation calls: exact token match for method calls named `alloc`, `create`,
  `dupe`, `realloc`, etc., but only when the receiver is `x.method(`. A custom
  wrapper named `dupe` is indistinguishable from an allocator call; a
  free-function allocator passed as a value is invisible. This is why `ALLOC`
  is a candidate list, never a proof.
- process spawn: exact token/string occurrence of the named std APIs. It cannot
  see libc `system`, raw syscalls, or a helper in another package.

### 2.2 Import/module graph

The graph is built from literal local imports, resolved relative to the
importer (`../` normalised) or from the repository root (`src/...`).
`structure_scan.zig` runs an iterative colour DFS; recursion is avoided.

- Cycles: 46 back edges in the current tree. Zig permits import cycles, and
  none of the layering rules currently forbids them, so this is informational.
  A cycle is still a review candidate for "one concept per file" because it
  often means two modules answer one question.
- Layering: a fixed prefix table (`src/lang` must not import `src/build`,
  `src/core` must not import `src/mcp`/`src/build`, etc.). Current violations:
  0. This is the one structural gate that can be enabled today.
- Fan-in/fan-out: deterministic degree counts; not implemented here. A high
  fan-in module is a shared concept; a high fan-out module is a candidate for a
  missing seam. Both need a recorded baseline.
- Orphans: breadth-first reachability from entry files, `_entry.zig`,
  `_tests.zig`/`_test.zig`, `src/zibra.zig`, `src/build/*`, `src/testing/*`, and
  every `.zig` string literal in `src/build/*.zig` and `build.zig` (build
  tables name roots without `@import`). Current: 3. The build-table parsing is
  a heuristic: a path assembled at runtime is invisible.
- Test companions: `foo.zig` -> `foo_tests.zig` is trivially deterministic but
  the tree uses area test files (`src/platform/platform_tests.zig`, etc.).
  325 of 371 authored modules have no same-stem companion, so this cannot gate
  without a table of intended companions.

### 2.3 Headers and doc comments, made deterministic

`DOC_MISSING` is exact: no `//!` line in the first 128 lines. `DOC_THIN` is
deliberately crude and fixed:

1. header text < 120 characters, or
2. no word from a closed lowercase list: `must`, `never`, `cannot`, `only`,
   `bound`, `limit`, `because`, `requires`, `instead`, `avoid`, `why`, `trade`,
   `constraint`, `so that`.

It is reproducible but not semantic: a well-written header can miss every word;
a padded header can hit one. The value is that the rule "state the problem,
constraint and trade-off" gets a stable first-pass list, and a reviewer can
lower the list over time. It is not a conformance certificate.

### 2.4 Naming and limits

`tiger_style_scan.zig:163` already flags uppercase function names, but only
functions and only as a report. A complete naming check would add:

- `snake_case` for every declaration (not only functions), with a fixed
  exemption for C ABI mirrors and exported symbols (`extern`, `export`,
  `callconv(.c)`).
- unit suffixes on constants: `_bytes`, `_ms`, `_ns`, `_count`, `_max`, `_min`,
  `_limit`. Current measurement: 70 limit-like names outside
  `src/constants.zig`, 23 `pub const` declarations and one `comptime` block
  inside it. A "limit outside the limits file" list is deterministic; deciding
  whether a row is a real limit or a C-mirror constant is review.
- comptime asserts near limits: count `comptime { assert(...) }` in
  `src/constants.zig` and require at least one; relationship correctness still
  needs reading.

### 2.5 Duplication

- **Header shingles.** `structure_scan.zig` lowercases words, hashes 5-word
  windows with Wyhash (fixed seed), sorts and deduplicates them, and computes
  exact integer Jaccard. This is deterministic: no MinHash random permutations,
  no floating point. Current result: 0 pairs at >=8 shared shingles and >=50%.
  A MinHash version would be faster on a huge corpus but must pin permutations;
  random permutations make it non-reproducible.
- **Function bodies.** Proposal: normalise an `Ast` function body to a token
  stream with identifiers/literals replaced by placeholders, hash it, and report
  bodies with equal hashes and >=40 tokens. This catches copy-paste without
  pretending to understand semantics. It misses renamed control flow and near
  duplicates; a token-level Jaccard (same shingle machinery) can report those.
- **TF-IDF / cosine.** Deterministic only if the tokenizer, vocabulary, IDF
  weights and summation order are fixed. A vocabulary built by iterating a hash
  map is not ordered; sort terms or use an array. Cosine in `f64` can vary with
  summation order across platforms; quantise to integers or fix the order.
  TF-IDF can find "two files answering the same question", but a threshold on a
  continuous score produces churn at the boundary.
- **LDA / topic models** add sampling: even with a fixed seed, library version
  and iteration order change results. Use only as a one-off exploration, never
  as a gate.
- **Embeddings.** Model-version, tokenizer revision, GPU kernel and float
  summation are all nondeterministic across runs and machines. A gate is not
  defensible. The reproducible use is a *review-candidate generator*: pin model
  and revision, hash the input, cache the output as a checked-in fixture, and
  compare new candidates against the fixture with human sign-off.

### 2.6 Determinism engineering

What this prototype does:

- fixed Wyhash seeds for shingles; integer Jaccard, no floats;
- every file walked into a list, sorted by path before scanning;
- every row sorted by full text before printing; duplicate rows removed;
- hash maps only for lookup, never for output order;
- explicit caps (`files_max`, `rows_max`, `types_max`, `edges_max`,
  `doc_bytes_max`, `shingles_max`) that return an error instead of growing;
- the AST of one file at a time, with a per-file arena; only small strings and
  hashes survive into the report;
- a repeat-run test: the same tree with roots in a different order produced
  byte-identical output (SHA-256 `ba93a42e…` for both runs).

Delta gates: `--write-baseline FILE` records the current rows; `--baseline FILE
--gate` fails only on rows absent from the file. This is the same idea as the
existing `unvalidated=0` gate, generalised to checks that already have known
violations. Verified: with the full baseline the gate exits 0; deleting one
baseline line makes it exit 1 and print that row.

### 2.7 LLM as a judge

An LLM cannot be a gate: hosted models change weights and serving stacks, and
even temperature 0 is not a reproducibility contract. A defensible workflow:

1. fixed prompt template and fixed input file set; hash both;
2. pinned model identifier and revision, temperature 0, seed if offered;
3. store the exact output in an append-only evidence file with the hashes;
4. a human signs off which candidates become rules or tests;
5. the judge writes a candidate list, never a pass/fail, and is never a build
   dependency.

The deterministic replacement for most "judge" questions is a closed keyword
list, a table, or a review checklist. The judge is useful for finding new
questions, not for answering them repeatedly.

### 2.8 Testing the checks

Every implemented heuristic has a test that seeds a violation and one clean
case (18 tests). Examples: a 401-line file (`file_too_long`); a header with no
`//!`; a short header; a duplicate `Request` type; a two-node import cycle and
a DAG; a forbidden `src/lang -> src/build` edge and the reverse; a spawn call
and a struct named `Child`; an `alloc` inside `init` vs inside `process`; a
reachable vs orphan module. The parse-error row is produced by the parser
itself, and duplicate-header row emission reuses the tested
`is_duplicate_header`/`jaccard_percent` pair.

Mutation testing the checker itself was run on copies in `/tmp`:

- `file_too_long` changed to `return false;` -> the 401-line test fails
  (`TestUnexpectedResult`, exit 1).
- `forbidden_edge` changed to `return null;` -> the layering test fails
  (`TestUnexpectedResult`, exit 1).

That is the property the repository rule asks for: the check cannot silently
become a no-op while its test still passes.

## 3. Prototype

File: `tools/structure_scan.zig` (new). Build wiring: added to the
`tool_units` list in `build.zig`, so `zig build test-tools` compiles and runs
its tests. It is not a dependency of `zig build test`, and it does not replace
`style-gate`.

Commands (from the worktree root):

```sh
zig test tools/structure_scan.zig --global-cache-dir deps/cache14
zig run --global-cache-dir deps/cache14 tools/structure_scan.zig -- \
    src main.zig apps_entry.zig build.zig
zig run --global-cache-dir deps/cache14 tools/structure_scan.zig -- \
    --stats src main.zig apps_entry.zig build.zig
zig run --global-cache-dir deps/cache14 tools/structure_scan.zig -- \
    --gate src main.zig apps_entry.zig build.zig
zig run --global-cache-dir deps/cache14 tools/structure_scan.zig -- \
    --write-baseline docs/evidence/soft-rule-baseline-2026-11-29.txt \
    src main.zig apps_entry.zig build.zig
zig run --global-cache-dir deps/cache14 tools/structure_scan.zig -- \
    --gate --baseline docs/evidence/soft-rule-baseline-2026-11-29.txt \
    src main.zig apps_entry.zig build.zig
```

`--gate` currently gates `PARSE` and `LAYER` only. Both are zero today, so the
gate exits 0. The other checks already have rows and require the recorded
baseline before they can gate.

### 3.1 Checks, baselines, gate recommendation

| Check | Reads | Threshold | Rows today | Gate now? |
|---|---|---|---|---|
| `PARSE` | AST parse errors | any | 0 | yes |
| `LAYER` | import edges vs prefix table | any | 0 | yes |
| `FILE_LEN` | physical newlines | > 400 | 50 | baseline first |
| `DOC_MISSING` | first 128 lines | no `//!` | 13 | baseline first |
| `DOC_THIN` | module doc | < 120 chars or no keyword | 79 | baseline first, review quality |
| `PUB_SURFACE` | top-level `pub` | > 12, exempt ABI/table/entry | 42 | baseline first |
| `DUP_TYPE` | top-level container names | same name in >1 file | 50 | baseline first |
| `CYCLE` | local import graph | back edge | 46 | informative; baseline first |
| `SPAWN` | source text | spawn API outside seam | 1 | baseline first (real finding) |
| `ALLOC` | method-call tokens | growth call outside init | 14 | baseline first |
| `ORPHAN` | reachability from roots | unreachable | 3 | baseline first |
| `DUP_DOC` | header shingles | >=8 shared, >=50% | 0 | baseline first |

Summary output on 373 files:

```
SUMMARY files=373 file_len=50 doc_missing=13 doc_thin=79 pub_surface=42
        dup_type=50 cycles=46 layering=0 spawn=1 alloc=14 orphan=3
        dup_doc=0 parse=0
```

The existing token gate on the same roots reports:

```
SUMMARY funcs=3886 over_len=12 over_cols=46 low_assert=1392
        uppercase=133 lines_over_cols=101 unvalidated=0
```

The full row list is in `docs/evidence/soft-rule-baseline-2026-11-29.txt`.

## 4. Gap analysis (measured on this tree)

These are the concrete rows behind the summary. Lists are capped for reading;
the baseline file has every row.

**File length (>400).** 50 files. Largest: `src/testing/differential.zig`
1830, `src/mcp/engine.zig` 1147, `src/lex/lex_tests.zig` 1122,
`src/mcp/main.zig` 865, `src/eval_prog/assign.zig` 776, `src/analysis/fcg.zig`
748, `build.zig` 733, `src/apps/cwe/c119.zig` 729, `src/library/ranges.zig`
707, `src/pattern/array_store.zig` 694. Test files and generated/mirror files
are not exempted by the check; a reviewer must decide whether the 400-line
target applies to a 1830-line differential fixture.

**Top-level declaration outliers (`--stats`).** `src/parse/context.zig` 188
decls (185 pub), `src/te/abi.zig` 183 (178), `src/driver/abi.zig` 134 (130),
`src/library/abi.zig` 131 (127), `src/eval_prog/externs.zig` 122 (117). These
are C mirrors: many `pub` declarations are globals with C linkage, not an
interface a Zig caller should use. This is why `PUB_SURFACE` exempts
`abi.zig`, `externs.zig`, `state.zig`, entry files and the two table files.

**Missing module doc (`//!`).** 13: `build.zig`, `src/build/distribution.zig`,
`src/build/editors.zig`, `src/build/sources.zig`, `src/build/web.zig`,
`src/lsp/fixtures/zig.zig`, `src/lsp/main.zig`, `src/lsp/model.zig`,
`src/lsp/protocol.zig`, `src/lsp/tests.zig`, `src/testing/differential.zig`,
`src/testing/rand_reference.zig`, `src/testing/reference_trace.zig`. The five
build modules are exactly the example in TIGER_STYLE l.198, so this is a
genuine drift from the stated rule.

**Thin module doc.** 79 headers miss the fixed constraint list or are shorter
than 120 characters. This is the noisiest check; treat it as a prompt to read,
not a defect count.

**Public surface.** 42 after exemptions. Examples: `src/eval/value.zig` 59,
`src/core/core.zig` 20, `src/lsp/model.zig` 20, `src/apps/find_taint/engine.zig`
63. The rule's examples (`src/core/core.zig` with `Request`/`Response`/`handle`)
show the intended surface is much smaller than 20.

**Duplicate type names.** 50 name groups. Examples that match the rule's
wording ("a second declaration of the same concept is a defect"):
`Request` in `src/core/core.zig`, `src/mcp/engine.zig`,
`src/platform/net/http.zig`, `src/stdx/jsonrpc.zig`; `Response` in three of
those; `Config` in `src/config.zig`, `src/core/core.zig`, `src/mcp/main.zig`;
`Token` in `src/types.zig` and `src/apps/checker/token.zig` (the latter is the
same word for a different concept). Others are legitimate local records
(`Frame`, `Rule`). The check cannot distinguish them; it names the owners.

**Import cycles.** 46 back edges. Examples:
`src/core/engine_backend.zig -> src/core/core.zig -> engine_backend.zig`;
`src/compat/stdio.zig <-> src/compat/stdio_elf.zig` (also darwin/windows);
`src/eval_prog/assign.zig -> program.zig -> assign.zig`; several
`src/eval_prog/*` pairs. Zig compiles these, but each is a candidate for a
concept split or a one-way interface.

**Layering.** 0 violations of the table in `structure_scan.zig`.

**Process spawn.** Two non-test sites: `src/core/engine_backend.zig` (the named
seam, exempt) and `src/mcp/engine.zig:531` (`std.process.run`). The rule says
"exactly one file may start a process"; the MCP engine is a second. This is a
real candidate, not a false positive.

**Allocator growth outside init-like functions.** 14 rows: `main.zig`
`rewriteLanguage` 1; `src/core/core.zig` `append_diagnostics` 1,
`append_lines` 1, `append_records` 1, `handle` 2; `src/core/engine_backend.zig`
`command_script` 2; `src/eval_prog/io.zig` `gets_line` 2; `src/prim/builder.zig`
`fresh`/`new_prim`/`reuse` 1 each; `src/prim/table.zig` `remember` 2;
`src/te/syntax.zig` `add_token`/`nnode` 1 each; `src/apps/json_convert/report.zig`
`reserve` 3. `src/build/`, `src/mcp/`, `src/lsp/`, `src/testing/` and tests are
excluded as host adapters. None of these is proven to run after startup; each
needs the call-site lifetime read.

**Orphans.** 3:
`src/config.zig` (the imported file is `src/driver/config.zig`; nothing imports
the root one),
`src/platform/windows/semaphore_child.zig`,
`src/te_try.zig` (a compile probe; its own doc says the production entry is
`src/te_entry.zig`). The probe is intentional; the first two are worth a look.

**Duplicate headers.** 0 pairs at the threshold. This does not mean the headers
are original; it means no two 5-word shingle sets overlap that much.

**Constants.** `src/constants.zig` has 23 `pub const` declarations and one
`comptime` block. 70 limit-like names (`_max`, `_min`, `_bytes`, `_ms`, `_ns`,
`_count`, `_limit`) exist outside it. Many are C mirrors (`*_max` in ABI files),
but the "all limits in one file" rule is not currently checkable as a gate
without an allowlist.

**Entry point.** `main.zig` = 238 lines, 22 top-level decls, 5 `pub`. It does
contain the CLI dispatch and the `cobra_main` export; whether that is "thin"
under l.84-87 is a judgement, but the numbers are now recorded.

**Companion tests.** 325 of 371 authored modules have no same-stem
`*_tests.zig`; the tree uses area tests instead. The rule is real but the
mechanism is a table of intended companions, not a filename rule.

**Signal/spin.** A raw search for `Thread.yield` / `Thread.sleep` / timestamp
polling in `src/**/*.zig` found no `Thread.yield` or `Thread.sleep` site. The
loops were not analysed; this is only a negative grep.

## 5. What remains uncheckable, and why

These are judgement calls that a deterministic checker should not pretend to
settle:

1. **One concept.** Token/line/AST counts cannot tell whether two functions
   answer one question. Duplicate-type and duplicate-header rows are evidence,
   not a verdict.
2. **Bound correctness.** A loop can syntactically have a bound that is wrong
   or that silently truncates input; the rule explicitly says an arbitrary
   smaller limit is a compatibility change.
3. **Error handling quality.** `catch {}` is visible; whether the resulting
   state is safe is not.
4. **Allocation lifetime.** A call syntactically outside `init` may be on a
   startup path reached before the lock; a call inside `init` may still be
   reachable later through an alias. The check is a location heuristic.
5. **Control/data plane boundary.** Which loop is hot and whether an assertion
   is per-element needs profiling and design intent.
6. **"Adding a case must not require editing a dispatcher."** This is a
   property of the intended design, visible in a diff, not in one snapshot.
7. **Header truth.** The keyword list checks shape, not whether the stated
   constraint is the real one.
8. **Table completeness.** A table can be present and still miss a row; the
   check would need an independent oracle (the pinned C source, as
   `src/lang/registry.zig:141` does for keywords).
9. **Determinism itself.** A static check can find hash-map iteration and
   unordered output, but only differential execution under forced schedules
   (`src/testing/schedules.zig`) can show `-N1` and `-N16` bytes match.
10. **Historical append-only.** Policy and review; git records the change but
    cannot know whether editing an old evidence file was intended.
11. **Full conformance.** No combination of these checks is a conformance
    certificate. TIGER_STYLE.md l.60 says the same about the C analyzer.

## 6. Reproduction and state

- Patch: `/tmp/opencode/rw-soft-checks.patch`.
- New tool: `tools/structure_scan.zig` (18 tests).
- Baseline: `docs/evidence/soft-rule-baseline-2026-11-29.txt` (298 rows,
  generated with `--write-baseline`).
- Build wiring: `structure_scan` added to the `tool_units` list in `build.zig`.
  `zig build test-tools` is run separately; it also runs the existing
  translation-tool suites and may take several minutes.
- Determinism check: two runs with roots in different orders produced identical
  output (`diff` exit 0; SHA-256 `084e2a99ec28e166d3d68bf2113258951dd3f941623f6cfa7648d5882c179739`).
- Gate check: `--gate` exit 0 (PARSE/LAYER zero). Delta gate with the full
  baseline exit 0; removing one baseline row exit 1 with the row printed on
  stderr.
- Exit codes of the build runs are recorded in section 7 after the run.

## 7. Build-gate result

`zig build test-tools -j1` was run from the worktree with the new tool in the
`tool_units` list. It compiles the translation tools and their fixtures as well
as `tools/structure_scan.zig`.

- First attempt: exit **1** at `test-replay`, before the structure scan mattered,
  with `error: FileNotFound` from
  `tools/replay.zig -- x86_64-linux-musl --prepare`. The `intermediate/`
  directory is gitignored and is absent from a fresh worktree; the main
  checkout has it.
- Second attempt, with `intermediate` symlinked from the main checkout:
  exit **0**. `tools/structure_scan.zig` ran 18/18 tests (`All 18 tests passed.`)
  and the rest of `test-tools` passed, including 56/56 replay units for each
  target.
- `zig build style-gate -j1`: exit **0** (`unvalidated=0`).
- `zig build test` was not run: this change touches test wiring and a new tool,
  not product code, and the differential suite is the pre-existing gate. The
  affected gate for this change is `test-tools`, which passed.

The symlink is test-environment setup, not part of the patch.

### 7.1 Existing style gate

`zig build style-gate` (the `unvalidated` gate) was not changed; it exits 0.
The new tool was checked with the same scanner directly:

```
zig run --global-cache-dir deps/cache14 tools/tiger_style_scan.zig --     --gate tools/structure_scan.zig
SUMMARY funcs=74 over_len=0 over_cols=0 low_assert=51 uppercase=0
        lines_over_cols=0 unvalidated=0
exit 0
```

`low_assert=51` is expected: most of the 74 functions are tests and one-line
predicates. The enforced rule (`unvalidated=0`) passes, and no function exceeds
70 lines or 100 columns.

## 8. Superseded: the scanners were removed in favour of Zibra's own rules

Recorded after the fact; sections 1–7 above stay as written.

`tools/tiger_style_scan.zig` and `tools/structure_scan.zig` (and
`docs/evidence/soft-rule-baseline-2026-11-29.txt`) were deleted. `zig build
style-gate` now runs the Zibra binary the build itself produced over `src/`,
`tools/`, `web/` and `integrations/` with
`reference/rules/main/tiger_zig.zibra`, and `scripts/tiger_style.sh` fails when
a rule reports more matches than `reference/rules/main/tiger_zig.baseline`.
There is no scanner binary in the tree; the analysis is the product.

Measured on the tree at the switch (426 authored Zig files, generated trees
excluded):

| rule | matches |
|---|---|
| `Zig_Unbounded_While` (`while ( true )`) | 123 |
| `Zig_Unbounded_While_One` | 1 |
| `Zig_Allocation` (`[alloc create dupe allocPrint realloc]`) | 334 |
| `Zig_Page_Allocator` | 11 |
| `Zig_Catch_Unreachable` | 18 |
| `Zig_Catch_Empty` (`catch { }`) | 15 |

The gate takes 334 ms. Translated trees (`/generated/`, `/host-generated/`)
are excluded: a 7,000-line translated unit alone exceeds ten seconds per rule,
and the previous scanner skipped them too.

What this costs, stated plainly: the token rules cannot express line width,
identifier case, per-function assertion density or "public function validates
its inputs". Two C-ruleset patterns were tried for Zig and rejected as noise —
`fn x:@ident ( ... ) { ... :x (` reported 1,715 recursion candidates and
`fn @ident ( ... ) { ^assert* ...` 4,578 assert-free candidates, because the
greedy `.*` spans Zig's return type and every later brace. Those properties are
review items now; they are no longer counted. The last numeric measurement of
them is section 7 above (`over_len=12`, `lines_over_cols=101`,
`unvalidated=0`).
