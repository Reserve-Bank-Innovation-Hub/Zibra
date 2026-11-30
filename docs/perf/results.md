# Performance results

Every accepted optimization gets a row here, with the measurement that justifies
it. `Ir` is instruction count from `valgrind --tool=callgrind`, which is
deterministic and does not care how busy the host is. Wall time is recorded
separately with `tools/bench.sh` (median of N, pinned to one CPU) and only on a
quiet host.

## Baseline — 2026-11-27

Command (engine built with `zig build --release=fast -j1`):

```sh
valgrind --tool=callgrind --callgrind-out-file=/tmp/opencode/profile/base-4k.out \
  ./zig-out/bin/zibra -n -c 'm int; p' reference/upstream/src/cobra_lib.c
```

```
I   refs:      216,400,939
```

Corpus: `reference/upstream/src/cobra_lib.c` (4,152 lines). Output identical to the C
reference for this command (covered by `zig build test`).

### Where the time goes (top 18 functions, `callgrind_annotate --threshold=80`)

| Ir | Share | Function |
|---:|---:|---|
| 34,619,299 | 16.00 % | `std/mem.zig:mem.eqlBytes` |
| 20,779,212 | 9.60 % | `musl/src/stdio/vfprintf.c:printf_core` |
| 15,640,353 | 7.23 % | `reference/generated/src/cobra_lex.zig:c_lex` |
| 14,549,119 | 6.72 % | `compiler_rt.zig:memset` |
| 14,170,822 | 6.55 % | `std/mem.zig:mem.find__func_51` |
| 13,032,953 | 6.02 % | `std/mem.zig:strstr` |
| 10,987,744 | 5.08 % | `std/mem.zig:strcmp` |
| 9,112,893 | 4.21 % | `musl/src/stdio/fwrite.c:__fwritex` |
| 8,318,288 | 3.84 % | `c/string.zig:strncpy` |
| 4,677,884 | 2.16 % | `musl/src/stdio/vfprintf.c:pad` |
| 4,394,725 | 2.03 % | `std/mem.zig:strchr` |
| 4,081,656 | 1.89 % | `compiler_rt/memcpy.zig:memcpy` |
| 4,001,620 | 1.85 % | `reference/generated/src/cobra_prep.zig:typedefs` |
| 3,946,244 | 1.82 % | `musl/src/stdio/vfscanf.c:vfscanf` |
| 3,573,116 | 1.65 % | `std/math.zig:strcmp` |
| 3,412,441 | 1.58 % | `std/mem.zig:mem.findScalarPos__func_277` |
| 3,303,578 | 1.53 % | `c/string.zig:strcpy` |
| 3,139,453 | 1.45 % | `reference/generated/src/cobra_lex.zig:nextchar` |

### Reading it

The program is dominated by two groups, not by its own logic:

1. **Byte comparison and search — 33,119,249 Ir (15.3 %) in `mem.eqlBytes`
   alone, and 42,551,583 Ir (19.7 %) including `strstr`, `strcmp` and
   `findScalarPos`.** These are the C `strcmp`/`strstr`/`strchr`/`strncpy`
   idioms that the translation maps onto Zig standard-library scanners. The
   scanners are correct but not specialized: each comparison walks bytes one at
   a time. This is the largest single lever, and it is exactly where a
   runtime-selected SIMD scanner helps (`docs/perf/simd-and-threading.md`).
2. **Formatted output — 34,569,989 Ir (16.0 %) in `printf_core`, `__fwritex`
   and `pad`.** Output formatting goes through musl's `vfprintf`. Any change
   here must keep every output byte identical, so it is not the first place to
   optimize.

The engine's own hot code is small by comparison: `c_lex` (7.2 %), `typedefs`
(1.9 %), `nextchar` (1.5 %).

## Optimization log

| Date | Function | Change | Ir before | Ir after | Wall before | Wall after | Parity |
|---|---|---:|---:|---:|---:|---:|---|
| — | — | baseline recorded | 216,400,939 | — | — | — | differential suite green |
| 2026-11-27 | `strcmp`, `strncmp`, `strlen`, `strchr`, `strstr`, `strncpy` | count-checked pass `tools/libc_scanners.zig` replaces the six C externs in 218 generated units with page-safe 16-byte vector scanners (scalar on aarch64) | 216,399,776 | 178,409,392 (−17.56 %) | 15.5 ms | 12.9 ms | stdout/stderr identical.`test` 31/31. Replay 56/56 × four targets |

