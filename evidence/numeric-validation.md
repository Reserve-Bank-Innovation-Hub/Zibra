# Numeric interpreter checkpoint

The frozen signed-char checkpoint remains in `char-checkpoint-source.tar.gz` and
the `char-*.sha256` inventories. This follow-up changes the current generated
sources intentionally; it does not rewrite that historical checkpoint.

## Reproduced differences and repairs

`numeric-before/` retains the initial raw observations, including the original
59-case corpus's predecessors. Its inventory is `numeric-before.sha256`.
The first 56-case draft exposed 21 differing cases. Three added array-value cases
exposed two more differences. The positive/error oracles also caught draft tests
that exercised literal matching, bad format argument counts, or parameter-name
collisions; the final positive cases use the actual regex and interpreter syntax.
Those discarded draft observations remain in the before directory.

* `%{ print 2147483647 "\n"; Stop; %}` stores a single-precision value of
  2147483648. C prints `2147483648.00`; the previous Zig binary aborted during
  the integer-format selection cast. The AST audit in `numeric-conversions.tsv`
  finds 69 float-to-integer conversions in the pinned C. Official translate-c
  duplicates one shared switch body, producing 70 Zig sites. Every selected
  function has an exact expected cast count. `tools/numeric_fix.zig` evaluates
  each argument once in a normal block and places only its `@intFromFloat` in an
  inner unchecked block. Result-location propagation retains the original int,
  short, size_t, or enum destination. Imported header bodies are not rewritten.
* Runtime C shifts by -1, 32, 33, 63, and 127 use the native instruction's low
  five count bits. Checked Zig narrowing aborted. The helper explicitly retains
  those five bits. An earlier trial using an unchecked narrowing cast introduced
  an LLVM range assumption and failed the standalone boundary fixture; it was
  replaced, not accepted. `numeric-codegen/operator-*.s` records the pinned C
  compiler's x86 and AArch64 instructions. This is target code-generation
  evidence, not native macOS/Windows execution.
* C's `INT_MIN % -1` terminates with SIGFPE on the tested Linux machine. The
  translated signed-remainder helper previously terminated with SIGABRT. One
  AST-selected call now uses a helper containing only unchecked `@rem`, which
  emits the C signed remainder operation. The final whole-program comparison
  requires SIGFPE on both sides, empty stdout/stderr, and exact equality.
* `incr_aname_el` previously aborted when its signed integer element crossed
  INT_MAX or INT_MIN. Exactly its two `e->val++`/`e->val--` operations become
  `+%=`/`-%=` in Zig. Other additions/subtractions retain their existing checks.

The out-of-range casts, signed overflow, invalid C shift counts, and exceptional
remainder do not have portable C-language guarantees. This checkpoint preserves
observed behavior of the pinned executable and selected target instructions;
it does not assert a mathematical equivalence for arbitrary undefined C behavior.
Both C and repaired Zig scalar cast IR use matching `fptosi`/`fptoui` source and
destination types (`numeric-codegen/*cast*x86_64-linux-musl.ll`).

## Executed Linux checks

`numeric-current-suite.txt` and the independent `numeric-root-whole-program.txt`
record 7/7 build steps and 2/2 groups: 59 exact status/stdout/stderr comparisons.
Every case has an explicit output and termination oracle, with required error
diagnostics where applicable. Coverage includes float bounds, NaN/infinities,
rounding, formatting, bit operations, shift residues, array keys/values and
overflow, globals, parameter scope, early returns, string search/substitution,
UTF-8 bytes, regex positives/negatives/repetition/cache reuse and invalid regex.

`numeric-low-level.txt` records three executed C → official translate-c → Zig
fixtures and their negative controls:

* 34 input values across five scalar conversions (170 results).
* 1,024 rows spanning all 256 signed-byte shift counts and four operands, plus
  positive/negative divisor remainders. An explicit machine-arithmetic oracle
  checks the C output in addition to exact differential comparison.
* 88 increments/decrements around signed-int bounds, using the unchanged original
  `incr_aname_el` text and its real types. An explicit wrapping/float-storage
  oracle checks the C output.

Each fixture compiles and runs an unrepaired negative control and requires
SIGABRT with its particular cast/overflow diagnostic. The array control retains
the historical enum-width repair needed to compile the original function and
reverses only the two new wrapping operators. The other two controls use the
official lowered output before compatibility repairs.

The scalar fixtures' C-only volatile locals prevent constant folding of the C
inputs. Official translate-c does not preserve those local qualifiers. No pinned
Cobra C declaration uses volatile storage (the four text matches in the pinned
tree are comments or string literals). No claim about general volatile C
translation follows from these fixtures.

## Reproduction

Run from the `zibra` directory. The pinned compiler is
`/home/a/code/phase2-center/dependencies/zig/zig` (0.17.0-dev.2320+1e770dbef).

```sh
env ZIG_GLOBAL_CACHE_DIR="$PWD/tooling/global-cache" \
  /home/a/code/phase2-center/dependencies/zig/zig build test-numeric \
  --release=safe --cache-dir tooling/cache-build -j1 --summary all

env ZIBRA_ZIG17=/home/a/code/phase2-center/dependencies/zig/zig \
  ZIBRA_LIB17=/home/a/code/phase2-center/dependencies/zig/lib \
  ZIBRA_TRANSLATE_C="$PWD/tooling/packages/translate-c/zig-out/bin/translate-c" \
  ZIG_GLOBAL_CACHE_DIR="$PWD/tooling/global-cache" \
  ../.tooling/zig-x86_64-linux-0.14.1/zig test tools/control_flow_tests.zig \
  --test-filter numeric-extension --global-cache-dir tooling/cache14
```

For the minimal whole-program reproduction, use
`tooling/cache-build/o/4a2ca2e0ef71a9577aca83fde330bf5f/zibra-test-launch`
with either the unchanged reference
`tooling/cache-build/o/ef736ea97e52804ccfd3f92c201d8d63/cobra-reference`
or candidate `tooling/cache-build/o/eb838d8ff28a6a9414cea04b0def6760/zibra`:

```sh
C_BASE=upstream/rules <launcher> <executable> cobra -n -solo \
  -c '%{ print 2147483647 "\n"; Stop; %}'
```

`numeric-review-v2-sources.sha256` and `numeric-review-binaries.sha256` identify
the focused review inputs. The completed Linux full regression is recorded in
`numeric-full-linux.txt`; target cross-builds pass 134/134 steps for each macOS
architecture and 164/164 for Windows GNU in `numeric-build-*.txt`. The matching
`numeric-body-*.txt` and `numeric-import-*.txt` files record translated-function
coverage and target-specific import audits. `numeric-artifacts.sha256` and
`numeric-artifact-verification.txt` identify and recheck the resulting binaries.
These are cross-build and host-audit results. Native macOS/Windows execution and
exhaustive parity are not established by this checkpoint.

A later Zig differential property test generates 96 defined-range integer
operations in four batches. It compares the original C and translated Zig
termination and output byte for byte, then checks each result against an
independent arithmetic oracle. `integer-property-test.txt` records the 3/3
numeric-extension test pass; `diff-numeric-integer-batch-*.{status,original.stdout,candidate.stdout}`
retain the four raw comparisons. This extends the observed Linux input sample;
it is not an equivalence proof for untested programs.

After the new case was added, `full-current-suite-with-property.txt` records
107/107 build steps and 23/23 Zig tests passed, including the 22-test full
application differential group and the forced-worker scheduling test.
`integer-property-source.sha256` pins the Zig test source for this repeat.
