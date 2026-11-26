# Zibra restructure plan — TigerBeetle-shaped

**Status: proposal for approval. No engine work has started.**

Basis: the 0.14 → 0.17.1 migration is complete and proven (`test-replay`
56/56 on all four targets with `/usr/bin/zig` alone, 15/15 build steps green at
`debf0a6`). Everything below is the *next* phase.

Measured inputs to this plan:

| Fact | Value | Source |
|---|---:|---|
| Translated engine today | 86,958 lines, 18,500 functions | `tiger_style_scan` |
| C reference to replace | 29,662 lines, 662 functions | `upstream/src` |
| Measured C → Zig ratio, plain functions | **0.70×** | `engine/samples.zig` (4 real functions) |
| Measured C → Zig ratio, `goto` functions | **1.08×** | `engine/goto_samples.zig` (2 real functions) |
| Tiger Style mandated additions | +7,624 lines | driver counts in `rewrite-plan.md` |
| Projected rewrite | **~25,800 lines (0.87× of C)** | sum of the above |
| Reduction vs today | **−70 %** | — |

---

## 1. What we take from TigerBeetle, and the evidence

| Principle | TigerBeetle evidence | Zibra application |
|---|---|---|
| One concept per file; small is normal | 254 modules, median **332** lines | no module above ~400 lines |
| Companion files beside a module | `forest.zig` + `forest_fuzz.zig`, `tree_tests.zig` | `foo.zig`, `foo_tests.zig`, `foo_fuzz.zig` |
| All types in one root file | `src/tigerbeetle.zig` | `src/zibra.zig` |
| Entry point in a subdirectory | `src/tigerbeetle/main.zig` | `src/zibra/main.zig` |
| Limits in one place | `src/constants.zig` | `src/constants.zig` (already landed) |
| Runtime knobs in one struct | `src/config.zig` | `src/config.zig` (already landed) |
| Allocation forbidden after startup | `src/static_allocator.zig` | `src/static_allocator.zig` (already landed) |
| Compile-time capacity via factories | 50 modules use `pub fn FooType(comptime …) type` | pools, maps, machine state |
| Prose comments say *why* | `direction.zig` opens with a rationale | every module header |
| Zig for tooling, not shell | `src/scripts/*.zig` | `tools/` → `src/scripts/` |
| Names: long form, units last | `latency_ms_max`, not `max_latency_ms` | `token_count_max`, `depth_max` |

The four foundation pieces (`constants.zig`, `config.zig`,
`static_allocator.zig`, `memory/pool.zig`) are already written and tested; the
restructure moves them under `src/` and builds on them.

---

## 2. Target repository layout

```
src/
  zibra.zig                  root: every shared type, no logic
  constants.zig              limits (moved from /constants.zig)
  config.zig                 runtime Config (moved)
  static_allocator.zig       allocation lock (moved)
  main.zig                   entry: flags → Config → wire → run
  zibra/main.zig             (kept: TB-style entry subdir, thin)

  memory/
    pool.zig                 pool_type(T, count_max)          [landed]
    arena.zig                bump region, reset between phases
    limits.zig               comptime capacity assertions

  stdx/
    string_map.zig           interned names, fixed capacity
    queue.zig                bounded FIFO, claimed push/pop
    bit_set.zig              named masks over std.bit_set

  token/   token.zig token_pool.zig token_list.zig token_range.zig
  lex/     lex.zig source.zig character.zig number.zig name.zig
           string_literal.zig comment.zig directive.zig
  parse/   expression.zig statement.zig declaration.zig
  pattern/ pattern.zig pattern_pool.zig variable.zig array.zig
           list.zig match.zig
  te/      state.zig transition.zig active.zig regex.zig search.zig
  eval/    value.zig evaluate.zig operator.zig command.zig
  analysis/ links.zig cfg.zig fcg.zig symbol.zig
  output/  print.zig json.zig
  library/ command.zig command_table.zig help.zig script.zig ordering.zig
  workers/ workers.zig worker_mutex.zig worker_queue.zig

  scripts/                   the 36 tools, renamed from tools/, Zig only
upstream/                    pinned C oracle — unchanged, test-only
evidence/                    recorded proofs — unchanged
generated/                   translate-c reference engine — unchanged (fallback)
```

