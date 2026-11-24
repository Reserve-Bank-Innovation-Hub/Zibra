# Progress log — Tiger Style and safety rewrite

One chronological entry per completed stage. Each entry records what changed,
the verification that passed, and the performance before/after. This is a
working log; "pass" refers to the exact commands listed, not to an overall
conformance claim.

---

## 2026-11-25 — T0: Gates (benchmark + style scan) and baseline

**What changed**
- Added `tasks.md` (this task list) and `progress.md`.
- Will add a reusable benchmark script and a Tiger Style metric scan of the
  authored files under `tools/`.

**Baseline (before any rewrite)**
- Engine `--release=fast` review of a 22,491-line corpus
  (`/tmp/opencode/corpus/big.c`, `zibra -n -c 'm int; p'`):
  - run 1: ~103 ms
  - median of 5: ~96 ms
- Full differential suite (`zig build test --release=safe`) currently green.
- `test-replay x86_64-linux-musl`: 56/56 units identical.

**Verification** — baseline only; no rewrite performed yet.

**Acceptance** — n/a (setup stage).

---