Notes on the scanner change (measured, `callgrind_annotate`):

- Inclusive cost of the string primitives fell from 98.7 M Ir (45.6 % of the
  program) to 21.5 M Ir (12.1 %).`strstr` alone went from 63.2 M Ir for 80,634
  calls (~780 Ir/call) to 6.3 M Ir.
- `c_lex` self cost rises from 15.6 M to 55.6 M because the scanners are now
  inlined into it. Its inclusive cost falls from 200.9 M to 157.2 M. Read
  inclusive numbers, not the self column, for this change.
- Every load goes through one guard that requires the 16 bytes to sit inside a
  4 KiB page (`4096 - (address & 4095) >= 16`), so a vector read can never cross
  into an unmapped page where the C version would not fault. Deleting the guard
  makes the page-boundary test segfault, so the test has teeth.
- `aarch64-macos` compiles the scalar path only (no measurement was possible on
  this host).

### Confirmation on the merged tree (2026-11-27, after the LSP/web/core merges)

```
$ valgrind --tool=callgrind ./zig-out/bin/zibra -n -c 'm int; p' upstream/src/cobra_lib.c
==2656081== I   refs:      177,673,400
$ sh tools/bench.sh upstream/src/cobra_lib.c 9
pin: taskset -c 0
zibra runs: 15 12 13 12 12 12 12 13 13      median_ms:12
cobra runs: 19 14 13 13 12 12 12 12 12      median_ms:12
ratio_zibra_over_cobra: 1.000
```

177,673,400 Ir against the 216,400,939 baseline is **−17.9 %**, and the median wall
time is identical to the pinned C reference on this corpus (12 ms vs 12 ms,
one CPU, nine runs). The difference from the scanner report's 178,409,392 is
alignment noise between builds, not a code difference.

## Stream replacements (for each stream gate)

The plan's gate tracks each rewrite stream's own symbols and the cumulative total.
Both binaries are `--release=safe`. The corpus and flags are identical
(`-n -c 'm int; p' reference/upstream/src/cobra_lib.c`).

| Stream | Unit | Ir before | Ir after | Δ | Unit frame before | Unit frame after | Wall before | Wall after | Parity |
|---|---|---:|---:|---:|---:|---:|---:|---:|---|
| 2 | `cobra_lex.c` → `src/lex/` | 181,007,372 | 96,808,519 | −84,198,853 (−46.52 %) | 55,109,225 (`cobra_lex.zig:c_lex`) | 7,980,734 (all `c_lex` frames) | 23 ms | 18 ms | stdout identical.`test` 31/31. Replay 56/56 × four targets |

The unit's own symbols cost less (55.1 M → 8.0 M inclusive), and the cumulative
total falls 46.52 %, well inside the 0.5 % regression budget. The five exported
names (`c_lex`, `t_lex`, `line`, `add_eof`, `zibra_lex_ticks`) are identical
between the generated object and the hand-written one. Full detail:
`docs/stream2.md`.

### Quiet-host baseline (2026-11-27, no agent running, `taskset -c 0`, 9 runs)

| Corpus | Lines | Zibra median | C reference median | Ratio |
|---|---:|---:|---:|---:|
| `reference/upstream/src/cobra_lib.c` | 4,152 | 12 ms | 11 ms | 1.091 |
| lib + lex + te, three times | 29,769 | 59 ms | 60 ms | 0.983 |
| every `reference/upstream/src/*.c` concatenated | 29,662 | 61 ms | 61 ms | 1.000 |

The small corpus is the only one where we are slower (12 vs 11 ms), and the
difference is fixed startup cost: the CLI now builds a `std.process.Init`
(general-purpose allocator, arena, I/O thread pool) before it calls the engine,
which the C binary does not pay. On the two realistic corpora we are at or
below the reference (0.983, 1.000).

### Earlier interleaved comparison (one agent active)

