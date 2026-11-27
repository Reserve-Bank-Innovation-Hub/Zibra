# Stream 3 — `cobra_array.c` in hand-written Zig

Worktree: `/home/a/.local/share/opencode/worktree/544560/rw3-arrays`,
HEAD `f6e6cfe8`. Nothing is committed. `reference/**`, `deps/**`,
`src/lang/**`, `src/lsp/**`, `src/core/**` and the lockfiles are untouched.
Tracked changes are `main.zig`, `src/pattern_entry.zig`, `src/zibra.zig`,
`src/constants.zig`, `src/owner.zig`, `src/pattern/abi.zig` and
`src/pattern/engine_stubs.zig`. The new files are under `src/pattern/`.

## 1. What landed

| File | Lines | C reference | C lines | What it is |
|---|---:|---|---:|---|
| `src/pattern/array.zig` | 443 | `cobra_array.c` | 874 | exported C ABI, scope rules, unify, split |
| `src/pattern/array_store.zig` | 687 | `cobra_array.c` | — | fixed-capacity per-worker table |
| `src/pattern/variable.zig` | 274 | `cobra_prog.c` `Var_nm` | — | per-worker variables and scopes (not wired) |
| `src/pattern/array_tests.zig` | 468 | `cobra_array.c` | — | 9 tests |
| `src/pattern/variable_tests.zig` | 153 | `cobra_prog.c` | — | 7 tests |

Line composition: `array.zig` + `array_store.zig` are 1,130 lines against 874 C
lines (1.29×). Counting code lines only: 337 + 541 = 878, i.e. **1.00× of the
C**. `array_store.zig` is above the 400-line target because one C record's
twenty operations stay one `Store` interface; splitting them into free
functions would move the same code into two files and weaken the boundary.

## 2. Mapping table

| C function (`cobra_array.c`) | Zig | Test |
|---|---|---|
| `looktyp` | `array.looktyp` | ABI test prints the `S` type-conversion diagnostic |
| `find_array` | `array_store.Store.find_array` | scope, exhaustion, property |
| `resize_array` | removed — fixed `array_bucket_count` | `hash_index` equality; §5 |
| `get_array_element` | `Store.get_element` | append, property, ABI |
| `set_array_element` | `Store.set_element` | append, ABI, `array-large-value` differential |
| `find_array_element` | `Store.find_element` | ABI (`incr_aname_el` path) |
| `rm_array_element` | `Store.remove_element` | capacity, element-depth, property |
| `recycle_els` | `Store.recycle_elements` | scope/global recycle |
| `find_array_index` | `Store.find_index` | append, property |
| `array_unify_name` | `array.unify_name` | ABI unify |
| `add_alist` + `mk_alist` | `Store.build_alist` | ABI unify with a null node |
| `array_sum_el` | `array.array_sum_el` | ABI split |
| `array_ix` | `array.array_ix` | ABI split |
| `array_sz` | `array.array_sz` | ABI |
| `is_aname` | `array.is_aname` | ABI |
| `incr_aname_el` | `array.incr_aname_el` | ABI increments and type conversion |
| `array_unify` | `array.array_unify` | ABI unify |
| `rm_aname` | `array.rm_aname` | ABI global removal and `rm_var` fallback |
| `rm_aname_el` | `array.rm_aname_el` | ABI element removal through `derive_string` |
| `set_aname` | `array.set_aname` | ABI |
| `eval_aname` | `array.eval_aname` | ABI |
| `new_array` | `array.new_array` | ABI |
| `ini_arrays` | `array.ini_arrays` | ABI (called once) |
| `prepopulate` | `array.prepopulate` (no-op) | ABI call |
| `do_split` | `array.do_split` | ABI fields |
| `wrap_stats` | `array.wrap_stats` (no-op) | symbol only |

Variables, from `cobra_prog.c` (the module is written but not linked; the
generated `cobra_prog.zig` still owns `Var_nm`):

| C | Zig | Test |
|---|---|---|
| `mk_var` | `variable.Table.bind` | capacity, isolation, scope, property |
| `check_var` | `variable.Table.lookup` | scope, property |
| `set_var` | `variable.Table.set` | capacity, property |
| `rm_var` (`one=1`) | `variable.Table.remove` | remove-depth |
| `rm_var` (`one=0`) on `Cdepth--` | `variable.Table.pop_scope` | push/pop |
| `ini_vars` + `v_free` | `Worker.init` + `take` | capacity |

