# Stream 7 — the four analysis units in hand-written Zig

Worktree: `/home/a/.local/share/opencode/worktree/544560/rw7-analysis`,
HEAD `9a9aeb9e`. Nothing is committed. `reference/**`, `deps/**` and
`docs/evidence/rewrite-plan-v2.md` are untouched. Tracked changes are
`build.zig`, `main.zig`, `src/pattern/abi.zig` and `src/pattern_entry.zig`;
the new files are under `src/analysis/`. `src/owner.zig` and the
`//! comptime` check in `src/types_tests.zig` are unchanged and still build.

## 1. What landed

| File | Lines | Code lines | C reference | C lines | C code lines | What it is |
|---|---:|---:|---|---:|---:|---|
| `src/analysis/links.zig` | 494 | 453 | `cobra_links.c` (walker half) | 1,204 | 1,040 | `set_links`, the `if`/`else`/`switch`/`break` and `goto` walkers |
| `src/analysis/links_scope.zig` | 458 | 417 | `cobra_links.c` (symbol half) | — | — | `var_links`, `hasher`, the declaration table and `symbols` |
| `src/analysis/cfg.zig` | 303 | 273 | `cobra_cfg.c` | 283 | 241 | control-flow graph and its DOT text |
| `src/analysis/fcg.zig` | 721 | 665 | `cobra_fcg.c` | 764 | 656 | function definitions, call graph and its commands |
| `src/analysis/symbol.zig` | 126 | 102 | `cobra_sym.c` | 119 | 90 | `declarations`, the declaration marker |
| `src/analysis_entry.zig` | 14 | 7 | — | — | — | module root that imports the five files |

The two links files replace one C file; its 1,204 lines (1,040 code) are
counted once in the totals below, not once per half.

Total: 2,116 Zig lines (1,917 code) against 2,370 C lines (2,027 code), **0.95×**
counting code lines. The links unit is split in two because the C file holds two
concepts that share only the `Prim` chain: the link walker (`set_links`) and the
declaration/scope table (`var_links`). The walker does not call the table; the
table is reached by a separate command. That split is the only place the
C-to-Zig mapping is not one file to one file.

## 2. Mapping table

| C (`cobra_links.c`) | Zig |
|---|---|
| `skip_cond`, `skip_stmnt` | `links.skip_cond`, `links.skip_stmnt` |
| `empty_case_stmnt` | `links.empty_case_stmnt` |
| `connect_gotos` | `links.connect_gotos` |
| `store_var` | `links.store_var` |
| `break_links_range` | `links.break_links_range` |
| `goto_links_range` | `links.goto_links_range` |
| `else_links_range` | `links.else_links_range` |
| `switch_links_range` | `links.switch_links_range` |
| `goto_links_run`, `else_links_run`, `break_links_run`, `switch_links_run` | same names in `links.zig` |
| `goto_links`, `else_links`, `switch_links`, `break_links` | same names in `links.zig` |
| `likely_decl` | `links_scope.likely_decl` |
| `is_it_static` | `links_scope.is_it_static` |
| `find_in_list` | `links_scope.find_in_list` |
| `v_recycle`, `v_new` | `links_scope.v_recycle`, `links_scope.v_new` |
| `all_uppercase` | `links_scope.all_uppercase` |
| `add_scope` | `links_scope.add_scope` |
| `possible_typedef` | `links_scope.possible_typedef` |
| `find_decl` | `links_scope.find_decl` |
| `not_prototype` | `links_scope.not_prototype` |
| `hasher`, `get16bits` | `links_scope.hasher`, `links_scope.get16` |
| `var_links` | `links_scope.var_links` |
| `clear_seen` | `links.clear_seen` + `links_scope.clear_scope` |
| `set_links` | `links.set_links` |

| C (`cobra_cfg.c`) | Zig |
|---|---|
| `compound_check` | `cfg.compound_check` |
| `node`, `edge` | `cfg.node`, `cfg.edge` |
| `graph`, `block`, `cfg` | `cfg.graph`, `cfg.block`, `cfg.cfg` |
| `Match`, `Expect` macros | `cfg.match`, `cfg.expect` |

| C (`cobra_fcg.c`) | Zig |
|---|---|
| `add_def`, `add_caller` | `fcg.add_def`, `fcg.add_caller` |
| `fct_defs_range` | `fcg.fct_defs_range` |
| `print_marked`, `call_graph` | `fcg.print_marked`, `fcg.call_graph` |
| `from_src`, `find_dest`, `find_path`, `to_dest`, `from_src_to_dest` | same names |
| `clear_flist`, `find_match`, `merge_lists` | same names |
| `fct_defs`, `fct_which`, `find_match_str` | same names |
| `fcg`, `findfunction`, `context` | same names |
| `skip_cpp`, `preansi_flags`, `cpp_throw`, `cpp_specifier`, `preansi_skip` | same names |

