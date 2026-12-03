# Source and dependency provenance

Zibra is an independent experimental derivative. No upstream endorsement or
complete behavioral equivalence is claimed. The source tree is self-contained. Building it does not read files from the parent documentation-checker project.

| Component | Pinned source | Use and license notices |
| --- | --- | --- |
| Original Zibra work | Authored files in this repository | Build/link code, translation repair tools, test harnesses, Windows adapters and original documentation are Apache-2.0 under `LICENSE-APACHE`. `LICENSING.md` defines the scope and third-party exceptions. |
| Cobra 5.4 | `https://github.com/nimble-code/Cobra`, revision `eebff89637542b0bfdc76739fbad4f6a365c51ae` | Original source and rule library in `reference/upstream/`. Translated application in `reference/generated/`. Copyright and redistribution terms are retained in `LICENSE` and `reference/upstream/src/License`. |
| Generated Yacc parsers | GNU Bison 3.8.2 output from the pinned Cobra grammars | Original `.y`, generated `.c` and header files are retained. Bison's GPL notice and parser-skeleton exception are in `LICENSES/Bison-NOTICE`. Full GPL in `LICENSES/Bison-GPL-3`. |
| Official translate-c 2.0.1 | `https://codeberg.org/ziglang/translate-c`, revision `4f5ad374e50d1a98d3da79fa5d3bda9949103bf7` | Vendored in `deps/packages/translate-c`. Build-time translator. Its `helpers.zig` and `c_builtins.zig` are copied into generated directories. MIT notice in the package and `LICENSES/translate-c-MIT`. |
| Aro | `https://codeberg.org/ziglang/arocc`, revision `630d99ed60fe61ccabe721f1af60881f8b2adde3` | Vendored C frontend used by translate-c, not linked into Zibra. MIT and Unicode notices retained in the package and `LICENSES/`. |
| Zig compiler and standard library | Application, preprocessing and C references: `0.17.0-dev.2320+1e770dbef`. Authored AST tools: `0.14.1` | Toolchains are not bundled. Zig standard-library and compiler-runtime code is linked where needed. MIT notice retained in `LICENSES/zig-MIT`. |
| musl libc | Sources shipped with the pinned Zig 0.17 toolchain | Statically linked C/POSIX runtime, including stdio, allocation, pthreads and regex. It remains C code. The toolchain's complete musl copyright notice and TRE notice are in `LICENSES/`. |
| Darwin headers and libSystem declarations | Sources and `libc/darwin/libSystem.tbd` shipped with the pinned Zig 0.17 toolchain | Target-specific translated declarations and inline functions. MacOS runtime supplied by the operating system. `LICENSES/Darwin-header-NOTICES` retains 111 distinct copyright/license comments from 183 headers used in the build, and `LICENSES/Apple-APSL-2.0` retains the full Apple license. Header hashes are in `docs/evidence/platforms/darwin-headers.sha256`. |
| Windows regex provider | Four implementation files and two headers from the same pinned musl/TRE sources | Unchanged references under `src/platform/windows/reference/regex/`. Production officially translated Zig in `src/platform/windows/generated/`. Complete musl/TRE notices retained. |
| MinGW runtime and headers | Sources shipped with the pinned Zig 0.17 toolchain | Target declarations/inline bodies translated into Zig. Static C CRT support and winpthreads remain C. Windows system DLLs supply UCRT/kernel services. `LICENSES/MinGW-w64-COPYING`, `MinGW-header-NOTICES` and `MinGW-winpthreads-NOTICES` retain notices. Hashes are under `docs/evidence/platforms/windows-*.sha256`. |

The translator and Aro source copies were taken from clean local checkouts at
the recorded revisions. The only translator-package patch replaces its remote
Aro dependency in `build.zig.zon` with `.path = "../aro"`. The actual Aro revision
used is the one recorded above. It is not inferred from the translator's original
dependency declaration. Copied Git metadata is excluded.