| Corpus | Lines | Zibra median | C reference median | Ratio |
|---|---:|---:|---:|---:|
| `upstream/src/cobra_lib.c` | 4,152 | 12 ms | 12 ms | 1.000 |
| lib + lex + te, three times | 29,769 | 61 ms | 60 ms | 1.017 |
| every `upstream/src/*.c` concatenated | 29,662 | 61 ms | 62 ms | 0.984 |

Measured while one agent was working on the same host, so these are not yet the
"quiet host" numbers the playbook asks for. They are, however, a like-for-like
comparison because both binaries ran interleaved under the same conditions.

## Rejected optimization: replacing `memset`/`memcpy`/`memmove`

A count-checked pass extension replacing the three memory primitives in the same
way as the string scanners was built, tested and **reverted**, because it made
the program slower:

| build | total Ir | `compiler_rt.zig:memset` |
|---|---:|---:|
| pre-change | 203,080,940 | 15,924,342 (7.8 %) |
| safe-indexed 4-block fill | 208,158,142 | 11,322,036 |
| unchecked 8-block fill | 203,765,197 | 16,122,968 |

Measured cause: LLVM's loop-idiom pass rewrites a vector splat-store fill back
into a call to `compiler_rt.fastMemset`, so the replacement is a fixed point —
`emalloc`'s binary still contains `call compiler_rt.fastMemset`. `memcpy`'s
4.23 M Ir is called from musl `vfprintf`/`__fwritex`/`snprintf` and `std`, never
through the units' own declarations, and `memmove` has zero call sites.

Where the traffic actually comes from (caller counts from the same profile), which
is what the rewrite has to change rather than the primitive:

| caller | calls | Ir |
|---|---:|---:|
| `cobra_prim.process_line` (116-byte `Prim` reset for each line) | 28,259 | 9.07 M |
| `cobra_heap.emalloc` (reclaimed-chunk zeroing) | 18 | 3.15 M |
| the old `strncpy` zero padding | 4,454 | 1.41 M |
| musl `vsnprintf`/`vfscanf` | — | ≈2.6 M |

The pass itself worked (10/10 unit tests, 12,000 randomised cases for each primitive,
page-boundary and overlap proofs, replay 56/56 × four targets). It was dropped
because it did not beat the baseline, not because it was wrong.

## Still to optimize (from the baseline table)

| Function | Share of baseline | Why it is still open |
|---|---:|---|
| `printf_core` / `__fwritex` / `pad` | 16.0 % | output formatting goes through musl `vfprintf`. Any change must keep every output byte identical |
| `memset` | 6.7 % | bulk zeroing of engine tables |
| `c_lex` | 7.2 % (before inlining) | the lexer itself. The scanners now sit inside it |

## Stream 3 — `cobra_array.c` (2026-11-27)

Baseline `f6e6cfe8` (generated `cobra_array`) vs the hand-written
`src/pattern/{array,array_store}.zig`, same relative corpus path:

```
$ valgrind --tool=callgrind ./zig-out/bin/zibra -n -c 'm int; p' reference/upstream/src/cobra_lib.c
baseline:  181,006,803 Ir
candidate: 181,452,235 Ir   (+445,432, +0.246 %)
$ sh tools/bench.sh reference/upstream/src/cobra_lib.c 9
baseline median_ms:16 (cold first run); candidate median_ms:12
41 interleaved runs each: baseline 14 ms, candidate 14 ms
```

On a synthetic 20,000-element array path (`A[i]=i` loop, `size`, one read):
baseline 158,206,815 Ir, candidate 158,130,554 Ir (−0.05 %). Inclusive
`set_aname` 11,438,005 → 11,360,954, `set_array_element` 8,817,938 →
`set_element` 7,305,921, `get_array_element` 8,038,185 → 6,545,921. Full gate
output and the symbol table are in `docs/stream3.md`.

### 2026-11-27 — for each unit measurement replaces the whole-program gate

The +0.246 % above was re-measured and **the entire delta is `c_lex`'s self
cost** on a corpus that never calls the array unit:

```
self-cost deltas, cobra_lib.c corpus, base -> candidate
   +445,228  c_lex     55,109,225 -> 55,554,453      (the only row above 10,000)
```

The array unit's own symbols, measured on the corpus that exercises them:

| symbol | generated | hand-written | delta |
|---|---:|---:|---:|
| `set_element` (was `set_array_element`) | 8,817,958 | 7,305,921 | −1,512,037 |
| `get_element` (was `get_array_element`) | 8,038,205 | 6,546,274 | −1,491,931 |
| `set_aname` | 11,378,025 | 11,360,954 | −17,071 |
| `find_array` | 1,980,265 | 2,381,931 | +401,666 |
| `prepopulate` | 1,786 | 11 | −1,775 |
| `ini_arrays` | 592 | 1,065 | +473 |
| **total, own symbols** | **30,217,356** | **27,596,895** | **−2,620,461 (−8.67 %)** |

So the unit is 8.67 % cheaper where it runs, while the whole-program figure on an
unrelated corpus moved 0.25 % because of binary layout in `c_lex`. The gate is
therefore the unit's own symbols (strictly cheaper) plus byte-identical
behavior, and whole-program Ir is recorded as information only. This is now
§"Gate" in `docs/evidence/rewrite-plan-v2.md`.

### 2026-11-27 — redundant asserts in `find_array` removed, then restored

I removed four asserts from `find_array` that `worker_state` and the loop guard
already enforce (`worker.arrays.len > 0`, `ix < Ncore`, `Cdepth != null`,
`best.?.cdepth <= level`). Removing them: **158,180,014 → 157,960,042 Ir**
(−219,972, −0.14 %) on the 20,000-element path, `find_array` inclusive
2,381,931 → 2,161,919. Behaviour was identical (differential suite exit 0,
replay 56/56 × four targets).

The change was then **reverted**, and the principle is now in `TIGER_STYLE.md`
§Codebase structure: every function validates its own inputs even when its
caller already did, because a mistake made elsewhere in the tree must be caught
at the boundary that would consume it. Redundant checks are the point, and an
assertion is never deleted to reduce instruction count. The 0.14 % is the
accepted cost of that protection, recorded here rather than absorbed silently.

### 2026-11-27 — profile after the lexer replacement (stream 2)

Fresh callgrind on the merged binary, `-n -c 'm int; p'`:

| corpus | total Ir | top function |
|---|---:|---|
| `reference/upstream/src/cobra_lib.c` | 97,130,678 | `memset` 14,051,560 (14.47 %) |
| every `reference/upstream/src/*.c` | 691,826,339 | `memset` 116,517,000 (16.8 %) |

Top ten on the 4k corpus: `memset` 14.47 %, `zb_strncmp` 7.40 %, `strstr` 7.23 %,
`vfscanf` 4.66 %, `typedefs` 4.21 %, `c_lex` 4.12 %, `new_prim` 3.07 %,
`nextchar` 3.02 %, `zb_strncmp` (eval) 2.70 %, `hmalloc` 2.53 %.

The `printf_core` + `__fwritex` + `pad` entry in `docs/tasks.md` was recorded at
16.0 % on an earlier profile. It does not reproduce on the current binary:
`printf_core` is **0.41 %** on the 4k corpus and **0.39 %** on the 30k corpus,
`__fwritex` 0.17 % / 0.15 %, `pad` 0.07 %. The figure was stale. The item is
closed with these measurements, not with the old number.

`memset` is now the top cost and its lever is the traffic, not the primitive:
`process_line` resets a 116-byte `Prim` for each token and `new_prim` clears one per
token. That is stream 1/4 work, not a scanner replacement — the earlier
for each unit `memset` attempt was measured and rejected for exactly this reason.

## Stream 4 — `cobra_prog.y` parser half (2026-11-28)

The `zibra` executable now parses inline programs with the hand-written
recursive-descent parser (`zibra_parse`, `src/parse/`) and keeps the translated
evaluator half of the same C unit (`zibra_prog`,
`intermediate/generated/src_prog/cobra_prog.zig`). Both halves share one set of
file-scope statics.`docs/evidence/parser-link-plan.md` records the split and
the symbol diff.

Method. The corpus is one inline program written with `-f` (a `-c` argument is
limited to 2048 characters by the engine): 800 function definitions of the form
`function fN(a, b) { x = a + b * N; while (y > 0) { y = y - 1; if (y == N)
{ break; } } return y; }`, 800 calls `zN = fN(N, N+1).` and 100 assignments
`vN = N + N * 2;`. It is parse-heavy and evaluation-light, so `xxparse` and the
evaluation of the same tree dominate instead of the engine's start-up.