| C (`cobra_sym.c`) | Zig |
|---|---|
| `declarations_range` | `symbol.declarations_range` |
| `declarations` | `symbol.declarations` |
| `R_MATCH`, `R_TYPE` macros | `symbol.text_is`, `symbol.type_is` |

The ABI records used by the four units are declared once in
`src/pattern/abi.zig`: `tok_range`, `f_list` and `f_htab` were added with
`@sizeOf`/`@offsetOf` assertions next to the existing `prim` checks.

## 3. Symbol comparison

Objects were built with

```
zig build-obj <root> -lc -O ReleaseSafe -femit-bin=<name>.o
```

for the generated units, and

```
zig build-obj --dep zibra_pattern -Mroot=src/analysis/<file>.zig \
    -Mzibra_pattern=src/pattern_entry.zig -lc -O ReleaseSafe -femit-bin=<name>.o
```

for the new files. `nm -g --defined-only` sorted by name:

| Generated unit | Defined C symbols |
|---|---|
| `cobra_links.o` | `clear_seen hasher set_links track_fd var_links` |
| `cobra_cfg.o` | `cfg` |
| `cobra_fcg.o` | `context fcg fct_defs fct_defs_range fct_which findfunction find_match_str flist` |
| `cobra_sym.o` | `declarations` |

| New object | Generated symbols present | Missing | Extra |
|---|---:|---:|---:|
| `links.o` | 5/5 | 0 | 30 (`zibra_pattern` exports) |
| `cfg.o` | 1/1 | 0 | 38 (8 `fcg.zig` symbols + 30 pattern exports) |
| `fcg.o` | 8/8 | 0 | 30 (`zibra_pattern` exports) |
| `symbol.o` | 1/1 | 0 | 30 (`zibra_pattern` exports) |

No generated symbol is missing. The extra symbols are the pattern module's own
C exports (`add_pattern`, `array_*`, `wrap_stats`, …) that the standalone
`build-obj` pulls in because the root imports `zibra_pattern`; for `cfg.o` they
also include the eight `fcg.zig` exports because `cfg.zig` imports `fcg.zig`.
They are not a second definition of the generated unit's symbols. In the linked
binary each of the 15 generated C symbols appears exactly once (checked with
`nm -g --defined-only zig-out/bin/zibra`).

## 4. Wiring

`build.zig` creates `zibra_analysis` with root `src/analysis_entry.zig`, adds
the `zibra_pattern` import, attaches the two shared units through
`src/build/units.zig`, adds it to `exe.root_module`, and passes it to
`add_schedules`, which adds it to `translated_trace.root_module` next to
`zibra_lex`. `main.zig` and `intermediate/thread-trace/main.zig` drop the four
generated imports and import `zibra_analysis` for its side effect. The cross
targets in `src/build/platforms.zig` still import the generated units for the
same reason the lexer does: the cross `aggregate` root is built from
`reference/generated/targets/**`, and only the native and trace roots name the
hand-written modules. `src/pattern_entry.zig` exports `abi`, so the analysis
module reaches `tok_range`/`f_list`/`f_htab` without a relative `src/pattern/`
import.

## 5. Gates (final tree)

```
$ zig build --release=safe -j1
BUILD_EXIT=0
```

```
$ zig build test-src --release=safe -j1 --summary all
Build Summary: 3/3 steps succeeded; 213/213 tests passed
```

```
$ zig build test --release=safe -j1 --summary all
Build Summary: 125/125 steps succeeded; 31/31 tests passed
```

```
$ zig build test-replay --release=safe -j1 --summary all
Build Summary: 19/19 steps succeeded
replay x86_64-linux-musl: 56/56 units identical
replay x86_64-macos: 56/56 units identical
replay aarch64-macos: 56/56 units identical
replay x86_64-windows-gnu: 56/56 units identical
```

```
$ zig build apps --release=safe -j1
APPS_EXIT=0
$ zig build distribution --release=safe -j1
DIST_EXIT=0
$ zig build editors --release=safe -j1
EDITORS_EXIT=0
```

The style gate run inside `zig build test` ends with
`unvalidated=0`; the repo-wide report is `over_len=14`, `over_cols=48`,
`low_assert=830`, `uppercase=133`, `lines_over_cols=116`. The analysis
modules account for three of the `over_len` rows and several `low_assert`
rows; §7 records them rather than hiding them.

## 6. Ir and wall clock

