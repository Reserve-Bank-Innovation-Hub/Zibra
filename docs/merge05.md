# Merge 0.5 — shared types and ownership into stream 1b

Base: `e225a058` (stream 1b). Other side: `rw05-types` at `1648d0c1` + stream
0.5's uncommitted work. Result: this tree, uncommitted, every gate green.

Both sides touched `src/pattern/pattern.zig`, `src/token/*`, `src/zibra.zig`,
`build.zig` and `main.zig`, so this was a real merge. Nothing under
`reference/` changed and nothing was committed.

## 1. What was reconciled

| File | Source | Reconciliation |
|---|---|---|
| `src/types.zig` | 0.5 | Kept whole: the only `Token`, `Pattern`/`Prim`, `Operator`, `Side`, `Kind`, `operator_of`, `side_of`. |
| `src/owner.zig`, `src/owner_tests.zig`, `src/stdx/string_map.zig` | 0.5 | Kept whole; nothing in 1b touched them. |
| `src/token/token_pool.zig`, `src/token/token_pool_tests.zig` | 0.5 | Kept whole; flat `std.bit_set.Static` production pool plus the chunked fallback and `acquire_interned`. |
| `src/memory/pool.zig`, `src/memory/pool_chunked.zig` | 0.5 | Kept whole (`Static` free set, `static_slot_count_max` budget). 1b did not touch them. |
| `src/constants.zig` | 0.5 | Kept whole (`nesting_depth_max`, `name_bytes_max` and their asserts). |
| `src/pattern/pattern.zig` | 0.5 | Kept whole: `PrimitiveStack`, `link`, `rebind_curly`, `range_count`, `range_at`, importing `../types.zig`. 1b's copy of this file only differed by carrying the type declarations that 0.5 moved out (REPORT §2). |
| `src/pattern/pattern_pool.zig`, `src/pattern/pattern_tests.zig` | 0.5 | Kept whole, retargeted at `types.Pattern`/`types.Token`. |
| `src/pattern/list.zig`, `match.zig`, `list_tests.zig`, `match_tests.zig`, `engine_stubs.zig` | 1b | Kept: the exported C symbols and their tests are untouched in behaviour; only the import of the ABI records changed (`types.zig` → `abi.zig`). |
| `src/pattern/abi.zig` | 1b | Was `src/pattern/types.zig`. **Renamed**, because the tree must not hold two `types.zig` files that mean different things (`src/types.zig` = rewrite types, this one = C ABI records for the still-translated units). Content unchanged apart from the header and the local alias `types` → `abi`. |
| `src/pattern_entry.zig` | 1b + merge | Root stays in `src/` so `../constants.zig`, `../types.zig` and `../token/…` resolve. Re-exports `pattern`, `list`, `match`, `types`, `owner` and restores the `comptime { _ = list; _ = match; }` block (see §3). |
| `src/zibra.zig` | 0.5 + 1b | Union of both test blocks: `types_tests`, `owner_tests`, `token/token_pool_tests`, `pattern/pattern_tests` (0.5) **and** `pattern/list_tests`, `pattern/match_tests` (1b). `pub const types`/`owner` kept. |
| `build.zig`, `main.zig` | 1b | Unchanged: one `zibra_pattern` module rooted at `src/pattern_entry.zig`, attached to the executable and to the thread-trace target; `main.zig` imports it in place of the two generated units. |
| `docs/stream1a.md`, `docs/stream1b.md`, `docs/stream05.md` | both | Kept as written (historical records of their streams). |

Deleted: `src/token/token.zig`, `src/token/token_tests.zig` (0.5 deletes them in
favour of `src/types.zig` / `src/types_tests.zig`), and the stray root-level
`zibra.zig` (§4).

## 2. Duplicate declarations removed

```
$ grep -rn "pub const Token = struct\|pub const Pattern = struct" src/
src/types.zig:10://! declaration point: `grep -c "pub const Token = struct" src/` is one, and the
src/types.zig:75:pub const Token = struct {
src/types.zig:262:pub const Pattern = struct {

$ find src -name "types.zig"
src/types.zig
```

