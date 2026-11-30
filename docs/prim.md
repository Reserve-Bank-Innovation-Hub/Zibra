# `cobra_prim.c` in hand-written Zig

Status: **landed in this worktree**. `src/prim/` owns every function and every
exported variable of `cobra_prim.c`.`main.zig`, `apps_entry.zig` and
`find_taint_entry.zig` import the hand-written module (`zibra_prim`) instead of
the translated unit, so **no generated body is compiled into the engine or into
any checker any more**. `reference/**` is untouched: the generated
`reference/generated/src/cobra_prim.zig` stays in the tree as the replay oracle
that `tools/replay.zig` compares against, and it is the reference for the
differential runs below.

Worktree `/home/a/.local/share/opencode/worktree/544560/rw-prim`, branch
`rw-prim`, based on `fa9fd308`. Patch: `/tmp/opencode/rw-prim-1.patch`.

## 1. What the unit was

`reference/upstream/src/cobra_prim.c` is 1,012 C lines, 37 functions. It is the
step between the preprocessor and every later pass: `process_line` turns one
formatted preprocessor line into one `Prim` token, `new_prim` records the
position and links it into the worker's chain, `single`/`triple` maintain the
bracket stacks, `remember`/`seenbefore`/`findfile` keep the file table,
`post_process` merges the workers' chains, `fix_imbalance` repairs `{}` links,
`check_args` expands `$COBRA`/`$ARGS`/`$FLAGS`, and `cobra_nxt` … `cobra_tag`
are the cursor the standalone checkers walk. It also owns the chain's exported
endpoints (`pre`, `plst`, `cur`, `prim`, `count`, `tfree`, `tnew`) and the
heap-bucket token recycler.

## 2. Module map

| File | Lines | Owns (C function) |
|---|---:|---|
| `src/prim_entry.zig` | 59 | module root. The references that keep the exports in the link |
| `src/prim/limits.zig` | 55 | every capacity (`NHASH`, `NDEPTH`, `CURLY_b`…), `HEADER`, `NBUCKETS`, `MAXYYTEXT` |
| `src/prim/abi.zig` | 308 | the engine globals, libc calls, heap and driver entry points the layer calls. The `Pre` accessors.`c_assert`, `die_like_c`, `text_of`/`typ_of` |
| `src/prim/state.zig` | 46 | `pre`, `plst`, `cur`, `prim`, `count`, `tfree`, `tnew` (exported) |
| `src/prim/heap.zig` | 45 | the two allocation idioms, with the C's caller ids |
| `src/prim/hash.zig` | 52 | `fhash`, bucket selection |
| `src/prim/sizes.zig` | 56 | the C's mixed-width `int`/`size_t` conversions in `check_args` |
| `src/prim/buckets.zig` | 33 | the recycle-bucket rule |
| `src/prim/text.zig` | 53 | the six string primitives, imported from the engine's vector scanners |
| `src/prim/builder.zig` | 160 | `new_prim`, `basic_prim` |
| `src/prim/brackets.zig` | 177 | `single` (`Put`/`Lnk`), `sanitycheck` |
| `src/prim/line.zig` | 159 | `process_line`, `nxt_field`, `triple` |
| `src/prim/recycle.zig` | 92 | `recycle_token` |
| `src/prim/table.zig` | 232 | `remember`, `seenbefore`, `findfile`, `clr_files`, `get_file` |
| `src/prim/args.zig` | 253 | `check_args`, `listfiles`, `dogrep` |
| `src/prim/imbalance.zig` | 173 | `fix_imbalance`, `try_fix`, `rebind_curly` |
| `src/prim/merge.zig` | 219 | `post_process` |
| `src/prim/scan.zig` | 99 | `rescan`, `prep_pre`, `rem_file` |
| `src/prim/walk.zig` | 123 | `cobra_nxt`, `cobra_prv`, `cobra_txt`, `cobra_bfnm`, `cobra_fnm`, `cobra_lnr`, `cobra_typ`, `cobra_rewind`, `cobra_range`, `cobra_tag` |
| `src/prim/prim_test.zig` | 110 | focused tests for the pure parts, pinned to the C |