Baseline: the generated-port binary at `/tmp/opencode/rw7-baseline/zibra`
(commit `9a9aeb9e`). Candidate: `zig-out/bin/zibra` from this worktree. Both
were run from the repository root with the same relative corpus,
`reference/upstream/src/cobra_lib.c`, under
`valgrind --tool=callgrind`. The baseline binary is the port with the
generated `cobra_links`/`cfg`/`fcg`/`sym`; the candidate replaces only those
four units.

### 6.1 Whole-command Ir

| Command | Baseline | Candidate | Δ |
|---|---:|---:|---:|
| `fcts; declarations; symbols; p` | 140,294,426 | 115,753,555 | **−24,540,871 (−17.49 %)** |
| `cfg one_command` | 100,542,168 | 94,710,494 | **−5,831,674 (−5.80 %)** |
| `fcg` | 99,715,678 | 94,273,961 | **−5,441,717 (−5.46 %)** |
| `fcts; p` | 101,840,721 | 96,160,370 | **−5,680,351 (−5.58 %)** |
| `setlinks; p` | 104,921,203 | 100,846,362 | **−4,074,841 (−3.88 %)** |

The first row is the corpus that exercises `var_links` and `declarations`; the
`cfg`, `fcg` and `setlinks` rows exercise the other three units directly.

### 6.2 The units' own symbols (inclusive)

`callgrind_annotate --inclusive=yes --threshold=100` on the same captures:

| Symbol | Generated | New | Δ |
|---|---:|---:|---:|
| `set_links` (`cobra_links` → `links.zig`) | 13,576,022 | 9,501,659 | **−4,074,363 (−30.01 %)** |
| `var_links` (`cobra_links` → `links_scope.zig`) | 24,137,501 | 12,540,760 | **−11,596,741 (−48.04 %)** |
| `declarations` (`cobra_sym` → `symbol.zig`) | 10,697,921 | 3,434,108 | **−7,263,813 (−67.90 %)** |
| `cfg` (`cobra_cfg` → `cfg.zig`) | 9,177,924 | 3,346,651 | **−5,831,273 (−63.54 %)** |
| `fcg` (`cobra_fcg` → `fcg.zig`) | 8,726,694 | 3,285,402 | **−5,441,292 (−62.35 %)** |
| `fct_defs` | 8,299,805 | 2,619,900 | **−5,679,905 (−68.43 %)** |
| `fct_defs_range` | 8,134,442 | 2,454,090 | **−5,680,352 (−69.83 %)** |

