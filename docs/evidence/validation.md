# Zibra validation checkpoint — 2026-11-02

The final unchanged source passed two complete executions recorded in
`verified-suite-final-1.txt` and `verified-suite-final-2.txt`. Each reports
126/126 successful build steps and 13/13 differential/schedule test groups.
The main and scheduling test run steps have `has_side_effects = true`; these
results were executed again, rather than accepted from the build cache.
The separately executed translation-tool regressions also passed all eight
unique tests. Their imported six unit tests also run in the individual tool
test steps.

Production is 27 static x86_64-linux-musl executables: the main analyzer,
22 background checkers and four standalone utilities. The C reference and
generated application use the same pinned Zig 0.17 toolchain/runtime. Original
C assertions are retained with explicit `-UNDEBUG`; other common flags are
C99, `-O2`, and `YY_NO_INPUT` for frontend sources. `rand` uses `-ffreestanding`
on both sides to retain its original `void main` entry point.

## Reproduce the complete test run

From the project directory, use the pinned Zig version and a Zig 0.14.1 compiler:

```sh
ZIG_GLOBAL_CACHE_DIR="$PWD/tooling/global-cache" \
  /path/to/zig-0.17.0-dev.2320+1e770dbef build install apps test \
  -Dzig14=/path/to/zig-0.14.1 -j1 --release=safe \
  --cache-dir "$PWD/tooling/cache-build" --summary all
```

The build sets `C_BASE=upstream/rules` for the executable comparisons and supplies
the compiler/translator paths for the executed translation fixtures. `gcc` and
`stty` are required for the tested preprocessing and command-session paths.
All test harness and repair code is Zig; embedded C text is test input.

## Exact observations covered

The default executable suite performs 117 named comparisons of termination,
stdout and stderr, byte for byte. Two additional pairs exercise the actual
installed name: an exact successful JSON query, and a streaming-dispatch error
whose stderr is checked against the expected executable-specific pathname on
each side. Thus 118 pairs compare all three observations exactly, and one
explicitly checks the intended identity-dependent error text.

The cases include:

- Six version/error/capacity cases; 13 tokenizer/query cases including `-N2`,
  multiple files, JSON, regex, expressions, declaration analysis and function
  marking with printed results.
- Thirteen supplied rule programs, including parser/interpreter arithmetic,
  strings and array work. The upstream `trygsub` program is an error-path case;
  an additional successful substitution asserts `axxelbaum`.
- All 22 background executables. Initial invocation/error paths remain visible.
  Positive cfg, igrep, lf and taint cases separately require successful status
  and concrete output. Taint must report the gets, strcpy and fopen findings
  and four total warnings. Missing configuration is a mandatory failure.
- A known upstream find_stats null-dereference regression, preserving the same
  visible crash rather than converting it to a different Zig panic.
- All four standalone programs; eight real JSON conversion/error cases, including
  JUnit and SARIF; three statement-count input/boundary cases, including the
  original 256-statement assertion; and 36 real rand CLI count/modulus/clock
  combinations plus `/dev/full` output failure.
- Source stdin with and without streaming, text stdin, a command session with
  marking/printing/help/quit, and actual `-cpp` macro expansion. Source preservation
  is asserted in the stdin regression.

The cfg CLI's required `-f` option also selects quiet mode in upstream Cobra.
The positive test therefore checks the exact nonzero graph result on stderr:
`edges 12, nodes 13, cyclomatic complexity 1`. Suppressed DOT stdout is not
misreported as a successful graph display.

The launcher gives both processes identical argv[0], environment and working
directory. It selects one permitted CPU, checks the affinity operations and
verifies the resulting mask; the recorded CPU for this run was 0. No output is
sorted or normalized. Fixed clocks and stdin redirection are test-only controls.
Raw captures are `diff-*.{original,candidate}.{stdout,stderr}` plus status files.
Older captures from development remain; counting every historical filename is
not the current test-case count.

## Worker scheduling and original data loss

Unrestricted Cobra runs have two valid file-output orders. They can also lose
all tokens when worker 1 consumes both input files and worker 0 is empty. Original
`cobra_prim.c` initializes the merged list from worker 0 and guards the append
loop with that list's nonempty tail. Separate diagnostic C and Zig builds recorded
zero pthread_create/join error codes while reproducing the loss. These are retained
in `repeat-trace-unrestricted-*`; earlier production failures are preserved in
`strict-n2-failure/`. `repeat-raw-affinity.tsv` recorded 40/40 matching production
pairs under identical single-CPU affinity.

The default suite additionally forces four assignments, five repetitions each:
worker 0 gets both files, worker 1 gets both files, and each of the two split-file
orders. All 20 comparisons require exact termination, stdout and stderr. They
also assert both successful orders and the original empty-stdout/two-no-token
failure. `schedule-*.status` and matching raw output files record these runs.
Instrumentation is confined to separate test builds. Production scheduling and
token merging are unchanged.

## Translation-body and control-flow evidence

`translation.tsv` maps all 56 pinned C units to generated Zig, with source and
output SHA-256 values. Its generic body counts include generated macro functions.
The separate `tools/coverage.zig` audit parses the exact preprocessed C using
Clang 23.1.4 and matches each C FunctionDecl containing a CompoundStmt with a
real generated Zig fn body. It rejects missing bodies, leftover markers and
function demotions. `translation-coverage.txt` and `function-coverage.tsv` record:

- 56/56 C translation units audited.
- 950 C function definitions with translated Zig bodies, including header inline
  definitions once per translation unit.
- 338 translated macro wrapper bodies and two authored compatibility helpers.
- 1,290 total root Zig function bodies; zero unmatched C definitions.

The two executed translation regressions compile original C and run the complete
official translate-c/preparation/lowering/fix pipeline before compiling Zig.
One compares all output from 24 values across forward/backward goto, nested loops,
continue/break, switch fallthrough, shadowed locals, static locals and jumps
across initialization. The other executes upstream quicksort on six arrays:
empty, singleton, sorted, reversed, duplicate and extreme-integer cases. Original
and translated programs both terminate successfully with exact stdout/stderr.

To rerun the optional function-body audit after regeneration:

```sh
zig-0.14.1 run tools/coverage.zig -- /path/to/clang
```

## Independent and external corpus results

The earlier optional source-tree audit recorded 2,576 exact comparisons over
184 documentation-checker Zig files in `checker-tree.tsv`. The parent reviewer
reran against the stable candidate and the actual vendored GCC-built Cobra:
2,590/2,590 comparisons over 185 source files, recorded outside this standalone
tree in `../evidence/zibra-root-checker-tree.tsv`.

The independent generated corpus in `root-corpus-positive/results.tsv` records
896/896 exact pairs over 64 fixed-seed C inputs and 14 queries. It additionally
requires successful termination, nonempty stdout, empty stderr and unchanged
inputs. The reviewer owns this runner outside the standalone package; the
default suite does not depend on the parent project.

## Scope

These results support behavioral parity for the executed inputs and controlled
environments. They are not a proof over every input or arbitrary scheduler
trace. Unrestricted upstream ordering and data loss remain observable. Native
macOS/Windows Zibra artifacts and tests are still outstanding; the current
generated libc ABI is specifically x86_64 Linux musl. Production still statically
links musl C runtime code. Publication and arbitrary-platform equivalence have
not been claimed.

`source.sha256`, `artifacts.sha256` and `toolchains.sha256` identify the exact
deliverable source, installed binaries and local compilers. `artifact-inspection.txt`
records the absence of ELF dynamic sections/interpreters in all 27 outputs.