Ordinary `-n` queries require no compiler executable or external service.
External-command features retain the dependencies listed in `README.md`.

All 56 Cobra `.c` translation units present in the pinned source checkout,
including generated parsers and the two sorting examples, have corresponding
translated `.zig` files. `docs/evidence/translation.tsv` lists the mapping.
Headers are preprocessed into the translation units. `.y` grammar files are
retained as provenance. They are not runtime C implementations.

The C-source translation scope is distinct from distribution packaging. All 361
tracked files from the pinned Cobra revision are now retained, including GUI,
wrappers and manuals. `docs/evidence/distribution-source.sha256` records their hashes.

The `distribution` build installs CLI resources, editor integrations, and
command-name aliases. The GUI launcher was removed at the user's request. Its
upstream sources and embedded BWidget notices remain unchanged as reference
material. Original editor adapters are under `integrations/`. The shared Zig
review server is `src/lsp/`.

The supplied rule files and pinned `configs/taint_cfg.txt` are retained as data.
Positive taint tests reject a missing configuration and require actual findings.
Some rule-library support scripts and vendored translator test fixtures are
therefore not Zig.

Zibra's own rulesets use the `.zibra` extension: `reference/rules/main/tiger_style.zibra`,
`reference/rules/tiger/*.zibra` and the editor server's scripts under
`src/lsp/rules/`. The pinned upstream rule library keeps its original
`.cobra` names, untouched, so hashes and the replay oracle stay valid. The `-f`
resolver accepts both extensions plus `.def`.`tools/ruleset_extension.zig` adds
the `.zibra` test to the two count-checked guards in the translated
`src/cobra_lib.c` unit (`error.RulesetGuardCountChanged` if either count changes).
Without the repair, a rule library name is only found when the file also exists
at the literal `-f` path, because the extension fallback appends `.cobra`.

The authored build files, translation repair tools, launcher, differential tests
and corpus comparison tool are Zig. Normal `install` and `apps` targets compile
the translated Zig files and link the target runtime. They do not compile any
original Cobra C.

The `test` target deliberately compiles the retained C into independent reference
executables. Reference flags and source sets are visible in `build.zig`.
Both preprocessing and references explicitly use C99, `-O2` and `-UNDEBUG`.

The latter is necessary because Zig's fast optimization mode otherwise adds
`NDEBUG`, unlike the upstream Makefile. The statement-count overflow test exposed
that mismatch and now requires the same assertion termination on both sides.
`YY_NO_INPUT` is used for the common frontend and preprocessing. The original
`rand.c` has `void main`, so its translation and reference use `-ffreestanding`.

## Translation changes

`tools/prepare.zig` preserves C expressions while replacing goto edges and labels
with temporary function-call markers. The official translator then translates
the preprocessed C. `tools/lower.zig` uses the Zig AST to turn those markers and
their surrounding control flow into explicit state-machine branches. It renames
hoisted locals to preserve block scope and keeps initialization at the original
execution point. Unexpected forms fail the translation. Marker calls are removed
only after every edge has been resolved.

`tools/fix.zig` contains the common post-translation repair logic:

Its `tools/numeric_fix.zig` pass, added on 2026-11-03, restores pinned native
behavior at 70 translated float-to-integer sites. That count comprises 69 C sites,
with one duplicated fallthrough body. The pass also repairs two shift counts, one
signed-remainder call and two array increments/decrements. Each selected
function/operator has an exact expected count. Conversion arguments retain ordinary
Zig checks and are evaluated once.

Only the individual conversion uses an unchecked block. The remainder helper
contains only the native operation. Shift counts retain the native low five bits,
and only the two selected array updates use wrapping arithmetic.

The original C and official translator packages remain unchanged. Out-of-range
cases have undefined behavior in portable C. Executed comparisons establish the
recorded compiler/runtime observations, not a universal C guarantee. See
`docs/evidence/numeric-validation.md` for raw failures, positive/error oracles,
executed negative controls, and platform verification scope.

