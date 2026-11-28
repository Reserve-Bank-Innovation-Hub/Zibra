# Stream 10c: finishing `cobra_prep.c` in hand-written Zig

Worktree: `/home/a/.local/share/opencode/worktree/544560/rw10-prep`, reset to
the merged `789d1995` before the work. Nothing is committed. The patch is
`/tmp/opencode/rw10-prep-2.patch`. `reference/**` and
`docs/evidence/rewrite-plan-v2.md` are untouched.

After this round **no function from `cobra_prep.c` is generated**: every C
function is a hand-written Zig function, reached through the copy-and-patch
delegations of `tools/patch_prep.zig`. The translated `main` is replaced whole,
so the `goto cwe_mode` re-entry (state 139) and the option hand-off (state 148)
no longer exist; the `cwe_mode:` label is an `Entry` value in
`src/driver/main_body.zig`.

## 1. What landed

| File | Lines | Role |
|---|---:|---|
| `src/driver/config.zig` | 159 | `set_base`, `do_configure`, `list_checkers` |
| `src/driver/html.zig` | 399 | `istagname`, `is_nesting`, `is_selfclosing`, `find_close_tag`, `find_next`, `find_end`, `istag_field`, `push_tstack`, `pop_tstack`, `clear_stack`, `warn_stack`, `set_jmp`, `handle_html` |
| `src/driver/python.zig` | 205 | `spaces_only`, `end_of_block`, `handle_python` |
| `src/driver/comments.zig` | 214 | `strip_comments_and_renumber`, `is_comments_or_source`, `comments_or_source`, `matches_suppress` |
| `src/driver/addfile.zig` | 338 | `add_file` (stdin, `-cpp`, `-stream` window), `set_ranges`, `add_stream` |
| `src/driver/typedefs.zig` | 175 | `s_hash`, `record_typename`, `is_typename`, `scope_up`, `typedefs`, `do_typedefs` |
| `src/driver/prune.zig` | 106 | `prune_if_zero` |
| `src/driver/main_body.zig` | 334 | the post-option body of `main` and `cwe_mode` |
| `src/driver/files.zig` | 277 | gained `ini_par` and `par_scan` |
| `src/driver/entry.zig` | 67 | no `Hooks`; calls `main_body.run` directly |
| `src/driver/abi.zig` | 242 | lost `Hooks`/`Continuation`; gained the libc and engine externs the new modules use |
| `tools/patch_prep.zig` | 337 | 59 delegations, 20 widened variables, a quoted-literal-aware body scanner, removed dead helpers |

Smaller edits: `parse.zig`/`flags.zig`/`values.zig` call `config.set_base`,
`config.list_checkers` and `config.do_configure` directly instead of through
function pointers; `driver_entry.zig` exports the new modules.

## 2. Ported symbols and their C origins

