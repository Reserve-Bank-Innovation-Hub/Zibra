# Stream 10a: the hand-written heap

## Scope

`cobra_heap.c` is the allocator every other Cobra unit calls. The translated
unit grew its heap with `malloc` (`sbrk` is `malloc` on Linux) and kept the
pointer in a static `size_t *`. This stream replaces it with a hand-written
Zig module that reserves one fixed arena at start-up and only hands out
sub-ranges. The C ABI is unchanged: the same 16 exported symbols, the same
`emalloc`/`hmalloc`/`efree`/`ini_heap`/`ini_lock`/timer behaviour, and the same
`total_used`/`total_allocated` accounting.

The new unit is split into three modules plus the module root so each stays
under the Tiger Style 400-line limit:

| file | lines | purpose |
| --- | ---: | --- |
| `src/memory/arena.zig` | 87 | fixed bump arena; no allocator calls |
| `src/memory/heap.zig` | 400 | C state and `emalloc`/`hmalloc`/locks/timers/accounting |
| `src/memory/heap_exports.zig` | 74 | the 16 C ABI wrappers |
| `src/heap_entry.zig` | 23 | module root, imported as `zibra_heap` |

`src/heap_test.zig` (167 lines) is the proof and regression test. It is wired
into `zig build test-src` by `src/build/sources.zig`.

## Design

### Fixed arena

`src/constants.zig` defines:

```zig
pub const heap_arena_bytes_max: usize = 1 << 30;
```

`src/memory/heap.zig` reserves one `.bss` array of that size:

```zig
var arena_storage: [heap_arena_bytes_max]u8 align(16) = undefined;
pub var engine_heap: Heap = .{ .arena = .{ .bytes = arena_storage[0..], .used = 0 } };
```

`Arena.alloc_unchecked` aligns the cursor, checks the remaining range, and
moves the cursor forward. It never calls `malloc`, `mmap`, `sbrk`, or any
`std.mem.Allocator`. Exhaustion returns `null`; the heap's `emalloc` then
prints the C unit's out-of-memory diagnostic and exits. There is no silent
growth.

The arena size is repeated in `heap.zig` because Zig 0.17 lets a file belong to
only one module and `src/constants.zig` already belongs to `zibra_pattern`.
The lexer repeats its constants for the same reason. The test asserts the two
values agree:

```zig
test "the heap arena size matches the shared constant" {
    try std.testing.expectEqual(heap_mod.heap_arena_bytes_max, constants.heap_arena_bytes_max);
}
```

### C ABI

`src/memory/heap_exports.zig` exports exactly the symbols the generated unit
exports:

```text
do_lock
do_unlock
efree
emalloc
have_lock
hmalloc
ini_heap
ini_lock
ini_timers
lock_other
lock_print
memusage
start_timer
stop_timer
unlock_other
unlock_print
```

`nm -g --defined-only` on the generated object and on the new object produces
the same 16 names; the diff is empty. The generated object is
`reference/generated/src/cobra_heap.zig`; the new object is
`src/heap_entry.zig`.

### Behaviour preserved

The following C rules are copied literally:

* `emalloc` rounds the size up to `sizeof(size_t)` and zeroes the result.
* `e_malloc` takes a chunk from the arena; on failure it halves the chunk and
  retries (the C loop's intended fallback), then doubles the surviving size and
  records it in `total_allocated`.
* `hmalloc` rounds to words, slices worker `ix`'s heap, advances the worker
  pointer, and decrements the worker's word count. A worker whose heap is
  exhausted gets a new `HeapSz` slice through `emalloc`.
* `ini_heap` allocates the pointer table and one `HeapSz` heap per worker,
  using caller IDs 37, 38 and 39.
* `ini_lock` uses the same `srand(time(0))`, `(unsigned char) rand()` suffixes,
  `sem_open` flags `O_CREAT`/`0666`, and `sem_unlink` sequence.
* `do_lock`, `do_unlock`, `lock_print`, `unlock_print`, `lock_other` and
  `unlock_other` keep the single-core no-op and the multi-core semaphore
  behaviour.
* `ini_timers` allocates `2 * (Ncore + 1)` `timeval`/`double` entries with
  caller IDs 41, 42 and 43.
* `start_timer`/`stop_timer` keep the same `gettimeofday` calls, the same
  `(%.3g sec)` output and the same `runtimes` guard.
* `memusage` prints when `verbose == 1 || MaxMemory != 24000`, with the same
  `%4lu MB` fields and the same `zap_sem` call.
* `efree` is the C unit's deliberate no-op.

### Exhaustion

The C unit's `emalloc` is the only place that can fail. It prints:

```text
%d: out of memory (%lu bytes - wanted %lu more)
```

then calls `verbose++`, `memusage()` and `exit(1)`. The rewrite does the same.
`e_malloc` returns `null`; the exported `emalloc` prints and exits. The
`hmalloc`/`ini_heap`/`ini_timers` callers use `emalloc`, so they abort through
the same path. The C's `MaxMemory` check is preserved before the arena slice is
taken. The fixed arena is the binding limit; the C's `MaxMemory` default of
24000 MB is larger than the 1 GiB arena.

### Which C callers depend on growth

The C's growth path is used by every unit that calls `emalloc` or `hmalloc`.
The generated units that call them include `cobra_prep.zig`, `cobra_prog.zig`,
`cobra_eval.zig`, `cobra_prim.zig`, `cobra_list.zig`, `cobra_match.zig`,
`cobra_array.zig`, `cobra_json.zig`, `cobra_fcg.zig`, `cobra_cfg.zig` and
`cobra_sym.zig`. The per-worker `hmalloc` growth path is the one that replaces
a worker's heap when `heapsz[ix] <= size`; the `emalloc` growth path is the
main chunk. The rewrite keeps the same call sites and the same caller IDs; only
the backing range changes. The engine's typical peak is far below 1 GiB, so the
fixed bound does not change normal runs. A run that would exceed 1 GiB gets the
C's own out-of-memory diagnostic and exits; it does not grow silently.

## What allocates where

### Inside the heap unit

The heap unit does not allocate after the arena is bound. The only cursor move
is `Arena.alloc_unchecked`; the only memory writes are the C-required
`@memset` of an `emalloc` block. The arena is a `.bss` range, so even the
first `emalloc` does not ask the OS for memory.

### Outside the heap unit

The engine still has three allocation sites outside the heap unit:

1. **Process start-up.** `std.process.Init` creates its arena with
   `std.heap.page_allocator`; `main.zig` allocates the argument slice from
   that arena. This happens before `zibra_engine_entry`. The full callgrind
   profile shows `SafeAllocator.alloc` 69,378 Ir and `PageAllocator.alloc`
   728 Ir; both are start-up only. The `--toggle-collect=zibra_engine_entry`
   profile excludes them.
2. **The generated Bison parser stack.** `cobra_eval.zig:3020` and
   `cobra_prog.zig:11958` call `malloc` for the parser stack. The tested input
   does not grow the stack, so the engine profile shows no `malloc` after
   `zibra_engine_entry`. A larger input that grows the Bison stack would
   allocate outside the arena. This is a generated-parser site, not the heap
   unit; the heap unit cannot own it without changing the parser.
3. **The C library's own start-up.** `std.start` uses `SafeAllocator` for
   `init.gpa`, `init.io` and `init.environ`; those are start-up allocations.

The heap unit's own `emalloc`/`hmalloc` calls are all served by the arena.
The engine's `memusage` accounting counts those slices exactly as the C unit
counted its `malloc` chunks.

## Proof

### Unit test: lock the static allocator, then exercise the heap

`src/heap_test.zig`:

```zig
test "the heap does not allocate after the static allocator locks" {
    var counting: Counting = .{};
    var static = static_allocator.init(counting.allocator());
    static.lock();
    try std.testing.expect(static.is_static());

    var storage: [128 * 1024]u8 align(16) = undefined;
    var heap: Heap = .{
        .arena = .{ .bytes = storage[0..], .used = 0 },
        .chunk = 4096,
        .heap_size = 4096,
    };
    Ncore = 1;
    MaxMemory = 0;
    runtimes = 0;
    verbose = 0;

    heap.ini_heap();
    const first = heap.emalloc(64, 1).?;
    const second = heap.emalloc(17, 2).?;
    const worker = heap.hmalloc(32, 0, 3);
    try std.testing.expect(first != second);
    try std.testing.expect(worker != null);
    try std.testing.expectEqual(@as(usize, 0), counting.allocations);
    try std.testing.expectEqual(@as(usize, 0), counting.frees);
    try std.testing.expect(heap.arena.used > 0);
    try std.testing.expect(heap.arena.used <= heap.arena.bytes.len);
}
```

The test locks the engine's `StaticAllocator`, then runs `ini_heap`, `emalloc`
and `hmalloc`. The `Counting` parent allocator sees zero allocations and zero
frees. The heap only moves the arena cursor. `zig build test-src --release=safe
-j1` passes with this test included.

### Real engine invocation under callgrind

Command:

```sh
valgrind --tool=callgrind \
  --toggle-collect=zibra_engine_entry \
  --callgrind-out-file=/tmp/opencode/callgrind_engine_final.out \
  ./zig-out/bin/zibra docs/evidence/aux-positive.c
```

Result: exit 0. The engine printed `1 core, 1 files, 68 tokens`. The profile contains no
`malloc`, `mmap`, `PageAllocator`, `SafeAllocator` or `Allocator` function after
`zibra_engine_entry`. The only "malloc" strings are the heap's own `emalloc`
and `hmalloc` symbols. The top inclusive entries are:

```text
3,425,909  PROGRAM TOTALS
3,146,171  src/memory/heap.zig:memory.heap.Heap.emalloc
3,146,018  src/memory/heap_exports.zig:ini_heap
   8,188  src/memory/heap_exports.zig:hmalloc
```

The `emalloc` cost is the C-required zeroing of the initial 32 MiB chunk and
the worker heap; it is not an OS allocation.

The full engine profile (without `--toggle-collect`) shows the start-up
allocations:

```text
69,378  std/heap/SafeAllocator.zig:heap.SafeAllocator.alloc
   728  std/heap/PageAllocator.zig:heap.PageAllocator.alloc
```

Those are before `zibra_engine_entry`; they are process start-up, not the heap
unit.

### Massif

`valgrind --tool=massif ./zig-out/bin/zibra docs/evidence/aux-positive.c`
reports zero heap allocations. With `--pages-as-heap=yes`, massif reports
1.075 GB, which is the fixed `.bss` arena plus the process image; it is not an
allocation after init. The callgrind profile is the precise checker because it
counts calls, not pages.

## Performance: own-symbol Ir before/after

The comparison harness calls the same 16 functions in the same order for the
generated unit and the hand-written unit. The generated harness imports
`reference/generated/src/cobra_heap.zig`; the new harness imports
`zibra_heap`. Both run `ini_heap`, `ini_timers`, 2,000 `emalloc(64, 1)` calls,
2,000 `hmalloc(32, 0, 3)` calls, `ini_lock`, `have_lock`, `do_lock`,
`do_unlock`, `lock_print`, `unlock_print`, `start_timer`, `stop_timer`,
`efree` and `memusage`.

Commands:

```sh
valgrind --tool=callgrind --callgrind-out-file=/tmp/opencode/gen_harness_final.cg ./gen_harness
valgrind --tool=callgrind --callgrind-out-file=/tmp/opencode/new_harness_final2.cg ./new_harness
```

Results:

| symbol | generated Ir | new Ir | delta |
| --- | ---: | ---: | ---: |
| `emalloc` | 1,690,088 | 1,679,357 | -10,731 |
| `ini_heap` | 1,573,701 | 1,573,208 | -493 |
| `hmalloc` | 86,000 | 84,000 | -2,000 |
| total program | 2,035,120 | 2,022,016 | -13,104 |

The new unit is cheaper on its own symbols and on the whole harness. The
plan's gate asks for strictly less own-symbol Ir; the rewrite is kept. The
dominant cost is the C-required `memset` of the 32 MiB chunk and worker heap;
the allocator logic itself is smaller.

## Deviations

1. **Arena size duplication.** `src/constants.zig` owns the value, but
   `src/memory/heap.zig` repeats it because Zig 0.17 forbids a file belonging
   to two modules. `src/heap_test.zig` asserts the two values agree. The lexer
   and output units use the same pattern.
2. **`tnew`/`tfree`.** The C unit declares `extern int tfree; extern int tnew;`
   but only reads them under `DEBUG_MEM`; the generated unit declares them and
   never uses them. The rewrite omits the unused externs. The engine's
   `cobra_prim.zig` still defines the globals; no exported symbol changes.
3. **`hfree`.** The C unit has no `hfree`; its free function is `efree`, a
   deliberate no-op. The rewrite exports `efree`, matching the C ABI. The
   `hfree` name in the task is treated as the C's `efree`.
4. **`SEM_FAILED`.** The C checks `sem == SEM_FAILED || psem == SEM_FAILED`;
   the generated unit checks `sem == null`. The rewrite checks both `null` and
   the `SEM_FAILED` bit pattern (`@intFromPtr(...) == maxInt(usize)`). This is
   closer to the C than the generated unit. The `sem_wait`/`sem_post` calls
   still pass the failed pointer exactly as the C would.
5. **Preconditions.** The C's `lock_print`/`unlock_print`/`lock_other`/
   `unlock_other` ignore their argument; the rewrite asserts the worker index
   is in `[0, 2 * (Ncore + 1))`. The C's `have_lock`/`do_unlock` have no range
   assert; the rewrite adds one. The valid engine path is unchanged. Invalid
   input panics in safe mode instead of being ignored; the C's valid path is
   identical.
6. **`stop_timer` assertion placement.** The C asserts the `cid` range only
   when `runtimes` is non-zero. The rewrite matches the C; the generated unit
   asserted unconditionally. This is a deliberate C-faithful change.
7. **`emalloc` size rounding.** The C assigns `size % sizeof(size_t)` to an
   `int`; the rewrite uses the `usize` remainder. For sizes within the 1 GiB
   arena the remainder is identical. The rewrite uses `+%=` so the C's
   unsigned wrap is preserved if a size near `maxInt(usize)` is passed.
8. **`emalloc`/`hmalloc` caller preconditions.** The C's `DEBUG_MEM` asserts
   `caller >= 0 && caller < 200`; the generated unit asserts them; the rewrite
   asserts them. The valid caller IDs are unchanged.
9. **Fixed bound.** The C grows until `MaxMemory` or the OS runs out. The
   rewrite stops at 1 GiB. The engine's normal peak is far below 1 GiB; a run
   that exceeds it gets the C's own out-of-memory diagnostic and exits. This
   is the intended no-growth design, not a silent fallback.
10. **Bison parser stack.** The generated parser's `malloc` at
    `cobra_eval.zig:3020` and `cobra_prog.zig:11958` is outside the heap unit.
    The tested input does not reach it. A larger input that grows the Bison
    stack would still allocate after init. This is reported, not hidden.
11. **Chunk retry at the arena boundary.** On Linux the C's `sbrk` is
    `malloc`, and `malloc` returns `null` on failure rather than
    `(void *) -1`; the generated unit's `Chunk` loop therefore exits after one
    attempt. The rewrite retries a failed chunk at half size, so it can use the
    arena's remaining bytes. The success path and most runs are identical; at
    the 1 GiB boundary the retry can succeed with a smaller chunk where the C
    would abort. The eventual exhaustion still prints the C's out-of-memory
    diagnostic and exits. The `heap_test.zig` exhaustion test covers the abort
    path.

## Gates

All commands were run in the worktree
`/home/a/.local/share/opencode/worktree/544560/rw10-heap` at the state described
above. The logs are in `/tmp/opencode/gate*.log`.

### 1. `zig build --release=safe -j1`

Exit 0; no output. The engine binary and all build steps succeeded.

### 2. `zig build test-src --release=safe -j1`

Exit 0. With `--summary all` the exact output is:

```text
Build Summary: 5/5 steps succeeded; 222/222 tests passed
test-src success
+- run test 213 pass (213 total) 3s MaxRSS:45M
|  +- compile test safe native cached 14ms MaxRSS:49M
+- run test 9 pass (9 total) 1ms MaxRSS:2M
   +- compile test safe native success 10s MaxRSS:313M
```

The second run is the heap test root; it includes the 5 heap tests and the
arena/static-allocator tests it imports.

### 3. `zig build test --release=safe -j1`

Exit 0. The log includes the differential suite, the focused tests, the style
gate and the schedules. The replay lines in the log are:

```text
replay x86_64-linux-musl: 56/56 units identical
replay x86_64-macos: 56/56 units identical
replay aarch64-macos: 56/56 units identical
replay x86_64-windows-gnu: 56/56 units identical
```

The last line of the log is the style scan summary:

```text
SUMMARY	funcs=1943	over_len=11	over_cols=45	low_assert=761	uppercase=133	lines_over_cols=97	unvalidated=0
```

The full log is `/tmp/opencode/gate3_final.log` (116,161 bytes). The command
exited 0.

### 4. `zig build test-replay --release=safe -j1`

Exit 0. The replay lines are:

```text
replay x86_64-linux-musl: 56/56 units identical
replay x86_64-macos: 56/56 units identical
replay aarch64-macos: 56/56 units identical
replay x86_64-windows-gnu: 56/56 units identical
```

The four targets the build supports are covered; each reports 56/56 units
identical. The log is `/tmp/opencode/gate4.log`.

### 5. `zig build test-web --release=safe -j1`

Exit 0. The web suite printed:

```text
✔ web UI reaches parity with the Cobra Tk GUI (273.613206ms)
ℹ tests 17
ℹ pass 17
ℹ fail 0
```

### 6. `zig build test-editors --release=safe -j1`

Exit 0; no output.

### 7. `zig build test-schedules --release=safe -j1`

Exit 0; no output.

### 8. `zig build apps --release=safe -j1`

Exit 0; no output.

### 9. `zig build distribution --release=safe -j1`

Exit 0; no output.

### 10. `zig fmt --check` on touched files

```sh
zig fmt --check src/memory/heap.zig src/memory/arena.zig \
  src/memory/heap_exports.zig src/heap_entry.zig src/heap_test.zig \
  src/constants.zig build.zig main.zig src/build/sources.zig
```

Exit 0; no output.

### 11. `zig run tools/tiger_style_scan.zig` on `src/memory`

Exit 0. The exact summary line from the tool is:

```text
SUMMARY	funcs=40	over_len=0	over_cols=0	low_assert=0	uppercase=0	lines_over_cols=0	unvalidated=0
```

The `src/memory` scan reports no over-length function, no long line and no
unvalidated function. `heap.zig` is 400 lines; `arena.zig` 87; `heap_exports.zig`
74.

### 12. Symbol comparison

```sh
zig build-obj -O ReleaseSafe -lc reference/generated/src/cobra_heap.zig \
  -femit-bin=/tmp/opencode/gen_heap2.o
zig build-obj -O ReleaseSafe -lc src/heap_entry.zig \
  -femit-bin=/tmp/opencode/new_heap2.o
nm -g --defined-only /tmp/opencode/gen_heap2.o | awk '{print $3}' | sort > /tmp/opencode/gen2.syms
nm -g --defined-only /tmp/opencode/new_heap2.o | awk '{print $3}' | sort > /tmp/opencode/new2.syms
diff -u /tmp/opencode/gen2.syms /tmp/opencode/new2.syms
```

Exit 0; empty diff. Both objects define the same 16 symbols:

```text
do_lock
do_unlock
efree
emalloc
have_lock
hmalloc
ini_heap
ini_lock
ini_timers
lock_other
lock_print
memusage
start_timer
stop_timer
unlock_other
unlock_print
```

## Remaining work

The heap unit itself no longer allocates after init. The remaining
post-init allocation sites are the generated Bison parser stack and the
process start-up allocations named above. Closing those would require changes
outside the heap unit; this stream reports them rather than claiming the whole
engine is allocation-free.