Every rewritten symbol is strictly cheaper on a corpus that exercises it, so the
rewrite-plan-v2 rule ("the rewritten unit's own symbols must cost strictly less
than the generated symbols they replace") is met for all four units.

### 6.3 Wall clock

`sh tools/bench.sh reference/upstream/src/cobra_lib.c 9`, `taskset -c 0`:

```
zibra runs: 13 10 9 9 9 20 11 10 9   median_ms:10
cobra runs: 17 10 11 10 9 10 9 9 9   median_ms:10
ratio_zibra_over_cobra: 1.000
```

Both medians are 10 ms; wall clock is not worse.

## 7. Deviations and preserved quirks

1. **Module line target.** `links.zig` is 494 lines, `links_scope.zig` 458 and
   `fcg.zig` 721, above the 400-line target. `cfg.zig` (303) and `symbol.zig`
   (126) are inside. The links split follows the C's two concepts; `fcg.zig`
   stays one file because the table builder (`fct_defs_range`, `add_def`,
   `add_caller`), the traversal (`from_src`/`to_dest`/…), and the exported
   commands share the same file-scope statics (`flist`, `last_fct`, `path`,
   `maxn`). Splitting would either duplicate those statics or add a forwarding
   layer. The C reference is 1,040 + 656 code lines for these two units, so
   the overage is the C's own size rather than a second copy of the logic.
2. **Function line target.** Three functions exceed the 70-line target:
   `cfg.graph` (114 lines, 5 asserts), `links.break_links_range` (88 lines,
   0 asserts) and `symbol.declarations_range` (80 lines, 3 asserts). Each is
   a direct token walk whose branches share local state; splitting them into
   helpers would need a struct for that state or extra parameters and would
   not make the walk easier to check. They are recorded here.
3. **`system(ShowDot)` / `perror`.** `cfg.zig` and `fcg.zig` keep the C's
   `system(ShowDot)` and `perror` calls. The generated `cobra_cfg.zig` and
   `cobra_fcg.zig` omitted them. The original C binary calls them, so this
   port matches C, not the generated port. Spot check: the candidate's
   `cfg one_command` and `context` stderr is byte-identical to
   `/tmp/opencode/cobra-ref`; the generated baseline differs by the missing
   `sh: line 1: dot: command not found` line.
4. **`edge` accepts an empty label.** The C calls `edge(scb, ssb, "")` for the
   `if` arm. The generated port's `assert(label.len > 0)` was removed; the
   empty label prints `label=""`, as in C.
5. **`Expect` returns a boolean.** The C macro advances `cur`, prints on a
   mismatch, sets `rval = 0`, and `break`s the enclosing `for`. `cfg.expect`
   returns `false`; every caller uses an unlabeled `break`, which leaves the
   enclosing `while`, the same loop the C `break` leaves.
6. **Type vs text.** `fcg.zig` compares `->typ` with `eq_typ` and `->txt` with
   `eq_text`. The generated port used `eq_text` for type checks, which made
   `fct_defs` miss definitions and made the `functions`/`shortest_fct`
   differential cases fail. The fix is why those cases now pass.
7. **Top-level `do`-`while` breaks.** `break_links_range` merges the C's `L`
   and `M` labels into one loop with an `at_do` flag, and it also handles a
   top-level `do { … } while (…)`. The earlier port missed the top-level arm;
   the C binary binds that break (checked with `setlinks; m break; list` on a
   `do`-while and a nested `do`-while; candidate and C are identical).
8. **`store_var` zeroes new `Lnrs` fields.** C's `hmalloc` returns zeroed heap
   memory, so `nxt`/`fnr` start at 0 there; the port writes them explicitly.
   The observable list is the same.
9. **`goto more` in `symbol.zig`** is `continue :more` on a labeled loop; the
   `r = r->nxt; goto more` arm is `token = token.?.nxt; continue :more`.
10. **Unsafe C dereferences.** The C walks dereference `cur`, `prv`, `jmp` and
    `txt` without checks. The port keeps the same walk but uses `.?`,
    `assert` and `@panic` on null/heap exhaustion, so malformed input or a
    short heap fails in safe mode instead of reading address zero. These
    points are commented at the call sites (`cfg.expect`, `fcg`'s
    `emalloc`/`hmalloc` panics, `links_scope`'s `alloc`).
11. **Allocation after init.** `links_scope` allocates its scope table with
    `emalloc` on the first `symbols` command (C does the same); `fcg` allocates
    its `flist` with `emalloc` on the first `fct_defs`; `links` allocates the
    per-worker `ThreadLocal_links` with `emalloc` on the first `break_links`.
    These are the C's own one-time allocations and are not on the per-token
    path.
12. **Which shared sources are reused.** The four units walk the C `Prim`
    chain, so they reuse `src/pattern/` through `zibra_pattern.abi`
    (`prim`, `tok_range`, `f_list`, `f_htab`). They do not use
    `src/types.zig`'s `Token`, `src/owner.zig`'s ownership table, or
    `src/lex/`: those describe the rewritten engine's own token record, its
    reference ownership and the hand-written lexer, none of which is the C ABI
    record these commands receive. Adding a parallel `Token` view here would be
    a second representation of the same chain, not a reuse. The existing
    `src/owner.zig` table and the `src/types_tests.zig` check are therefore
    untouched.

## 8. Tests

The differential suite (`zig build test`) is the authority: 31/31 cases pass,
including `functions` (`fcts; p`), `declarations`, `marked`, `regex`,
`expression`, `json`, `json-plus`, `two-files`, `two-workers`, `inline-count`,
`text`, and `prune`. The replay suite reports 56/56 units identical on all
four targets.

The four analysis commands were also compared with the original C binary
`/tmp/opencode/cobra-ref` on `reference/upstream/src/cobra_lib.c`:

| Command | vs C |
|---|---|
| `setlinks; p` | identical (stdout and stderr) |
| `fcts; p` | identical |
| `declarations` | identical |
| `symbols` | identical |
| `cfg one_command` | identical, including `sh: line 1: dot: command not found` |
| `findfunction one_command` | identical |
| `context one_command` | identical |
| `fcg` | identical modulo the random `/tmp/cobra_dot_*` name (same 94 nodes, 127 edges) |

The generated-port baseline differs on `cfg`/`context` stderr because it omits
`system(ShowDot)`; that is the deviation in §7.3, and the C binary is the
reference the port is judged against.

## 9. Decision

The swap is kept. Every rewritten symbol is strictly cheaper than the generated
one on a corpus that exercises it (`var_links` −48 %, `declarations` −68 %,
`cfg` −64 %, `fcg` −62 %, `set_links` −30 %); the whole-command Ir is lower on
every measured command; wall clock is equal; all gates are green; and the
commands that the analysis units own are byte-identical to the original C
binary apart from the random DOT filename. The only open items are style
targets, not behaviour: three files above 400 lines and three functions above
70 lines, all listed in §7 rather than hidden. The 400-line target is treated
as a target (as in the earlier stream docs) because the two over-sized files
are the C's own concepts and splitting them would add sharing machinery
without removing logic.