`src/build/engine.zig` gains the module (`zibra_prim`, rooted at
`src/prim_entry.zig`, importing `zibra_pattern` for `Prim`/`Files`, `zibra_lex`
for `Pre`, and `zibra_libc_scanners` for the string primitives), attaches it in
`Engine.attach` so the executable and every checker get it, and adds it to the
instrumented trace root.`build.zig` passes it to that root.
`zibra_libc_scanners` is a module rooted at `tools/libc_scanners_impl.zig`, the
one implementation of the six primitives the translated units carry, so the
hand-written layer runs the same scanners instead of a third copy (§6).
`src/build/sources.zig` adds `src/prim/prim_test.zig` as a test root of its own
(it imports no engine module).

## 3. Symbol table

"Ported" = hand-written in `src/prim/`. "Private" = `static` in the C, so no C
symbol. It is a module-local `fn` here.

| C function | hand-written file | status |
|---|---|---|
| `cobra_nxt`, `cobra_prv`, `cobra_txt`, `cobra_bfnm`, `cobra_fnm`, `cobra_lnr`, `cobra_typ`, `cobra_rewind`, `cobra_range`, `cobra_tag` | `walk.zig` | ported |
| `fhash` (private) | `hash.zig` | ported |
| `dogrep`, `check_args`, `listfiles` | `args.zig` | ported |
| `findfile`, `seenbefore`, `remember`, `clr_files`, `get_file` | `table.zig` | ported |
| `seen_one` (private), `already_there` (private), `reset_fp` (private) | `table.zig` | ported |
| `rebind_curly` (private), `try_fix` (private), `fix_imbalance` | `imbalance.zig` | ported |
| `recycle_token` | `recycle.zig` | ported |
| `new_prim` (private), `basic_prim` | `builder.zig` | ported |
| `nxt_field` (private), `triple` (private), `process_line` | `line.zig` | ported |
| `single` (private), `sanitycheck` | `brackets.zig` | ported |
| `rescan`, `prep_pre`, `rem_file` | `scan.zig` | ported |
| `post_process` | `merge.zig` | ported |
| `pre`, `plst`, `cur`, `prim`, `count`, `tfree`, `tnew` (variables) | `state.zig` | ported (`pub export var`) |
| `free_tokens` (private) | `builder.zig` | ported |
| `jmptbl` (private) | `imbalance.zig` | ported |
| `files`, `frr`, `nfh` (private) | `table.zig` | ported |

37 of 37 C functions are hand-written. 31 of them are exported under the same C
names, the other 6 were `static`. The generated unit additionally defined the
translator's libc prelude (`strlen`, `strcmp`, `strncmp`, `strchr`, `strstr`,
`strncpy`, `__isspace`) and the injected `zb_*` scanner container. None of those
are needed any more, because the hand-written code calls libc directly (see §7.4).

## 4. No generated body is compiled

```sh
$ grep -rn "cobra_prim.zig" --include='*.zig' . | grep -v '^./reference/' | grep -v '^./docs/'
    (no output)
$ grep -rn "@import(\"reference/generated" main.zig apps_entry.zig find_taint_entry.zig
    (no output)
```

`reference/generated/src/cobra_prim.zig` is read only by `tools/replay.zig`
(oracle), the generators, and the differential C build. The three inventory
files under `tooling/cache-build/o/*/main.zig` that still mention it are build
cache artefacts from an older run, not sources.

## 5. Behaviour

Byte-for-byte comparisons of stdout, stderr and the termination status, against
a pinned C build compiled with
`zig cc -O2 -std=c99 -UNDEBUG -DYY_NO_INPUT` over the 16 engine units (no
`cobra_stub.c`), and against the pre-change binary (`fa9fd308`).

