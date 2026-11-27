# Tiger Style ruleset

Zibra adopts [TigerBeetle's Tiger Style](https://github.com/tigerbeetle/tigerbeetle/blob/main/docs/TIGER_STYLE.md)
as its engineering ruleset. The upstream document is authoritative. This local
application was reviewed on 2026-11-08; it does not assert that the existing code
already conforms.

## Requirements

- Keep functions within 70 physical lines and source lines within 100 columns.
  Use four spaces, `snake_case`, descriptive names, and `zig fmt`.
- Use simple control flow. Replace recursion with explicit, bounded state.
  Bound loops, queues, input sizes, and work per iteration. State the bound and
  its exhaustion behavior; an arbitrary smaller input limit is a compatibility
  change, not an acceptable silent fix.
- Allocate working memory during initialization. Processing must use reserved
  storage. Specify capacity, ownership, lifetime, and failure behavior.
- Assert invariants, preconditions, and postconditions, averaging at least two
  meaningful assertions per function. Validate external inputs with ordinary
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
product scope; its sources remain unchanged as provenance. A rewrite must retain the original
C implementation as an independent comparison reference.

Use differential tests and independent expected results for every rewritten
behavior. If a safety requirement conflicts with an established Cobra behavior,
record the concrete conflict and its test. Do not silently drop the feature,
change its output, hide an unsafe behavior, or declare full conformance.

Vendored reference sources retain their licenses and original content. Build a
replacement or adapter in Zibra-owned paths; preserve evidence of what changed.
Existing shell dependencies remain compatibility gaps against the strict
dependency rule. Editor adapters use their required host APIs and managed
runtimes; allocation-free guarantees do not apply to those host environments.

## Analyzer ruleset

Run the review patterns on C/C++ source:

```sh
C_BASE=reference/upstream/rules zig-out/bin/zibra -n -f reference/rules/main/tiger_style.zibra file.c
```

The patterns report direct recursion, bodies exceeding 70 physical lines,
allocation calls, unconditional loop forms, and functions with no literal
`assert`. Results are review candidates: initialization allocations can be valid,
assertion wrappers are not recognized, and indirect recursion and general loop
termination require further analysis. Token patterns cannot check raw line width,
complete assertion density, architecture, error handling, or all Zig syntax.
An empty report is not a conformance certificate.

The initial measured gaps are recorded in
[the audit](docs/evidence/parity-style-review-2026-11-08.md). Keep that historical report
intact; record subsequent fixes and validation separately.
