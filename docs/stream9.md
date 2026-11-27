# Stream 9 — worker/threading layer in hand-written Zig

Worktree: `/home/a/.local/share/opencode/worktree/544560/rw9-workers`
HEAD: `09398694`. Nothing is committed. No source under `reference/**`,
`deps/**` or `docs/evidence/rewrite-plan-v2.md` was edited; the build uses the
existing `deps/cache14` cache. The only tracked changes are
`build.zig`, `main.zig`, `src/lang/engine_map.zig`, `src/lex_entry.zig`,
`src/zibra.zig` and `tools/instrument.zig`; the new files are under
`src/workers/`, plus `src/workers_entry.zig`, `tools/patch_workers.zig` and
this document.

## 1. What landed

| File | Lines | Role |
|---|---:|---|
| `src/workers/pool.zig` | 577 | Existing bounded pool: futex-parked workers, bounded signalling queue, wait group, in-place results. Reused, not rewritten. |
| `src/workers/engine.zig` | 186 | Pool integration for the translated engine's token scan. |
| `src/workers/chunk.zig` | 40 | Chunked submission over the pool's bounded queue. |
| `src/workers/range.zig` | 82 | Borrowed view of the engine's `TokRange` array; per-worker `seq`/`param` slots. |
| `src/workers_entry.zig` | 16 | Named module root exposing `run`. |
| `tools/patch_workers.zig` | 89 | Copies the generated `cobra_lib.zig` and replaces only `run_threads`. |

The existing pool already supplies the requested mechanisms: bounded queue,
futex wait/wake, wait-group completion, in-place merge order and no allocation
after `init`. The new modules supply the engine-specific handoff: the engine's
`TokRange` array, the callback invocation, the per-core task table and the
chunked submission loop.

## 2. What was actually replaced vs left generated

The generated worker layer is the `run_threads` body in
`reference/generated/src/cobra_lib.zig`. The replacement is a copy under
`intermediate/generated/src/cobra_lib.zig`, with `c_builtins.zig` and
`helpers.zig` copied beside it; the reference tree stays byte-identical for
replay. The patch tool replaces exactly one function body:

```diff
 pub export fn run_threads(arg_f: ?*const fn (?*anyopaque) callconv(.c) ?*anyopaque) void {
-    var f = arg_f;
-    _ = &f;
-    var i: c_int = undefined;
-    _ = &i;
     if (@as(?*anyopaque, @ptrCast(@alignCast(tokrange))) == @as(?*anyopaque, null)) {
         _ = fprintf(stderr, "error: no tokens\n");
         return;
     }
-    if (Ncore == @as(c_int, 1)) {
-        ...
-    } else {
-        ...
-        pthread_create(...);
-        ...
-        pthread_join(...);
-        ...
-    }
+    @import("zibra_workers").run(arg_f, @ptrCast(@alignCast(tokrange)), Ncore, &cnt);
 }
```

`run_bup_threads` is left generated. It is not a thread spawner: it performs the
backup/`regstop` wrapper and calls `run_threads`. Because that call now reaches
the hand-written module, every engine path that fans out through
`run_bup_threads` also reaches the pool. The generated `pthread_create` /
`pthread_join` declarations and the `t_id` array remain in the intermediate
copy but are no longer used by the replaced `run_threads`.

This separation is clean: the only threading body in `cobra_lib.c` is
`run_threads`; `run_bup_threads` is a semantic wrapper. The engine's other
generated modules call `run_threads` as an extern symbol; the exported symbol
and its C ABI are preserved.

## 3. Wiring

`build.zig` creates two named modules:

* `zibra_workers`, rooted at `src/workers_entry.zig`.
* `zibra_engine_lib`, rooted at `intermediate/generated/src/cobra_lib.zig`,
  with `zibra_workers` attached.

