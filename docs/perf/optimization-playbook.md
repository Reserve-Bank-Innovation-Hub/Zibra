# Performance playbook: measure, profile, optimize, prove

The workflow every performance change in Zibra follows. No change is accepted
unless it is **byte-identical** in behavior and **measurably** faster.

## 1. Establish a baseline before touching anything

```sh
zig build --release=fast -j1
tools/bench.sh <corpus> <runs>        # prints the median of N runs
```

Record: median, min, max, and the corpus line count. Corpi in use:

| Corpus | Lines | Purpose |
|---|---:|---|
| `reference/upstream/src/cobra_lib.c` | 4,152 | small, interactive-shaped |
| 12k concatenation | 12,236 | medium |
| all `reference/upstream/src/*.c` | 29,662 | the standing benchmark |

Always compare against the **original C reference** (`zig-out/bin/cobra`) as well
as the previous Zibra build. Two numbers: parity with C, and delta from last time.

## 2. Profile with callgrind (perf is blocked)

`perf record -g` needs `perf_event_paranoid<=1`. This host is at 2. Use valgrind:

```sh
valgrind --tool=callgrind --callgrind-out-file=/tmp/callgrind.out \
  ./zig-out/bin/zibra -n -c 'm int; p' <corpus>
callgrind_annotate --auto=yes /tmp/callgrind.out | head -60
```

Read `Ir` (instructions executed) as the primary signal — it is deterministic and
does not suffer from scheduler noise the way wall time does. Use wall time as the
secondary check.

## 3. Optimize one hot function at a time

Order of work, from the recorded profile:

1. `mem.eqlBytes` — byte comparison in hot paths
2. `c_lex` — the lexer
3. `mem.find__func_*` — substring search
4. `strstr`, `strcmp` — C string comparison from the translated engine
5. `memset` — bulk zeroing
6. `printf_core` — output formatting

For each, in order:

1. **Understand before changing.** Read the function and its callers. Write down
   why it is hot (frequency × cost).
2. **Back-of-the-envelope** the ceiling: how many calls for each byte of input, what
   the theoretical minimum work is.
3. **Apply the cheapest correct transformation** first: avoid the call, cache the
   result, replace a linear scan with a table, use a wider primitive, batch.
4. **Verify behavior**: the differential suite must stay byte-identical. For the
   engine, `test-replay` must stay 56/56.
5. **Measure**: callgrind `Ir` for the function and the whole program, plus wall
   time. Keep the change only if `Ir` falls and wall time does not regress.

## 4. Transformation catalog (allowed, in order of preference)

| Pattern | Replace with |
|---|---|
| Hand-written byte loop | `std.mem.eql` / `std.mem.find` / `@memcpy` (already vectorised) |
| Repeated `strcmp` ladder | sorted table + binary search, or `std.meta.stringToEnum` |
| Pointer-chasing list walk in a hot loop | array of structs / index-based iteration |
| Per-item allocation | pool `acquire`/`release` (see `memory/pool.zig`) |
| Per-item lock | batch: take the lock once for each chunk |
| `while` polling a flag | signalling queue (`workers/`) |
| Repeated `strlen` | carry a slice |
| Switch on an int tag | tagged union, exhaustive `switch` |
| Function taking `self` in a hot loop | free function with primitive arguments (Tiger Style) |
| 64 separate booleans | `std.bit_set.Integer` |

## 5. Rules that override speed

- **Behaviour is the contract.** A faster change that alters a single output byte
  is rejected, not negotiated.
- No tautological assertions to make a benchmark look good.
- No allocation after startup, so allocator contention is not a tuning knob.
- Threading is a last resort, not a first tool (see `parallel-programming.md`).
- Prefer removing work over making the work faster.

## 6. Recording results

Every accepted optimization gets a row in `docs/perf/results.md`:

| Date | Function | Change | Ir before | Ir after | Wall before | Wall after | Parity |
|---|---|---|---:|---:|---:|---:|---|
