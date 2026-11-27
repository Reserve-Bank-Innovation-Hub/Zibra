# Zibra rewrite plan, modelled on TigerBeetle

Status: **plan only — awaiting approval to start stream 1.** The paths below were
written before the restructure; §"Update 2026-11-27" maps every one onto the
current tree and records what has already landed.

## Update 2026-11-27 — paths, state, and what approval unlocks

The tree moved since this plan was written: `upstream/` → `reference/upstream/`,
`generated/` → `reference/generated/`, `tooling/` → `deps/`, `tests/` →
`src/testing/`, `runtime/` → `src/platform/`, `evidence/` → `docs/evidence/`.
The module names are unchanged, so read `token/`, `lex/`, … as `src/token/`,
`src/lex/`, … and `constants.zig` as `src/constants.zig`.

Already landed and tested (stream 0 is done):

| Piece | Where | Evidence |
|---|---|---|
| limits, with comptime relationship asserts | `src/constants.zig` | compiled into every `test-src` run |
| immutable `Config` from the command line | `src/config.zig` | 8 tests in the foundation commit |
| allocator locked after startup | `src/static_allocator.zig` | tests |
| fixed-capacity object pool | `src/memory/pool.zig` | 3 tests |
| worker pool (bounded queue, futex park, wait group, order-independent merge) | `src/workers/pool.zig` | 38 tests in `src/platform/platform_tests.zig`, 39,723 → 321,415 chunks/s at `-N1` → `-N16` |
| host-adaptive I/O (io_uring + posix fallback) and HTTP | `src/platform/{io,net}` | 38 tests; EMFILE fallback proven |
| runtime CPU probe | `src/platform/cpu.zig` | 3 tests, agrees with the compiler's host features |

Current engine shape to be replaced (measured, `tools/tiger_style_scan.zig`):

```
reference/generated/src                 funcs=1031  over_len=85   low_assert=876
src + three target trees                funcs=8230  over_len=337  low_assert=7602
```

Approving this plan authorises exactly the streams in §"Workstreams for agents",
one unit at a time, behind the existing `@export` symbol seam, with these
invariants:

- `reference/upstream/**` stays pinned and untouched — it is the parity oracle.
- `reference/generated/**` stays generated and regenerable; the generator keeps
  working as the fallback and as the replay oracle (`test-replay` 56/56 × four
  targets).
- After each stream: differential suite green, replay green, `Ir` and wall clock
  not worse; a stream that does not beat its generated unit is reverted.
- The style counts fall because the code is authored to the style, never because
  assertions were padded.

Derived from reading the TigerBeetle tree (`git clone --depth 1`,
`/tmp/opencode/tigerbeetle`) and its `docs/TIGER_STYLE.md`, plus measurements
taken on our own sources.

## Review 2026-11-27, after stream 1b — the seam works, the gate was wrong

Stream 1b replaced `cobra_list.c` (226 lines) and `cobra_match.c` (174) with
`src/pattern/{list,match}.zig` and proved the swap:

```
diff gen_list.sym new_list.sym   -> LIST_SET_IDENTICAL   (15 symbols)
diff gen_match.sym new_match.sym -> MATCH_SET_IDENTICAL  (3 symbols)
zig build --release=safe                exit 0
zig build test --summary all            124/124 steps, 31/31 tests
zig build test-src                      114/114 tests (34 new)
zig build test-replay                   56/56 on all four targets
```

Three plan corrections come out of it:

1. **Wiring needs a named module.** A relative `src/pattern/...` import breaks the
   thread-trace harness, which recompiles a copy of `main.zig` in
   `intermediate/thread-trace/`. The units are attached as one module
   (`zibra_pattern`) in `build.zig` for both the executable and the trace target.
   Every later stream must do the same and must add its module to both.