| corpus | result |
|---|---|
| 170 inline programs (`docs/evidence/parse-link-corpus.txt`) | `SUMMARY cases=170 passed=168 failed=2` |
| the same with `-d` (token trace) | `SUMMARY cases=170 passed=168 failed=2` |
| 84 evaluator-heavy programs (`docs/evidence/eval-prog-corpus.txt`) | `SUMMARY cases=84 passed=84 failed=0` |
| 13 shipped rule programs (`docs/evidence/parse-link-rule-diff.sh`) | `SUMMARY same=13 differ=0` |
| the same 13 with `-d` | `SUMMARY same=13 differ=0` |
| `-preserve` dot dumps (AST) on a while/if program | identical |
| `-preserve` dot dumps (FSM) | one label (`N11:5` vs `N11:4`); **identical before and after this change** — pre-existing, in the CFG unit, not touched here |

The two non-matching inline programs are the pre-existing `print hash("abc")`
and `print .5` cases: the pre-change binary differs from the C in exactly the
same way (both are `all_differ`), so they are not regressions from this stream.

Beyond those corpora, twelve command-line spot checks were run candidate vs C
(`/tmp/opencode/rwprim/spot.sh`): `F`, `F cobra_sym`, `G global_n`,
`G zzzzzznotpresent`, `!echo $ARGS` (one and two files), `!echo $COBRA`,
`!echo $FLAGS`, `-vv -c 'm int; p'`, `-N2 -vv …`, `-stream 400 -margin 20 …`,
and three on an unbalanced-brace file (`-v -c 'm int; p'`, `-v -c 'fix; p'`,
`-v -pe int`). Ten match byte for byte. The two that do not match in both the
pre-change binary and this one: `-N2 -vv` prints heap addresses (`-- 0x34fa630
-> 0x3503418`), and `-v -pe` prints `bindings: 0` where the C prints
`bindings: (nil)` and omits `anychange: 1` — both in the TE/verbose trace, not
in this unit.

The differential suite caught one real defect in the first cut of the port:
`recycle_token`'s margin walk asserts `count <= stream_margin + 1` (the C's
`cnt++` counts the token it stops on), and the initial `count <= stream_margin`
fired under `-stream 1024 -stream_margin 1` (`mode-extension streaming input
preserves exact limits`). The assert was corrected, not deleted; the case now
passes and the C's `-stream`/`-stream_margin` accounting is unchanged.

## 6. Ir

Two corpora, callgrind, both binaries `--release=safe`, byte-identical output.
`refs` is the whole run including start-up, which is what the other stream
tables record.

```sh
valgrind --tool=callgrind --callgrind-out-file=OUT ./zig-out/bin/zibra …
```

| corpus | before (`fa9fd308`) | after | delta |
|---|---:|---:|---:|
| `-n -c 'm int; p' reference/upstream/src/cobra_lib.c` | 91,996,796 | 87,898,869 | **−4,097,927 (−4.45 %)** |
| `-n -N1 -json -f reference/upstream/rules/main/basic.cobra reference/upstream/src/cobra_sym.c` | 5,626,645 | 5,532,693 | **−93,952 (−1.67 %)** |

Inclusive Ir of the entry points the unit owns (the generated unit inlined
`triple` into `process_line`, so only the totals are comparable for that one):

| entry | before | after | delta |
|---|---:|---:|---:|
| `process_line` | 46,976,107 | 38,772,373 | −8,203,734 (−17.5 %) |
| `new_prim` | 12,656,208 | 12,990,394 | +334,186 (+2.6 %) |
| `single` | 4,601,378 | 5,445,107 | +843,729 (+18.3 %) |
| `prep_pre` | 3,148,863 | 3,148,871 | 0 |
| `post_process` | 3,185 | 3,227 | +42 |

`new_prim` and `single` are slightly more expensive: the C inlined `hmalloc` +
`strcpy` into `new_prim`, and the port keeps `heap.dupe` as a named helper with
the caller id passed in, plus the entry asserts. Both are inside their callers'
savings.

### The first cut, and what it cost

