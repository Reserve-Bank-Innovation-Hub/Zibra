# Removing the last generated code from the executable

Status: plan, with the residue measured on `63cf667d`. This is the remaining
engineering step behind `docs/tasks.md` P6's cross-target item: once the copies
are gone, the cross targets can build the same hand-written modules as the
native target instead of the frozen `reference/generated/targets/**` trees.

## 1. What the build still compiles from the generator

The executable imports three copies produced by the patch tools, not the
generated tree itself:

| copy | produced by | exported vars | exported functions | libc/`zb_*` shims |
|---|---|---:|---:|---:|
| `intermediate/generated/prep/cobra_prep.zig` | `tools/patch_prep.zig` | 73 | 25 | 13 |
| `intermediate/generated/src/cobra_lib.zig` | `tools/patch_library.zig` (+ `patch_workers`) | 14 | 1 | 13 |
| `intermediate/generated/src_prog/cobra_prog.zig` | `tools/patch_prog.zig` | 0 exported (2 module-local) | 0 | 30 |

Every exported function in the first two rows is a one-line delegation into
`zibra_driver` or `zibra_library`, except `run_threads`, whose body is already
the hand-written pool call. The `src_prog` row defines no Cobra function at all:
only the translator's libc/math scaffolding and `zb_*` helpers.

So the residue is **87 exported global variables plus `run_threads`** (the two
`pub var`s in the prog copy are module-local and are not part of the ABI) — the
option state (`MaxMemory`, `Ncore`, `Nfiles`, `no_match`, `preserve`, `verbose`,
`C_BASE`, …), the preprocessing state (`cmnt_head`, `cmnt_tail`, `s_prim`,
`s_plst`, the tag tables, `tokrange`, `tstack`), and the library's view/display
state (`and_mode`, `b_cmd`, `ShowDot`, `yytext`, `global_n`, …). Nothing in that
list is translated *logic*; it is data that the hand-written units read through
`extern` declarations.

## 2. Why it is not already gone

The patch tools move definitions out of the copy per symbol, and the globals
were left in place because both sides read them (`src/driver/abi.zig`,
`src/library/abi.zig` declare them `extern`). Moving a definition needs one
module to own storage for every target, and the copy's remaining shims still
read a few of them (`zibra_relex_input`, `run_threads`).

## 3. Order of work

1. **Move the option/state globals into the hand-written modules**, one family
   per batch (options, preprocessing/streams, tags, token ranges/stacks,
   view/display), each batch turning the copy's `pub export var` into
   `extern` with the marker-guarded, count-checked step the tools already use.
   Gate after each batch: `build`, `test-src`, `test` (30 differential),
   `test-replay` 56/56 × 4.
2. **Move `run_threads`** into `src/library/` (it already calls the pool) and
   the three Zibra `ticks` entry points out of `tools/extend.zig`'s injection
   into `src/driver/ticks.zig`.
3. **Delete the shims.** After steps 1–2 nothing in the copies is referenced
   by hand-written code; delete the prelude and `zb_*` helpers with a
   marker-guarded step that fails if a name is still referenced, and drop the
   three modules from the build.
4. **Switch `build_cross` to the hand-written modules** (`src/build/platforms.zig`:
   `core_parts`), keeping the Windows runtime library and the regex objects
   (whose `.root_source_file` was restored in `204b947b`). Then the
   `reference/generated/targets/**` trees are no longer compiled by anything —
   they remain only as the replay oracle, which is what `tools/replay.zig`
   compares against.
5. Only then can the cross-target item in `docs/tasks.md` be closed, and only
   the compile step can be claimed: running those binaries still needs Wine or
   an OSX host, which this machine does not have.

## 4. What this does not fix

`reference/generated/src` (1,031 functions, `over_len=85`, `low_assert=808`)
stays as the oracle and fallback; the style item in `docs/tasks.md` remains a
statement about that tree, not about the shipped program. The translated
checker units (`cwe`, `find_taint` families) are a separate stream with their
own plan in `docs/apps.md`.

## 5. Removal log

Executed from `f886e19e` on branch `rw-residue`; every batch is its own patch
(`/tmp/opencode/rw-residue-<n>.patch`) and its gates ran one after another,
`-j1`, on the same tree.