2. **Whole-program Ir against the baseline is not the gate.** The stream 1b swap
   added +141,294 Ir (+0.078 %), and the delta was shown *not* to belong to the
   units: it sits entirely in `c_lex`'s frame (normalised disassembly identical,
   0 diffs), survives deleting every assertion from both units, and scales with
   source lines (35 Ir/line), not with matches. Stream 3 reproduced the effect
   more sharply: its unit is **−8.67 % cheaper on its own symbols**
   (−2,620,461 Ir over 20,000 element operations) while the whole program on a
   corpus that never calls the unit moved **+0.246 %**, and the whole +445,228 Ir
   delta was measured inside `c_lex` — a generated unit the stream did not
   rewrite. The comparison therefore measures binary layout and inlining noise in
   neighbouring generated code, not the rewrite.

   The gate is:
   - behaviour byte-identical (differential suite, replay 56/56 × four targets) —
     non-negotiable;
   - wall clock not worse — non-negotiable;
   - **the rewritten unit's own symbols must cost strictly less** than the
     generated symbols they replace, measured inclusively on a corpus that
     exercises the unit; and
   - **the unit must be smaller or clearer per the structure rules**, not merely
     equal in cost; and
   - **cost reductions must come from the algorithm or the structure, never from
     deleting assertions.** Every function validates its own inputs at entry
     (`TIGER_STYLE.md` §Codebase structure); a stream that removes a check to
     lower Ir is rejected, and the measured cost of the checks is recorded
     instead.
   A stream that regresses its own symbols is reverted. Whole-program Ir is
   recorded in `docs/perf/results.md` as information, never as a pass/fail gate,
   and any whole-program delta is attributed to a named symbol before it is
   quoted.
3. **The salvageable drafts listed below do not exist.** `engine/list.zig` and
   `engine/match.zig` are absent from this tree and from every ref; stream 1b
   wrote both units from the C (412 and 370 lines, 1.82× / 2.13× the C, or
   1.22× / 1.55× counting code lines only). Mark that section as historical and do
   not plan around those files.

## Does this plan still follow TigerBeetle and Tiger Style?

Checked rule by rule against `TIGER_STYLE.md` and the TigerBeetle tree, after the
2026-11-27 rework:

**Held unchanged**

| Principle | Where the plan keeps it |
|---|---|
| One concept per module, small modules, companion tests | §Module tree, every `foo.zig` + `foo_tests.zig`, ≤400 lines per module |
| Types in one root file, entry in a subdirectory | `zibra.zig` root, `zibra/main.zig` entry (now `src/zibra.zig`, `main.zig`) |
| All limits in one place, knobs in one struct | `src/constants.zig` with comptime relationship asserts, `src/config.zig` |
| No allocation after startup | `src/static_allocator.zig` + pools; gate 3 asserts that growth after lock panics |
| Exhaustion is a handled error, never a crash | `pool.acquire() orelse return error.OutOf*` |
| Prose that explains *why* | rationale header in every module (stream 1a complied) |
| No goto, no recursion, ≤70-line functions, ≤100 columns, snake_case, two assertions per function on average | gate 2, measured per stream by `tools/tiger_style_scan.zig` |
| Behaviour is the contract | gate 4: the differential suite against `reference/upstream/**` |

**Weakened by the 2026-11-27 rework, and how it is repaired**

1. The 0.87× line target was withdrawn, which risks abandoning TigerBeetle's
   "the rewrite must be smaller and clearer" rule. Replacement that is measurable
   per module: **no duplicated shared declarations** (the prelude lives in exactly
   one file), **one owner per concept**, ≤400 lines per module, and ratio reported
   per module against the C function it replaces — a module above 2× must say
   which shared layer is missing rather than be accepted silently.
2. Stream 1a needed a chunked pool because `std.bit_set.Integer` is `u16`-sized.
   TigerBeetle would use a fixed array, so the plan's preference is
   `std.bit_set.Static` (fixed words, comptime size) with the chunked helper kept
   only where a capacity exceeds that array — not the other way round.

**Still missing from the plan, added here as rules**

| Principle | Rule for the streams |
|---|---|
| Determinism | every stream must produce byte-identical output for a given input, independent of thread count; the differential suite and `-N1`/`-N4` equality are part of gate 4 |
| Control plane / data plane | batching is explicit: the lexer and worker streams state their batch size and why; assertions live in the control plane, hot loops carry none |
| Ownership and aliasing | stream 0.5 must state, for every borrowed slice, who owns it and for how long; no module may introduce a second owner |
| No spinning, signal instead | worker streams use the parked futex queue in `src/workers/pool.zig`; `yield`/spin loops are rejected in review |

**Deviated by design (stated, not hidden)**

