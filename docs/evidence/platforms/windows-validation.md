# Windows translation checkpoint, 2026-11-02

The x86_64-windows-gnu application and reference cross-build passes. Native
Windows application/runtime behavior remains unverified: Wine 11.20 fails before
program startup because its server cannot bind under the sandbox. This checkpoint
is cross-build, import/body audit, executed host-ABI and host-regex evidence. It
is not native Windows parity and does not close the remaining native validation.

## Frozen inputs and outputs

Use `windows-source.sha256` and its `.paths` file for the source checkpoint,
`windows-artifacts.sha256` for the 61 installed executables, and
`windows-checkpoint-source.tar.gz` for the matching source archive. Historical
Linux/Darwin manifests and archives are retained unchanged; current shared build
and tool files are intentionally recorded in this later Windows checkpoint.

The pinned compilers are Zig `0.17.0-dev.2320+1e770dbef` and `0.14.1`; binary
identities are retained in `../toolchains.sha256`. Official translate-c 2.0.1
revision `4f5ad374e50d1a98d3da79fa5d3bda9949103bf7` uses the vendored Aro revision
`630d99ed60fe61ccabe721f1af60881f8b2adde3`. The source archive contains both packages,
Cobra's original 56 C units, rules, taint configuration, target-generated Zig,
repair tools, runtime providers, tests and licenses. Compilers are external tools.

## Cross-build and audits

- `windows-final-build.txt`: all 164 steps pass for 27 production tools, 27
  original-C references and seven test executables.
- `windows-final-clean-build.txt`: final empty-local-cache cross-build, using the
  pinned compiler's existing global dependency cache. The earlier
  `windows-clean-build.txt` started with both caches empty, before the executable
  name repair and expanded native tests; it is retained as historical evidence.
- `coverage-x86_64-windows-gnu.txt`: 56 units, 7,500 actual preprocessed C
  definitions matched to Zig bodies, 336 macro wrappers and 2,970 compatibility
  helper bodies. Header definitions count once per unit; extern declarations
  never count as converted bodies.
- `regex-coverage-x86_64-windows-gnu.txt`: four unchanged regex units, 417 actual
  C definitions matched, 24 macro wrappers and 183 helpers; no missing bodies.
- `translation-x86_64-windows-gnu.tsv`: source/output hashes, 2,260 checked COFF
  aliases and 2,856 preserved variadic bodies. The regex mapping records another
  72 aliases and 174 variadic bodies.
- `windows-pe-audit.txt`: 61 PE32+ x86_64 console executables, importing only 15
  Windows system DLLs. Every symbol is checked against the matching architecture's
  preprocessed MinGW DEF records, not a union across targets. The two fixed-clock
  test variants have no real `_time64` import and retain the CRT `rand` generator.
  `imports-x86_64-windows-gnu.tsv`, `pe-x86_64-windows-gnu.tsv` and
  `windows-import-definitions.sha256` retain symbols, hashes and exact DEF inputs.
- `windows-header-notices.txt`: 67 actually used toolchain headers, 21 distinct
  retained copyright/license comments; 17 winpthreads source/header files with
  three distinct retained notices. Full MinGW, musl/TRE and Zig notices accompany
  the sources and must accompany distributed binaries.

These executables statically link MinGW compatibility/thread code but import
Windows system DLLs, including UCRT. They are not zero-DLL binaries. The original
C reference links the same authored OS adapters as the candidate, so those
adapters need separate positive native tests; shared adapter failures cannot
establish their correctness.

## Executed host tests

`windows-host-regression.txt` records 107/107 build steps and all 13 Linux
application/schedule test groups passing with the platform layers included.
It includes an eight-test translation-tool group with two executed C/Zig fixtures,
11 Darwin repair tests, two scoped-TBD audit tests, a nine-test Windows repair group
with two executed ABI/name fixtures, 27 exact
regex observations, PE audit negatives and pure adapter/quoting boundary tests.
The C/reference comparisons retain exact status, stdout and stderr; outputs are
not sorted or normalized. Accepted Linux/Darwin installed artifact hashes were
rechecked in `windows-linux-artifact-check.txt` and `windows-darwin-artifact-check.txt`.

