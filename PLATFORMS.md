# Platform builds and verification

Use Zig `0.17.0-dev.2320+1e770dbef`. All authored build, repair, audit and test tools
are Zig. No original Cobra C is compiled into production application targets.
Historical accepted source archives and artifact manifests remain intact.
The current targets also incorporate the later signed-byte input/hash repairs;
their separate rebuild and validation records are in `evidence/char-validation.md`.
The current follow-up numeric repairs and their separate target rebuild results
are tracked in `evidence/numeric-validation.md`; Linux execution evidence does
not establish native macOS/Windows behavior for out-of-range conversions.

| Target | Production executables | Original C references | Executed application comparisons |
| --- | ---: | ---: | --- |
| x86_64 Linux musl | 27, static | 27 | See `evidence/validation.md` and the parent project's independent review |
| x86_64 macOS | 27, system libSystem | 27 | Native execution pending; target-specific cross-link and repair tests pass |
| aarch64 macOS | 27, system libSystem | 27 | Native execution pending; target-specific cross-link and repair tests pass |
| x86_64 Windows GNU | 27, Windows system DLLs | 27 | Host ABI and regex comparisons pass; native tests cross-build but Wine cannot start in this sandbox |

## macOS

From this directory, on the Linux build host:

```sh
zig build install apps references -Dtarget=x86_64-macos \
  -p zig-out/x86_64-macos --release=safe -j1
zig build install apps references -Dtarget=aarch64-macos \
  -p zig-out/aarch64-macos --release=safe -j1
```

Each prefix contains 27 translated executables in `bin/` and 27 independently
compiled original C references in `reference/`. Rules and configurations remain
data under `upstream/`. On the destination Mac, an ordinary command is:

```sh
C_BASE=/path/to/zibra/upstream/rules /path/to/zibra/bin/zibra \
  -n -c 'm int; p' input.c
```

These are single application executables linked to `/usr/lib/libSystem.B.dylib`.
They are not fully static macOS executables. They need no additional package
manager runtime or Zig compiler for ordinary queries. Cobra's explicit shell,
preprocessor, graph and terminal operations retain their external command dependencies.
No Apple signing/notarization or native execution has been performed here.

The pinned Zig distribution supplies the target C headers and `libSystem.tbd`;
these cross-builds require no separately downloaded SDK. The complete declared
system-library dependency is checked by `tools/macho_audit.zig`. Its export lookup
is constrained to macOS and the matching CPU family; a negative test rejects
symbols that exist only for another architecture, Catalyst, or a non-export record.
ARM clients consume compatible `arm64-macos`/`arm64e-macos` system-library exports.

Regeneration uses the same official translator and common goto/control-flow
repairs as Linux, followed by checked Darwin ABI repairs:

```sh
./tooling/regenerate /path/to/zig-0.17 \
  ./tooling/packages/translate-c/zig-out/bin/translate-c \
  /path/to/zig-0.17/lib x86_64-macos
./tooling/regenerate /path/to/zig-0.17 \
  ./tooling/packages/translate-c/zig-out/bin/translate-c \
  /path/to/zig-0.17/lib aarch64-macos
```

| Actual source/translation audit | Intel Mac | Apple Silicon Mac |
| --- | ---: | ---: |
| Original Cobra C translation units | 56 | 56 |
| C function definitions with real Zig bodies | 2,735 | 2,735 |
| Untranslated C function definitions | 0 | 0 |
| Translated macro wrappers | 337 | 393 |
| Compatibility helper instances | 110 | 110 |
| Checked C asm-label declarations, counted per unit | 4,020 | 4,020 |
| Restored asm labels with different linker spelling | 243 | 57 |
| Unused Blocks-only prototypes that fail if referenced | 3 | 3 |

Header inline definitions count once per translation unit. The body audit parses
the exact prepared C AST and matches definitions to real Zig function bodies;
extern stubs are never counted as converted functions. The three unsupported
Blocks entries are declarations, not missing C function bodies.

```sh
zig-0.14.1 run tools/coverage.zig -- /usr/bin/clang x86_64-macos
zig-0.14.1 run tools/macho_audit.zig -- /path/to/zig-0.17/lib x86_64-macos
zig-0.14.1 run tools/coverage.zig -- /usr/bin/clang aarch64-macos
zig-0.14.1 run tools/macho_audit.zig -- /path/to/zig-0.17/lib aarch64-macos
zig build test-platform-repairs -Dzig14=/path/to/zig-0.14.1 -j1
```

Repair tests run on x86_64 Linux with glibc and `llvm-nm`. Six actual C/Zig child
execution cases compare raw status/stdout/stderr for bounds, successful writes,
overflow aborts, unevaluated pointer expressions and signal sentinels. Additional
cross-object tests compare exact C/Zig assembly-symbol imports on both Mac
architectures and require a compiler failure when an unsupported Blocks prototype
is referenced. These are distinct from full native macOS application comparisons.

Per-target mappings, body lists, imported symbols, artifact hashes and build logs
are under `evidence/platforms/`. A cross-build and ABI audit do not establish
native runtime equivalence. The C references are retained for that next validation.

## Windows