| batch | moved | owner | `prep` vars | `lib` vars |
|---|---|---|---:|---:|
| 1 | 64 option-state globals | `src/driver/state.zig` | 73→9 | 14→14 |
| 2 | 9 stream/tag/stack globals | `src/driver/{comments,tag_tables,html}.zig` | 9→0 | 14→14 |
| 3 | 14 view/display globals | `src/library/state.zig` | 0→0 | 14→0 |
| 4 | `run_threads`, `zibra_relex_input` | `src/library/workers.zig`, `src/driver/ticks.zig` | 0→0 | 0→0 |

Every batch passed the same five gates, `--release=safe -j1`, with a zero exit
status: `zig build`, `zig build test-src`, `zig build test` (the differential
suite, whose `docs/evidence/diff-*` captures came out unchanged),
`zig build test-replay` (56/56 units on each of the four targets) and
`zig build apps`.

After batch 4 neither copy defines an exported variable and neither defines a
function of its own: `cobra_prep.zig` holds 95 `pub extern var` declarations and
24 exported delegation wrappers, `cobra_lib.zig` 109 declarations and no
exported function, and `cobra_prog.zig` has no Cobra definition at all. Nothing
hand-written reads a definition out of a copy any more; what is left there is
what step 3 deletes.

### What a batch changes

* `tools/patch_state.zig` gains an `Owned` entry per variable; both
  `tools/patch_prep.zig` and `tools/patch_library.zig` call it. Before turning
  the copy's `pub export var NAME: T = INIT;` into `pub extern var NAME: T;` it
  reads the owner file and requires exactly one `pub export var NAME: T = INIT;`
  there
  whose type and initialiser match the copy's (blanks ignored, `@import("std").`
  and `std.` treated as the same spelling, and `[*c]T` and `?*T` as the same
  pointer, which is what the hand-written files use where the code around them
  needs an optional). A retyped, renamed or re-initialised
  variable in either file fails the build with `error.OwnerTypeDiffers`,
  `error.OwnerValueDiffers` or `error.OwnedStateChanged`; nothing is written.
* The owner file declares the storage `pub export var`, so the C symbol, its
  type and its address are unchanged; the copies read it through the same
  symbol as any other unit.
* Verification: `nm -g --defined-only zig-out/bin/zibra` lists the same 722
  symbols before and after (byte-identical sorted list), and the DWARF
  definition of each moved name (`llvm-dwarfdump --name=NAME`, the one DIE with
  `DW_AT_location`) names the owner file, never `intermediate/generated/`.

## 6. Step 3: the shims measured, then deleted

Executed on branch `rw-cross` from `674d22c7`, patch
`/tmp/opencode/rw-cross-1.patch` (one commit, `tools/patch_shims.zig` plus the
three call sites). The step had to start with a measurement, because a shim that
a surviving body still calls cannot be deleted — the copy would name a function
nothing defines.

### The measurement

