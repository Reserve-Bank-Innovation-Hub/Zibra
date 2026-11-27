# Threading, SIMD and the compile-time / runtime split

## Multithreading: already engine-owned, now bounded

Cobra's threading is part of the behavior contract, so Zibra keeps it rather
than inventing a second scheduler.

| Property | Implementation | Evidence |
|---|---|---|
| Runtime thread count | `-N<digits>` parsed with `atoi`, applied through `Nthreads_set` | `upstream/src/cobra_prep.c:1295`, `:2401` |
| Default | single core; `Ncore == 1` takes a fast path that never calls `pthread_create` | `upstream/src/cobra_lib.c:879-892` |
| Lower bound | `n < 1` refused with `error: the number of cores must be positive` | `upstream/src/cobra_prep.c`, `Nthreads_set` |
| Upper bound | **Zibra adds 1024** via `tools/thread_limit.zig` | `generated/src/cobra_prep.zig:2868` |

`-N2000` now fails fast instead of attempting 2000 OS threads:

```
error: -N limit is 1024
```

This is a deliberate, recorded deviation: pinned Cobra has no ceiling.
`-N1024` and below stay byte-identical to the C reference (both exhaust the
default heap, as Cobra does).

### Concurrency rules applied

From the threading guidance, the engine already follows the important ones:

- **No spinning.** Workers are woken by signal: `pthread_create` for start,
  `pthread_join` for completion, named semaphores on Windows
  (`runtime/windows/semaphore.zig` waits on a kernel event, not a spin loop).
- **Work is batched, not chatty.** Each core owns a contiguous token range
  (`tokrange[i]`); cores never share per-token state, so there is no mutex per
  item and no contended counter in the hot loop.
- **Single-threaded first.** The default path is serial and the parallel path
  is only entered for `Ncore > 1`.

## Compile-time vs runtime variables

The distinction is explicit in the codebase:

| Kind | Examples | Where decided |
|---|---|---|
| **Runtime** | `Ncore` / `-N`, `-MaxMem`, `-seed`, `-stream` limits, SIMD variant choice | command line, read once at startup |
| **Compile-time** | target CPU baseline, which SIMD kernel variants exist, C ABI struct layouts, `work_max` formula | `build.zig`, `@Vector` widths, translation |

`sig` Note: `Ncore` is never a compile-time constant of the engine. Thread
count is a runtime variable so one artifact serves every core count.

## SIMD: runtime dispatch over compile-time variants

`runtime/cpu.zig` implements the only portable shape available to Zig:

1. **Compile time** builds every kernel variant into the artifact
   (`@Vector(16, u8)` and `@Vector(32, u8)`, plus the scalar loop).
2. **Runtime, at startup** `detect()` probes the running CPU — CPUID leaves
   1 and 7 on x86_64 (requiring OS `XSAVE` state, not just the CPU bit),
   `AT_HWCAP` ASIMD on aarch64 Linux, NEON assumed on other aarch64 ABIs.
3. The chosen `Features` value is passed to kernels; no per-call probing.

Because selection happens after the probe, a baseline-targeted artifact never
executes an unsupported instruction.

Evidence that the probe is correct, not merely plausible:

```
runtime/cpu.zig:3/3 tests passed
  - every kernel variant agrees with the scalar reference (10 cases x 3 variants)
  - detection is self-consistent (width 0/16/32/64 only; avx512 implies avx2)
  - runtime probe agrees with the compiler's host feature set (SSE2, AVX2)
```

The third test is the important one: a wrong CPUID decode would disagree with
`std.Target.x86.featureSetHas(builtin.cpu.features, …)`.

### What SIMD does not change

The translated engine calls libc `strcmp`/`strstr`/`memcmp`/`memset`, which
are already vectorized by the C library, and its data layout mirrors the C ABI.
Zibra therefore does not hand-vectorize the engine: doing so would risk
behavior drift for no measurable gain, against the "optimize single-threaded
first, then measure" rule.
