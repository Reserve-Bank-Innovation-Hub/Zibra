# Signed-byte and boundary checkpoint

This checkpoint extends the previously accepted Linux, Darwin and Windows work.
Historical source archives and manifests are retained. It repairs observed C/Zig
differences; it does not establish exhaustive parity or native macOS/Windows
execution.

## Repairs and preserved failures

The official translator represents plain `char` as `u8` and originally zero-
extended some values that the target C compiler sign-extends. All four supported
targets report signed plain char. Their macro probes are retained in
`linux-boundary-before/char-abi-*.txt`.

- Python whitespace can push EOF into the byte pushback buffer. Two `nextchar`
  reads returned 255 instead of -1, adding a spurious token. The original raw
  mismatch is `linux-boundary-before/diff-boundary-lex-python.*`.
- Nine hash bodies contained 29 affected promotions. The Linux public `hash("é")`
  produced `3746565805559513088.000000` instead of the original C result
  `14700177993272131584.000000`. Original and candidate captures are
  `linux-boundary-before/hash.*`.
- The expression parser printed a high byte as `128` instead of `-128` in its
  numeric error diagnostic. The checked AST repair restores the default C
  integer promotion for that exact `printf` argument. The strict pre-repair
  reproduction is `linux-boundary-before/diff-boundary-diagnostic-byte-128.*`;
  both executables exited 0, stdout differed, stderr was empty.
- `record_typename` stored an integer nesting depth through a plain-char local.
  Its translated unsigned local gave different stored depths and scope-removal
  decisions after truncation. Only the local type changes to `i8`, with its
  initializer retained and exact pinned occurrence count checked.

There are 32 explicit sign promotions and one signed-local type repair across
nine generated units per target. `tools/fix.zig` checks the AST shape and/or exact
source-specific match counts. `tools/regenerate.zig` probes the target compiler's
`__CHAR_UNSIGNED__` definition before selecting the repair. Original Cobra C,
official translator expression/type implementation, and runtime libraries are
unchanged by this checkpoint.

`plain-char-promotions.tsv` inventories all 706 numeric promotions in the pinned
Linux C AST, with containing expressions. The reviewed cases outside the repairs
include ASCII/NUL comparisons, explicit unsigned classification, byte output and
round trips, and the two map hashes whose final mask removes differences of 256.
This is a source audit, not a claim of executing all possible paths.

## Executed regression layers

The focused `test-boundaries` target contains seven Zig test groups and 203 raw
application comparisons: 16 CLI/arithmetic, 21 interpreter, 14 language/input,
10 Python byte/read-buffer, nine file-list/token-option, 128 numeric diagnostic,
and five typedef-nesting cases. Comparisons require identical status, stdout and
stderr, with expected positive results or specific errors in addition to equality.
Selected input fixtures are also checked unchanged. CPU affinity, argv[0],
working directory and environment remain controlled as in the accepted suite.

The executed C-to-official-translate-c-to-Zig fixtures retain the original C
function bodies and compare these observations:

| Fixture | Observations | Independent control |
| --- | ---: | --- |
| Real `Pre` lexer reads/pushback | 256 bytes, EOF and failed read | Explicit signed values and counters |
| Main hashes | 2,304 rows | All 256 bytes at lengths 1 through 9 |
| Auxiliary hashes | 2,304 rows | Duplicate, scope and taint implementations |
| Numeric parser diagnostic | 256 bytes | Explicit signed diagnostic values |
| Typedef depth/state | 1,025 depths | Expected truncation/scope results and repeated insertion |

The typedef fixture also compiles a negative control restoring only the original
translated unsigned local. That control must disagree with the unchanged C;
its exact output is retained as `typedef-char-boundaries/unsigned-control.stdout`.
It is a test variant, not an installed executable or modified C reference.

The documented comparison mode is `--release=safe`. Upstream missing stream
arguments and certain invalid string-function print paths terminate by SIGSEGV;
those signals remain checked and are not converted into success. In the latter
paths the original optimized C passes null to `%s`, which is undefined behavior.
The captures establish this pinned compiler/runtime result only. An earlier
Debug build changed these observations and the unspecified return register of
the original `void main` random utility; that failing run is retained in
`linux-boundary-build-first.txt`. Cross-optimization equivalence is not claimed.

## Reproduction

Commands run from the self-contained Zibra directory. Application/compiler:
`/home/a/code/phase2-center/dependencies/zig/zig`, version
`0.17.0-dev.2320+1e770dbef`. Translation tools:
`../.tooling/zig-x86_64-linux-0.14.1/zig`. Binary hashes are in
`char-toolchains.sha256`; an installation elsewhere can substitute these exact
versions at different paths.