- The CLI compatibility layer (`main.zig` flag table) exists only because Cobra's
  option spelling is a contract; TigerBeetle has no such layer.
- The `@export`-seam adapters exist because the generated engine is retained as
  the parity oracle; TigerBeetle has no generated fallback.

## Review 2026-11-27, after stream 1a — what the plan got wrong

Stream 1a landed (`src/token/{token,token_pool}.zig`, `src/pattern/{pattern,pattern_pool}.zig`,
`src/memory/pool_chunked.zig`; 885 production lines, 48 functions, 171 assertions,
25 tests, `tiger_style_scan over_len=0 low_assert=0`). Its measurements contradict
four assumptions below, so the plan is amended rather than defended:

| Assumption in this plan | Measured | Correction |
|---|---|---|
| ≈0.87× of C, ±20 % | **2.43×** on the token+pattern code actually mapped (707 vs 291 C lines); 0.87× only if credited against all 1,012 lines of `cobra_prim.c`, most of which is still unwritten | The 0.87× target is withdrawn. The honest figure after stream 1a is **1.6–2.4×** until the shared ownership layer exists, and no line-ratio promise is made for later streams until it does |
| `memory/pool.zig` (`std.bit_set.Integer`) can hold any capacity | `Integer`'s size parameter is `u16`, so 4,194,304 bits is a compile error | The foundation pool is chunked: `src/memory/pool_chunked.zig` composes `pool.zig` into fixed chunks with one exact `in_use` cap (5 functions, 26 assertions, tests), and is now the pool the engine uses. Either `pool.zig` moves to `std.bit_set.Static` or the helper stays; the chunked helper is not a workaround to delete blindly |
| each module can be tested with `zig test src/<module>/x_tests.zig` | a test root may not import outside its own directory, so every `src/*/…_tests.zig` fails with `import of file outside module path` under 0.17.1 | Gate 1 becomes: tests live in the module and are run through `src/zibra.zig` with `--test-filter "<module>:"` (proved: 12/12 token, 13/13 pattern), plus `zig build test-src` |
| streams 1–3 and 6 can start once stream 0 lands | stream 1a had to invent its own type/ownership conventions because nothing above it exists yet | **New stream 0.5 — types and ownership**, landed before any further stream: the shared `Token`/`Pattern`/`Value` declarations, string interning for `class`/`text`/`filename`, and the rules for when a slice is borrowed versus owned. Streams 2, 3 and 6 wait for it; otherwise each pays the 2.4× duplication stream 1a paid |

Still unproven, and the reason stream 1b is the decision point: whether a rewritten
module can replace a generated unit **behind the `@export` seam** with an identical
symbol set and no behaviour change. Stream 1a deliberately did not attempt the swap
(`Token` is an auto struct with borrowed slices; the generated `struct_Prim` is still
the seam). Until stream 1b reports, §"Workstreams" is a hypothesis for streams 2–10,
not a schedule; if the seam cannot carry a unit this small, the plan changes to a
parallel engine selected by a flag, and the per-stream gate stays the same.

## Conventions adopted from TigerBeetle (with the evidence)

| Convention | TigerBeetle evidence | What Zibra does |
|---|---|---|
| One concept per file, small files are normal | 254 modules, median **332** lines, min 3, 50 modules use a `FooType()` factory | every module ≤ ~400 lines, split further by concept |
| Companion files beside the module | `forest.zig` + `forest_fuzz.zig`, `tree.zig` + `tree_tests.zig` | `foo.zig`, `foo_tests.zig`, `foo_fuzz.zig` |
| Types live in a single root file | `src/tigerbeetle.zig` holds `Account`, `Transfer`, … | `zibra.zig` holds `Token`, `Pattern`, `Value`, `Rtype`, … |
| Entry point in a subdirectory | `src/tigerbeetle/main.zig` | `zibra/main.zig` |
| All limits in one place | `src/constants.zig` | `constants.zig`: every capacity and bound |
| Runtime knobs in one struct | `src/config.zig` | `config.zig`: `Config` from CLI |
| Allocation disabled after startup | `src/static_allocator.zig`: `init` → `static`, "disable it to prevent accidental dynamic allocation at runtime" | same wrapper, mandatory |
| Prose comments that explain *why* | `direction.zig` opens with a multi-paragraph rationale | every module opens with the reason it exists |
| Generic instantiation over runtime config | 50 modules use `pub fn FooType(comptime …) type` | pools, maps and the machine are parameterised at comptime by capacity |
| Names: `snake_case` files, no abbreviations, significant word first | `TIGER_STYLE.md`, "latency_ms_max not max_latency_ms" | `token_count_max`, `depth_max`, `range_first` |