Rules that hold repo-wide after the move:

1. `src/` contains **no C** and no `extern` declarations beyond `src/c.zig`,
   which becomes the single owner of libc/type declarations (it replaces the
   4,188 duplicated prelude lines and deletes `cobra_stub`'s 1,443).
2. No `goto`, no recursion, no allocation after `static_allocator.lock()`.
3. Every `while`/`for` states its bound in a comment or a constant.
4. Two assertions per function on average; compound conditions split.
5. `snake_case` everywhere; no CamelCase file or function names.

---

## 3. Migration staging, with a gate per stage

Each stage is independently releasable and leaves the tree green.

| Stage | Content | Gate |
|---|---|---|
| **S0** | Move `constants/config/static_allocator/memory/` under `src/`; add `src/zibra.zig` with the type set; keep `main.zig` as a shim | build + 15 steps green |
| **S1** | `src/c.zig`: the one declaration module; delete `cobra_stub`'s declarations | build + replay 56/56 |
| **S2** | First rewritten unit behind the `@export` seam (start with `list` + `match`, using the salvaged drafts) | differential + replay green |
| **S3** | Containers and pools: `pattern/*`, `token/*` | idem |
| **S4** | `lex/*` (replaces 1,300 C lines) | idem |
| **S5** | `te/*` (4,471) and `eval/*` (2,251 + grammar actions) | idem |
| **S6** | `parse/*` replacing Bison `yyparse` (1,907 generated lines) | idem |
| **S7** | `analysis/*`, `output/*` | idem |
| **S8** | `library/*` + `workers/*` + final `main.zig`; retire the generated engine | full suite + replay on the *generated fallback* still green |

The `@export` seam is what makes this incremental: a rewritten unit exports the
same symbols, the build prefers `src/<unit>.zig` when present, and deleting it
reverts that unit. Replay keeps proving the generator, so the fallback stays
trustworthy to the end.

---

## 4. Parallelisation plan

Independent file sets, so agents never collide. Each stage's gate is the same
five checks (compile, style scan, static-allocation test, differential suite,
replay).

| Wave | Agents | Owns |
|---|---|---|
| 1 | A | `src/c.zig`, `src/zibra.zig` (foundation types) |
| 1 | B | `src/token/*` |
| 1 | C | `src/memory/arena.zig`, `src/stdx/*` |
| 2 | D | `src/pattern/*` (list, match, pattern, pool) |
| 2 | E | `src/pattern/array.zig`, `variable.zig` |
| 2 | F | `src/lex/*` |
| 3 | G | `src/te/*` |
| 3 | H | `src/eval/*` |
| 4 | I | `src/parse/*` |
| 5 | J | `src/analysis/*` |
| 5 | K | `src/output/*` |
| 6 | L | `src/library/*`, `src/workers/*`, `src/main.zig` |

Waves 1–2 can run six-deep; 3–4 are two-deep because they depend on the
contracts from earlier waves. Every agent worktree must be staged with
`upstream/`, `intermediate/`, `tooling/cache14` and the translator binary —
three phantom "regressions" already came from omitting `upstream/`.

---

## 5. Effort and size, honestly

- **~25,800 lines** target, derived from two measured ratios plus measured
  Tiger Style additions — not a guess.
- The largest uncertainty is `te/*` and `eval/*`, where explicit state can land
  above the 1.08× measured on small `goto` functions.
- The parsers are upside: replacing 1,907 lines of generated LALR with a
  table-driven parser should more than pay for itself.

## 6. What does not change

- `upstream/` stays byte-identical — it is the oracle.
- `evidence/` historic records stay; new proofs are added beside them.
- Behaviour, diagnostics, exit status and threading semantics stay exact; the
  differential suite is the contract.
- `generated/` stays until the last unit lands, then becomes a test-only
  fallback rather than the shipped engine.

## 7. Decision requested

Approve the layout (section 2), the staging (section 3) and the wave plan
(section 4). On approval I will start wave 1 myself (`src/c.zig` +
`src/zibra.zig`), then fan out wave 2 to six agents in parallel.