| C function | C line | Zig | notes |
|---|---:|---|---|
| `main` post-option body | 2620–2811 | `main_body.run` | `-f` suffix, `-D` warning, `EOL`/`EOF`, `prep_pre`, `-solo`, `-recursive`, `-F`, `-N`/seq choice, stdin, streaming rejection, `post_process`, `strip_comments_and_renumber`, `skip_files` |
| `cwe_mode:` block | 2596–2627 | `main_body.gather_cwe` | reached by `.cwe_mode`, not by state 139 |
| `set_base` | 2096 | `config.set_base` | `$C_TMP`, `$C_BASE`, `~/.cobra` |
| `do_configure` | 2156 | `config.do_configure` | keeps the C's odd `fopen(dir)` probe |
| `list_checkers` | 1554 | `config.list_checkers` | same `ls`/`sort`/`sed` pipeline |
| `add_file` | 1016 | `addfile.add_file` | stdin copy (`af1`), `-cpp` (`af2`), `-stream` limits and margin |
| `set_ranges` | 1137 | `addfile.set_ranges` | `count/Ncore` windows, verbose dumps |
| `add_stream` | 1208 | `addfile.add_stream` | carried bracket state between windows |
| `istagname` | 225 | `html.istagname` | the table's first-letter ordering is kept |
| `is_nesting` | 237 | `html.is_nesting` | |
| `is_selfclosing` | 248 | `html.is_selfclosing` | |
| `find_close_tag` | 259 | `html.find_close_tag` | implicit-close `break` is a `Pair.stop` |
| `find_next` | 353 | `html.find_next` | |
| `find_end` | 365 | `html.find_end` | marks the span `cmnt` |
| `istag_field` | 389 | `html.istag_field` | `ISOPEN`/`ISCLOSE` |
| `push_tstack` | 415 | `html.push_tstack` | free list, `emalloc(…, 3)` |
| `pop_tstack` | 430 | `html.pop_tstack` | out-of-order diagnostic |
| `clear_stack` | 464 | `html.clear_stack` | |
| `warn_stack` | 476 | `html.warn_stack` | |
| `set_jmp` | 489 | `html.set_jmp` | |
| `handle_html` | 709 | `html.handle_html` | two passes, split into `first_pass`/`second_pass` |
| `spaces_only` | 502 | `python.spaces_only` | |
| `end_of_block` | 514 | `python.end_of_block` | |
| `handle_python` | 567 | `python.handle_python` | the `goto A` restart is a loop |
| `strip_comments_and_renumber` | 805 | `comments.strip_comments_and_renumber` | |
| `is_comments_or_source` | 899 | `comments.is_comments_or_source` | |
| `comments_or_source` | 905 | `comments.comments_or_source` | |
| `matches_suppress` | 935 | `comments.matches_suppress` | temporary NUL over a space, restored |
| `s_hash` | 1316 | `typedefs.s_hash` | |
| `record_typename` | 1324 | `typedefs.record_typename` | `hmalloc` ids 125/126 |
| `is_typename` | 1352 | `typedefs.is_typename` | includes the `u8`/`u16`/`u32`/`u64` fallback |
| `scope_up` | 1384 | `typedefs.scope_up` | |
| `typedefs` | 1397 | `typedefs.typedefs` | still stops at `lex_plst`, exclusive |
| `do_typedefs` | 2822 | `typedefs.do_typedefs` | |
| `prune_if_zero` | 2830 | `prune.prune_if_zero` | the C's cursor skip after a head removal |
| `ini_par` | 1650 | `files.ini_par` | `t_id`, `pass_arg`, `pre` tables |
| `par_scan` | 1675 | `files.par_scan` | workers, renumber passes |

`tools/patch_prep.zig` now replaces the whole `zibra_engine_entry` body with
`return @import("zibra_driver").entry_mod.entry(arg_argc, arg_argv);`. The old
rename-to-`zibra_engine_continue`, state-number parameter, wrapper and
`Hooks` record are gone; all 383 machine states are gone with the body.

## 3. Remaining generated in the unit

`nm` on the patched copy and a source scan of the copy show these definitions
left (none is a `cobra_prep.c` function):

* the libc prelude shims `strlen`, `strcmp`, `strncmp`, `strchr`, `strstr`,
  `strncpy` and `__isspace` (the translator's own substitutes);
* the generator's `zb_*` string helpers (`zb_strlen`, `zb_strncmp`,
  `zb_strcmp`, `zb_strchr`, `zb_strstr`, `zb_strncpy`, `zb_matches`);
* `zibra_relex_input`, the Zibra `ticks on|off` extension entry point (it
  calls the now hand-written `comments_or_source`,
  `strip_comments_and_renumber`, `handle_html`, `handle_python`,
  `prune_if_zero`);
* the exported data other units read: the option globals, `Preproc`,
  `cwe_args`, `t_id`, `tokrange`, `Nfiles`, `read_stdin`,
  `has_suppress_tags`, and the seven tables/stream heads widened this round
  (`Tname`, `Selfclosing`, `NestingTags`, `cmnt_head`, `cmnt_tail`, `s_prim`,
  `s_plst`).

