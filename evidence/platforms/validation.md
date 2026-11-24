# Darwin checkpoint, 2026-11-02

The Linux behavioral checkpoint remains intact. `linux-artifacts-preserved.txt`
checks all 27 original artifact hashes. The main Linux executable remains
`b9b6daad272108047baf8dcfc7e4f9559af1e89e0f1e82e1b9d4ecaa237ff1b2`.
`linux-regression-after-platforms.txt` passes all 100 build steps and 13 executable
test groups, including the existing strict C/Zig comparisons and forced worker
schedules. It also records the executed control-flow tests, 11 Darwin repair
tests and two Mach-O audit tests. No finding/status output normalization was added.

Each of `clean-build-x86_64-macos.txt` and `clean-build-aarch64-macos.txt` records
134/134 successful steps using a previously empty local and global compiler cache.
Each target installs 27 translated executables and 27 independently compiled
original C references. The output roots are `zig-out/x86_64-macos/` and
`zig-out/aarch64-macos/`; the Linux installation prefix is separate.

`translation-*.tsv` records all 56 source units, input/output hashes and exact
per-unit asm-label counts. Both target body audits match all 2,735 C definitions
to real Zig bodies; no extern declaration is counted. Intel has 337 translated
macro wrappers and ARM has 393; each has 110 compatibility-helper instances.
Both match 4,020 asm-label declarations counted per unit. Intel restores 243
changed linker spellings and ARM restores 57. Three unused Blocks-only header
declarations per target remain hard compile errors if referenced.

`macho-*.tsv` records artifact hashes, target CPU, import counts and dependency
counts. `imports-*.tsv` checks each undefined symbol against compatible macOS
export records of the pinned `libSystem.tbd`, not the union of all platforms or
architectures. Negative unit tests reject a wrong CPU's export, Catalyst-only
exports and symbols outside export records. Every executable depends only on
`/usr/lib/libSystem.B.dylib`. The pinned TBD SHA-256 is
`01089e97e7372fdda64ef480f2c99d483daf0c7fc99298a137425ee3230588ab`.

Six host execution cases in `fortify/` compare actual C and translated Zig status,
stdout and stderr: successful bounded writes, subobject/offset bounds, three real
glibc checked-call aborts, unevaluated side effects, and signal ignore/raise/restore.
`aliases/` records both-target exact C/Zig imported symbols and compiler rejection
when an unsupported Blocks prototype is used. These tests uncovered and repaired
a real subobject bound discrepancy and ARM's signal-sentinel alignment issue.

These are cross-build, body, ABI/import and executed host repair checks. No native
macOS application execution or universal behavioral-equivalence proof is claimed.
The original C references remain available for native comparison. Windows work
continues separately; `windows-smoke.stderr` records Wine's pre-startup sandbox
socket failure, which is not counted as a successful execution.

The historical Linux manifests remain unchanged. Separate Darwin manifests and
a frozen source archive capture this checkpoint while Windows development continues.