Line 10 is the module header quoting the gate; the declarations are lines 75 and
262 and both are in `src/types.zig`. At the merge base they were split: `Token`
in `src/token/token.zig`, `Pattern` in `src/pattern/pattern.zig`, with the
pattern module re-exporting the token module's names. Keeping 0.5's `types.zig`
*and* 1b's `pattern.zig` would have produced exactly two `Pattern`
declarations, so `pattern.zig` was taken from 0.5 (which imports the types) and
`token.zig` was deleted. `Prim` is an alias, not a second type
(`src/types.zig:400`), and `nesting_depth_max` is declared once, in
`src/constants.zig:39`; `src/types.zig:28` and `src/pattern/pattern.zig:51` are
one-line aliases that the pool sizes and the opener-stack arithmetic read.

## 3. `e225a058` did not link, and had to be repaired first

The merge base does not build. `e225a058` moved the `zibra_pattern` module root
from `src/pattern/pattern.zig` to `src/pattern_entry.zig` but dropped the
`comptime { _ = list; _ = match; }` block that referenced the two units, so the
module root was imported and discarded by `main.zig` and the units' exported
symbols never reached the link:

```
$ /usr/bin/zig build --release=safe -j1        # at e225a058, before this merge
error: ld.lld: undefined symbol: bot
... 15 compilation errors
```

The 15 symbols were `add_bot add_match add_pattern add_top bot ini_lists
list_stats llength obtain_el pop_bot pop_top put_match release_el top unlist` —
exactly the `pub export fn` set of `list.zig`/`match.zig`. Restoring the block in
`src/pattern_entry.zig` (with the reason written down there) makes the units part
of the compilation again and the tree link. This is not an incidental fix: it is
the only way the merge could be measured against a working stream 1b at all, and
the baseline binary in §7 is `e225a058` plus this block and nothing else.

## 4. The stray root `zibra.zig`

Commit `630b08b7` also added a `zibra.zig` at the repository root. It is a copy
of `src/zibra.zig` whose imports (`core/core.zig`, `lang/…`, `stdx/…`) do not
resolve from the root directory, so `zig test zibra.zig` fails with
`unable to load "core.zig": FileNotFound`, and nothing in `build.zig`, `tools/`
or `docs/` refers to it. It is the file stream 1b *meant* to edit: its two
additions (`list_tests`, `match_tests`) are now in the live root, `src/zibra.zig`
(the root `test-src` compiles). The dead copy was deleted.

## 5. Gates (exact output)

```
$ /usr/bin/zig build --release=safe -j1
(no output)
BUILD_EXIT=0

$ /usr/bin/zig build test --release=safe -j1 --summary all
...
replay x86_64-linux-musl: 56/56 units identical
replay x86_64-macos: 56/56 units identical
replay aarch64-macos: 56/56 units identical
replay x86_64-windows-gnu: 56/56 units identical
...
Build Summary: 124/124 steps succeeded; 31/31 tests passed
+- run test 30 pass (30 total) 9s MaxRSS:875M
+- test-schedules success
   +- run test 1 pass (1 total) 422ms MaxRSS:70M
TEST_EXIT=0          real 6m47.972s

$ /usr/bin/zig build test-schedules --release=safe -j1 --summary all
Build Summary: 8/8 steps succeeded; 1/1 tests passed
test-schedules success
+- run test 1 pass (1 total) 387ms MaxRSS:72M
SCHED_EXIT=0

$ /usr/bin/zig build test-src --release=safe -j1 --summary all
Build Summary: 3/3 steps succeeded; 153/153 tests passed
test-src success
+- run test 153 pass (153 total) 3s MaxRSS:34M
TESTSRC_EXIT=0

$ /usr/bin/zig test src/zibra.zig -OReleaseSafe     # the same 153, one line
All 153 tests passed.

$ /usr/bin/zig build test-replay --release=safe -j1
replay x86_64-linux-musl: 56/56 units identical
replay x86_64-macos: 56/56 units identical
replay aarch64-macos: 56/56 units identical
replay x86_64-windows-gnu: 56/56 units identical
REPLAY_EXIT=0

$ /usr/bin/zig build apps --release=safe -j1               (no output) APPS_EXIT=0
$ /usr/bin/zig build distribution --release=safe -j1       (no output) EXIT=0
$ /usr/bin/zig build editors --release=safe -j1            (no output) EXIT=0
$ /usr/bin/zig build test-editors --release=safe -j1       (no output) EXIT=0
$ /usr/bin/zig build test-web --release=safe -j1
ℹ tests 17
ℹ pass 17
ℹ fail 0
TESTWEB_EXIT=0
```