- Make C string-literal pointer decay explicit in expressions and varargs calls.
- Correct the signed all-bits-set allocator sentinel and a Boolean-to-enum
  integer conversion.
- Compare the allocator failure sentinel as an integer address, without creating
  a deliberately misaligned Zig pointer.
- Keep one definition of the shared tentative `track_fd` global and external
  declarations in auxiliaries, matching upstream C common-symbol linking.
- Recognize the exact executable basename `zibra` as the main analyzer. Auxiliary
  `zibra-*` names continue to use the background-checker dispatch path.
- Use a small `__zibra_prim` pointer-conversion helper for the exact unchecked
  `Prim` dereferences in `find_stats.cobra_main`. Only that helper disables runtime
  safety. Arithmetic, indexing and the rest of the function retain safety checks.
  The known null dereference remains a crash. This does not fix the upstream defect.
- Restore signed `char` promotion in the two `nextchar` input-buffer reads.
  The official translator stores plain `char` as `u8`, so its original output
  returned 255 after Python-mode whitespace pushed back EOF (-1). The repair
  selects the two assignment expressions through the Zig AST and sign-extends
  their values exactly once. Byte stores, the unsigned pushback counter and
  all other operations retain their translated expressions. Regeneration reads
  the target C compiler's `__CHAR_UNSIGNED__` macro before applying this repair.

  An executed fixture extracts the unchanged upstream `nextchar` and `pushback`
  functions and uses the original `Pre` declaration. It compares all 256 bytes,
  EOF and failed reads with explicit expected signed-byte results.
- Restore 29 signed-byte promotions in nine hash-function bodies across the
  analyzer, duplicate, scope and taint tools. The original C promotes plain
  `char` to signed `int` before the hash arithmetic. Translating it as unsigned
  changed the public `hash("é")` result. The AST repair selects the exact inner
  integer conversions and checks a separate count for each named function and
  source unit. Unsigned 16-bit reads and byte stores remain unchanged.

  Two executed fixtures retain the actual C function bodies. They compare every byte
  value at lengths 1 through 9 and cover all four tail-length residues. The main
  hash functions account for 2,304 rows, and auxiliary hashes account for 2,304
  rows.

- Restore the signed numeric byte printed by the expression parser's `yyerror`.
  The AST repair checks the function, `printf` format and `yytext` array access.  an executed unchanged-function fixture checks all 256 values against explicit
  signed results. Whole-application cases also exercise all 128 high bytes.
- Preserve the signed local `char level` in `record_typename`. Its stored integer
  scope depth and later comparisons must sign-extend after byte truncation.
  A count-checked type repair retains the translated initializer. An executed
  fixture uses the original `Pre` layout and actual function bodies for 1,025
  depths from -512 through 512, repeated typedef insertion and scope removal.
  An unsigned-local negative control must differ from the original C output.

These 32 promotion repairs and one local-type repair occur in nine source units.
Target regeneration checks the reference compiler's plain-char ABI for every
target, including both Darwin architectures and Windows. `tools/char_audit.zig`
independently records 706 plain-char numeric casts and their parent expressions
in the pinned Linux C AST. Many are ASCII/NUL comparisons, explicit unsigned
classification conversions, or character output. The inventory is an audit aid,
not a proof that every byte-dependent path has been executed.

The two `map_range`/`load_map` sums mask their results with 255, so the
signed-byte differences of 256 cancel. `gsub` only restores the saved byte to the
original `char`. `%c` and `strchr` convert the argument back to byte values.
The HTML tag comparison can change the search length for high bytes, but no ASCII
tag can equal such an input. These are source-level observations, not additional
claimed execution coverage.

Source-specific textual repairs assert exact expected match counts, including
zero in unrelated files. A changed input must fail for review, not silently skip
or overapply a repair. The translator's own `c_builtins.zig` includes its
upstream runtime-safety directives and is copied unchanged.

