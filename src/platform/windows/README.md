# Windows runtime

Production Windows tools link the four officially translated regex units in
`generated/`, the authored Zig adapters below, and the pinned MinGW thread/CRT
support. The original-C references link the same OS adapters and the unchanged
regex C instead. No original Cobra C is compiled into production tools. MinGW
thread and CRT support remain C libraries; UCRT and kernel functions are Windows
system DLL imports. See [../../../PLATFORMS.md](../../../PLATFORMS.md) for build commands.

All 27 C references cross-build, and so does `zibra` itself (step 5 of
[`docs/evidence/generated-residue-plan.md`](../../../docs/evidence/generated-residue-plan.md) §8).
The `apps` step still stops on the deliberate `@compileError` that a checker
needs a POSIX argv on Windows, so the ported checkers are not built for this
target yet. Native behavior is not yet verified: Wine 11.20 fails at
`wineserver: bind: Operation not permitted` before executing the program in this
sandbox. Native tests are included and cross-built; their existence is not
recorded as an execution pass.

## Named semaphores

The pinned MinGW `sem_open`, `sem_close` and `sem_unlink` are `ENOSYS` stubs.
`semaphore.zig` implements the seven named operations used by Cobra with a private
ABI, keeping winpthreads' own unnamed semaphores separate. A mapped namespace file
holds a persistent count and random instance ID. A Windows mutex protects the count;
a manual-reset event wakes waiters. The file survives the last close, so reopening
an existing name does not silently reset its count. `post` checks `SEM_VALUE_MAX`
and `trywait` reports `EAGAIN` when empty.

An exclusive byte-range lock serializes operations on each namespace entry.
`unlink` renames the entry to a unique tombstone before deleting it; existing
mapped instances continue working, while immediate creation at the old name gets
a distinct mutex/event/count. Open files allow delete sharing. Namespace lock
files remain to prevent an unlink/recreate race from creating separate locks.
Mutex/event names use `Global\` and the instance ID. The filesystem namespace is
`%TEMP%\zibra-posix-semaphores-v1`; its inherited Windows ACL controls access.

The private ABI accepts Cobra's `0666` mode and rejects other mode requests instead
of claiming to enforce arbitrary POSIX permissions. This provides the requested
Cobra operations, not a complete cross-user POSIX namespace emulator. Signals,
cancellation and arbitrary invalid-pointer handling have not been emulated.
Cross-process persistence, unlink/recreation, four-thread exclusion, count limits
and real second-process synchronization are covered by native tests awaiting execution.

## Console and clocks

`terminal.zig` maps `tcgetattr`/`tcsetattr` to actual Windows console mode operations.
It preserves every unrelated mode bit, maps canonical/echo/signal controls and
enables virtual-terminal input for noncanonical arrow-key sequences. Pipe handles
return `ENOTTY`; unsupported control requests fail. Cobra's external `stty sane`
command remains an external dependency, as do explicit shell/preprocessor/graph
operations. Interactive character/console behavior still needs native execution.

`timing.zig` uses `GetProcessTimes` and `GetTickCount64`, reporting 1,000 ticks per
second for Cobra's `sysconf(_SC_CLK_TCK)` request. It preserves the declared 32-bit
`clock_t` wrap behavior. Child-process accounting fields are zero because this
Cobra path does not use fork/wait. Other sysconf names fail with `EINVAL`.

## Regex translation and declarations

`reference/regex/` contains unchanged `regcomp.c`, `regexec.c`, `regerror.c`,
`tre-mem.c`, `tre.h` and `regex.h` from the musl/TRE sources in Zig
`0.17.0-dev.2320+1e770dbef`. Complete musl and TRE notices are in `../../../LICENSES/`.
`tools/regex_regenerate.zig` uses official translate-c and the common checked
control-flow repairs. `tools/windows_regex.zig` handles the private one-bit member
and preservation of an error-cleanup label; success and error cases are both tested.

`tools/windows.zig` generates the small C declaration/preprocessor inputs in
`include/`; they contain types/macros, not an alternate implementation. `regex.h`
replaces musl's private type-header dependency with `stddef.h` and pointer-sized
signed `regoff_t`. The opaque regex ABI is identical for original C and Zig.
`locale_impl.h` retains the initial C locale: Cobra never calls `setlocale`.
`regex_compat.h` retains musl's character-class and repetition limits.

`cobra_compat.h` first includes CRT `io.h`, then renames Cobra's global `eof` to
avoid its collision with the unrelated CRT `eof(int)` function. It namespaces the
seven implemented semaphore operations. The header and `-DNO_SBRK` are identical
inputs to original-C references and target preprocessing; original Cobra sources
remain unchanged. Generated target source files carry modification/provenance notices.

## Test layers

Host-executed tests include 27 raw regex comparisons using `host-generated/`,
actual Win64 machine-code variadic/assembly fixtures, the generated executable-name
helper, command-line quoting, and pure console/clock/count boundary tests. They
establish those observations on Linux; they do not execute Windows OS services.

`runtime_tests.zig` contains seven native groups: semaphore lifetime/unlink,
concurrent threads, a separate process, clocks/pipe rejection, semaphore failures,
attached-console restoration, and 15 positive/error regex cases. The identical
test source is linked once with C regex and once with translated regex. The console
group explicitly skips without an attached console. `semaphore_child.zig` is the
actual second-process worker, not a mocked system call.

`src/testing/windows_differential.zig` compares all 27 original/translated applications,
with mandatory successful main, graph, identifier, function, taint and conversion
controls. It preserves raw status/stdout/stderr in `docs/evidence/platforms/windows-native/`.
The test-only Windows launcher sets and checks the same permitted CPU affinity and
supplies identical `argv[0]`. Two direct installed-name checks exercise `zibra.exe`.
The native suite includes 88 exact comparisons, with 36 fixed-clock invocations of
the actual random-generator CLI and four stdin/source/text/command sessions. The
test clock exports both direct and dllimport `_time64` entry points; the PE audit
rejects any real clock import remaining in those two test-only executables.
All of these native test executables remain unexecuted in this environment.