`variable.zig` is not wired: replacing `mk_var`/`set_var`/`rm_var` needs stream 4
or 5 to own `cobra_prog.c`, which is outside this stream. The array unit keeps
reading the engine's `Cdepth` so both units agree on the same integer.

## 3. Symbol comparison

Objects built with `zig build-obj <root> -lc -OReleaseSafe`; the new object is
compiled from the same sources through a module root in `/tmp/opencode`. Both
lists are `nm -g --defined-only` sorted by address (name sets compared
separately because addresses move).

Generated `cobra_array`:

```
0000000000000000 T wrap_stats
0000000000000010 T do_split
0000000000185250 T rm_aname
000000000019a430 T prepopulate
000000000019a950 T ini_arrays
000000000019af60 T new_array
000000000019b1e0 T eval_aname
000000000019bc90 T set_aname
000000000019bf30 T rm_aname_el
000000000019cf80 T array_unify
000000000019ec90 T incr_aname_el
000000000019f6f0 T is_aname
000000000019f850 T array_sz
000000000019fa60 T array_ix
00000000001a0440 T array_sum_el
```

Hand-written `array.zig`:

```
0000000000000000 T wrap_stats
0000000000000010 T do_split
0000000000056010 T rm_aname
0000000000056350 T new_array
000000000005a980 T eval_aname
000000000005ab20 T set_aname
000000000005abf0 T rm_aname_el
000000000005af20 T array_unify
000000000005b600 T incr_aname_el
000000000005b800 T is_aname
000000000005b860 T array_sz
000000000005b8d0 T array_ix
000000000005bae0 T array_sum_el
000000000005bd30 T prepopulate
000000000005bd50 T ini_arrays
```

```
diff gen.names new.names -> ARRAY_SET_IDENTICAL   (15 symbols)
```

All 15 are also present exactly once in the linked binary, `T` each:
`array_ix array_sum_el array_sz array_unify do_split eval_aname incr_aname_el
ini_arrays is_aname new_array prepopulate rm_aname rm_aname_el set_aname
wrap_stats`.

Undefined-symbol changes (generated → new): `hasher`, `atoi`, `strcpy`,
`sprintf`, `__assert_fail`, `getrandom`, `malloc_usable_size`, `realloc`,
`posix_memalign`, `__modti3`, `sendfile` disappeared; `__stack_chk_fail` and
`__zig_probe_stack` appeared. `Ncore`, `Cdepth`, `emalloc`, `hmalloc`,
`printf`, `fprintf`, `stderr`, `verbose`, `derive_string`, `eval_prog`,
`do_lock`, `do_unlock` and `rm_var` remain the contract.

## 4. Wiring

`build.zig` already attached `zibra_pattern` (root `src/pattern_entry.zig`) to
the executable and `zibra-thread-trace` in stream 1b. This stream only adds the
unit to that root:

```diff
--- a/src/pattern_entry.zig
+++ b/src/pattern_entry.zig
@@
 pub const match = @import("pattern/match.zig");
+pub const array = @import("pattern/array.zig");
@@
-    _ = match;
+    _ = match;
+    _ = array;
```

`main.zig` drops the generated unit:

```diff
-    _ = @import("reference/generated/src/cobra_array.zig");
-    _ = @import("zibra_pattern"); // cobra_list.c and cobra_match.c, hand-written
+    _ = @import("zibra_pattern"); // cobra_list.c, cobra_match.c and cobra_array.c, hand-written
```

The two targets share the one module; no relative `src/pattern/...` import is
introduced.

## 5. Gates (final tree)

```
$ zig build --release=safe -j1
BUILD_EXIT=0
```

```
$ zig build test --release=safe -j1 --summary all
Build Summary: 124/124 steps succeeded; 31/31 tests passed
real 4m21.445s
```

```
$ zig build test-src --release=safe -j1 --summary all
Build Summary: 3/3 steps succeeded; 169/169 tests passed
```

```
$ zig build test-schedules --release=safe -j1 --summary all
Build Summary: 8/8 steps succeeded; 1/1 tests passed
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
$ zig build apps --release=safe -j1 --summary all
Build Summary: 74/74 steps succeeded
$ zig build distribution --release=safe -j1 --summary all
Build Summary: 124/124 steps succeeded
$ zig build editors --release=safe -j1 --summary all
Build Summary: 6/6 steps succeeded
$ zig build test-web --release=safe -j1 --summary all
Build Summary: 6/6 steps succeeded
```

