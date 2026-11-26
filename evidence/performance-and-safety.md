# Performance, cache and safety conformance

Scope: what Zibra measures, what it deliberately does not change, and the
evidence for each claim. Generated engine layout is constrained by the pinned
C ABI; authored Zig is not.

## Safety

| Check | Result |
|---|---|
| `@setRuntimeSafety(false)` in authored product code | **0** |
| Same string in `tools/fix.zig`, `tools/numeric_fix.zig` | 4 — string literals emitted *into* generated code, not calls |
| Copies under `runtime/windows/{generated,host-generated}/c_builtins.zig` | 6 — regenerated copies of the vendored helper library, not Zibra logic |
| Generated code sites | 324 — count-checked C-parity repairs (`fix.zig:582` asserts the exact count) |

Verification:

```sh
git ls-files 'tools/*.zig' 'tests/*.zig' 'runtime/windows/*.zig' 'web/*.zig' 'main.zig' \
  | xargs grep -n '@setRuntimeSafety'
```

Each generated site is a documented translation of an upstream unchecked C
operation (pointer casts, signed remainder). They are asserted by count so a
translator change cannot silently add or drop one.

Other safety properties:

- `unreachable` in authored tools is confined to proven-exhaustive switches and
  the deliberate `unreachable;` state emitted for C `unreachable()`.
- Every pipeline stage validates its own input with `assert` preconditions and
  returns errors rather than panicking on external data.
- Generated arithmetic keeps Zig safety in safe builds; the four
  `@setRuntimeSafety(false)` repairs exist only where C semantics are
  undefined-behavior-by-contract and are pinned by the numeric differential
  suite.

## Cache and layout

- **Authored hot structures are slice-based and homogeneously sized.**
  `lower.zig` keeps `State { code: []const u8, jump: ?[]const u8 }` — two
  slices, no scalar/pointer interleaving, so no padding waste. The work stack
  is a `Union` of small variants with a reserved, precise capacity.
- **No hot/cold mixing in authored structs.** Counters and flags are grouped in
  their own structs (`Counts`, `Totals`) rather than interleaved with pointers.
- **Generated structs mirror the C ABI.** Field order, padding and layout are
  part of Cobra's observable behavior (`sizeof`, pointer arithmetic, hash
  coverage). Reordering them for cache locality would change semantics, so it
  is out of bounds by the parity requirement, not an oversight.

## Work bounds

- Lowering reserves exactly `work_max = 2 * tokens + 2` stack entries up front;
  every `push` asserts `work.items.len < work_max`, and the driver bounds
  itself at `steps_max = 2 * work_max` (asserted per iteration).
- Translation processes one unit at a time and releases its arena before the
  next, so peak memory is per-unit rather than whole-program.
- Differential runs cap stdout at 16 MiB, stderr at 1 MiB and wall time at 20 s
  per process, so a pathological input fails instead of hanging.

## Allocation

- Generated code uses C-style `emalloc`/`hmalloc` because Cobra's observable
  allocation accounting (`-MaxMem`, heap reports) is part of the behavior under
  test. This is the one place where Tiger Style's "allocate during
  initialization" rule is deliberately not applied, and it is required by the
  parity goal rather than accidental.
- Authored tools take an allocator explicitly and allocate per stage; the
  regeneration driver uses one arena per unit.

## Measurement status

Performance parity is **measured but not yet settled on a quiet host**.
Earlier serial runs on an idle machine showed equality (82 ms vs 82 ms on
29,662 lines; 88 ms vs 93 ms). A later run under six concurrent build agents
reported 173.8 ms vs 146.3 ms with heavy overlap (C max 411 ms), which is not a
valid comparison. A definitive interleaved benchmark on an otherwise idle
machine is required before any performance claim is made.