Deviation: TigerBeetle needs no CLI compatibility layer, so `zibra/main.zig`
carries the flag table; that is the only place Cobra's option spelling survives.

## Module tree

```
zibra.zig                     root: shared types only, no logic
constants.zig                 every limit and capacity, with a comptime assert each
config.zig                    Config struct built from the command line
static_allocator.zig          allocator locked to .static after startup
main.zig                      entry: parse flags, build Config, wire, run

memory/
  pool.zig                    fixed-capacity object pool (Token, Pattern, Match, Bound, …)
  arena.zig                   bump region, reset between phases, no per-object free
  limits.zig                  comptime capacity assertions

stdx/
  string_map.zig              interned-name table with fixed capacity
  queue.zig                   bounded FIFO, claimed push/pop, no allocation
  bit_set.zig                 thin wrapper over std.bit_set with named masks

token/
  token.zig                   Token and its kinds
  token_pool.zig              pool of Token
  token_list.zig              intrusive doubly linked list
  token_range.zig             per-worker token range

lex/
  lex.zig                     public entry: tokenize(worker)
  source.zig                  source buffer, line tracking, pushback
  character.zig               classification, signed-char semantics
  number.zig                  numeric literals (split from 100-line C body)
  name.zig                    identifiers and keywords
  string_literal.zig          quoted and triple-quoted strings
  comment.zig                 line and block comments
  directive.zig               #-directives and recall stack

parse/
  expression.zig              precedence climbing (replaces Bison parser)
  statement.zig               statements, blocks, labels
  declaration.zig             functions, globals, typedefs

pattern/
  pattern.zig                 Pattern, operators, tree building
  pattern_pool.zig            pool of Pattern
  variable.zig                variables and scopes
  array.zig                   per-worker arrays
  list.zig                    per-worker named lists
  match.zig                   match/bound records

te/
  state.zig                   automaton states
  transition.zig              transitions and primitive stacks
  active.zig                  active-state sets
  regex.zig                   regex compilation and matching
  search.zig                  pattern search over tokens

eval/
  value.zig                   Value and Rtype
  evaluate.zig                expression evaluation
  operator.zig                arithmetic, comparison, string ops
  command.zig                 inline command programs

analysis/
  links.zig                   control-flow links
  cfg.zig                     control-flow graph
  fcg.zig                     function call graph
  symbol.zig                  symbol table

output/
  print.zig                   formatted output
  json.zig                    JSON, SARIF, JUnit writers

library/
  command.zig                 interactive command dispatch
  command_table.zig           name → handler table
  help.zig                    help text
  script.zig                  script loading and execution
  ordering.zig                mode/format selection

workers/
  workers.zig                 run/test/workers: fan out, join, aggregate counts
  worker_mutex.zig            per-worker exclusion
  worker_queue.zig            handoff queues between workers
```

## How the C maps onto this

| C unit | C lines | Zibra modules |
|---|---:|---|
| `cobra_lex.c` | 1,300 | `lex/*` (8 files) |
| `cobra_prog.y` | 8,685 | `parse/*`, `pattern/*`, `eval/*` |
| `cobra_te.c` | 4,471 | `te/*` |
| `cobra_lib.c` | 4,152 | `library/*`, `workers/*` |
| `cobra_prep.c` | 2,912 | `main.zig`, `config.zig`, `lex/directive.zig` |
| `cobra_eval.c` | 2,251 | `eval/*`, `parse/expression.zig` |
| `cobra_links.c` | 1,204 | `analysis/links.zig` |
| `cobra_prim.c` | 1,012 | `pattern/pattern.zig`, `pattern/prim.zig` |
| `cobra_heap.c` | ~1,000 | `memory/*`, `static_allocator.zig` |
| `cobra_array.c` | 874 | `pattern/array.zig` |
| `cobra_json.c` | 783 | `output/json.zig` |
| `cobra_fcg.c` | 764 | `analysis/fcg.zig` |
| `cobra_cfg.c` | 283 | `analysis/cfg.zig` |
| `cobra_list.c` | 226 | `pattern/list.zig` |
| `cobra_match.c` | 174 | `pattern/match.zig` |
| `cobra_sym.c` | 119 | `analysis/symbol.zig` |
| `cobra_stub.c` | 24 | deleted; its `extern` declarations live in `c.zig` |