```
$ zig fmt --check src/pattern/*.zig src/pattern_entry.zig src/owner.zig \
      src/constants.zig src/zibra.zig main.zig build.zig
FMT_EXIT=0
```

```
$ zig run tools/tiger_style_scan.zig -- \
      src/pattern/array.zig src/pattern/array_store.zig src/pattern/variable.zig
SUMMARY funcs=45 over_len=0 over_cols=0 low_assert=0 uppercase=0 lines_over_cols=0
$ zig run tools/tiger_style_scan.zig -- \
      src/pattern/array_tests.zig src/pattern/variable_tests.zig
SUMMARY funcs=30 over_len=0 over_cols=0 low_assert=15 uppercase=0 lines_over_cols=0
```

The test files' `low_assert` counts test blocks, which assert with
`testing.expect`; the scanner only counts literal `assert(...)`. Every
production function in the three modules meets the two-assert average.

Behaviour spot check on the bench corpus:

```
$ ./zig-out/bin/zibra -n -c 'm int; p' reference/upstream/src/cobra_lib.c
$ cmp baseline_stdout.txt candidate_stdout.txt  -> identical (480 lines)
$ cmp baseline_stderr.txt candidate_stderr.txt  -> identical
```

The differential suite's `numeric-array-large-value` case first failed:
`x["big"]=atoi("2147483648")` printed `2147483648.00` instead of
`-2147483648`. The C float→int conversion is undefined but the pinned x86_64
build emits `cvttss2si`, which returns `INT_MIN` for every out-of-range value.
`from_float` now mirrors that (documented in the code); the case passes.

## 6. Ir and wall clock

Baseline: `f6e6cfe8` exported with `git archive` to
`/tmp/opencode/rw3-baseline` and built with
`zig build --release=safe -j1 --cache-dir /home/...`. Candidate: this worktree.
Both runs use the same relative corpus path from their own root.

### 6.1 Required corpus

```
$ valgrind --tool=callgrind ./zig-out/bin/zibra -n -c 'm int; p' \
      reference/upstream/src/cobra_lib.c
```

| | Ir | |
|---|---:|---|
| baseline (generated `cobra_array`) | 181,006,803 | |
| candidate (hand-written) | 181,452,235 | |
| difference | **+445,432** | **+0.246 %** |

The cumulative delta is inside the 0.5 % budget. `callgrind_annotate` shows no
array unit function in this profile except `ini_arrays` (1,068 Ir vs 592):
the `m int; p` rule never indexes an array.

### 6.2 Wall clock

`sh tools/bench.sh reference/upstream/src/cobra_lib.c 9`, `taskset -c 0`:

```
baseline: runs 19 19 18 17 15 16 15 14 13   median_ms:16
candidate: runs 15 12 12 12 13 17 18 12 12  median_ms:12
```

The first baseline run is cold and the host is busy, so the robust measurement
is the interleaved one below (41 runs each, candidate and baseline alternating
inside one script):

```
baseline runs: 15 15 14 15 15 16 14 15 15 13 14 15 15 14 14 16 15 14 15 14 15
               14 14 13 13 12 12 12 13 15 14 14 14 14 14 14 14 14 14 13 15
baseline median_ms:14
candidate runs: 14 15 15 15 13 15 14 14 13 13 14 15 14 14 16 14 14 14 14 13 14
                14 14 13 13 12 12 12 14 15 13 14 16 13 14 14 14 14 14 14 13
candidate median_ms:14
```

Both medians are 14 ms; wall clock is not worse.

### 6.3 The unit's own path

The corpus does not exercise array operations, so a second measurement runs
20,000 stores, `size` and one read:

```
%{ i=0; while(i<20000) { A[i]=i; i++; } print size(A) "|" A[19999] "\n"; Stop; %}
```

| | baseline (generated) | candidate | difference |
|---|---:|---:|---:|
| total Ir | 158,206,815 | 158,130,554 | **−76,261 (−0.05 %)** |
| inclusive `set_aname` | 11,438,005 | 11,360,954 | −77,051 |
| inclusive `set_array_element` / `set_element` | 8,817,938 | 7,305,921 | −1,512,017 |
| inclusive `get_array_element` / `get_element` | 8,038,185 | 6,545,921 | −1,492,264 |
| inclusive `find_array` | 1,980,265 | 2,381,931 | +401,666 |
| inclusive `ini_arrays` | 592 | 1,068 | +476 |