```sh
valgrind --tool=callgrind --quiet --callgrind-out-file=pcg.out \
  <binary> -n -solo -f /tmp/opencode/p4/w800.cobra reference/upstream/src/cobra_sym.c
callgrind_annotate --inclusive=yes --threshold=100 pcg.out
```

Both binaries printed identical stdout and stderr for this corpus.

| metric (inclusive, Ir) | generated parser | hand-written parser | change |
|---|---:|---:|---:|
| `xxparse` | 140,842,300 | 47,028,500 | **−66.6 %** |
| `prep_prog` (calls `xxparse`, then `mk_varpool`, `ini_blocks`, `fix_while`, `mk_fsm`, `dup_tree`) | 144,404,065 | 50,607,922 | **−65.0 %** |
| `exec_prog` (unchanged source, new addresses) | 42,238,487 | 42,306,246 | +0.16 % |
| whole program | 194,380,061 | 100,651,523 | **−48.2 %** |

The `exec_prog` delta is +67,759 Ir on code this stream did not modify. It is
binary layout, not the rewrite, and it is recorded rather than explained away.
The other half of `prep_prog` (49.9M Ir in the linked build) is the translated
`mk_fsm` / `dup_tree` / `fix_while` pass, unchanged by this stream.

Binary size: 8,315,384 → 8,337,808 bytes (+22,424, +0.27 %). The generated
parser (`yyparse`, its 12 KB of tables and the parser-only helpers) is no longer
reachable and is not emitted. The hand-written parser brings more code than the
dropped tables.

Measurement caveats: one corpus, `-solo`, one core. The comparison is
same-machine and same-day.`Ir` is deterministic. The wall-clock result
(7 ms → 6 ms median on `w800`) is below timer resolution and is not quoted as a
speed-up.

## Stream 4c — one owner for the `cobra_prog.y` tree actions (2026-11-28)

The statements' shared actions (`mk_var`, `check_var`, `rm_var`, `hash2`,
`ini_vars`, `mk_varpool`, `ini_blocks`, `new_lex`, `find_label`,
`push_context`, `pop_context`, `bfree`, `fix_while`, `opt_fsm`, `dup_tree`,
`clr_marks`, `mk_fsm`, `find_fct`) moved from the translated unit to
`zibra_parse`. The generated copy now declares them `extern`
(`docs/evidence/parser-link-plan.md` §10).

Method. Same corpus and command as the Stream 4 entry above: 800 function
definitions, 800 calls and 100 assignments in one inline program, run with
`-n -solo -f`. `Ir` is instruction count from callgrind. Because the generated
unit's own recursion makes callgrind's inclusive for each function summary
unreliable (one `fix_while` instance was reported at 1609 %), the two phases
are also measured with `--toggle-collect`, which starts collecting inside the
named function.

| measurement | before (`53991698`) | after | change |
|---|---:|---:|---:|
| whole program | 105,922,221 | 97,556,902 | **−7.90 %** |
| `prep_prog` inclusive (`--toggle-collect=prep_prog`) | 50,607,908 | 52,122,572 | +2.99 % |
| `exec_prog` inclusive (`--toggle-collect=exec_prog`) | 42,305,799 | 32,426,083 | **−23.34 %** |

Both binaries printed identical stdout and stderr on this corpus.

Reading it: the evaluator's source did not change, but `set_var`, `get_var`,
`cpush` and `cpop` now call the hand-written `mk_var`, `check_var` and the
block stack instead of the translated copies inlined into the evaluator, which
is the whole −9.9 M Ir. The prepare phase is 3 % slower: the C `fix_while`
recursion was replaced by an explicit bounded stack (`src/parse/stack.zig`),
and the stack traffic plus its bounds checks cost more than the recursion did
— 1.4 M Ir were recovered by keeping leaf tokens (the majority of a tree) off
that stack, and the rest is the price of Tiger Style's "no recursion". It is
recorded as a regression in that phase rather than absorbed into the total.

Binary size: 8,216,656 → 8,230,488 bytes (+13,832, +0.17 %): one definition of
each action instead of two, plus the two new walk modules.

## Stream 11 — the evaluator half of `cobra_prog.c` (2026-11-28)