The Win64 ABI fixture executes actual C and Zig target machine code on Linux,
checking integer/double varargs, overflow argument slots, five fixed arguments,
assembly aliases, `int3`, and `int 0x29`. COFF-to-ELF relocation addends are converted
with exact count/type checks and executable section bytes are checked unchanged.
Both LLVM IR files use the C-convention va_start/va_end intrinsics. Linux trap
signals do not establish Windows exception behavior. A separate executed fixture
extracts and tests the actual generated Windows main-name helper.

The regex fixture builds an independent Linux target translation of the same four
unchanged C provider units. Twenty-seven cases require expected compile/match
outcomes plus raw equality, covering captures, longest matches, repetition,
POSIX classes, anchors/newlines, backreferences, no-match and seven malformed
patterns. They exercise the private bitfield and error-cleanup repairs; they do
not execute the Windows CRT or OS adapters.

## Native tests awaiting execution

`runtime/windows/runtime_tests.zig` has seven groups, linked both with C regex and
with translated regex. They require successful named-semaphore persistence,
unlink/recreation, overflow/errors, exclusion of four real threads, a real second
process, advancing clocks, rejection of pipe handles as terminals, console mode
restoration and 15 regex cases. The console test explicitly skips without an
attached console. It must be run with a console as a separate native check.

`tests/windows_differential.zig` has five groups and 88 exact original/candidate
comparisons across all 27 applications. Successful controls cover token queries,
regex, JSON, supplied interpreter programs, graph construction, identifier and
function extraction, taint propagation and conversions. Thirty-six cases execute
the actual random-generator CLI at three controlled clocks; statuses remain part
of comparison. Four cases cover stdin source/text streaming and command sessions.
Two additional direct-name checks exercise installed `zibra.exe` JSON/streaming
validation. The launcher applies and verifies identical permitted CPU affinity,
arguments, environment, working directory and requested stdin; production
scheduling is unchanged. Unrestricted scheduler equivalence is not asserted.

The actual failed Wine invocation and stderr are retained in
`windows-runtime-tests-wine.*`. No native test is counted as passed from a link,
host model, mocked syscall or shared failure. External Cobra commands such as
preprocessing, graph display and `stty sane` retain their runtime dependencies.

## Independent review commands

From the Zibra directory, substitute the two compiler locations as needed:

```sh
export ZIBRA_ZIG17=/home/a/code/phase2-center/dependencies/zig/zig
export ZIBRA_LIB17=/home/a/code/phase2-center/dependencies/zig/lib
export ZIBRA_TRANSLATE_C=./tooling/packages/translate-c/zig-out/bin/translate-c
export ZIG_GLOBAL_CACHE_DIR="$PWD/tooling/global-cache"
../.tooling/zig-x86_64-linux-0.14.1/zig test tools/windows_abi_tests.zig --global-cache-dir tooling/cache14
../.tooling/zig-x86_64-linux-0.14.1/zig test tools/regex_tests.zig --global-cache-dir tooling/cache14
../.tooling/zig-x86_64-linux-0.14.1/zig run tools/coverage.zig --global-cache-dir tooling/cache14 -- clang x86_64-windows-gnu
../.tooling/zig-x86_64-linux-0.14.1/zig run tools/coverage.zig --global-cache-dir tooling/cache14 -- clang x86_64-windows-gnu regex
../.tooling/zig-x86_64-linux-0.14.1/zig run tools/pe_audit.zig --global-cache-dir tooling/cache14 -- "$ZIBRA_LIB17"
"$ZIBRA_ZIG17" build install apps references windows-runtime-tests -Dtarget=x86_64-windows-gnu -p zig-out/x86_64-windows-gnu --release=safe -j1
```

Host tests need Linux x86_64, Clang, GNU objcopy and LLVM object tools. Native
execution commands, runtime contracts and exact repairs are documented in
`../../PLATFORMS.md`, `../../runtime/windows/README.md` and `../../PROVENANCE.md`.