Every name in the four shim groups was searched for in each copy after the
delegation rewrites, with comments, `"…"` literals, `'…'` literals and `\\`
multiline strings blanked first (a token spelling such as `"strcmp"` in
`cobra_prog`'s keyword table is data, not a call). An occurrence counted only
when it was a whole identifier outside the name's own definition.

| group | names | `prep` | `lib` | `prog` | references outside the definition |
|---|---|---:|---:|---:|---|
| libc prelude wrappers | `strncpy`, `strcmp`, `strncmp`, `strchr`, `strstr`, `strlen` | 6 | 6 | 6 | none in any copy |
| ctype macro | `__isspace` | 1 | 1 | 1 | none |
| math/scaffolding | `float_bits`, `double_bits`, `__isless{,f,l}`, `__islessequal{,f,l}`, `__islessgreater{,f,l}`, `__isgreater{,f,l}`, `__isgreaterequal{,f,l}` | 0 | 0 | 17 | only inside that same family (the comparisons call `float_bits`/`double_bits`) |
| generator tail | `__zibra_shift_count`, `__zibra_signed_remainder` | 0 | 0 | 2 | none |
| `zibra_libc` container | 22 `zb_*` helpers (`zb_strlen` … `zb_strncpy`, the vector block helpers) | 1 | 1 | 1 | none outside the six wrappers, which are themselves deleted |
| dead tables | `key`, `ops` (`cobra_prog.y`) and `ebuf`, `flst`, `qual`, `remap` (library) | 0 | 4 | 2 | none; `src/parse/lexer_tables.zig` already owns the hand-written `key`/`ops` |

So the answer to "which shims are still referenced" is **none**. No replacement
was needed: the six wrappers were the only callers of the `zb_*` primitives, and
they are deleted in the same step. `zb_matches` is not a regex macro — it is the
strstr inner comparison in `tools/libc_scanners_impl.zig` (`hay[at+k] ==
pin[k]` for `k` in `1..len`, first byte already matched), and it disappears with
the container.

The measurement was also done in the other direction: no module compiled into
the executable or the checkers qualifies a name through a copy
(`zibra_engine_prep.`/`zibra_engine_lib.`/`zibra_prog.`/`zibra_libc.` occur
nowhere in `src/`, `main.zig`, `apps_entry.zig`), and the six tables have no
`extern var` partner in `src/`.

### What the step changes

* `tools/patch_shims.zig` holds the catalogue (`primitives`, `ctype`,
  `scanners`, `floating`, `tables`, and `all` = their concatenation) and one
  function, `drop`. For each shim it requires the definition to start with an
  exact marker at the start of a line, once and only once
  (`error.ShimMarkerDuplicated`, `error.ShimMarkerNotAtLineStart`); it collects
  the span of the whole declaration (`item_end`: a `;` for a plain declaration,
  a brace-matched body plus the `;` that may follow), and it extends the span up
  over the `//` comment block the generator writes above the container.
* Before anything is written it requires every mention of every name to lie
  inside a definition being removed, otherwise `error.ShimStillReferenced` with
  the name and the byte offset. A name that has no definition left but is still
  mentioned is `error.ShimReferenceWithoutDefinition`, so a half-removed copy
  cannot pass for a clean one.
* The definitions are spliced out from the last to the first, each removing its
  own line, and the result is asserted to contain none of the names before it is
  returned. A shim whose marker is absent is skipped, which makes the step
  idempotent — `patch_library` also keeps its own `// patched by …` marker, so a
  second run writes nothing.
* `tools/patch_prep.zig`, `tools/patch_library.zig` and `tools/patch_prog.zig`
  each call it as their last edit with the same `all` list, so a unit that grows
  a prelude declaration cannot slip past: the marker check fires.
* `tools/patch_shims.zig` has four tests (delete-and-keep, surviving call,
  token spelling, duplicated marker / missing definition / indented marker) and
  is part of `zig build test-tools`.

### What is left in the copies

| copy | lines | `pub extern var` | `pub extern fn` | type declarations | functions |
|---|---:|---:|---:|---:|---|
| `cobra_prep.zig` | 1,987 → 1,707 | 95 | 408 | 455 `pub const` | 59, all delegation wrappers (24 `pub export`) |
| `cobra_lib.zig` | 2,079 → 1,766 | 109 | 511 | 463 `pub const` | none |
| `cobra_prog.zig` | 3,818 → 2,503 | 121 | 746 | 801 `pub const` | none |

No `zb_` occurrence, no `pub var`, no body of its own: a copy is now extern
declarations, type declarations and (in `prep`) the wrappers, which is exactly
what `tools/extend.zig`'s removed blocks used to sit beside. `nm -g
--defined-only zig-out/bin/zibra` is still the same 722 symbols.

`intermediate/generated/taint/` is a fourth copy (`tools/patch_taint.zig`, the
`find_taint` family) and is **not** part of this step: its translated bodies
still call their own prelude, so its shims are live and stay.

### Gates (step 3)

One after another, `--release=safe -j1`, on the commit alone:

| gate | result |
|---|---|
| `zig build` | exit 0 |
| `zig build test-src` | exit 0, 240/240 tests |
| `zig build test` | exit 0, 31/31 tests, 114 steps (differential suite included; style gate `unvalidated=0`) |
| `zig build test-tools` | exit 0, 35/35 steps |
| `zig build test-replay` | exit 0, 56/56 units × four targets |
| `zig build apps` | exit 0, 58/58 steps |

## 7. Step 4: the cross builds compile the hand-written modules (attempted, not green)

Patch `/tmp/opencode/rw-cross-2.patch`, branch `rw-cross`, on top of step 3.

### What the patch changes

`build_cross` (`src/build/platforms.zig`) no longer assembles a module from the
frozen per-target translations. It creates the same engine the native target
uses and roots the executable at `main.zig`:

* `engine.zig`'s `add` builds `zibra_pattern`, `zibra_lex`, `zibra_eval`,
  `zibra_output`, `zibra_heap`, `zibra_driver`, `zibra_analysis`, `zibra_te`,
  the three patched copies (`zibra_engine_lib`, `zibra_engine_prep`,
  `zibra_prog`) and the two `cobra_prog.y` halves; `attach_with_library` wires
  them into the `main.zig` module and `engine.depend` makes the four patch
  tools run first, so a cross build produces the same `intermediate/` copies the
  native one does.
* The Windows runtime library (`windows_runtime`, with the four regex objects
  under `src/platform/windows/generated/`) is linked into that module exactly as
  before; the Darwin executable keeps its dynamic linkage. The C reference
  runtime is unchanged.
* The auxiliary checkers come from `src/build/apps.zig`'s table through
  `add_port`/`add_family` — the ported `src/apps/*.zig` modules on the
  hand-written engine. `Apps` gained a `linkage` field (`Apps.add` takes it; the
  native build passes `.static`, a Darwin executable is `.dynamic`), because
  Mach-O has no fully static form. Their C references are the pinned C units,
  unchanged.
* The standalone utilities resolve through `find_utility` like the native step
  (`json_convert`, `stmnt_per_line` are hand-written); the two translated
  examples (`qsort`, `rand`) compile `reference/generated/rules/...`, the same
  file the native `apps` step compiles, never a per-target copy.
* `build_frontends` became `build_reference_frontend`: the Zig frontend archive
  only existed to link translated checkers, and no checker is translated any
  more, so only the C reference archive is left.
* `aggregate`, the `outputs.addCopyDirectory` of the target tree, the unused
  `rand_source` string and the `reference/generated/targets/<tag>` root are
  deleted. `core_parts` survives as the part list of the C reference only.

### Audit: nothing compiles `reference/generated/targets` any more

```sh
grep -rn "reference/generated/targets" --include='*.zig' . | grep -v '^\./reference/'
```

reports (besides two comments in `platforms.zig` that say the same thing)
four host-side readers and no build input:

| reader | why it stays |
|---|---|
| `tools/replay.zig` | the replay oracle: it compares the regenerated tree against `reference/generated/targets/<target>` (56/56 × 4) |
| `tools/regenerate.zig`, `tools/coverage.zig` | the generators that write those trees; neither is a `zig build` compile step |
| `tools/windows_abi_tests.zig` | runs only in `test-platform-repairs`: it reads the generator's `__zibra_main_name` helper as text and compiles that extracted helper for a host ABI check, not the tree |

No `addCopyDirectory`, `addObject`, `addExecutable`, `addLibrary` or
`createModule` in `build.zig` or `src/build/**` names a file under
`reference/generated/targets`, and the cross `zig build` command line contains no
`-M` root from it.

### The three cross gates FAIL

| gate | exit | blocker |
|---|---:|---|
| `zig build -Dtarget=x86_64-windows-gnu --release=safe -j1` | 1 | 9 compile errors (below) |
| `zig build -Dtarget=x86_64-macos --release=safe -j1` | 1 | 4 undefined symbols at link (below) |
| `zig build -Dtarget=aarch64-macos --release=safe -j1` | 1 | 1 compile error (below) |

Windows, `compile exe zibra … x86_64-windows-gnu`:

* `src/eval_prog/arith.zig:66,79` — `@bitCast` size mismatch: `c_ulong` is 32
  bits on LLP64, the code returns and asserts 64 (`comptime assert(@sizeOf(c_ulong) == 8)`
  follows the same assumption).
* `src/memory/heap.zig:104,155,185` — `usize` assigned to / bit-cast from the
  C-ABI `c_ulong`/`c_long` chunk fields, which are 32 bits on LLP64.
* `src/mcp/engine.zig:510` — `Io.File.Permissions.fromMode` does not exist when
  the Windows `Permissions` is a `DWORD` bitmask.
* `reference/generated/src/cobra_prim.zig:1183,1355,1681` — the same LP64
  `@bitCast(@as(c_long, …))` pattern, in the **pinned** generated unit that
  `main.zig` still imports (`cobra_nxt`, `cobra_prv`, `cobra_tag`, `hmalloc`, …
  are defined there and nowhere else). This file cannot be edited, and it cannot
  compile for LLP64 as written.

x86_64-macos, at `link exe zibra … x86_64-macos`:

```
error: undefined symbol: ___assert_fail   (referenced 31 times)
error: undefined symbol: _stderr          (referenced 322 times)
error: undefined symbol: _stdin
error: undefined symbol: _stdout
```

The hand-written tree binds the glibc/musl C globals directly
(`extern var stderr: ?*anyopaque` in `src/driver/abi.zig`,
`src/eval_prog/externs.zig`, `src/lex/engine.zig`, `src/pattern/*`,
`src/memory/heap.zig`, …) and the glibc assertion entry point
(`src/eval_prog/externs.zig`, `src/apps/find_taint/util.zig`,
`src/apps/stmnt_per_line.zig`). Darwin exports `__stderrp`/`__stdoutp`/
`__stdinp` and `__assert_rtn` instead, so there is no symbol to bind. A
`src/platform/` seam that defines those four names for Darwin (and for MinGW
later) is missing; it is not a build-graph change, which is why step 4 stops
here.

aarch64-macos, `compile exe zibra … aarch64-macos`:

```
src/library/main_loop.zig:51:24: error: pointer type
  '?*const fn (c_int) callconv(.c) void' requires aligned address
    return @ptrFromInt(1);
```

`SIG_IGN` is the value 1, which is a valid function-pointer value on x86-64 but
not on AArch64, where a `fn` pointer is 4-byte aligned. The fix is an ABI
change (`*const anyopaque` plus an explicit cast where the handler is installed)
that cannot be validated here without a macOS host.

### What this means

The dependency step 4 was written to remove is gone: no build step compiles
`reference/generated/targets/**` on any target. The remaining failures are in
the shipped code — a missing C-symbol seam for Darwin/MinGW, three LLP64
assumptions in hand-written modules, one AArch64 pointer-alignment assumption,
and the pinned `cobra_prim` unit, which is the last generated code the
executable still links and which cannot be cross-compiled to Windows as
translated. Those are the next stream's work, not build wiring.

Nothing was run: no Windows or macOS binary exists to run on this host.

### Native gates after the step-4 patch

| gate | result |
|---|---|
| `zig build` | exit 0 |
| `zig build test` | exit 0, 31/31 tests, 114 steps |
| `zig build test-src` | exit 0, 240/240 |
| `zig build test-tools` | exit 0, 35/35 steps |
| `zig build test-replay` | exit 0, 56/56 × four targets |
| `zig build apps` | exit 0, 58/58 steps |

## 8. Step 5: the three cross targets link (compile and link only)

Patch `/tmp/opencode/rw-link-1.patch`, branch `rw-link`, on top of `8edeb235`
(the step-4 patch had already landed there as `6ec20def`). Step 4 stopped at
four failures in shipped code; this step fixes exactly those four, without
changing native behaviour: the ELF symbol table of `zig-out/bin/zibra` is the
same 722 symbols in the same form.

### The seam: `src/compat/`

| file | what it names |
|---|---|
| `compat.zig` | the module root, attached as `zibra_compat` |
| `stdio.zig` | `Stream`, `stream(which)`, `stdin()`/`stdout()`/`stderr()`, comptime target dispatch |
| `stdio_elf.zig` | `extern var stdin/stdout/stderr: ?*anyopaque` — the ELF data objects |
| `stdio_darwin.zig` | `extern var __stdinp/__stdoutp/__stderrp` |
| `stdio_windows.zig` | `extern "c" fn __acrt_iob_func(c_uint) ?*anyopaque` |
| `assert_fail.zig` | `fail(expression, file, line, function)` per target |

Every accessor reads the C library's object on each call; nothing is cached, so
`freopen` is observed and the ELF build still references the library's own
`stderr` object. `zibra_compat` is a build module (`src/build/units.zig`,
`Units.compat`) because a checker root under `src/apps/` cannot reach
`src/compat/` by a relative path; it is attached to the engine modules
(`Engine.attach`, plus `pattern`, `heap`, `driver` and `te`, which `attach` does
not reach), to the checkers, the entries and the standalone utilities, the four
`test-src` roots and the two trace roots.

**Missing symbols that no longer have to resolve at link:**

| prior failure | now | where |
|---|---|---|
| `undefined symbol: stderr` (322 references), `stdout`, `stdin` | ELF: same objects; Darwin: `__stderrp`/`__stdoutp`/`__stdinp`; Windows: `__acrt_iob_func(2/1/0)` | every hand-written `extern var`/`extern const` declaration (50 declarations in 37 files) became an accessor call; `pub` declarations became `pub fn <name>() <type>` so the units of their module keep the name they used (`abi.stderr()` …) |
| `undefined symbol: __assert_fail` (36 references) | ELF: `__assert_fail`; Darwin: `__assert_rtn(function, file, line, expression)`; Windows: the UCRT's own line `Assertion failed: <expr>, file <file>, line <n>` on `stderr`, then `abort()` | four call sites (`src/prim/abi.zig`, `src/eval_prog/guard.zig`, `src/apps/stmnt_per_line.zig`, `src/apps/find_taint/util.zig`) |
| `undefined symbol: tcgetattr`, `tcsetattr` | defined by `src/platform/windows/terminal.zig` inside the runtime archive | `windows_runtime` had no `.root_source_file`, so the three adapters were never compiled; `runtime.zig` is now the root |
| AArch64 `@ptrFromInt(1)` as a `fn` pointer | `signal` takes and returns `?*const anyopaque`; `sig_ign()` returns `@ptrFromInt(1)` as an opaque pointer, handlers are passed as `@ptrCast(&misc.cleanup)` | `src/library/abi.zig`, `src/library/main_loop.zig` |

The Windows adapters (`terminal.zig`, `timing.zig`, `semaphore.zig`) had never
been compiled for their own target, because the empty runtime module never
named them. Three `assert(_errno() != null)` checks on a non-optional `*c_int`
were therefore latent compile errors; each is now
`assert(_errno().* == number)` after the write (the value, not the slot).

### The three cross gates

| gate | exit | artifact |
|---|---:|---|
| `zig build -Dtarget=x86_64-windows-gnu --release=safe -j1` | 0 | `zibra.exe`, PE32+ x86-64; imports `__acrt_iob_func`; `GetConsoleMode`/`SetConsoleMode`/`_get_osfhandle` present (the console adapter); no `tcgetattr`/`tcsetattr`/`stderr`/`__assert_fail` import |
| `zig build -Dtarget=x86_64-macos --release=safe -j1` | 0 | Mach-O 64-bit x86_64; undefined symbols are `___assert_rtn`, `___stdinp`, `___stdoutp`, `___stderrp` |
| `zig build -Dtarget=aarch64-macos --release=safe -j1` | 0 | Mach-O 64-bit arm64; the same four |

Also green: `zig build -Dtarget=x86_64-windows-gnu references` (exit 0, the 27
original-C references link the same adapters).

**Not done, and not claimed:** no Windows or macOS binary was executed — this
host has no Wine and no macOS. Compilation and linking are the whole claim.

### What is still not green

`zig build -Dtarget=x86_64-windows-gnu apps` (exit 1) is outside the three
gates and still fails for two pre-existing reasons, neither introduced here:

1. `apps_entry.zig:87`, `find_taint_entry.zig:69`, `src/apps/stmnt_per_line.zig:63`
   and `src/apps/json_convert.zig:164` raise
   `@compileError("… needs a POSIX argv; Windows still runs the translated
   units")`. The Windows argv vector is UTF-16, and no adapter exists; the
   deliberate guard documents that.
2. The translated `rand` example (`reference/generated/rules/version5/parallel_sort/rand.zig:198`)
   calls `fprintf(stderr, …)` through its own `extern const stderr`. That file is
   pinned and cannot be edited, so a translated unit keeps the ELF spelling.

The interactive loop's `abi.termios` is still the 60-byte musl layout while the
Windows adapter uses its 12-byte `struct termios`; on Windows the saved mode
would land in the wrong fields. That is an execution-time defect, not a link
failure, and it is unobservable on this host.

### Native gates after the step-5 patch

| gate | result |
|---|---|
| `zig build` | exit 0 |
| `zig build test` | exit 0, 114/114 steps, 31/31 tests (differential suite included); style gate `unvalidated=0`, `over_cols=46`, `lines_over_cols=101` — the same as `8edeb235` |
| `zig build test-src` | exit 0, 11/11 steps, 245/245 tests |
| `zig build test-tools` | exit 0, 35/35 steps |
| `zig build test-replay` | exit 0, 20/20 steps, 56/56 units × four targets |
| `zig build apps` | exit 0, 58/58 steps |
| `nm -g --defined-only zig-out/bin/zibra` | 722 symbols, byte-identical type+name list to `8edeb235` |

`test-replay` needs the retained `intermediate/{src,src_app,rules,targets}`
intermediates, which are gitignored and therefore absent from a fresh worktree;
they were copied from the main checkout at the same commit. Without them the
tool stops at `error: FileNotFound`, on `8edeb235` as well.
