# Stream 10b preparation: the driver's front half in hand-written Zig

## Scope and result

`cobra_prep.c` (2,912 lines of C, 6,930 generated Zig) owns the command line,
the language/profile globals, the file loop, `add_file`, the preprocessor word
list and the tool configuration. This stream replaces its **front half** with
hand-written Zig under `src/driver/`:

* the whole option loop (`main`'s `while (argc > 1 && argv[1][0] == '-')` and
  its `switch (argv[1][1])`), including both `goto`s, into a typed `Options`
  plus one parser;
* 23 further functions: the per-file driver loop, the file-list readers, the
  worker loop and its renumbering pass, the preprocessor word list and the
  `-F` line splitter, the expression/pattern value rewrites, and the help
  screen.

The rest of the translated unit stays generated and linked: `add_file`, the
post-option body of `main` (file discovery, `-recursive`, streaming setup, the
`cwe`/`taint` argument gathering, the `-cpp`-with-streaming diagnostics), and
`set_base`/`list_checkers`/`do_configure`.

Result: behaviour byte-identical on the differential suite and on 103 extra
CLI cases, every garden gate green, and the unit's own cost **lower** on all
seven measured corpora. Recommendation: **keep**.

## Module map

| file | lines | purpose |
| --- | ---: | --- |
| `src/driver/abi.zig` | 226 | the C ABI: the option globals, the libc calls, the engine entry points, and the `Hooks`/`Continuation` records |
| `src/driver/options.zig` | 237 | the typed `Options` (every flag, the C's initialisers) and `apply`; `Cursor`, `Result`, `Outcome` |
| `src/driver/parse.zig` | 118 | the option loop, the letter dispatch table, `check_argc`/`strcmp`/`strncmp` helpers |
| `src/driver/flags.zig` | 228 | the options that only switch a flag (`-Ada`, `-html`, `-n…`, `-t…`, `-l`) |
| `src/driver/values.zig` | 371 | the options with a value or an immediate action (`-c`, `-e`, `-f`, `-F`, `-MaxMem`, `-N`, `-p`, `-r`, `-s`, `-v`, `-V`, `--`), `set_par` |
| `src/driver/patterns.zig` | 264 | `check_negations`, `unquoted`, `pattern` |
| `src/driver/cpp.zig` | 140 | `add_preproc`, `preproc_setdefault`, `get_preproc`, `set_preproc`, `resize_preproc`, `strip_directives` |
| `src/driver/files.zig` | 191 | `get_work`, `one_core`, `renumber`, `ini_files`, `seq_scan`, `prep_args`, `clear_file_list` |
| `src/driver/process.zig` | 77 | `process`, `ini_pre`, `set_textmode`, `set_tmpname` |
| `src/driver/usage.zig` | 205 | the help-screen rows as data and the printer |
| `src/driver/entry.zig` | 75 | `zibra_engine_entry`'s front half: the C's prologue, the option loop, the hand-off |
| `src/driver_entry.zig` | 60 | module root, imported as `zibra_driver` |
| `src/driver_test.zig` | 147 | the driver's pure parts with an `emalloc`/global fixture (7 tests) |
| `tools/patch_prep.zig` | 289 | the copy-and-patch tool |

Each module is under the 400-line limit; `values.zig` is the largest at 371.
The task named `options.zig`, `files.zig`, `process.zig`, `cpp.zig` and
`usage.zig`; the option parser itself was split out of `options.zig` into
`parse.zig`/`flags.zig`/`values.zig` to stay inside that limit (see
Deviations 1).

## How the unit is linked: copy-and-patch, not symbol replacement

`tools/patch_prep.zig` copies `reference/generated/src/cobra_prep.zig` to
`intermediate/generated/prep/` and makes exactly three edits, each checked to
match once:

1. **Body replacement.** For each of the 23 functions, the body is replaced by
   one delegation call, e.g.

   ```zig
   pub fn get_work(arg_cid: c_int) callconv(.c) [*c]u8 {
       return @import("zibra_driver").files.get_work(arg_cid);
   }
   ```

   The signature, the name and the linkage (`pub export fn` or `pub fn`) are
   untouched.
2. **State widening.** The thirteen variables the C kept `static`
   (`Preproc`, `CPP`, `lang`, `file_list`, `recursive`, `seedfile`, `N_max`,
   `tmpf`, `with_qual`, `with_type`, `handle_typedefs`, `textmode`,
   `pass_arg`) become `pub export var`, and `typedefs` becomes `pub export fn`,
   so the driver's Zig modules read and write the same storage the translated
   unit uses. No other unit defines those names.
3. **The `main` seam.** The translated `zibra_engine_entry` is renamed
   `zibra_engine_continue`, gains the state number to enter
   (`var __zibra_pc: usize = @intCast(entry_state);`) and is given initial
   values for its `argc`/`argv` locals (the machine copies them in its first
   blocks, which entering later would skip). A new `zibra_engine_entry` with
   the original signature builds the `Hooks` record and calls
   `zibra_driver.entry`.

**Why patching and not "export the same symbol from the new module".** Half of
the functions in this unit have file-local linkage in the translated unit
(`process`, `usage`, `one_core`, `renumber`, `ini_files`, `seq_scan`,
`prep_args`, `preproc_setdefault`, `nthreads`, `set_par`, `get_work`,
`check_negations`). A Zig file cannot redefine a file-local symbol from another
module without exporting it, and exporting them would change the binary's
symbol table. Body replacement keeps every symbol exactly where it was, keeps
the generated code for everything not yet rewritten, and keeps
`reference/generated/` byte-identical so `test-replay` still compares the
generator's output (56/56 on all four targets).

The copy is a module of its own (`zibra_engine_prep`) because the generated
`c_builtins.zig` may belong to only one module and `cobra_lib.zig` already
claims the `src/` copy. `main.zig` imports `zibra_engine_prep`; the trace tree
needs the *generated* unit (it traces pthread and file-load sites), so
`tools/instrument.zig` rewrites that one import back to
`reference/generated/src/cobra_prep.zig` when it copies `main.zig`, with a
count assertion like its existing rewrite.

The `goto`s are preserved as jumps into the translated machine, not as copies
of code: `parse.parse` returns `Result.cwe_mode`, and `entry` re-enters
`zibra_engine_continue` at state 139 — the C's `cwe_mode:` label, which skips
`preproc_setdefault`, the backend help check, `set_base` and the taint check
exactly as the `goto` did. The normal hand-off is state 148, the C's first
statement after the loop.

## Ported functions and their C origins

| C function | Zig | notes |
| --- | --- | --- |
| `main` option loop (C 2200–2760) | `parse.zig`, `flags.zig`, `values.zig`, `options.zig` | typed `Options`, `apply` after every option |
| `main` prologue | `entry.zig` `prologue` | `progname` and `Preproc` with caller id 112 |
| `usage` | `usage.zig` | rows as data |
| `process` | `process.zig` | `c_lex` / `t_lex` / `add_eof` / `sanitycheck` |
| `ini_pre` | `process.zig` | |
| `set_textmode` | `process.zig` | |
| `set_tmpname` | `process.zig` | |
| `add_preproc` | `cpp.zig` | caller ids 16 and 17 |
| `preproc_setdefault` | `cpp.zig` | |
| `get_preproc`, `set_preproc` | `cpp.zig` | |
| `strip_directives` | `cpp.zig` | |
| `get_work` | `files.zig` | |
| `one_core` | `files.zig` | |
| `renumber` | `files.zig` | |
| `ini_files` | `files.zig` | |
| `seq_scan` | `files.zig` | |
| `prep_args` | `files.zig` | caller id 111 |
| `clear_file_list` | `files.zig` | |
| `check_negations` | `patterns.zig` | caller id 110 |
| `unquoted` | `patterns.zig` | |
| `pattern` | `patterns.zig` | caller id 26 |
| `nthreads` | `values.zig` | |
| `Nthreads_set` | `values.zig` `set_thread_count` | |
| `set_par` | `values.zig` | caller ids 20–22 |

## Still generated inside the unit

* `add_file` (C 1016–1135): the file reader that builds the token stream. It
  is lexer-adjacent and is the next natural boundary.
* The post-option body of `main` (states 1–148 of the machine): `-recursive`'s
  `find` command and temporary file, the `-F` handling call, `Ncore`/`exec`
  choice, the `cwe`/`taint` argument gathering, the streaming checks, the
  stdin path, `post_process`, `strip_comments_and_renumber`, `handle_html`,
  `handle_python`, `prune_if_zero`, `json_import`, `cobra_main`.
* `set_base`, `list_checkers`, `do_configure` (the tool-configuration trio;
  reached from the driver through `abi.Hooks`).
* The now-unreachable option blocks of the machine (states 148–383 are still in
  the `switch`; nothing enters 371–383 any more). They cost code size, not
  instructions.

## Behaviour: what the port had to keep

* **Order-sensitive flags.** `-d -v` and `-v -d` give `p_debug` 1 and 2; the
  loop applies `Options` to the globals after *every* option, so anything the
  C could observe mid-parse (a usage screen reading `-nocpp` and the stream
  limits, `-l` and `-p -view` calling into the installation) sees the C's
  values.
* **`add_preproc`'s side effect.** The first `-D`/`-I`/`-U` also switches
  preprocessing on; the option follows the global, so the later
  `warning: cpp is off, ignoring '…'` does not appear (it did before this fix).
* **Prefix versus exact spelling.** `-cppfoo`, `-pre*`, `-prune*`, `-python*`,
  `-pat*`, `-pe*` and `-cwe*` keep the C's `strncmp` lengths and order;
  `-java`/`-Java`, `-json`, `-json+`, `-ada`/`-Ada` stay exact `strcmp`.
* **`goto RegEx`.** `-re`/`-regex` run the same body as `-e` (one function).
* **Missing values.** `-MaxMem`, `-stream`, `-stream_margin`, `-seed` and
  `-var` read `argv[1]` after skipping a value the line does not have, exactly
  where the C read the argv array's null terminator: `-MaxMem` and `-stream`
  still die by SIGSEGV, `-seed` and `-var` still continue with a null value.
* **`argc` may pass zero.** `-seed` as the last argument leaves the C's loop
  tail at `argc` 0; `-MaxMem` would reach −1 before it crashes. `Cursor`
  mirrors the same decrements and does not assert a value exists.
* **`pattern()`'s pre-buffer read.** The C compares `*(p-1)` at the start of
  its own buffers; the port keeps that read (`previous`) because "fixing" it
  would change which inputs report unbalanced parentheses.
* **The help screen.** 74 rows in the C's order, printed by an `inline for`
  (the table is fully unrolled), one call per row as the C had; four rows read
  the live globals. `-Q` now costs 20,568 Ir against the baseline's 20,791.

## Tests

`src/driver_test.zig` (7 tests, run by `zig build test-src`) covers the parts
whose answer is a table or a string: the help rows (count, terminator, no `%`),
`check_negations`, `unquoted`, `pattern` (including the unbalanced diagnostic),
`strip_directives` (directive line, plain line), and `add_preproc` /
`preproc_setdefault` / `get_preproc` / `set_preproc`. The engine globals are a
fixture: `emalloc` is a 64 KiB bump allocator that zeroes and starts after a
16-byte prefix (so the `*(p-1)` read stays inside the fixture), exhaustion
returns null. The unbalanced-pattern test deliberately prints the C diagnostic
on stderr; `test-src` reports `7/7` passed and the line is expected.

The end-to-end behaviour is the differential suite's, not these tests'.

## Gates

All commands were run in
`/home/a/.local/share/opencode/worktree/544560/rw10-prep` at the state above,
one build at a time; logs are in `/tmp/opencode/gate*.log`.

### 1. `zig build --release=safe -j1`

Exit 0, no output.

### 2. `zig build test-src --release=safe -j1 --summary all`

```
Build Summary: 7/7 steps succeeded; 229/229 tests passed
test-src success
+- run test 213 pass (213 total) 3s MaxRSS:44M
+- run test 9 pass (9 total) 1ms MaxRSS:2M
+- run test 7 pass (7 total) 1ms MaxRSS:2M
```

### 3. `zig build test --release=safe -j1 --summary all`

```
Build Summary: 130/130 steps succeeded; 31/31 tests passed
SUMMARY	funcs=2530	over_len=11	over_cols=46	low_assert=1105	uppercase=133	lines_over_cols=98	unvalidated=0
```

The differential suite writes `docs/evidence/diff-*` as usual; no case reported
`DIFFERENCE`.

### 4. `zig build test-replay --release=safe -j1 --summary all`

```
replay x86_64-linux-musl: 56/56 units identical
replay x86_64-macos: 56/56 units identical
replay aarch64-macos: 56/56 units identical
replay x86_64-windows-gnu: 56/56 units identical
Build Summary: 19/19 steps succeeded
```

The retained intermediates (`intermediate/src`, `intermediate/targets`,
`intermediate/src_app`, `intermediate/rules`, the two `*-raw.zig` fixtures) are
not in a fresh worktree; they were copied read-only from a sibling worktree at
the same commit to make replay runnable. Nothing in `reference/` was touched.

### 5. `zig build test-modes --release=safe -j1 --summary all`

```
Build Summary: 9/9 steps succeeded; 5/5 tests passed
```

### 6. `zig build test-tools --release=safe -j1 --summary all`

```
replay x86_64-linux-musl: 56/56 units identical
replay x86_64-macos: 56/56 units identical
replay aarch64-macos: 56/56 units identical
replay x86_64-windows-gnu: 56/56 units identical
Build Summary: 33/33 steps succeeded
```

### 7. `zig build test-schedules --release=safe -j1 --summary all`

```
Build Summary: 8/8 steps succeeded; 1/1 tests passed
```

### 8. `zig build apps --release=safe -j1 --summary all`

```
Build Summary: 74/74 steps succeeded
```

### 9. `zig build distribution --release=safe -j1 --summary all`

```
Build Summary: 126/126 steps succeeded
```

### 10. `zig fmt --check`

```sh
zig fmt --check src/driver/*.zig src/driver_entry.zig src/driver_test.zig \
  tools/patch_prep.zig tools/instrument.zig src/build/sources.zig \
  main.zig build.zig
```

Exit 0, no output.

### 11. Style scan on `src/driver`

```sh
zig run --global-cache-dir deps/cache14 tools/tiger_style_scan.zig -- src/driver
```

```
SUMMARY	funcs=82	over_len=0	over_cols=0	low_assert=44	uppercase=0	lines_over_cols=0	unvalidated=0
```

The same scan on the whole tree (gate 3) reports the *same* `over_len`,
`over_cols`, `uppercase`, `lines_over_cols` and `unvalidated` as the baseline
commit: `funcs` 2434 → 2530, `low_assert` 1057 → 1105. The extra
`low_assert` functions are mine (44 of 82); the whole-gate rule (no
unvalidated function, no over-length function, no over-column line) holds. No
assertion was deleted to save instructions.

### 12. Symbol comparison

Object level, the generated unit and the patched copy built as objects:

```sh
zig build-obj -O ReleaseSafe -lc reference/generated/src/cobra_prep.zig \
  -femit-bin=/tmp/opencode/gen_prep.o
zig build-obj -O ReleaseSafe -lc --dep zibra_driver \
  -Mroot=intermediate/generated/prep/cobra_prep.zig \
  --dep zibra_pattern --dep zibra_lex -Mzibra_driver=src/driver_entry.zig \
  --dep zibra_pattern --dep zibra_profile --dep zibra_token_class \
  -Mzibra_lex=src/lex_entry.zig \
  --dep zibra_profile --dep zibra_token_class -Mzibra_pattern=src/pattern_entry.zig \
  --dep zibra_token_class -Mzibra_profile=src/lex/profile.zig \
  -Mzibra_token_class=src/lang/token_class.zig -femit-bin=/tmp/opencode/new_prep.o
```

Per ported function, `nm` shows the same name and the same linkage in both
objects (exported `T` or inlined away in both — Zig emits neither a `T` nor a
local `t` for a `pub fn` it inlines completely):

```
process                  gen=local/- new=local/- same
add_preproc              gen=local/- new=local/- same
nthreads                 gen=local/- new=local/- same
preproc_setdefault       gen=local/- new=local/- same
get_preproc              gen=T      new=T      same
set_preproc              gen=T      new=T      same
strip_directives         gen=T      new=T      same
set_par                  gen=local/- new=local/- same
usage                    gen=local/- new=local/- same
get_work                 gen=local/- new=local/- same
one_core                 gen=local/- new=local/- same
renumber                 gen=local/- new=local/- same
ini_files                gen=local/- new=local/- same
seq_scan                 gen=local/- new=local/- same
prep_args                gen=local/- new=local/- same
clear_file_list          gen=T      new=T      same
ini_pre                  gen=T      new=T      same
set_textmode             gen=T      new=T      same
set_tmpname              gen=T      new=T      same
check_negations          gen=local/- new=local/- same
unquoted                 gen=T      new=T      same
pattern                  gen=T      new=T      same
Nthreads_set             gen=T      new=T      same
zibra_engine_entry       gen=T      new=T      same
zibra_engine_continue    gen=local/- new=local/- same
```

Link level, the two executables' global defined symbols differ only by the
thirteen widened variables and the `typedefs` export the worker loop calls:

```
$ diff <(nm -g --defined-only baseline | awk '{print $2, $3}' | sort -k2) \
       <(nm -g --defined-only new     | awk '{print $2, $3}' | sort -k2)
> D CPP
> B file_list
> D handle_typedefs
> D lang
> D N_max
> B pass_arg
> B Preproc
> B recursive
> B seedfile
> B textmode
> B tmpf
> T typedefs
> D with_qual
> D with_type
```

508 → 522 global definitions; nothing removed. (The object-level diff also
lists lexer/pattern symbols, because the new object links those modules into the
same file; they are present in both executables.)

## Cost: own-symbol Ir before and after

Baseline: `git worktree add --detach /tmp/opencode/irbase ae28b6cd`, then
`zig build --release=safe -j1` there. Both binaries are x86_64-linux-musl,
ReleaseSafe, same input files, six paths (the engine has no `~/.cobra`, which
both binaries report identically).

```sh
valgrind --tool=callgrind --callgrind-out-file=cg-<side>-<corpus>.out \
  <binary> <args>
# totals read from the `summary:` line of each callgrind file
```

| corpus | arguments | baseline Ir | new Ir | delta | % |
| --- | --- | ---: | ---: | ---: | ---: |
| `V` | `-V` | 170,245 | 166,652 | −3,593 | −2.11 % |
| `U` | `-Q` (help screen) | 191,036 | 187,220 | −3,816 | −2.00 % |
| `E` | `-n -tok empty.c` | 3,338,346 | 3,334,987 | −3,359 | −0.10 % |
| `T` | `-n -tok cobra_sym.c` | 4,370,472 | 4,367,137 | −3,335 | −0.08 % |
| `S` | `-n -c "m int; p" cobra_stub.c` | 3,751,663 | 3,732,132 | −19,531 | −0.52 % |
| `C` | `-n -c "m int; p" cobra_sym.c` | 5,644,631 | 5,571,099 | −73,532 | −1.30 % |
| `P` | `-n -pe "return" cobra_sym.c` | 5,858,172 | 5,791,744 | −66,428 | −1.13 % |

Every corpus that exercises the driver is cheaper. The help-screen path alone
(`U` minus `V`) is 20,568 Ir against 20,791, so the usage rewrite is cheaper on
its own too.

Per-symbol attribution was **not** usable as a gate here: the generated option
loop and `usage` were inlined into `zibra_engine_entry`, so callgrind's totals
for that symbol mix the loop with the whole of `main`, and in the new binary the
machine is inlined into `driver.entry.entry`. The honest measurement is the
whole-program total on corpora where the driver is the only difference, which is
what the table reports. No assertion was removed to reach these numbers.

A first version of `usage.zig` (a plain `for` over the row table with a
`print_row` call and a 5-way switch per row) cost 37,985 Ir for the screen
against the baseline's 20,791. Unrolling the table with `inline for` and
printing text rows with `fputs` brought it to 20,568. The intermediate number is
recorded because the gate is about the port, not about luck.

## Additional differential sweeps

Beyond the suites, three local sweeps drove the C reference and the new binary
through the same launcher with the same `argv[0]`:

* `/tmp/opencode/sweep.sh`: 85 option cases (every documented flag, each
  prefix form, missing values, unknown options, `-recursive` with and without
  `;`, `-recursive -x`, `-stream -5`, `-N` with junk, `-MaxMem` without a
  value, `-F` file lists, `-solo`, `--debug`, `--help`, `-` alone). Three cases
  differ and are not regressions: `-view`/`-view -f` print `mkstemp` names (the
  reference differs from itself run to run) and `-runtimes` prints wall-clock
  timings (the reference differs from itself run to run: `0.000229` vs
  `0.000261`).
* `/tmp/opencode/cwe.sh`: 7 cases with `argv[0]` set to `cwe`, `cobra-cwe`,
  `mycwemain` and `find_taint`, exercising the `goto cwe_mode` hand-off (state
  139), the `-cwe` prefix match, taint's `handle_typedefs = 0`, and the
  `-cwe`-with-no-value crash. All identical.
* An ordering batch of 11 cases (`-cpp -n` vs `-n -cpp`, `-ada
  -allheaderfiles`, `-html -text`, `-view -d` vs `-d -view`, `-v -v -d`, `-N2
  -N1`, `-N1 -N2`). All identical.

`-l`/`-lib`/`-lcount` were compared separately (identical: the shared "cannot
open ~/.cobra" diagnostic and status 0). `-configure <dir>` was **not** run:
it writes the user's home directory.

## Deviations

1. **Module split.** The task listed `options.zig` as owning both "flag parsing
   and Config". Together they exceeded 400 lines, so `options.zig` holds the
   `Options` type and `apply`, and the parser lives in `parse.zig`,
   `flags.zig` and `values.zig`. This follows the "types in one file, logic
   elsewhere" rule rather than the module list.
2. **`apply` after every option.** The C writes each flag as it parses it. The
   typed `Options` is written back after every option so the globals are live
   at every point the C could read them (help screen, `-l`, `-p -view`). The
   cost is ~55 stores per option.
3. **Widened linkage.** Thirteen C-`static` variables and `typedefs` are
   exported by the patched copy. This is the only symbol-table change, and it
   is the minimum needed to share the C's state with the driver; the
   alternative (a second copy of the flags) would give the lexer's profile a
   stale view.
4. **`Hooks` instead of exporting more symbols.** `set_base`,
   `list_checkers` and `do_configure` stay internal to the translated unit and
   are reached through a struct of function pointers built in the patched
   wrapper, so their linkage does not change. `typedefs` is the exception: the
   worker loop receives it through `pthread_create`'s `void *arg`, so it had to
   become exported.
5. **Raw argument reads.** `-MaxMem`, `-stream`, `-stream_margin`, `-seed` and
   `-var` read the argv slot after a skipped value without a bounds check, as
   the C did, so the same inputs crash with the same signal instead of
   panicking in a safety check.
6. **`pattern()`'s pre-buffer read.** Kept deliberately (see Behaviour).
7. **The machine's dead option blocks.** States for the old loop remain in the
   patch copy; they are unreachable from states 148 and 139. Removing them is
   a follow-up, not a behaviour change.
8. **Trace tree.** `tools/instrument.zig` rewrites the `zibra_engine_prep`
   import back to the generated file when it copies `main.zig`, so the
   forced-schedule comparison keeps measuring the translated unit. Without
   that rewrite the trace tree would trace the hand-written loop, and its
   file-load site assert (`_ = add_file(s, cid, 1);`) lives in the generated
   text.
9. **Replay fixtures.** The retained translation intermediates were copied
   into this fresh worktree from a sibling worktree at the same commit, because
   `test-replay` reads them from `intermediate/`. Nothing under `reference/`
   or `docs/evidence/rewrite-plan-v2.md` was modified.
10. **`-runtimes` and `-view` are not byte-stable.** They are absent from the
    differential suite; my sweep records them as environment-dependent, and the
    reference differs from itself on both.

## Remaining work

1. `add_file` (C 1016–1135), the file reader and token-stream builder.
2. The post-option body of `main` (states 1–148): `-recursive`'s `find`
   command and temporary file, the `-F` call and its diagnostics, the
   `Ncore`/`exec` choice, the `cwe`/`taint` argument gathering, the streaming
   checks, the stdin path.
3. `set_base`, `list_checkers`, `do_configure` (tool configuration).
4. Delete the dead option states from the patch copy once (2) is done.
5. `-configure <dir>` and `-l` with a real `~/.cobra` are still untested here;
   the differential fixtures do not install one.

## Recommendation

Keep. The differential suite (31/31), the focused suites, replay (56/56 on four
targets), schedules, apps and distribution are green; 103 extra CLI cases match
the C reference; the unit's own instruction count is lower on every corpus that
exercises it (−0.08 % to −2.11 % whole-program, −223 Ir on the help screen
alone); and the reference tree is untouched.

## Operational note: helper bounds

The usage-row extractor (`/tmp/opencode/gen_usage_rows.py`) was the 17.6 GB RSS
helper that OOM-killed the session earlier: its string splitter looped forever
when a word exceeded the split limit. It was rewritten to emit as it goes with a
per-piece bound, and all later helpers are bounded:

* the row generator caps itself at the 74 usage rows and splits at a fixed
  column width (88 output entries, one line each);
* `cgsum.py` caps input at 5,000,000 lines and 200,000 symbols and fails loudly
  on either;
* the sweep scripts run each case with a 20 s timeout and stop after 8 failures
  instead of accumulating output;
* the copied replay fixtures were moved with `cp -r --no-clobber` (70 MB), and
  every heavy `zig build` was run alone after checking `free -g`.