The first version of the module called libc's `strcmp`/`strstr`/`strchr`/
`strlen`/`strncpy` as `extern`, the way every other hand-written unit does. In
this build those names resolve to byte-at-a-time `std.mem` shims, and on the
4,152-line corpus that alone took the program from **91,996,796 to
182,792,821 Ir (+98.7 %)** — `mem.eqlBytes` 51.2 M and `mem.find` 18.8 M,
against 7.0 M for the generated unit's vector `strstr`. That measurement is why
`src/prim/text.zig` exists: it imports the engine's own page-safe scanners
(`tools/libc_scanners_impl.zig`, the text `tools/libc_scanners.zig` injects into
every translated unit) rather than a second implementation, and the program is
4.45 % cheaper than before the port. Every corpus above was re-run after the
change. The differential results in §5 are from the final tree.

## 7. Deviations

1. **The C's asserts are spelled with the C's own position.** `abi.c_assert`
   calls `__assert_fail` with `reference/upstream/src/cobra_prim.c`, the C's line
   number and the C function's name, so a violated expectation prints the
   reference's bytes and aborts with `SIGABRT` instead of a Zig panic. All
   twenty-one `assert`s of the C are ported this way: `a > p` (182),
   `strlen(c)+strlen(p) < n` (213), `strlen(c)+strlen(x) < n` (220),
   `strlen(c)+strlen(f->s)+2 <= n` (234), `strlen(c)+strlen(p) <= n` (241),
   `n >= 0 && n < NHASH` (422, 882), `cid >= 0 && cid < Ncore` (487, 570, 587,
   623, 671, 703, 747), `p->txt && strlen(p->txt) == p->len` (508), `n < NHASH`
   (695), `Px.lex_lineno == y` (751), `strcmp(Px.lex_fname, z) == 0` (754),
   `prim != NULL && plst != NULL` (956), `pre[0].lex_prim != NULL` (957),
   `!Px.lex_plst` (967). The other 162 asserts in `src/prim/` are new: entry
   validation of every parameter and the invariants the C leaves implicit
   (bucket bounds, chain ends, level ranges). The new ones panic with Zig's
   message, because no C program reaches them.
2. **A null link the C dereferences raises `SIGSEGV`.** `cobra_range`'s walk past
   the last token and `fix_imbalance`'s declarator scan both read through a null
   pointer in the C. `abi.die_like_c` raises the same signal instead of panicking,
   so the exit status is comparable.
3. **`get_file`'s bucket cursor saturates.** The C increments `nfh` on every
   call, past `NHASH`, and answers null. After 2^31 calls that is signed overflow
   (undefined). The port stops at `NHASH` and answers null, the same answer
   without the undefined step.
4. **libc rather than the injected scanners.** The generated unit called
   `tools/libc_scanners.zig`'s 16-byte vector `strlen`/`strcmp`/`strncmp`/
   `strchr`/`strstr`/`strncpy`. The hand-written module calls libc's, as every
   other hand-written unit does (`src/pattern/abi.zig`, `src/driver/abi.zig`).
   `src/prim/text.zig` imports that one implementation through the
   `zibra_libc_scanners` module, so the layer runs the same scanners the
   translated units ran instead of the byte-at-a-time shims `extern strcmp`
   resolves to in this build. §6 records what the shims cost (+98.7 % before the
   change). The scanners are libc's semantics for these uses: every comparison
   here is against `0`, `strncpy` zero-fills, `strchr(s, 0)` finds the
   terminator, and a vector load never crosses a 4 KiB page boundary.
5. **`text_of`/`typ_of` read a null field as `""`.** The C stores `""` for a
   token with no class or text and dereferences it. The port treats a null field
   as the same empty string, so a corrupted record prints `""` instead of
   crashing. No path in the engine writes a null field.
6. **The `{}` repair allocates from the arena.** `try_fix`/`rebind_curly` keep the
   C's `emalloc(sizeof(JumpTbl), 70/71)` nodes in the C's LIFO chain, with the
   same caller ids, so `-MaxMem` and `-vv` memory accounting are unchanged.
   `src/pattern/pattern.zig`'s `rebind_curly` uses a fixed array instead, but that
   is the rewrite's own `Token` type, not this C-ABI path.