No unresolved Cobra function-body demotion or temporary goto marker is accepted.
External libc function declarations remain external because musl provides them.

`tools/graph.zig` removes the external graph display while keeping graph
computation. The engine still computes nodes, edges, cyclomatic complexity and
writes the DOT file. It no longer shells out to Graphviz `dot` or to the
`window.tcl` review popup. This is a count-checked regeneration pass applied to
`cobra_cfg`, `cobra_fcg` and `cobra_lib` for every target. The graph *data*
remains available to render (for example, in the web UI). Graph computation
output and the differential expectations are unchanged.

`tools/extend.zig` adds opt-in behavior that the pinned Cobra lacks, without
changing any repair. Each extension is off by default and is enabled only by a
command written in a rule script. A script without that command runs exactly as
under the pinned Cobra. Application is count-checked and refused if already
present.

The `ticks on|off` command (2026-11-24) makes a lone tick that does not open a
one-character literal an `oper` token of its own. Rust lifetimes, labels and Ada
attributes lex as a tick followed by a name. Ada's tick character literal (three
ticks) stays one token. The flag lives in `cobra_lex`. The command is read in
`cobra_lib` before Cobra's other commands but not inside inline programs or `def`
bodies. `cobra_prep` re-reads every input file exactly as a first read does
(comment streams, Python and HTML handling) when the setting changes.

`regenerate.zig` and `replay.zig` apply `extend` as the last stage of
`finish_unit`. Differential expectations for the extension are in
`src/testing/differential.zig` under the `zibra-extension` filter
(`zig build test-extensions`). The interactive command-session comparison allows
exactly the one documented `ticks` help entry in the candidate.

Darwin-specific repairs are implemented in `tools/darwin.zig`. The prepass preserves
fortified calls by mapping compiler checked-call builtins to the actual system
`__*_chk` exports. Object-size expressions retain array/subobject bounds, offset
bounds and C's unevaluated side effects. Unknown bounds use the LLVM object-size
intrinsic. Executed C/Zig fixtures compare successful writes and three actual libc
abort paths. Exact C assembly labels are restored on translated extern
declarations, and every label must match a declaration.

Three unused Blocks-only prototypes remain compile errors, with a negative
compiler regression proving they fail on use.

`SEM_FAILED` is compared as address bits, preserving Darwin's all-bits-set value.
The `signal` extern prototype uses alignment-one function pointers so ARM can carry
the C `SIG_IGN` and `SIG_ERR` sentinel values without changing the ABI. Repairs check
expected declaration/occurrence counts. Both target object tests check exact C/Zig
imported assembly symbols, and a real host execution compares ignoring, raising
and restoring a signal. These tests do not substitute for native macOS execution.

Windows preparation uses the same `-DNO_SBRK` and `cobra_compat.h` declarations
for original C references and translation. This uses Cobra's existing allocator
fallback, preserves CRT `eof(int)` before renaming the unrelated Cobra global,
and routes named semaphore calls to the actual Zig adapter. There is no source
patch to the retained original Cobra files. `tools/windows.zig` restores the
header `int3` and `int 0x29` instructions and checks each replacement count.
COFF asm labels use the exact Windows spelling, with checked typed extern aliases.
The Windows-only main-name repair recognizes the installed `zibra.exe` basename.

`tools/windows_variadic.zig` keeps each original variadic prototype and translates
its body through a helper receiving the real `va_list`. Exactly one start/end
pair is required for each pinned body. The restored Zig C-ABI wrapper uses LLVM's
`llvm.va_start.p0`/`llvm.va_end.p0` with C calling convention, matching Clang's IR.
This repairs the pinned Zig compiler's disabled Win64 `@cVaStart` implementation.
It does not discard unused inline bodies. Real Win64 machine-code comparisons
exercise integer and floating arguments, overflow argument slots and five fixed
arguments.

The pinned source bodies forward lists to CRT consumers. A general translation of
arbitrary C `va_arg` bodies is not claimed.