```sh
ZIG_GLOBAL_CACHE_DIR="$PWD/tooling/global-cache" \
  /home/a/code/phase2-center/dependencies/zig/zig build install apps test \
  -Dzig14=../.tooling/zig-x86_64-linux-0.14.1/zig \
  --release=safe --cache-dir tooling/cache-build -j1 --summary all

ZIG_GLOBAL_CACHE_DIR="$PWD/tooling/global-cache" \
  /home/a/code/phase2-center/dependencies/zig/zig build test-boundaries \
  --release=safe --cache-dir tooling/cache-build -j1 --summary all
```

For each of `x86_64-linux-musl`, `x86_64-macos`, `aarch64-macos`, and
`x86_64-windows-gnu`, regenerate with:

```sh
../.tooling/zig-x86_64-linux-0.14.1/zig run tools/regenerate.zig \
  --global-cache-dir tooling/cache14 -- \
  /home/a/code/phase2-center/dependencies/zig/zig \
  ./tooling/packages/translate-c/zig-out/bin/translate-c \
  /home/a/code/phase2-center/dependencies/zig/lib TARGET
```

Then use the target build commands in `../PLATFORMS.md`. The current body audits
again match 950 Linux, 2,735 Intel Darwin, 2,735 ARM Darwin and 7,500 Windows C
definitions to actual Zig bodies, with zero omitted bodies. Header inline
definitions count once per translation unit. The separate Windows regex source
is unchanged. Cross-build/import results do not imply native OS execution.

## Verified build results

- `linux-char-full.txt`: 136/136 build steps, 20/20 application/scheduling test
  groups, 14 translation/control-flow tests, 12 Darwin repair tests, two scoped
  Mach-O audit tests, nine Windows ABI tests, 27 exact host regex observations,
  PE audit negatives and adapter/quoting unit tests pass.
- `linux-char-boundaries.txt`: a separate rerun passes 7/7 steps and all seven
  groups, including every one of the 203 new exact application comparisons.
- `char-linux-artifacts.sha256`: all 27 installed Linux executables are hashed;
  verification is in `char-linux-artifact-verification.txt`. ELF inspection of
  every executable in `char-linux-elf.txt` finds no interpreter or dynamic segment.
- `platforms/char-build-current-x86_64-macos.txt`: all 134 build steps pass,
  building 27 translated and 27 C-reference executables.
- `platforms/char-import-audit-x86_64-macos.txt`: all 54 Mach-O executables import
  only libSystem and their symbols match the pinned target-scoped TBD exports.
- `platforms/char-build-current-aarch64-macos.txt`: all 134 build steps pass for
  the 27 translated and 27 C-reference ARM executables. Its corresponding scoped
  import audit also passes all 54 executables against the pinned libSystem TBD.
- `platforms/char-build-current-x86_64-windows-gnu.txt`: all 164 steps pass for
  27 translated tools, 27 original-C references and seven native test tools.
  `platforms/char-import-audit-x86_64-windows-gnu.txt` confirms all 61 are x86_64
  console PE executables whose imports match the 15 architecture-selected Windows
  system DLL definitions. No third-party runtime DLL is imported.

`char-executables.sha256` covers all 196 installed executables: 108 translated
tools across four targets, 81 installed platform C references, and seven Windows
test tools. Linux C references remain in the build cache. The broader
`char-artifacts.sha256` includes the same executables plus 54 optional Windows
PDB debug files, for 250 installed files; all hashes pass in
`char-artifact-verification.txt`. These PDB files are not runtime dependencies.
Per-platform executable manifests are also retained.

`char-implementation.sha256` freezes 2,002 source/package files. Its delta against
the previously accepted Windows-v2 checkpoint is in
`char-implementation-delta.tsv`: nine generated units per target, the focused
build target, the differential/fixture tests, and common repair/audit/regeneration
tools. Upstream C, runtime adapters, regex providers and vendored translator
packages are unchanged. The full `char-checkpoint-source.tar.gz` source archive
adds licenses, guides and this record. Its inventory is `char-source.sha256`;
the archive hash is `char-checkpoint-source.tar.gz.sha256`. The archive is also
extracted into a fresh directory and checked against every source hash.

The parent project independently passed the 256-byte diagnostic fixture,
1,025-depth typedef fixture with its negative control, and all 203 final boundary
comparisons. These additional results are recorded outside this self-contained
package and do not replace the reproducible local suite.

Native macOS/Windows execution and exhaustive behavioral equivalence remain
unverified. Current binaries include the repairs; historical archives and
manifests remain available as immutable prior checkpoints.