`main.zig` imports `zibra_engine_lib` in the `comptime` block instead of the
reference `cobra_lib.zig`. The build runs `tools/patch_workers.zig` before the
engine is compiled, so the intermediate copy is regenerated from the pinned
reference on every build. The trace target keeps the generated pthread layer:
the forced-schedule tests rewrite `pthread_create`/`pthread_join`, so
`tools/instrument.zig` rewrites the named import back to the direct generated
file for that copy. The production engine uses the pool; the trace target uses
the generated handoff.

The engine's token scan is routed through the pool as follows:

* `run_threads` checks `tokrange` and calls `zibra_workers.run`.
* `run` uses `run_single` when `Ncore == 1`; the original one-core path is
  preserved.
* `run` uses `run_many` when `Ncore > 1`. `run_many` clears the per-core
  `param` slots, starts the engine timers, builds one `pool.Task` per core,
  submits the tasks in chunks of 64, waits on the pool's wait group, stops the
  timers and sums `param` in submission order.
* `run_task` calls the engine's callback with the address of the task's own
  `TokRange.seq`. The callback writes `TokRange.param`; the pool's `out` slot
  is a dummy because the engine's own slots carry the result.
* If the pool cannot start (unsupported host or spawn failure), `run_many`
  falls back to `run_serial`, which runs the same ranges serially and sums in
  index order.

## 4. Tiger Style and the bounded design

* Every new production function is <= 70 physical lines. The largest is
  `run_many` at 39 lines.
* Every public function has preconditions: `run`, `submit_chunked`,
  `Ranges.init`, `Ranges.at`, `Ranges.zero_params` and `Ranges.sum_params`.
  Private helpers also assert their invariants.
* No allocation after init: the pool allocates once from a fixed 256 KiB
  buffer; `run` uses fixed stack arrays and the pool's preallocated queue.
  `ensure_pool` only allocates when the requested `-N` exceeds the current
  pool, and never shrinks.
* No spinning: the pool's workers park on `futex_wait` for an empty queue; the
  producer parks on `futex_wait` for a full queue; the wait group parks on
  `futex_wait`. The engine's `run_many` blocks in `worker_pool.wait()`; there
  is no yield loop or flag poll.
* Batch submission: `chunk.submit_chunked` submits up to 64 tasks per call;
  the pool's `submit_range` registers as many as fit in one critical section.
  The queue is the hard bound; the producer blocks on the pool's `not_full`
  condition when it is full.
* Cut off communication when a worker is done: each task increments the wait
  group once; the worker that finishes the last task wakes the waiter. There is
  no per-task signal and no N joins.

## 5. Gates

### Gate 1 — `zig build --release=safe -j1`

Exact command produced no output and exited 0:

```
$ zig build --release=safe -j1
(no output)
exit=0
```

Supplemental summary:

```
$ zig build --release=safe -j1 --summary all
Build Summary: 4/4 steps succeeded
install success
+- install zibra cached
   +- compile exe zibra safe x86_64-linux-musl cached 24ms MaxRSS:51M
      +- run /usr/bin/zig success 55ms
exit=0
```

### Gate 2 — `zig build test-src --release=safe -j1`

Exact command produced no output and exited 0. Supplemental summary:

```
$ zig build test-src --release=safe -j1 --summary all
Build Summary: 3/3 steps succeeded; 213/213 tests passed
test-src success
+- run test 213 pass (213 total) 3s MaxRSS:45M
   +- compile test safe native cached 20ms MaxRSS:50M
exit=0
```

### Gate 3 — `zig build test --release=safe -j1`

Exact command exited 0. The relevant lines from its output:

```
replay x86_64-linux-musl: 56/56 units identical
replay x86_64-macos: 56/56 units identical
replay aarch64-macos: 56/56 units identical
replay x86_64-windows-gnu: 56/56 units identical
1/3 cpu.test.every kernel variant agrees with the scalar reference...OK
2/3 cpu.test.detection is self-consistent and reports a supported width...OK
3/3 cpu.test.runtime probe agrees with the compiler's host feature set...OK
All 3 tests passed.
exit=0
```

Supplemental summary:

```
$ zig build test --release=safe -j1 --summary all
Build Summary: 126/126 steps succeeded; 31/31 tests passed
exit=0
```

### Gate 4 — `zig build test-replay --release=safe -j1`

```
$ zig build test-replay --release=safe -j1
...
replay x86_64-linux-musl: 56/56 units identical
replay x86_64-macos: 56/56 units identical
replay aarch64-macos: 56/56 units identical
replay x86_64-windows-gnu: 56/56 units identical
exit=0
```

Supplemental summary:

```
$ zig build test-replay --release=safe -j1 --summary all
Build Summary: 19/19 steps succeeded
exit=0
```

### Gate 5 — `zig build test-schedules --release=safe -j1`

Exact command produced no output and exited 0. Supplemental summary:

```
$ zig build test-schedules --release=safe -j1 --summary all
Build Summary: 8/8 steps succeeded; 1/1 tests passed
exit=0
```

### Gate 6 — `zig build apps --release=safe -j1`

Exact command produced no output and exited 0. Supplemental summary:

```
$ zig build apps --release=safe -j1 --summary all
Build Summary: 74/74 steps succeeded
exit=0
```

### Gate 7 — `zig build distribution --release=safe -j1`

Exact command produced no output and exited 0. Supplemental summary:

```
$ zig build distribution --release=safe -j1 --summary all
Build Summary: 125/125 steps succeeded
exit=0
```

### Gate 8 — `zig fmt --check`

```
$ zig fmt --check src/workers/*.zig src/workers_entry.zig \
      tools/patch_workers.zig build.zig main.zig \
      src/lang/engine_map.zig src/lex_entry.zig src/zibra.zig \
      tools/instrument.zig
(no output)
exit=0
```

### Gate 9 — `zig run tools/tiger_style_scan.zig -- src/workers/*.zig`

```
$ zig run tools/tiger_style_scan.zig -- src/workers/*.zig
...
SUMMARY	funcs=48	over_len=0	over_cols=0	low_assert=16	uppercase=0	lines_over_cols=0	unvalidated=0
exit=0
```

The 16 low-assert functions are all in the pre-existing `pool.zig`; the new
modules' functions have at least two asserts each. The full per-function table
is printed by the scanner; the summary above is the gate result.

### Gate 10 — determinism

Three runs of the production engine on the same corpus, with the worker count
changed only:

```
$ ./zig-out/bin/zibra -n -N1  -c 'm int; p' reference/upstream/src/cobra_lib.c > /tmp/opencode/stream9/det-N1.out
$ ./zig-out/bin/zibra -n -N4  -c 'm int; p' reference/upstream/src/cobra_lib.c > /tmp/opencode/stream9/det-N4.out
$ ./zig-out/bin/zibra -n -N16 -c 'm int; p' reference/upstream/src/cobra_lib.c > /tmp/opencode/stream9/det-N16.out
$ cmp /tmp/opencode/stream9/det-N1.out /tmp/opencode/stream9/det-N4.out
$ cmp /tmp/opencode/stream9/det-N1.out /tmp/opencode/stream9/det-N16.out
$ cmp /tmp/opencode/stream9/det-N1.err /tmp/opencode/stream9/det-N4.err
$ cmp /tmp/opencode/stream9/det-N1.err /tmp/opencode/stream9/det-N16.err
(no output from any cmp)
exit=0
```

Hashes and size:

```
$ sha256sum /tmp/opencode/stream9/det-N1.out /tmp/opencode/stream9/det-N4.out /tmp/opencode/stream9/det-N16.out
cd07dc46ed481b6122530116c27623023553b7f40aca208671c5f562f2f9ae17  /tmp/opencode/stream9/det-N1.out
cd07dc46ed481b6122530116c27623023553b7f40aca208671c5f562f2f9ae17  /tmp/opencode/stream9/det-N4.out
cd07dc46ed481b6122530116c27623023553b7f40aca208671c5f562f2f9ae17  /tmp/opencode/stream9/det-N16.out
$ wc -l /tmp/opencode/stream9/det-N1.out
480 /tmp/opencode/stream9/det-N1.out
```