`tools/windows_regex.zig` makes two narrow count-checked TRE repairs. Its private
one-bit `minimal` member becomes an unsigned member with explicit low-bit masking,
retaining the private Win64 structure layout. A temporary always-true return guard
keeps an error-cleanup label visible to translate-c until goto edges are restored. The final inline guard returns one. Actual success and malformed-regex host tests
compare both original and translated implementations, including cleanup paths.

Authored console, clock and named semaphore adapters are under `src/platform/windows/`.
They are linked identically into C references and translated Windows tools. They
do not masquerade as an independent reference for their own OS semantics: separate
positive Windows tests are required. Their cross-builds pass, but native execution
has not occurred because Wine's server cannot bind under this sandbox. Native
behavioral verification remains active work.

## Concurrency and differential controls

The launcher checks the permitted CPU mask and applies the same one-CPU mask to
both programs. It verifies the mask again, then supplies identical arguments,
environment, working directory and controlled stdin where requested. It does not
alter output. The selected CPU is recorded in
`docs/evidence/launcher-environment.txt`. Separate tests also invoke the actual
`zibra` name to exercise renamed dispatch.

Upstream `cobra_prim.c` initializes its merged token list from worker 0 and only
appends other workers while that first list is nonempty. If worker 1 takes all
files, worker 0 is empty and tokens are lost. Successful assignments can produce
either file order because lists are merged by worker index. Separate diagnostic
builds captured zero return codes from `pthread_create` and `pthread_join` during
the no-token failures. Four forced work assignments, repeated five times each,
compare C and Zig exactly, including both orders and the original data loss.
The instrumentation is absent from installed production binaries.

Neither the production merge nor scheduler was changed to make comparisons pass.

Three fixed-clock values control the actual `rand` CLI tests. Original status,
stdout and stderr remain part of the comparison. No sorted output, timestamp
normalization, status masking or alternate defined-return driver substitutes for
the original CLI. `src/testing/fixed_clock.zig` is linked only into test variants.

The documented whole-application comparison configuration is `--release=safe`.
The expanded boundary suite also records upstream error paths that terminate by
signal, without replacing those statuses with successful ones. In particular,
four invalid string-function calls eventually pass a null string to `%s`. The
optimized pinned C and translated executables both terminate with SIGSEGV. That
undefined C behavior is an observed result for this compiler/runtime, not a
portable requirement of C. Debug compilation changes those observations and the
incidental return register of the original `void main` random utility.

A cross-optimization equivalence claim is not made.

Original failed captures are retained under `docs/evidence/linux-boundary-before/`
and the first-run logs.

## Reproduction records

`docs/evidence/source.sha256` preserves the independently reviewed Linux
checkpoint's source, generated Zig, licenses and bundled translator sources.
`docs/evidence/artifacts.sha256` inventories the 27 installed Linux executables.
`docs/evidence/toolchains.sha256` identifies the compiler binaries used locally.
`docs/evidence/artifact-inspection.txt` records ELF inspection. Validation results
and remaining gaps are in `docs/evidence/validation.md`.

Later platform work has separate manifests and evidence under
`docs/evidence/platforms/`. The historical Linux source manifest is not rewritten to
conceal subsequent changes. `docs/evidence/translation.tsv` records for each unit
source/output hashes and all root Zig function bodies, including generated macro
wrappers. `docs/evidence/function-coverage.tsv` independently matches C AST function
definitions to actual Zig bodies. The totals in
`docs/evidence/translation-coverage.txt` distinguish C functions, macro wrappers and
the two authored compatibility helpers.

Header inline C definitions count once for each translation unit. Clang is used
only for this audit, not production compilation.

These records support reproduction with the pinned tools and sources. A second
clean-machine, byte-identical rebuild has not yet been verified. Build caches,
intermediate preprocessed files, older translator probes and local helper
executables are development artifacts and are excluded from the source inventory.
