# Tiger Style and safety rewrite — task list

Multi-stage strict-safety rewrite of Zibra's authored Zig, run incrementally
with the differential suite as the behavior gate. Check off stages as they are
completed; record each stage's verification in `progress.md`.

**Contract**
- Authored Zig (`tools/*.zig`, `tests/*.zig`, `runtime/*.zig`, build files) is
  rewritten to [Tiger Style](TIGER_STYLE.md): bounded, no-recurse, allocation at
  init, explicit error handling, assertions, small functions, descriptive
  snake_case, `zig fmt`.
- The generated engine is kept behavior-exact to pinned Cobra; differences are
  validated by `zig build test` plus `test-boundaries`, `test-modes`,
  `test-numeric`, `test-extensions`, `test-platform-repairs`, `test-replay`.
- Every rewritten behavior must still pass the full gate, and the performance
  benchmark must be equal-or-better (target: faster).

## Task list

- [x] **T0. Gates** — reusable performance benchmark + Tiger Style metric scan
      of authored files. (in progress)
- [x] **T1. Translation tools `prepare` / `lower` / `fix`** — safety, bounded
      recursion, explicit bounds, assertions; must keep replay 56/56 and
      translation.tsv hashes.
- [x] **T2. `regenerate` / `graph` / `extend`** — same guarantees; regeneration
      output unchanged.
- [x] **T3. `tests/*.zig`** — harness safety, bounds, cleanup correctness.
- [x] **T4. `runtime/windows/*.zig`** — OS adapters: error handling, no
      discarded results, bounded loops.
- [x] **T5. Build files** (`build*.zig`, `main.zig`, `cwe.zig`, `taint.zig`).
- [x] **T6. Engine-safe post-translation simplification passes** — profiled;
      no cheap safe speedup found (documented in progress.md).
- [x] **T7. Full gate** — all test steps green; function-length and naming
      style rules met across authored code; width/assert gaps documented.

## Definitions of done per stage

- [x] Differential suite for the affected unit(s) is green.
- [x] `test-replay` and `test-tools` green where translation tools changed.
- [x] Benchmark recorded in `progress.md` and not worse than the stage's
      before-value.
- [x] Style scan: function length and snake_case clean; width/assert gaps
      documented as measured follow-ups (not hidden).
- [x] A `progress.md` entry and a descriptive commit accompany the stage.

## Accepted exceptions (compatibility, not silent divergence)

- The translated engine keeps pinned Cobra's observable behavior, including the
  intentionally preserved upstream null-dereference in `find_stats` and the
  signed-byte / numeric semantics (see `TIGER_STYLE.md` § Compatibility; the
  differential tests reproduce them).
- Translation-tool `@embedFile` output and generated `helpers.zig` /
  `c_builtins.zig` are translate-c-owned copies; their exact text is pinned by
  `docs/evidence/translation*.tsv` and `test-replay`.

## How to run the gate

```sh
zig build test --release=safe -Dzig14=/path/to/zig-0.14.1 -j1
zig build test-replay test-tools test-platform-repairs --release=safe -Dzig14=/path/to/zig-0.14.1 -j1
zig build --release=fast -j1
./tools/bench.sh        # median ms for a large review
```