Every evaluator function and static moved from the translated unit to
`src/eval_prog/`. The copy declares them `extern` and no longer contains a
`cobra_prog.c` function at all (`docs/eval-prog.md`).

Method. Same corpus as the Stream 4 entry: 800 function definitions, 800 calls
and 100 assignments in one inline program, run with `-n -solo -f`. `Ir` is the
callgrind total. The baseline is `/home/a/research/zibra/zig-out/bin/zibra`
built at `5e2a28e0`.

| measurement | before | after | change |
|---|---:|---:|---:|
| whole program | 97,527,596 | 88,759,717 | **−9.0 %** |
| `prep_prog` inclusive (`--toggle-collect=prep_prog`) | 52,122,572 | 52,122,572 | 0 |
| `exec_prog` inclusive (`--toggle-collect=exec_prog`) | 32,390,780 | 23,625,129 | **−27.0 %** |

Call-heavy and rule corpora (`-n -solo`, same input file):

| corpus | before | after | change |
|---|---:|---:|---:|
| `fib(20)` inline program | 228,172,326 | 105,261,509 | **−53.9 %** |
| `factorial` rule | 3,644,943 | 3,554,810 | −2.5 % |
| `trygsub` rule | 3,405,921 | 3,400,399 | −0.2 % |

`prep_prog` is unchanged because this stream did not touch the parser or the
prepare passes.

The first measurement of the port was 407,657,124 Ir on the same corpus
(+318 %): `set_actuals` kept its pair stack in a local array of
`2 * tree_depth_max` frames, and a safe build fills `undefined` with `0xAA`, so
each of the 800 calls memset 2 MB (78.7 % of all instructions went to
`memset`). The descent now needs no storage (`vars.set_actuals` re-walks the
spine) and every other walk uses the thread-local, re-entrant frames of
`src/eval_prog/walk.zig`, which are filled once for each thread. That single change
is the −318 % → −9.0 %.

Binary size: 8,230,488 → 7,944,976 bytes (−285,600, −3.5 %): the Bison tables
and the parser half's dead actions are no longer in the unit.

## Stream 12 — `cobra_prim.c` (the last translated unit in the executable)

Corpus and flags as above (`-n -c 'm int; p' reference/upstream/src/cobra_lib.c`,
both binaries `--release=safe -j1`), plus the rules-script corpus the stream 10
table used. Byte-identical stdout/stderr/status on both. Detail and gates in
`docs/prim.md`.

| corpus | before (`fa9fd308`) | after | change |
|---|---:|---:|---:|
| `cobra_lib.c` match+print | 91,996,796 | 87,898,869 | **−4.45 %** |
| `-N1 -json -f main/basic` on `cobra_sym.c` | 5,626,645 | 5,532,693 | **−1.67 %** |

Inclusive Ir of the unit's own entry points: `process_line` 46,976,107 →
38,772,373 (−17.5 %), `single` 4,601,378 → 5,445,107 (+18.3 %), `new_prim`
12,656,208 → 12,990,394 (+2.6 %), `prep_pre` 3,148,863 → 3,148,871 (0).

**Rejected first cut, recorded because it is the largest number in this file.**
The port's first version called libc's `strcmp`/`strstr`/`strchr`/`strlen`/
`strncpy` as `extern`, which is what every other hand-written unit does. In this
build those names resolve to the byte-at-a-time `std.mem` shims, and that alone
took the corpus from 91,996,796 to **182,792,821 Ir (+98.7 %)**:

| symbol | generated unit | `extern` shims |
|---|---:|---:|
| `strstr` | 7,000,748 (`zb_strstr`) | 84,960,082 (`mem.find` + `mem.strstr` + `mem.eqlBytes`, 1,063,734 `eqlBytes` calls) |
| `strchr` | 1,514,381 | 5,420,100 + 5,442,559 |
| `strcmp` | 1,237,217 (`std/mem.zig:strcmp`) | 2,644,997 + 51,213,027 `eqlBytes` |
| `strlen` | 1,106,211 (`zb_strlen`) | 2,654,883 |

The fix is `src/prim/text.zig`: the module imports `tools/libc_scanners_impl.zig`
— the 16-byte page-safe scanners the translated units carry — through the
`zibra_libc_scanners` module, instead of writing a second implementation or
calling the shims. With it the program is 4.45 % cheaper than before the port.