Test count, measured rather than assumed:

```
$ zig test src/zibra.zig -OReleaseSafe      # /tmp/opencode/base-e225a058
All 106 tests passed.
$ zig test src/zibra.zig -OReleaseSafe      # rw05-types (stream 0.5 alone)
All 119 tests passed.
$ zig test src/zibra.zig -OReleaseSafe      # this tree
All 153 tests passed.
```

153 = 119 (0.5) + 34 (1b: 14 `list_tests`, 18 `match_tests`, 2
`engine_stubs`). The 34 are the point: at the merge base they were **not running
in the gate**. `630b08b7` added them to the root-level `zibra.zig` copy of §4,
never to `src/zibra.zig`, so `test-src` at `e225a058` reports 106 tests, not the
114 `docs/stream1b.md` records; the merge wires them into the live root, where
they pass.

No test from either side was dropped. Comparing the runner's name list at the
base and the merge, the only names that disappear are the 11 `token_tests.zig`
cases (7 record, 4 pool), and all 11 reappear with identical names under
`types_tests.zig` (7) and `token_pool_tests.zig` (4); every `pattern_tests` name
survives. The 47 net new tests are 14 list + 18 match + 2 fake-engine (1b) and
9 ownership + 2 ownership-row + 1 production-pool + 1 flat-free-set (0.5).

### Style

```
$ /usr/bin/zig fmt --check src/types.zig src/types_tests.zig src/owner.zig \
    src/owner_tests.zig src/constants.zig src/zibra.zig src/pattern_entry.zig \
    src/pattern/*.zig src/token/*.zig src/memory/*.zig src/stdx/*.zig build.zig main.zig
FMT_EXIT=0

$ /usr/bin/zig run tools/tiger_style_scan.zig -- src/types.zig src/owner.zig \
    src/token/*.zig src/pattern/*.zig src/memory/*.zig src/stdx/*.zig
SUMMARY	funcs=182	over_len=1	over_cols=0	low_assert=31	uppercase=3	lines_over_cols=0
```

`zig fmt --check src/` (the whole directory, not just the touched files) still
reports six generated Windows translation units under
`src/platform/windows/{generated,host-generated}/` (`regcomp.zig`,
`regerror.zig`, `regexec.zig`, `tre-mem.zig`), and reports exactly the same six
at `e225a058`; they are translator output, not source, and this merge did not
edit them.

The non-zero counts are not the merge's. Split by origin:

```
0.5 files (types, owner, token_pool{,_tests}, pattern{,_pool,_tests}, memory/*, string_map)
SUMMARY	funcs=92	over_len=1	over_cols=0	low_assert=0	uppercase=0	lines_over_cols=0
1b files (abi, list, list_tests, match, match_tests, engine_stubs)
SUMMARY	funcs=79	over_len=0	over_cols=0	low_assert=23	uppercase=0	lines_over_cols=0
src/stdx/jsonrpc.zig (pre-existing; caught by the gate's `src/stdx/*.zig` glob)
SUMMARY	funcs=11	over_len=0	over_cols=0	low_assert=8	uppercase=3	lines_over_cols=0
```

`over_len=1` is `string_map_type`, a comptime container factory whose body *is*
the container (documented in `docs/stream05.md`). The 23 `low_assert` rows are
3–6-line test helpers and accessors in 1b's files; the 8 + 3 are pre-existing
`jsonrpc.zig` (`jsonStringify` and its helpers). Neither was introduced here, and
no file this merge changed regressed.

## 6. Behaviour

```
$ ./zig-out/bin/zibra -n -c 'm int; p' reference/upstream/src/cobra_lib.c   > merge.out
$ <baseline>/zig-out/bin/zibra -n -c 'm int; p' reference/upstream/src/cobra_lib.c > base.out
base_exit=0
merge_exit=0
stdout identical
stderr identical        # both: "error: cannot open ~/.cobra : check tool configuration"
```

## 7. Instructions and wall clock

Baseline: `e225a058` + the link repair of §3, built in
`/tmp/opencode/base-e225a058` with `/usr/bin/zig build --release=safe -j1`. This
is the only way to have a working 1b binary; the repair restores a `comptime`
reference and changes no runtime code of `list.zig`/`match.zig`.

`valgrind --tool=callgrind`, same cwd, same relative corpus argument, three runs
each (all runs identical to the instruction):

| Binary | Ir (total) | Wall clock, `bench.sh … 9` (median) |
|---|---:|---:|
| `e225a058` + link repair | 181,008,110 | 12 ms (runs 13 13 12 12 12 12 12 12 12) |
| this merge | 181,007,019 | 12 ms (runs 15 12 12 19 12 12 11 11 11) |
| **delta** | **−1,091 (−0.0006 %)** | **0 ms (0 %)** |

```
$ sh tools/bench.sh reference/upstream/src/cobra_lib.c 9      # this tree
corpus: reference/upstream/src/cobra_lib.c (4152 lines)
pin: taskset -c 0
zibra runs: 15 12 12 19 12 12 11 11 11
median_ms:12
cobra runs: 16 11 12 11 11 11 13 19 14
median_ms:12
ratio_zibra_over_cobra: 1.000

$ sh tools/bench.sh reference/upstream/src/cobra_lib.c 9      # baseline tree
corpus: reference/upstream/src/cobra_lib.c (4152 lines)
pin: taskset -c 0
zibra runs: 13 13 12 12 12 12 12 12 12
median_ms:12
cobra runs: 12 13 12 12 13 12 12 12 12
median_ms:12
ratio_zibra_over_cobra: 1.000
```

Host: 16 CPUs, load average 1.43 / 1.40 during the two benches, engine pinned to
CPU 0.

**Magnitude caveat, recorded rather than hidden.** A first pair of callgrind runs
reported 202,430,616 vs 181,007,019 (−10.6 %). That was a measurement error: the
baseline was invoked with an *absolute* corpus path and the merge with a
relative one, and `-n`-mode work depends on the path string (`strstr`,
`vfscanf`, output). Both binaries' `c_lex`, `vfscanf`, `printf_core`, `memset`
and `strstr` have identical sizes and addresses (`nm --print-size`), and with
the same argument the difference is the 1,091 above. The −10.6 % figure must not
be quoted.

## 8. Budget

Within: behaviour byte-identical, wall clock equal (12 ms both, Cobra also 12 ms),
cumulative instruction total 0.0006 % lower, against an allowed 0.5 %.

## 9. Dropped

Nothing. No gate was skipped and no test was removed. Two notes:

1. `src/pattern/types.zig` was renamed to `src/pattern/abi.zig` rather than
   merged into `src/types.zig`. Moving the C ABI records (`Prim`, `TList`,
   `Bound`, `Match`, `Store`, `Named`, `ThreadLocal_te`) into `src/types.zig`
   would put a lowercase `prim` beside the uppercase `Prim = Pattern` alias in
   one file — the same confusion this stream exists to remove. The ABI file is
   transitional: it disappears when the last translated unit that hands these
   records across a boundary is rewritten.
2. `docs/stream05.md` records a 119-test `test-src` run and a grep showing one
   `Token`/`Pattern` declaration; both are still accurate statements about its
   own tree. The merged tree is 153 tests, and the grep output is in §2.