The translator's dead helpers `usage_part_1`…`usage_part_5` (the split of the
old `usage` body) and `__zibra_main_name` are deleted by the patch tool: their
callers were replaced and the main-name behaviour now lives in
`main_body.main_name`.

## 4. Linking: what the patch tool does now

1. **Delegation.** 59 functions get a one-line body that calls
   `@import("zibra_driver").<module>.<function>`. Signature, name and linkage
   are untouched (exported stays exported, file-local stays local).
2. **Widening.** The thirteen `static` variables from stream 10b plus the seven
   tables/heads above become `pub export var`.
3. **Dead-helper removal.** `remove_function` deletes a whole definition,
   using the same brace scanner as `replace_body`.

The brace scanner now skips braces in string and character literals, `//`
comments and `\\` multiline strings. Without that, `typedefs` (which compares a
token with `"}"`) was cut short and left one `}` behind — the first build
failed on exactly that.

## 5. Behaviour the port had to keep

* **Streaming rejection is `simple || Ncore != 1 || !no_cpp`.** `simple` means
  no `-e`/`-f`/`-c` and no `-tok`. The first version inverted that term and
  rejected `-n -tok` from stdin while accepting `-n -prune`; the sweep caught
  both directions.
* **`-stream` refills while `plst` is still null.** The first stdin window has
  not been connected to the global token list yet, so the C's `!rp` branch
  keeps reading until EOF; an early version broke out after one refill and
  dropped the rest of the input.
* **`zibra` is a main program name.** The generator replaces
  `strstr(progname, "cobra")` in the streaming check with its
  `__zibra_main_name`, which also accepts a basename of `zibra`. The
  differential test `actual zibra executable name …` failed with SIGSEGV until
  `main_body.main_name` reproduced that.
* **`-recursive` temp file, `-F` diagnostics, `cwe` argument gathering and
  `taint`'s `handle_typedefs = 0`** are byte-identical, including the
  `cwe_args` space-separated format and caller ids 34–36.
* **`set_ranges` windows use `count/Ncore` and carry the cursor across
  windows**; `add_stream` carries bracket/curly/round state.
* **`typedefs` is exclusive of `lex_plst`** and closes scopes on `}` exactly as
  the C loop did.
* **Function-local `static`s** (`warned`, `total_read`, the carried bracket
  state, `pruned`, `tokmaxrange`, the three high-water marks) are module-level
  variables now; the process has one instance of each, so the observable
  behaviour is the same.

## 6. Tests

`src/driver_test.zig` is unchanged (7 unit tests): the new modules all reach
engine symbols, so their behaviour is measured by the differential suite and
the two CLI sweeps rather than by a fixture.

Two local sweeps drove the pinned C build (`.zig-cache/…/cobra-reference`,
same binary the differential launcher uses) and the new binary with the same
`argv[0]`:

* `/tmp/opencode/prep2-sweep.sh`: 22 cases — stdin `-tok`, `-python`, `-html`,
  `-prune`, `-stream 20` with and without `-v`/`-stream_margin`, `-nostream`,
  `-cpp`, `-text`, `-notypedefs`, `-tgrep`, `-solo`, two-file `-N2` (sorted
  stdout, because worker assignment is a race in both binaries), `-eof`,
  `-eol`;
* `/tmp/opencode/prep2-sweep2.sh`: 24 cases — `-recursive` (match, no match,
  `-c`), `-F` (list, redundant args, missing file), `cwe`/`cobra-cwe` argv
  (`-cwe`, plain, stdin, with `-c`), `find_taint`, `-l`/`-lib`, `-configure`
  (success, missing directory, missing argument), bad `-f` suffix, `-cpp` file
  and `-cpp -N2`, `-m`, `-eof`, `-eol`.

All 46 cases report identical stdout, stderr and exit status. `-configure` was
run with `HOME` pointed at `/tmp/opencode/home-{ref,new}`, not the real home;
both wrote the same `Rules: …`/`# ncore: 1` file and printed the same message.
`-N2 -v -c` is **not** compared byte-for-byte: it prints worker order and heap
addresses, and the reference differs from itself on consecutive runs (three
different md5s); both sides exit 0.