## Static allocation: the design that replaces `emalloc`

Cobra's 241 allocation sites become pools created once at startup:

```zig
// memory/pool.zig — no allocation after init, capacity fixed at comptime.
pub fn PoolType(comptime T: type, comptime count_max: usize) type {
    return struct {
        storage: [count_max]T = @splat(undefined),
        free: std.bit_set.Integer(count_max) = .full,

        pub fn acquire(pool: *@This()) ?*T {
            const index = pool.free.findFirstSet() orelse return null; // exhaustion
            pool.free.unset(index);
            return &pool.storage[index];
        }

        pub fn release(pool: *@This(), item: *T) void {
            assert(@intFromPtr(item) >= @intFromPtr(&pool.storage[0]));
            assert(@intFromPtr(item) <= @intFromPtr(&pool.storage[count_max - 1]));
            pool.free.set((@intFromPtr(item) - @intFromPtr(&pool.storage[0])) / @sizeOf(T));
        }
    };
}
```

Every former `emalloc` becomes `pool.acquire() orelse return error.OutOfTokens`, a
handled error rather than a crash, and every `free` becomes `pool.release`,
which also removes the use-after-free class entirely.

## Workstreams for agents

Ordered by dependency. Each owns disjoint files, so no two agents touch a file.

| # | Stream | Files | Depends on | Reference |
|---|---|---|---|---|
| 0 | **Foundation** (me) | `constants.zig`, `config.zig`, `static_allocator.zig`, `memory/*`, `stdx/*`, `zibra.zig`, `main.zig` stub | — | — |
| 1 | Tokens and patterns | `token/*`, `pattern/pattern.zig`, `pattern/pattern_pool.zig`, `pattern/list.zig`, `pattern/match.zig` | 0 | `cobra_prim.c`, `cobra_list.c`, `cobra_match.c` |
| 2 | Lexer | `lex/*` | 0, 1 | `cobra_lex.c` |
| 3 | Arrays and variables | `pattern/array.zig`, `pattern/variable.zig` | 0, 1 | `cobra_array.c` |
| 4 | Parser | `parse/*` | 0, 1, 2 | `cobra_prog.y` grammar |
| 5 | Evaluation | `eval/*` | 0, 1, 3, 4 | `cobra_eval.c`, `cobra_prog.y` actions |
| 6 | Regex engine | `te/*` | 0, 1 | `cobra_te.c` |
| 7 | Analyses | `analysis/*` | 0, 1, 4 | `cobra_links.c`, `cobra_cfg.c`, `cobra_fcg.c`, `cobra_sym.c` |
| 8 | Output | `output/*` | 0, 1 | `cobra_json.c` |
| 9 | Workers | `workers/*` | 0, 1 | `cobra_lib.c` threading |
| 10 | Library and CLI | `library/*`, `main.zig` | 0, 2–9 | `cobra_lib.c`, `cobra_prep.c` |

Streams 1–3 and 6 can run concurrently once 0 lands. 4 needs the lexer. 5 needs
the parser. 10 is last.

## Gates

Each stream must satisfy, in order:

1. `zig build-obj` of every new module with **0.17.1**.
2. `zig fmt --check` and the style scanner: ≤70 lines/function, ≤100 columns,
   `snake_case`, two assertions per function average, no `goto`, no recursion.
3. No `allocator.alloc/create/realloc` reachable after `StaticAllocator`
   enters `.static`; verified by a test that calls the allocator after locking
   and expects the panic.
4. Behaviour: the full differential suite against the C reference, with the
   new module wired in place of the generated unit.
5. Replay stays green for the generator, which remains the fallback engine.

## Honest size expectation