7. **LLP64.** The residue plan (§7 of `generated-residue-plan.md`) listed
   `cobra_prim.zig`'s `@bitCast(@as(c_long, …))` at lines 1183/1355/1681 as a
   Windows blocker that could not be edited because the unit was pinned. It is
   hand-written now: `fhash` uses `c_ulong` exactly as the C does (32 bits on
   LLP64, which is what the C computes there too), and the two `check_args`
   conversions go through `isize`/`usize` and `c_long`/`c_ulong` in the C's
   order, so no LP64 assumption is left in this unit. The cross builds have
   their own, still-open blockers (`src/build/platforms.zig`). Nothing here was
   cross-compiled or run.

## 8. Gates

All commands in the worktree above, one at a time, `-j1`, `--release=safe`.

| gate | result |
|---|---|
| `zig build` | exit 0 |
| `zig build test` | exit 0, `114/114 steps succeeded; 31/31 tests passed` |
| `zig build test-replay` | exit 0, `56/56 units identical` on each of `x86_64-linux-musl`, `x86_64-macos`, `aarch64-macos`, `x86_64-windows-gnu` |
| `zig build test-src` | exit 0, `11/11 steps succeeded; 245/245 tests passed` (240 before. The five new ones are `src/prim/prim_test.zig`) |
| `zig build test-tools` | exit 0, `35/35 steps succeeded` |
| `zig build apps` | exit 0, `58/58 steps succeeded` |
| `zig fmt --check src/prim/*.zig src/prim_entry.zig` | exit 0 |
| `scripts/tiger_style.sh zig-out/bin/zibra reference/rules/main/tiger_zig.baseline src/prim` | exit 0. Every rule at or below its recorded count (the scanner this row used was removed when the gate moved to Zibra's rule set) |

`zig build test-src` prints `error: the number of \( (1) and \) (0)
meta-symbols don't match / input: \(a` from `src/driver_test.zig`'s negative
case. The step still succeeds (exit 0, 245/245), and the pristine tree prints
the same line — it is the test's own expected diagnostic, not a failure.

`test-replay` reads the retained `intermediate/**/*.c` and `*.raw.zig` trees
(the generator's previous run, git-ignored) before it regenerates them, so a
fresh worktree needs those directories copied in from a populated checkout. With them the four targets are 56/56.

`nm -g --defined-only zig-out/bin/zibra` lists the same 722 symbols with the
same types before and after (sorted diff empty). The 31 exported functions above
and the seven exported endpoints are among them.

Binary size: 7,945,512 → 7,966,168 bytes (+20,656, +0.26 %). The generated unit
was 3,154 lines of mostly prelude and inlined helpers. The hand-written module
carries the same code plus its entry assertions.

`reference/**` is unchanged (`git status` clean there), so `zig build test-replay`
still compares the generator's output against the same commits.

## 9. What remains

* The cross-target blockers of `generated-residue-plan.md` §7 that are not in
  this unit (the missing Darwin/MinGW C-symbol seam, the `Io.File.Permissions`
  mismatch, the AArch64 `SIG_IGN` pointer) are untouched.
* `src/prim/abi.zig` (308) and `src/prim/args.zig` (253) are the two longest
  files. Each answers one question (the C surface, the expansion) and every
  function is inside the 70-line/100-column limits. Total: 2,504 lines against
  1,012 C lines and 3,154 generated ones.

## 10. Batches

One batch: `cobra_prim.c`'s exports are interdependent (`sanitycheck` runs from
the lexer's end-of-file hook, `post_process` calls `fix_imbalance` and the table,
`remember` is called by the lexer and `cobra_nxt` by the checkers), so a partial
hand-written unit would need the for each symbol copy-and-patch seam to keep the
generated bodies callable — the opposite of the goal. With the unit's 31
exports written once, `main.zig` imports `zibra_prim` and the translated unit
leaves the link in the same commit. Patch: `/tmp/opencode/rw-prim-1.patch`
(28 files: 20 new, 8 edited; +2,883 / −3).

The link now contains no translated *body*: the three patched copies
(`intermediate/generated/prep/cobra_prep.zig`, `.../src/cobra_lib.zig`,
`.../src_prog/cobra_prog.zig`) hold type declarations, `extern` declarations and
59 one-line delegations in `prep`, and `reference/generated/src/cobra_prim.zig`
is not compiled at all.