## 7. Gates

Run in the worktree above, one at a time, after `free -g`; logs in
`/tmp/opencode/gate-*.log`.

### 1. `zig build --release=safe -j1`

Exit 0.

### 2. `zig build test-src --release=safe -j1 --summary all`

```
Build Summary: 9/9 steps succeeded; 240/240 tests passed
```

### 3. `zig build test --release=safe -j1 --summary all`

```
Build Summary: 132/132 steps succeeded; 31/31 tests passed
+- run test 30 pass (30 total)
SUMMARY	funcs=2820	over_len=12	over_cols=47	low_assert=1192	uppercase=133	lines_over_cols=102	unvalidated=0
```

The 30 differential tests are the suite; the extra test is
`test-schedules`. The style baseline at `789d1995` is
`funcs=2741 over_len=12 over_cols=47 low_assert=1147 uppercase=133
lines_over_cols=102 unvalidated=0`: no new over-length function, over-column
line or unvalidated function, and 45 of the 79 new functions carry fewer than
two assertions.

### 4. `zig build test-replay --release=safe -j1 --summary all`

```
replay x86_64-linux-musl: 56/56 units identical
replay x86_64-macos: 56/56 units identical
replay aarch64-macos: 56/56 units identical
replay x86_64-windows-gnu: 56/56 units identical
Build Summary: 19/19 steps succeeded
```

### 5. `zig build apps --release=safe -j1 --summary all`

```
Build Summary: 74/74 steps succeeded
```

### 6. `zig build test-tools --release=safe -j1 --summary all`

```
replay x86_64-linux-musl: 56/56 units identical
replay x86_64-macos: 56/56 units identical
replay aarch64-macos: 56/56 units identical
replay x86_64-windows-gnu: 56/56 units identical
Build Summary: 33/33 steps succeeded
```

### 7. `zig fmt --check` and the `src/driver` style scan

```sh
zig fmt --check src/driver/*.zig src/driver_entry.zig src/driver_test.zig \
  tools/patch_prep.zig build.zig main.zig
zig run --global-cache-dir deps/cache14 tools/tiger_style_scan.zig -- src/driver
```

Exit 0, and

```
SUMMARY	funcs=160	over_len=0	over_cols=0	low_assert=89	uppercase=0	lines_over_cols=0	unvalidated=0
```

## 8. Symbol comparison

Link-level global defined symbols, `789d1995` vs this round:

```
$ diff <(nm -g --defined-only old | awk '{print $2, $3}' | sort -k2) \
       <(nm -g --defined-only new | awk '{print $2, $3}' | sort -k2)
> B cmnt_head
> B cmnt_tail
> D NestingTags
> D Selfclosing
> B s_plst
> B s_prim
> D Tname
< T typedefs
```

627 → 633 global definitions. The seven additions are the stream heads and
name tables the hand-written passes share with the unit (they were private in
the C). `typedefs` loses its global symbol: stream 10b had to export it because
the generated worker loop was the only caller; the hand-written `one_core` now
calls `typedefs.typedefs` directly, so the wrapper is file-local again, as the
C's `static` function was. No other symbol was removed.

At source level the patched copy has 59 delegation bodies and no other
`cobra_prep.c` function body.

## 9. Cost: whole-program Ir

Baseline: `git worktree add --detach /tmp/opencode/irbase2 789d1995` and
`zig build --release=safe -j1` there. Both binaries are x86_64-linux-musl
ReleaseSafe; callgrind totals from the `summary:` line; same cwd and
`C_BASE`.