Measured: 0.70× on plain functions, 1.08× on the 23 `goto` functions.
Required Tiger Style additions measured from our C: +1,324 assertions,
+800 compound-condition splits, +200 `else if` trees, +700 for 70-line splits,
+400 for static allocation, +1,700 for descriptive names under 100 columns,
+2,500 for rationale comments.

**≈25,800 lines (0.87× of C, ±20 %), 70 % below the current 86,958.**

Calibration warning from the two draft units already written: without shared
`c.zig`-style type ownership the ratios ballooned to 1.55× and 2.45× purely from
duplicated `extern` prelude. That is why stream 0 is mine and lands first.

## Operational prerequisite for agent worktrees

A fresh `git worktree` cannot run the gate. Two rounds of agents proved it: the
`rw2-sym` agent's baseline `zig build test` failed after 7 minutes with
`compile exe cobra-reference ... 1 errors` and `compile exe cobra-thread-trace ...
1 errors`, while the same commit builds cleanly in the main tree
(`zig build --release=safe` → exit 0). The difference is gitignored build state:
the translation caches under `tooling/cache*`, the translator binary under
`tooling/packages/translate-c/zig-out/`, and the retained intermediates in
`intermediate/`.

Therefore every agent worktree must first be staged with:

```sh
rsync -a --exclude '.git' --exclude '.zig-cache' --exclude 'zig-out' \
  /home/a/research/zibra/intermediate/ "$WT/intermediate/"
rsync -a /home/a/research/zibra/tooling/cache14/ "$WT/tooling/cache14/"
cp -a /home/a/research/zibra/tooling/packages/translate-c/zig-out "$WT/tooling/packages/translate-c/"
```

and only then run `zig build test --release=safe -Dzig14=… -j1`. Without this
step a stream will report a false regression, which is worse than no report.

## Salvageable drafts from the stopped agents

The halted agents left compiling but unvalidated drafts:

| File | Lines | C reference | Ratio |
|---|---:|---:|---:|
| `engine/sym.zig` | 272 | 119 | 2.29× |
| `engine/list.zig` | 351 | 226 | 1.55× |
| `engine/match.zig` | 427 | 174 | 2.45× |

`list` and `match` were symbol-verified (`nm -g --defined-only` matched the
generated objects exactly). None has behavioural parity. Their ratios are far
above the 0.87 target **precisely because each re-declares the shared `extern`
prelude** — about 70 and 130 lines respectively. Stream 0 exists to remove that,
and these drafts are the argument for landing it first.

## Stream 0 delivered (verified)

| File | Purpose | Test |
|---|---|---|
| `constants.zig` | every limit, with comptime assertions on their relationships | comptime block |
| `static_allocator.zig` | `mem.Allocator` wrapper: `init` → `lock` → `.static_`; growth after lock panics | 2/2 |
| `memory/pool.zig` | `pool_type(T, count_max)` with bitset free set, exhaustion as `?*T`, releasing reused | 3/3 |
| `config.zig` | immutable `Config` from the command line, with `validate()` rejecting zero/excess workers, streaming+multithread, tiny memory | 3/3 |

Scanner over the four files: `funcs=25 over_len=0 over_cols=0 uppercase=0
lines_over_cols=0`, `zig fmt --check` clean. The first pass failed my own gate
with five camelCase names (`PoolType`, `isStatic`, `unlockDeinit`,
`allocGrowthAllowed`, `freeAllowed`); all renamed to snake_case. TigerBeetle
uses `FooType` factories, our local ruleset forbids CamelCase, so the local
rule wins.

## Rejected: a generated unit copied into the seam (2026-11-27)

Stream 4's first attempt produced a verbatim copy of the generated
`cobra_prog.zig` behind the module seam. It proved the seam (17 symbols
identical, differential 31/31, replay 56/56 × four targets) and then failed the
plan's own gate: `over_len=27`, `over_cols=98`, `low_assert=179`,
`unvalidated=124`, and no reduction in translated code. It was reverted.

The lesson is in the gate, not in the copy: a unit that is byte-identical to
the generated one proves nothing about the rewrite. The gate already said "the
unit must be smaller or clearer per the structure rules"; the copy is neither.
The retry is instructed to write the parser from the `.y` grammar and to report
partial progress rather than ship a copy to make the gate pass.