```sh
zig build install apps references windows-runtime-tests \
  -Dtarget=x86_64-windows-gnu -p zig-out/x86_64-windows-gnu --release=safe -j1
```

The prefix contains 27 translated `.exe` console tools, 27 original-C references,
and seven native test executables. These link the MinGW thread and compatibility
objects statically, but import Windows system DLLs, including UCRT. They are not
zero-DLL executables. No separate winpthreads DLL, Zig compiler, or package manager
is required for ordinary `-n` queries on a compatible Windows installation.
For example, from the source/package directory in a Windows command prompt:

```bat
set C_BASE=upstream/rules
zig-out\x86_64-windows-gnu\bin\zibra.exe -n -c "m int; p" upstream/src/cobra_sym.c
zig-out\x86_64-windows-gnu\tests\zibra-windows-reference-tests.exe
zig-out\x86_64-windows-gnu\tests\zibra-windows-runtime-tests.exe
zig-out\x86_64-windows-gnu\tests\zibra-windows-differential.exe
```

With the compiler on Windows, `zig build test -Dtarget=x86_64-windows-gnu
-p zig-out/x86_64-windows-gnu --release=safe -j1` builds and executes these tests.
`windows-runtime-tests` only builds them. Tests find installed executables relative
to their own location; run from the Zibra directory so bundled fixtures/rules resolve.
The native application suite checks all 27 tools, exact status/stdout/stderr, and
successful token, regex, JSON, supplied-program, graph, identifier, function and
taint cases. Its launcher checks and applies one permitted CPU to both programs
and supplies identical `argv[0]`; output is never normalized. Direct installed-name
cases also exercise `zibra.exe` dispatch. Native runtime tests exercise persistent
named semaphores, unlink/recreation, four threads, a second process, count errors,
clocks, pipe rejection, actual console mode restoration, and 15 regex cases.
The console test explicitly skips when no console is attached.
There are 88 exact application comparisons, including 36 fixed-clock executions
of the actual `rand` CLI and four stdin/command sessions, plus two installed-name
checks. Clock replacement exists only in the two test variants; raw exit statuses
remain part of every comparison. The PE audit confirms those variants do not
import the real `_time64` and still use the CRT random generator.

The Windows implementation has separate target translation and real adapters,
described in [runtime/windows/README.md](runtime/windows/README.md). MinGW's
`ENOSYS` named-semaphore stubs are replaced with Zig implementations shared by
both C references and translated tools. Four unchanged musl/TRE C units are
retained as references and officially translated to Zig for production regex.
The C reference therefore independently checks application/regex translation;
the authored OS adapters require their positive native tests as separate controls.

| Windows translation audit | Count |
| --- | ---: |
| Original Cobra translation units | 56 |
| C definitions with real Zig bodies, including per-unit header definitions | 7,500 |
| Macro wrappers / compatibility helper instances | 336 / 2,970 |
| Checked and restored COFF assembly labels | 2,260 |
| Preserved variadic C function bodies | 2,856 |
| Regex provider units / real C definitions with Zig bodies | 4 / 417 |
| Regex macro wrappers / compatibility helper instances | 24 / 183 |
| Regex COFF labels / preserved variadic bodies | 72 / 174 |
| Untranslated C function definitions | 0 |

The body audit reads the original preprocessed C, before any variadic, bitfield
or control-flow repairs. External declarations are never counted as bodies.

```sh
zig-0.14.1 run tools/regenerate.zig -- /path/to/zig-0.17 \
  ./tooling/packages/translate-c/zig-out/bin/translate-c \
  /path/to/zig-0.17/lib x86_64-windows-gnu
zig-0.14.1 run tools/regex_regenerate.zig -- /path/to/zig-0.17 \
  ./tooling/packages/translate-c/zig-out/bin/translate-c /path/to/zig-0.17/lib
zig-0.14.1 run tools/coverage.zig -- /usr/bin/clang x86_64-windows-gnu
zig-0.14.1 run tools/coverage.zig -- /usr/bin/clang x86_64-windows-gnu regex
zig-0.14.1 run tools/pe_audit.zig -- /path/to/zig-0.17/lib
zig build test-platform-repairs -Dzig14=/path/to/zig-0.14.1 -j1
```

Executed host fixtures compare actual Win64 machine code, C versus Zig, for
integer/double variadic calls, more than four fixed arguments, an asm-symbol
alias, `int3`, and `int 0x29`. COFF objects are converted to ELF containers with
checked relocation-addend conversion; executable section bytes remain identical.
These tests exercise ABI/code generation on Linux, not Windows exception handling.
An executed test also checks the generated Windows executable-name helper. A
separate host-target translation of all four regex units passes 27 raw differential
comparisons, including successful captures/backreferences and error cleanup.

The PE audit checks all 54 application/reference executables and seven test tools,
including every imported symbol against the architecture-selected pinned MinGW
definitions. This is distinct from executing those imports. Wine 11.20 is installed
but fails before application startup: `wineserver: bind: Operation not permitted`.
The actual attempt is retained in `evidence/platforms/windows-runtime-tests-wine.stderr`.
Native Windows execution and application parity remain outstanding; no Windows
test is reported as passing merely because it cross-links. External Cobra shell,
preprocessor, graph and terminal commands still require their named programs.
