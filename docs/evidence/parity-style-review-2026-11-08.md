# Cobra parity and Tiger Style review — 2026-11-08

Zibra has broad tested compatibility with its pinned Cobra C implementation, but
does not have full Cobra distribution parity. It also does not conform to Tiger
Style, including when generated and vendored code are excluded.

This review covers the supplied working tree. The mounted `.git` directory is
empty, so a Zibra commit identity and Git diff were unavailable. The comparison
baseline is Cobra 5.4 revision `eebff89637542b0bfdc76739fbad4f6a365c51ae`, as recorded
in [PROVENANCE.md](../../PROVENANCE.md). The current upstream head could not be
retrieved; this is not a claim about parity with the latest Cobra revision.

## Feature parity

| Area | Finding | Evidence and limits |
| --- | --- | --- |
| C implementation coverage | Complete file coverage for the pinned source | All 56 retained Cobra C units have corresponding Zig files for Linux, both macOS targets, and Windows. All 56 source and 56 Linux output hashes match `translation.tsv`. The existing Linux body audit records 950 C definitions with Zig bodies and zero missing definitions; that body audit was not rerun here. |
| Main analyzer | Broad differential coverage | Tests cover queries, patterns, parser/interpreter programs, JSON, language modes, stdin/streaming, preprocessing, errors, numeric and byte boundaries. Equality is checked for termination, stdout and stderr, with additional result oracles. Coverage is sampled, not exhaustive. |
| Auxiliary applications | All 27 Linux executables build | One analyzer, 22 background checkers, four standalone utilities. Every executable is included in comparisons; positive analyses are specifically required for graph, identifier, function and taint paths. A shared failure is not proof of a feature working. |
| Rules and configurations | Included within the translation scope | `upstream/rules/` and the taint configuration are retained. Only a subset of the rule library and external-command combinations is exercised. |
| GUI, support wrappers and manuals | Missing from the Zibra distribution | Zibra's README and provenance explicitly exclude these upstream components. Cobra's [upstream repository](https://github.com/nimble-code/Cobra) includes `gui/`, `bin_tools/` and `doc/`. This alone rules out full distribution parity. |
| macOS and Windows | Runtime parity unverified | Cross-build and host ABI/regex evidence exists, but native application execution remains pending. Windows references share Zibra's OS adapters, so matching application output alone would not independently validate those adapters. See [PLATFORMS.md](../../PLATFORMS.md). |
| Concurrency and invalid inputs | Compatibility with observed upstream behavior | Tests constrain CPU affinity and also force four worker assignments. Upstream worker-0-empty token loss, certain crashes and undefined C numeric behavior are deliberately retained. Arbitrary scheduling and other compiler/optimization combinations are not established. |

The test harness compares raw observations and supplies identical `argv[0]` to
avoid dispatch and allocation-accounting differences. It separately tests the
actual Zibra executable name. Translation coverage and passing examples support
compatibility; they do not establish equivalence for every input.

## Tiger Style

Compared against [TigerBeetle's Tiger Style](https://github.com/tigerbeetle/tigerbeetle/blob/main/docs/TIGER_STYLE.md),
retrieved on the review date. The measured scope is 48 authored Zig files: five
root build/link files, `tools/*.zig`, `tests/*.zig`, and `runtime/windows/*.zig`.
Generated code, copied helpers, vendored packages and historical evidence are
excluded. Function lengths include the declaration and closing brace, with
comments and blank lines; test blocks and extern declarations are not counted
as named function bodies. Columns expand tabs to four spaces.

| Requirement | Measured result or concrete counterexample |
| --- | --- |
| At most 100 columns per line | 905 lines exceed the limit across 37 of 48 files. The longest is 633 columns in `tools/platform_notices.zig`. |
| At most 70 lines per function | 9 of 167 named function bodies exceed the limit. `build.zig:5` is 217 lines; `tools/darwin.zig:20` is 115; `tools/regenerate.zig:12` is 113; `tools/lower.zig:88` is 90. |
| Average at least two assertions per function | The AST scan finds zero direct `assert(...)` calls in the 167 named bodies. Error checks and `std.testing.expect*` calls exist, but do not supply the requested production invariant assertions. Embedded C assertion text is excluded. |
| No recursion; bounded work | `tools/lower.zig:88` recursively processes branches and loops, without an explicit depth limit. `runtime/windows/semaphore.zig:158` waits in an unbounded loop. Blocking semaphore behavior is intentional, but it does not satisfy the literal bounded-work rule. |
| No allocation after initialization | `runtime/windows/semaphore.zig:113` allocates an instance on open and frees it on close at line 131. Translation tools also allocate while processing input; translated Cobra's heap grows at runtime. |
| `snake_case` and descriptive names | 67 named function definitions contain uppercase letters, including authored `buildCross`, `restorePlatformAliases` and `tryWait`. Short internal names such as `a`, `n` and `Env` are widespread. Foreign function declarations were excluded from the function count. |
| Handle errors explicitly | Some cleanup results are discarded, for example `defer _ = ReleaseMutex(mutex)` in the Windows semaphore adapter. This is a style gap; the review does not assert a demonstrated runtime defect in that cleanup path. |
| Zig formatting | Passes `zig fmt --check` with Zig 0.17 for application/build/test code and Zig 0.14.1 for the AST tools. Formatting alone does not enforce the numeric limits above. |
| Dependencies limited to Zig | Regeneration uses translate-c/Aro; selected application operations require external programs such as `gcc`, `stty`, `find`, `dot` and a shell. The README documents these dependencies. |

The tests, explicit negative controls, bounded subprocess output/time limits,
count-checked repairs and detailed provenance align with parts of Tiger Style's
intent. They do not offset the concrete violations. Performance-design practices,
cache behavior and every qualitative style rule were not exhaustively assessed.

There is also a design choice to resolve before a strict Tiger Style rewrite:
preserving Cobra's recursive language behavior, runtime allocation and known
failure behavior can conflict with the requested safety model. An explicit
compatibility policy and generated/vendor exceptions would be needed; ordinary
reformatting would not settle that conflict.

## Checks and reproduction

The full suite passed: **136/136 build steps and 24/24 application/scheduling
test groups**, plus the separately invoked translation and platform-repair test
executables in that build. Fresh captures contain **408/408 exact application
comparisons and 20/20 exact forced-schedule comparisons**. The direct
installed-name assertions also passed. Native macOS/Windows tests were not run.

The full suite was run in an isolated source copy under
`/tmp/zibra-review-2026-11-08`, retaining the repository's historical captures.
The pinned compiler was `0.17.0-dev.2320+1e770dbef`; tool tests used Zig 0.14.1.
That copy preceded the license edits. A final content comparison confirmed that
existing authored code changed only by license comments and the five generated
header license prefixes; all 661 compared upstream/generated/runtime-reference
files and the root translate-c helper copies remained unchanged. The revised
header generator was separately executed and its output checked.

```sh
ZIG_GLOBAL_CACHE_DIR=/path/to/writable/cache zig build install apps test \
  -Dzig14=/path/to/zig-0.14.1 --release=safe -j2 --summary all
```

The [full build log](review-2026-11-08/suite.txt),
[per-case observations](review-2026-11-08/observations.tsv),
[raw observation archive](review-2026-11-08/observations.tar.gz), and
[license/content verification](review-2026-11-08/verification.txt) are retained.
The style measurements are in
[`functions.tsv`](review-2026-11-08/functions.tsv) and
[`long-lines.tsv`](review-2026-11-08/long-lines.tsv). `functions.tsv` columns are
path, function name, start line, end line, line count and direct assertion count.
The accompanying `style-audit.zig` accepts the files in `authored-files.txt` as
arguments and runs with Zig 0.14.1. Its scope is a syntax audit, not a proof about
custom assertion mechanisms or transitive control flow.

## Licensing change

[LICENSE-APACHE](../../LICENSE-APACHE) adds the complete Apache-2.0 text for original
Zibra work. [LICENSING.md](../../LICENSING.md) states the grant and component
boundaries. Fifty-three authored source files now carry Apache-2.0 SPDX
identifiers, and the Windows header generator retains them on regeneration.
The six generated compatibility headers were checked byte for byte, including
the unchanged musl-derived `regex.h`.

The original Cobra `LICENSE` is byte-identical to its pre-review contents and
to `upstream/src/License`. Cobra-derived translations and other third-party code
retain their existing terms. The Apache text was checked against the
[official ASF text](https://www.apache.org/licenses/LICENSE-2.0.txt), ignoring
whitespace. Application behavior was not changed by this licensing work.
