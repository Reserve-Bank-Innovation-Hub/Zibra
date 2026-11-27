# C code policy and inventory

Zibra ships **no C source**. Every artifact a user installs is built from Zig
only. C remains in the repository solely as a differential-test reference or as
vendored build-time toolchain data, which is required to prove behavior parity
with pinned Cobra.

## Shipped artifacts: zero C

| Artifact | Root source | C sources |
|---|---|---|
| `zibra` | `main.zig` (imports `generated/src/*.zig`) | none |
| `zibra-web` | Zig web server + Zig engine | none |
| `zibra-<app>` auxiliary tools | `generated/src_app/*.zig` | none |
| distribution bundle | same Zig executables | none |
| editor/LSP adapters | Zig shared server | none |

Verification (all `addCSourceFile` call sites and their owning target):

```sh
for f in build.zig build_platforms.zig build_editors.zig build_web.zig build_distribution.zig; do
  awk -v F="$f" '/addCSourceFile/{printf "%s:%d: %s\n", F, FNR, $0}' "$f"
done
```

Every hit belongs to a reference or debug target:

- `build.zig:231,248` — `trace` (`cobra-thread-trace`, diagnostic only)
- `build.zig:279` — `fixed_reference` (test fixture)
- `build.zig:331` — `reference` (pinned Cobra for differential runs)
- `build.zig:403` — `ref_front` (C reference frontend)
- `build.zig:467,475,521` — `ref_app` (C reference auxiliary tools)
- `build_platforms.zig:361` — `add_c`, used by `ref_front` only
- `build_platforms.zig:395` — `windows_runtime(reference = true)`

The shipped Windows runtime uses the translated Zig regex
(`windows_runtime(reference = false)`), not the C TRE sources.

## Retained C, and why

| Location | Files | Purpose | Required by |
|---|---:|---|---|
| `upstream/` | 64 | Pinned original Cobra, unchanged comparison reference | `AGENTS.md`, `TIGER_STYLE.md` differential requirement |
| `src/platform/windows/reference/regex/` | 6 | TRE C reference for Windows regex parity | Windows differential suite |
| `docs/evidence/` | 1406 | Test fixtures and pinned oracles written and read by the suites | test methodology |
| `tooling/packages/*/test/` | ~1100 | Vendored `aro`/`translate-c` upstream test data | build-time toolchain (not ours) |
| `integrations/server/fixtures/c.c` | 1 | Sample C input for the review server | integration test |

None of these is compiled into a delivered artifact, and none is Zibra-authored
product logic.

## Rules for new work

1. Do not add C to a shipped target. New product code is Zig.
2. Keep `upstream/` byte-identical; it is the independent oracle.
3. A C reference may only exist where it is executed by a differential test.
4. Build-time translator inputs stay under `tooling/` and never ship.