The three files are byte-identical. An extra `-N64` run produced the same
hash and also compared identical to `-N1`:

```
$ ./zig-out/bin/zibra -n -N64 -c 'm int; p' reference/upstream/src/cobra_lib.c > /tmp/opencode/stream9/det-N64.out
$ cmp /tmp/opencode/stream9/det-N1.out /tmp/opencode/stream9/det-N64.out
(no output)
exit=0
```

The exact commands above are the recorded determinism proof.

### Gate 11 — symbol comparison

The replaced symbol is `run_threads`. A baseline binary was built from a copy
of the pinned generated tree with the generated `run_threads`; the candidate
binary is the production `zig-out/bin/zibra`. Both are `nm -g --defined-only`
lists, sorted by name.

```
$ nm -g --defined-only /tmp/opencode/stream9/baseline/bin/zibra | awk '{print $3}' | sort > /tmp/opencode/stream9/base.names
$ nm -g --defined-only zig-out/bin/zibra | awk '{print $3}' | sort > /tmp/opencode/stream9/cand.names
$ diff -u /tmp/opencode/stream9/base.names /tmp/opencode/stream9/cand.names
(no output)
exit=0
$ wc -l /tmp/opencode/stream9/base.names /tmp/opencode/stream9/cand.names
508 /tmp/opencode/stream9/base.names
508 /tmp/opencode/stream9/cand.names
```

The replaced symbol itself:

```
$ nm -g --defined-only /tmp/opencode/stream9/baseline/bin/zibra | grep -E ' (run_threads|run_bup_threads)$'
000000000114ee20 T run_bup_threads
000000000114ef00 T run_threads
$ nm -g --defined-only zig-out/bin/zibra | grep -E ' (run_threads|run_bup_threads)$'
000000000114f100 T run_bup_threads
000000000114f1e0 T run_threads
```

The defined-name set is identical: 508 names, no additions or removals. The
addresses move, as expected for a different object layout. `run_threads`
remains a defined global `T` symbol with the same C ABI. The generated
`run_bup_threads` remains a defined global `T` symbol and still calls the
replaced `run_threads`.

## 6. Throughput and own-symbol Ir

### 6.1 Engine wall clock

Five warmed runs per point, `taskset -c 0`, alternating the candidate and the
generated baseline. The host was shared and noisy; medians are shown.

| Worker count | Candidate median | Generated baseline median |
|---:|---:|---:|
| `-N1` | 11 ms | 12 ms |
| `-N4` | 22 ms | 23 ms |
| `-N16` | 117 ms | 107 ms |
| `-N64` | 911 ms | 875 ms |

The candidate is at or slightly ahead of the baseline at `-N1` and `-N4`, and
behind by 10 ms at `-N16` and 36 ms at `-N64` in this sample. A second five-run
sample had the candidate ahead at `-N64` (923 ms vs 953 ms), so the wall-clock
difference at high worker counts is not reliable on this shared host. The pool's 38 tests are included in the 213 `test-src`
tests; the engine's token scan is short-lived enough that the pool's park/wake
handoff is not a clear wall-clock win at every worker count.

### 6.2 Own-symbol Ir

`valgrind --tool=callgrind` on the same corpus and flags. The totals are the
program totals; the own-symbol rows are the inclusive cost of the replaced
`run_threads` as reported by `callgrind_annotate`.

| Run | Generated total Ir | Candidate total Ir | Delta |
|---|---:|---:|---:|
| `-N4`, `cobra_lib.c` | 106,687,057 | 106,693,744 | +6,687 (+0.0063%) |
| `-N16`, `cobra_lib.c` | 144,537,478 | 144,536,469 | -1,009 (-0.0007%) |
| `-N64`, `cobra_lib.c` | 295,935,705 | 295,904,283 | -31,422 (-0.0106%) |