| corpus | arguments | baseline Ir | this round | delta |
|---|---|---:|---:|---:|
| tok | `-n -tok cobra_sym.c` | 4,367,238 | 4,371,646 | **+4,408 (+0.10 %)** |
| html | `-html -c p in.html` | 3,589,222 | 3,574,348 | −14,874 (−0.41 %) |
| python | `-python -c p in.py` | 3,461,360 | 3,447,244 | −14,116 (−0.41 %) |
| prune | `-n -prune -c p in.c` | 3,500,250 | 3,495,850 | −4,400 (−0.13 %) |
| typedefs | `-n -c p cobra_sym.c` | 5,466,569 | 5,387,284 | −79,285 (−1.45 %) |
| parallel | `-n -N2 -c p cobra_sym.c cobra_stub.c` | 8,858,288–8,990,489 | 8,830,424–8,903,064 | inside the run-to-run spread |

The parallel corpus is thread-racy: two baseline runs and four new runs
produced those ranges, and they overlap. The `tok` corpus is 0.10 % more
expensive; it is the `add_file` delegation seam, one call per file.

Per-symbol exclusive Ir (callgrind self cost; `0` means the function was
inlined into a caller in that build, so the pair is not comparable and the
whole-program total above is the gate):

| symbol | corpus | baseline | this round |
|---|---|---:|---:|
| `add_file` | html | 70 | 47 |
| `set_ranges` | html | 66 | 90 |
| `handle_html` | html | 29 | 0 (inlined) |
| `strip_comments_and_renumber` | prune | 480 | 355 |
| `prune_if_zero` | prune | 419 | 291 |
| `typedefs` | python | 334 | 35 + `is_typename` 208 |
| `add_file` | python | 70 | 51 |
| `ini_par` | typedefs | 31 | 51 |
| `scope_up` | prune | 0 (inlined) | 10,278 |

`usage`, `process`, `get_work`, `one_core` and `renumber` from stream 10b keep
their earlier measurements; the option loop itself is unchanged.

## 10. Deviations

1. **Tables stay in the unit.** `Tname`, `Selfclosing` and `NestingTags` are
   widened rather than copied into `html.zig`: `istagname` depends on their
   ordering, and a second copy would be a second source of truth. Same for
   `cmnt_head`/`cmnt_tail`/`s_prim`/`s_plst`, which `zibra_relex_input` (still
   generated) also writes.
2. **Null-tolerant helpers.** `istagname`, `is_nesting`, `is_selfclosing` and
   `istag_field` return a negative/zero answer for a null candidate where the C
   would dereference it. No caller can pass null (the arguments are token
   texts), so this is not observable; it is written down rather than hidden.
3. **`goto skip_files` is `finish()`.** The C jumped past only the file reads;
   the two language passes and the command loop follow, which is what
   `finish` does.
4. **`main_body.gather_cwe` is an `Entry` value.** The C's `goto cwe_mode`
   skipped `preproc_setdefault`, the backend help check, `set_base` and the
   taint check; `run(.cwe_mode)` skips exactly those. The options before the
   jump are the ones the loop already applied, unchanged.
5. **`main_name` is hand-written.** The generator's `__zibra_main_name` (a
   Zibra extension, not the pinned C) is reimplemented in `main_body` and its
   dead copy is removed from the patched unit.
6. **`ini_par` allocates the `Pre` table through `lex.engine.pre`.** It is the
   same exported symbol the translated unit used; the record is the lexer's.
7. **Removed dead generated helpers.** `usage_part_1`…`usage_part_5` were the
   translator's split of the old `usage` body; they are not C functions and
   nothing refers to them.
8. **Nondeterministic cases not compared.** `-N2 -v` prints worker order and
   heap addresses; `-view`/`-runtimes` (from stream 10b) stay untested for the
   same reason. `-N2 -tok` is compared as a sorted multiset.

## 11. What remains / follow-ups

* The libc prelude, `zb_*` and `zibra_relex_input` still come from the
  generator; they are the translated unit's own scaffolding, not
  `cobra_prep.c` code.
* The exported option/state variable definitions still live in the unit (as
  in the `cobra_lib` unit); moving them to a hand-written state module is a
  mechanical follow-up that would not change behaviour but would retire the
  last translated data definitions.
* `src/driver/html.zig` (399 lines) is the largest module and sits just
  inside the 400-line target; nothing was split this round.