The unit's path is slightly cheaper overall. `find_array` is the one function
above its generated counterpart: the slice compare and the per-worker state
lookup cost more than the C `strcmp` loop. It is more than paid for by
`set_element` and `get_element`, which no longer allocate per element.

The first build used 64 buckets per array and this workload was +9.7 %; the
fixed count was raised to 2,048 (still `h & (count-1)` and full-hash/name
comparison, so results cannot change) and the path fell to −0.05 %.

## 7. Deviations and preserved quirks

1. **No allocation after `ini_arrays`.** One `WorkerStorage` per live thread is
   reserved with `hmalloc` (no zeroing of megabytes a review may never touch)
   and the `a_unify` name list with `emalloc`. After that, array headers,
   elements, buckets and names come from fixed slots; exhaustion is `null`, not
   a crash. Capacities: `array_count_max=1024`,
   `array_element_count_max=32768`, `array_bucket_count=2048`,
   `array_name_bytes_max=1 MiB` per worker (`src/constants.zig`).
2. **Fixed bucket count instead of resize.** Cobra starts at 512 and doubles.
   Lookup is by full hash plus index bytes and `a_unify` is order-independent,
   so behaviour is unchanged; 2,048 is enough for the 20,000-element path to
   meet the generated unit.
3. **Names live in one monotonic arena.** The C reuses a per-header/per-element
   buffer and leaks the larger one; the rewrite copies each name once into the
   arena and never frees, so the observable lifetime matches. When the arena is
   full the operation is refused rather than allocating.
4. **`find_array_index` cache is per worker.** The C has one `static` cache for
   all threads and a comment saying it should be per worker. Per-worker is what
   keeps `-N1` and `-N4` byte-identical; the cache still has the C's
   one-step-ahead staleness after a mutation between calls.
5. **`do_split` scans instead of writing NUL over the separator.** The C
   restores the separator, so no caller can observe the difference.
6. **`prepopulate` is a no-op.** The fixed capacity is already reserved; the C
   preallocation only moved heap traffic.
7. **`float`→`int` out of range returns `INT_MIN`.** This is the pinned
   x86_64 `cvttss2si` behaviour, matched deliberately for the
   `array-large-value` and `array-large-value-key` cases.
8. **Variable semantics are Cobra's, not the usual shadowing model.** `mk_var`
   reuses a global instead of creating a local shadow; only a name with no
   global becomes local. Array lookup is the half that does shadow (deepest
   declaration at or above the current depth). Both are tested.
9. **Preserved C quirks.** An element is removed only from an array at the
   current depth. Removing a global recycles its elements in place and leaves
   the header on the chain. `rm_aname` falls back to `rm_var` when no array
   matched. `array_unify_name` still takes the worker lock only around the
   `unified` flag and warns about duplicate calls only under `-v`.
10. **`variable.zig` is not wired.** It is a completed module with tests; the
    generated `cobra_prog.c` still owns variables until stream 4/5.

## 8. Tests

`src/pattern/array_tests.zig` (9):

* append, read, overwrite, newest-first `find_index` order;
* element and array capacity are handled exhaustion, then reuse from the free
  chain;
* two workers never see each other's arrays or index cache;
* scope push/pop: the deepest visible declaration wins, a global survives
  `rm_aname(one=1)` that removes a local, and a global is recycled in place;
* an element is removed only from an array at the current depth;
* ownership rows cover every reference field of `Array_var` and
  `Array_element`;
* `hash_index` equals the engine `hasher` on terminated strings;
* 3,000 random operations compared with a trivially correct model;
* the exported C entry points, including `a_unify` over all names.

`src/pattern/variable_tests.zig` (7): bind/set/read at capacity, per-worker
isolation, push/pop and the global-reuse rule (no shadow), removal at the
current depth only, the 512-level bound, ownership rows, and 2,000 random
operations against a name-to-value model.

The differential suite adds the array cases in `numeric_state_cases`
(`array-types`, `array-fraction-keys`, `array-large-key`, `array-increments`,
`array-large-value`, increment overflow, decrement underflow, and the missing
`]` parse case). All 31/31 pass.

## 9. Decision

The swap is kept. The required corpus is +0.246 % Ir (inside the 0.5 % budget),
wall clock is equal, the array path itself is −0.05 %, and every gate is green.
The only regressions are `find_array`'s own inclusive cost (+0.4 M Ir on the
synthetic path) and the two no-op/init symbols, both bounded and reported here
rather than hidden.