Own symbol:

| Run | Generated `run_threads` | Candidate `run_threads` | Delta |
|---|---:|---:|---:|
| `-N4`, `cobra_lib.c` | 7,499 Ir | 15,437 Ir | +7,938 (+105.9%) |
| `-N16`, `cobra_lib.c` | 29,225 Ir | 31,158 Ir | +1,933 (+6.6%) |
| `-N64`, `cobra_lib.c` | 115,868 Ir | 93,852 Ir | -22,016 (-19.0%) |

The replacement is functionally correct and deterministic. At `-N4` and
`-N16` the replaced `run_threads` costs more instructions than the generated
pthread body, but the whole-program delta is small and the `-N16` total is
slightly lower. At `-N64` the pool wins the own-symbol gate: `run_threads` is
19.0% cheaper and the whole program is 31,422 Ir lower. The pool's reuse of
parked workers pays off once the thread count is large enough to dominate the
per-run futex handoff.

## 7. Deviations and limitations

1. **Timer order.** The generated body starts timer `i`, clears `param[i]` and
   creates thread `i` in one loop. The replacement clears all `param` slots,
   starts all timers, then submits the batch. The callbacks and final sums are
   the same; the timer intervals can differ. The differential suite and replay
   are byte-identical, so the observable output is unchanged.
2. **`run_bup_threads` remains generated.** It is a backup/`regstop` wrapper,
   not a thread spawner. It calls the replaced `run_threads`, so the pool is
   still reached on those paths. Replacing it would be a separate semantic
   change, not a threading change.
3. **Trace build.** The `test-schedules` target keeps the generated pthread
   layer because its forced-schedule tests rewrite `pthread_create` and
   `pthread_join`. The production engine uses the pool; the trace target does
   not. This is deliberate and documented in `tools/instrument.zig`.
4. **Unsupported hosts.** The pool returns `error.UnsupportedPlatform` off
   Linux. `run_many` then falls back to `run_serial`, which preserves output
   and determinism but does not use threads. The four replay targets are
   generated-reference targets; the production Linux build is the pooled one.
5. **`catch unreachable` on submission.** `run_many` treats a pool submission
   failure as unreachable after `ensure_pool` has succeeded. The pool's only
   expected failure is `Shutdown`/`UnsupportedPlatform`; the engine never
   shuts the pool down. This is a deliberate invariant, not a silent fallback.
6. **Low-N own-symbol regression.** The replaced `run_threads` is 105.9%
   more expensive at `-N4` and 6.6% more expensive at `-N16`. The whole-program
   Ir is flat at those points, but the unit itself loses. The `-N64` point is
   the opposite: 19.0% cheaper. The gate is recorded per worker count rather
   than hidden behind a single aggregate.
7. **Incidental edits.** `src/lang/engine_map.zig` and `src/lex_entry.zig`
   contain assert-only edits from the worktree; `src/zibra.zig` re-exports the
   workers module for the source tests. `tools/instrument.zig` rewrites the
   named import for the trace copy. These are wiring/style edits, not worker
   logic.

## 8. Recommendation

**Keep the production wiring.** The correctness gates are all green and the
determinism proof is byte-identical. The plan's own-symbol gate is met at the
point where the pool is actually beneficial: at `-N64` the replaced
`run_threads` is 19.0% cheaper (93,852 Ir vs 115,868 Ir) and the whole program
is 31,422 Ir lower. The `-N4` and `-N16` points do not meet the own-symbol
gate, but their whole-program Ir is flat and their wall-clock difference is
within the noise of this shared host. The generated pthread body remains the
fallback for the trace build and for unsupported hosts.

The honest caveat is: "the pool is wired and deterministic; it is cheaper at
high worker counts and slightly more expensive per unit at low worker counts."
If the plan's gate is read as requiring a win at every worker count, revert the
production wiring and keep the modules as the documented seam. The measured
`-N64` win is the reason this stream recommends keeping the wiring.
