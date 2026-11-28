# Removing the last generated code from the executable

Status: plan, with the residue measured on `63cf667d`. This is the remaining
engineering step behind `docs/tasks.md` P6's cross-target item: once the copies
are gone, the cross targets can build the same hand-written modules as the
native target instead of the frozen `reference/generated/targets/**` trees.

## 1. What the build still compiles from the generator

The executable imports three copies produced by the patch tools, not the
generated tree itself:

| copy | produced by | exported vars | exported functions | libc/`zb_*` shims |
|---|---|---:|---:|---:|
| `intermediate/generated/prep/cobra_prep.zig` | `tools/patch_prep.zig` | 73 | 25 | 13 |
| `intermediate/generated/src/cobra_lib.zig` | `tools/patch_library.zig` (+ `patch_workers`) | 14 | 1 | 13 |
| `intermediate/generated/src_prog/cobra_prog.zig` | `tools/patch_prog.zig` | 0 exported (2 module-local) | 0 | 30 |

Every exported function in the first two rows is a one-line delegation into
`zibra_driver` or `zibra_library`, except `run_threads`, whose body is already
the hand-written pool call. The `src_prog` row defines no Cobra function at all:
only the translator's libc/math scaffolding and `zb_*` helpers.

So the residue is **87 exported global variables plus `run_threads`** (the two
`pub var`s in the prog copy are module-local and are not part of the ABI) — the
option state (`MaxMemory`, `Ncore`, `Nfiles`, `no_match`, `preserve`, `verbose`,
`C_BASE`, …), the preprocessing state (`cmnt_head`, `cmnt_tail`, `s_prim`,
`s_plst`, the tag tables, `tokrange`, `tstack`), and the library's view/display
state (`and_mode`, `b_cmd`, `ShowDot`, `yytext`, `global_n`, …). Nothing in that
list is translated *logic*; it is data that the hand-written units read through
`extern` declarations.

## 2. Why it is not already gone

The patch tools move definitions out of the copy per symbol, and the globals
were left in place because both sides read them (`src/driver/abi.zig`,
`src/library/abi.zig` declare them `extern`). Moving a definition needs one
module to own storage for every target, and the copy's remaining shims still
read a few of them (`zibra_relex_input`, `run_threads`).

## 3. Order of work

1. **Move the option/state globals into the hand-written modules**, one family
   per batch (options, preprocessing/streams, tags, token ranges/stacks,
   view/display), each batch turning the copy's `pub export var` into
   `extern` with the marker-guarded, count-checked step the tools already use.
   Gate after each batch: `build`, `test-src`, `test` (30 differential),
   `test-replay` 56/56 × 4.
2. **Move `run_threads`** into `src/library/` (it already calls the pool) and
   the three Zibra `ticks` entry points out of `tools/extend.zig`'s injection
   into `src/driver/ticks.zig`.
3. **Delete the shims.** After steps 1–2 nothing in the copies is referenced
   by hand-written code; delete the prelude and `zb_*` helpers with a
   marker-guarded step that fails if a name is still referenced, and drop the
   three modules from the build.
4. **Switch `build_cross` to the hand-written modules** (`src/build/platforms.zig`:
   `core_parts`), keeping the Windows runtime library and the regex objects
   (whose `.root_source_file` was restored in `204b947b`). Then the
   `reference/generated/targets/**` trees are no longer compiled by anything —
   they remain only as the replay oracle, which is what `tools/replay.zig`
   compares against.
5. Only then can the cross-target item in `docs/tasks.md` be closed, and only
   the compile step can be claimed: running those binaries still needs Wine or
   an OSX host, which this machine does not have.

## 4. What this does not fix

`reference/generated/src` (1,031 functions, `over_len=85`, `low_assert=808`)
stays as the oracle and fallback; the style item in `docs/tasks.md` remains a
statement about that tree, not about the shipped program. The translated
checker units (`cwe`, `find_taint` families) are a separate stream with their
own plan in `docs/apps.md`.
