# Tiger Style ruleset

Zibra adopts [TigerBeetle's Tiger Style](https://github. Com/tigerbeetle/tigerbeetle/blob/main/docs/TIGER_STYLE.md)
as its engineering ruleset. The upstream document is authoritative. This local
application was reviewed on 2026-11-08. It does not assert that the existing code
already conforms.

## Requirements

- Keep functions within 70 physical lines and source lines within 100 columns.
  Use four spaces, `snake_case`, descriptive names, and `zig fmt`.
- Use direct control flow. Replace recursion with explicit, bounded state.
  Bound loops, queues, input sizes, and work for each iteration. State the bound and
  its exhaustion behavior. An arbitrary smaller input limit is a compatibility
  change, not an acceptable silent fix.
- Allocate working memory during initialization. Processing must use reserved
  storage. Specify capacity, ownership, lifetime, and failure behavior.
- Assert invariants, preconditions, and postconditions, averaging at least two
  meaningful assertions for each function. Validate external inputs with ordinary
  error handling. Do not add tautological assertions to meet a count.
- Handle every error. Keep state changes centralized and helpers small. Explain
  why a constraint or unusual operation exists.
- Plan memory and CPU costs before implementation. Batch work where appropriate.
  Avoid new dependencies and use Zig for new core implementation and tooling.

## Compatibility is required

The translated engine is included in the rewrite scope. Generated code is not an
exemption from the target standard. Preserve the features and observable behavior
of pinned Cobra, including command dispatch, output, diagnostics, exit status,
rules and auxiliary programs. The user explicitly removed the GUI from the
product scope. Its sources remain unchanged as provenance. A rewrite must retain the original
C implementation as an independent comparison reference.

Use differential tests and independent expected results for every rewritten
behavior. If a safety requirement conflicts with an established Cobra behavior,
record the concrete conflict and its test. Do not silently drop the feature,
change its output, hide an unsafe behavior, or declare full conformance.

Vendored reference sources retain their licenses and original content. Build a
replacement or adapter in Zibra-owned paths. Preserve evidence of what changed.
Existing shell dependencies remain compatibility gaps against the strict
dependency rule. Editor adapters use their required host APIs and managed
runtimes. Allocation-free guarantees do not apply to those host environments.

## Analyzer ruleset

Run the review patterns on C/C++ source:

```sh
C_BASE=reference/upstream/rules zig-out/bin/zibra -n -f reference/rules/main/tiger_style.zibra file.c
```

Run the Zig ruleset Zibra applies to its own tree the same way:

```sh
C_BASE=reference/upstream/rules zig-out/bin/zibra -n -f \
  reference/rules/main/tiger_zig.zibra src/types.zig
```

`zig build style-gate` does this over `src/`, `tools/`, `web/` and
`integrations/` and fails when a rule reports more matches than
`reference/rules/main/tiger_zig.baseline`. The gate is Zibra's own analysis:
there is no separate scanner binary in this tree.

The patterns report direct recursion, bodies exceeding 70 physical lines,
allocation calls, unconditional loop forms, and functions with no literal
`assert`. Results are review candidates: initialization allocations can be valid,
assertion wrappers are not recognized, and indirect recursion and general loop
termination require further analysis. Token patterns cannot check raw line width,
complete assertion density, architecture, error handling, or all Zig syntax.
An empty report is not a conformance certificate.

The initial measured gaps are recorded in
[the audit](docs/evidence/parity-style-review-2026-11-08.md). Keep that historical report
intact. Record subsequent fixes and validation separately.

## Codebase structure

These rules are about where code lives, not what it computes. They are checked in
review for every new file and every move. Each rule names one place in this tree
that already follows it.

**One concept for each file, and small files are normal.**
A module answers one question. If a file needs "and" to describe it, split it.
Target ≤400 lines. 3-line files are legitimate.
Example: `src/lang/token_class.zig` (one enum), `src/platform/io/buffer.zig`
(one fixed buffer).

**Types live in one root file. Logic lives elsewhere.**
Shared types are declared once, in the root of their area, and imported. A
second declaration of the same concept is a defect even when it compiles.
Example: `src/lang/language.zig` owns `Language`, `src/core/core.zig` re-exports
it instead of redefining it.

**The entry point is a thin subdirectory file.**
The entry parses arguments, builds configuration, wires modules and calls one
`run`. It contains no engine logic.
Example: `main.zig` (dispatch + argv rewriting only), `src/mcp_entry.zig`.

**All limits in one file, all knobs in one struct.**
Every capacity, bound and timeout is a named constant with a unit suffix and a
compile-time assertion on its relationship to the others. Anything a user can
set lives in one configuration type.
Example: `src/constants.zig` (limits, comptime asserts), `src/config.zig`
(immutable `Config` with `validate()`).

**Allocation is impossible after startup.**
Every buffer, pool and table is created before the first unit of work, sized from
the constants. After that point an allocator that would grow panics, and capacity
exhaustion is a handled error, never a crash.
Example: `src/static_allocator.zig` (growth after lock panics),
`src/memory/pool.zig` (`acquire() ?*T`).

**Fixed-capacity buckets beat growing structures.**
Prefer a pool of fixed-capacity objects to a growable container. Prefer
`std.bit_set.Static` to `std.bit_set.Integer` when the capacity exceeds its size
parameter.
Example: `src/memory/pool_chunked.zig` (fixed chunks with one exact in-use cap).

**Every module opens with the reason it exists.**
The header states the problem, the constraint and the trade-off. A reader should
be able to reject the module's design from the header alone.
Example: `src/platform/io/io_uring.zig` (why a ring, when it is skipped),
`src/lang/advisory.zig` (why caveats are reported, never acted on).

**Companion files sit beside their module.**
Tests and fuzzers are named after the module they test and live next to it. The
module itself exports no test-only code.
Example: `src/platform/platform_tests.zig` beside `src/platform/io/`,
`src/core/core_tests.zig` beside `src/core/core.zig`.

**Tables are the interface, not conditionals.**
Language facts, command names, flag mappings and for each target differences are data
in one table, read by every consumer. A new case is a row, never an `if` in three
places.
Example: `src/lang/registry.zig` (languages, extensions, advisories) and
the metadata row for each language in `src/mcp/engine.zig`.

**Adding a case must not require editing a dispatcher.**
A new language, output format or transport is one data row plus its own module.
Example: `src/lang/c.zig` (a descriptor) — registering it is one line in
`src/lang/registry.zig`.

**Compile-time configuration is preferred to runtime branching.**
Parameterise by comptime capacity or comptime type when the value is known at
build time. Choose at runtime only for facts about the host, and choose once.
Example: `src/platform/cpu.zig` (one probe at startup, then a fixed kernel),
`tools/libc_scanners_impl.zig` (comptime vector width, scalar fallback).

**Interfaces are explicit and small.**
A module's public surface is a handful of functions and types. The rest is
private. Adapters convert at the boundary, never reach past it.
Example: `src/core/core.zig` (`Request`/`Response`/`handle` only),
`src/platform/io/io.zig` (`read`, `write`, `open_file`, `close`, `wait`).

**One owner for each resource, and every borrowed slice says who owns it.**
Text, memory and file handles have exactly one owner. A borrowed slice is
documented in the field or parameter that receives it.
Example: `src/token/token.zig` (borrowed `text`/`class` documented for each field).

**Every function validates its own inputs, even when its caller already did.**
The first statements of a function assert its preconditions. A pointer is not
null, an index lies within range and a slice length lies within its bound. An
enum value lies within its set, and the type invariants hold.

Redundancy with the caller is the point. The boundary that would consume the
mistake must catch it, not blame a distant caller.

Validate every interaction with an outside element the same way. This covers
bytes read from a file or the network, a pointer received from C and an argument
parsed from `argv`. It also covers a value returned by an external process.
Expected failure returns an error. Something that must never happen is an
`assert`. An assertion is never deleted to reduce instruction count: measure its
cost, record it and keep the check.

Example: `src/pattern/array_store.zig` `find_array` asserts
`store.workers.len > 0`, `ix >= 0 and ix < Ncore` and `Cdepth != null`. It also
asserts `worker.arrays.len > 0` and the depth invariant, even though
`worker_state` re-checks `ix`.

**Process spawning and I/O are confined to named seams.**
Exactly one file may start a process, one layer may touch the network. Everything
above it is testable without either.
Example: `src/core/engine_backend.zig` (the only spawn site), `src/platform/net/`.

**Determinism is part of correctness.**
Output must not depend on thread count, hash order or timing. Workers merge in
submission order so `-N1` and `-N16` print the same bytes.
Example: `src/workers/pool.zig` (ordered merge, wait group, parked futex queue).

**Signal, never spin.**
Waiting is a parked queue or a counted wait group. A loop that polls a flag or
calls `yield` is rejected.
Example: `src/workers/pool.zig` (futex park/wake, no `yield`).

**Control plane and data plane are separate.**
Assertions, validation and error construction live in the control plane. The hot
loop carries none and processes data in batches whose size is stated. "The hot
loop carries none" means no check repeated for each element inside a batch — not that
the function's entry checks are dropped. Every function still validates its
inputs once, at entry, as the rule above requires.
Example: `src/platform/io/io.zig` (batch submit, batch collect),
`tools/libc_scanners_impl.zig` (hot loop without assertions).

**Every rule has a test that can fail.**
Structure rules are enforced by code: parity tables, count-checked repairs,
schema validators. A test that cannot fail is deleted.
Example: `src/lang/registry.zig` (keyword table compared against the pinned C),
`integrations/*/validate.zig` (package schemas, mutation-tested).

**Build logic is code, one concern for each file.**
The build is not a script: targets, distribution, editors, web and sources each
have their own module, and the root `build.zig` only wires them.
Example: `src/build/{platforms,distribution,editors,web,sources}.zig`.

**Historical records are append-only.**
Evidence, captures and measurements are never edited to match the current tree. They are added beside the older ones. Living documents (this file, plans) are
rewritten freely.
Example: `docs/evidence/` (one file for each measurement, with its command),
`docs/evidence/` (one file for each measurement, with its command).
