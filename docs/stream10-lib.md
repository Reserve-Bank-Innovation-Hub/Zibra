# Stream 10a: the command layer in hand-written Zig

Worktree: `/home/a/.local/share/opencode/worktree/544560/rw10-lib`, based on
`ae28b6cd`. Nothing is committed. `reference/**` and
`docs/evidence/rewrite-plan-v2.md` are untouched, so `test-replay` still
compares the generator's own output.

This stream starts replacing `cobra_lib.c` (4,152 lines). It is the last big
unit, so it is delivered as a compiling, tested partial: the command table and
dispatcher, the line/argument scanner, the line entry point of the interactive
loop, the help text and the output-oriented commands are hand-written. Every
other function is still generated, and the generated unit stays linked for
them.

## 1. What landed

| File | Lines | Role |
|---|---:|---|
| `src/library/abi.zig` | 176 | C records, libc calls, engine globals, handler declarations, `MAXYYTEXT`, C-locale `isspace` |
| `src/library/state.zig` | 65 | the moved file-scope state: `cnt`, `prog_fd`, `scripts`, `h_last`, ... |
| `src/library/table.zig` | 102 | the answer table (`static Commands table[]`), 24 rows plus terminator |
| `src/library/args.zig` | 147 | `skipwhite`, `nextarg`, `trimline`, the qualifier list |
| `src/library/dispatch.zig` | 318 | `one_line`, `one_command`, expression splice, `def` capture, match counter |
| `src/library/history.zig` | 100 | `add_history`, `rev_print`, `history`, `show_scripts` |
| `src/library/commands.zig` | 34 | `display`, `prep` |
| `src/library/help.zig` | 65 | `help` (the `?` command) |
| `src/library/help_ps.zig` | 36 | `ps_help` |
| `src/library/help_output.zig` | 46 | the three `printf` shapes of the help summary |
| `src/library/help_text.zig` | 192 | the summary text as a compile-time table, in the generated unit's seven parts |
| `src/library_entry.zig` | 52 | module root, attached as `zibra_library` |
| `src/library_test.zig` | 164 | focused tests for the scanner, history and state |
| `tools/patch_library.zig` | 233 | the count-checked edit of the generated copy |

Every module is under the 400-line limit; `dispatch.zig` (318) is the largest.
`src/workers` (`run_threads`) is untouched: `tools/patch_workers.zig` still runs
first and `tools/patch_library.zig` edits the copy it wrote.

## 2. Ported vs still generated

Ported (the C function no longer lives in the generated unit's role):

| C function | New owner | Copy still calls it |
|---|---|---|
| `one_line` | `dispatch.zig` | yes (`cobra_main`, `try_read`) |
| `one_command` | `dispatch.zig` | no |
| `nextarg` | `args.zig` | yes (`pre_scan`, `one_script`, `do_script`, `xchange`) |
| `skipwhite` | `args.zig` | yes (many) |
| `trimline` | `args.zig` | yes (`cobra_main`, `try_read`) |
| `add_history` | `history.zig` | no |
| `rev_print` | `history.zig` | yes (`FILE` namespace aliases) |
| `history` | `history.zig` | no (answer-table row only) |
| `show_scripts` | `history.zig` | no (two rows) |
| `display`, `prep` | `commands.zig` | no (rows only) |
| `help` | `help.zig` | yes (`pre_scan`) |
| `ps_help` | `help_ps.zig` | yes (`pre_scan`) |
| `help_summary`, `help_summary_part_1..7` | `help_text.zig` (data + `emit_all`) | no |

Still generated, deliberately:

* the interactive loop `cobra_main` and the module start-up (`done`,
  `cleanup`, `ihandler`, `noreturn`, `set_ncore`, `re_enable`);
* `pre_scan` (635 lines of non-table commands), `one_script`, `try_read`,
  `do_script`, `read_scripts`, `parse_args`, `check_list`, `cnt_delta`,
  `replace_args`, `prep_print`, `load_map`, `check_for_setname`,
  `check_qualifiers`, `starts_with_qualifier`, `patterns_caption`, `ctokens`;
* the regex helpers `regstart`, `regmark`, `regstop`, `apply`, `r_apply`,
  `reproduce`, `same_level`, `one_up`, `t_chain`, `set_regex`, `regex_match`;
* every token-range worker (`mark_range`, `save_range`, `restore_range`,
  `undo_range`, `contains_range`, `extend_range`, `stretch_range`,
  `inspect_range`, `jump_range`, `next_range`, `back_range`, `prog_range`,
  `eval_range`, `findtype_range`, `nr_marks_range`, `clear_range`,
  `backup_range`, `map_range`, `push_stack`, `pop_stack`);
* the handlers still named in `table.zig`: `mark`, `next`, `back`, `stretch`,
  `inspect`, `jump`, `contains`, `extend`, `clear`, `eval`, `readf`, `undo`,
  `fcts`, `findtype`;
* `findtype_range`, `browse`, `xchange`, `inspect`, `rev_print`'s callers'
  helpers, `nr_marks`, `check_run`, `set_cnt`, `show_error`.

`cobra_prep.c`, the other file the plan assigns to stream 10, is untouched.

Not ported because porting them in this pass could not be shown
behaviour-identical: `cobra_main` mixes termios line editing, signal
installation, `-c`/`-f`/stdin dispatch and the `%{ ... %}` capture; `pre_scan`
reaches the pattern-set API (`Named`, `Match`), the token-range calls and the
json writer through a dozen script-visible commands; the range workers depend on
`tokrange`, `cnt` and the pattern matcher's in-place marks. Each needs its own
differential pass over the MCP and JSON surfaces before it can leave the
generated unit.

## 3. How the generated unit is cut, and why

The plan allows two techniques: replace only the ported bodies in a copy
(`tools/patch_workers.zig`'s approach), or export the same symbol from the new
module and drop the generated definition. This stream does both, per symbol,
and the rule is whether the generated copy still calls the function:

| Group | Edit in the copy |
|---|---|
| `one_line`, `trimline`, `skipwhite`, `nextarg`, `help`, `ps_help`, `rev_print` | definition replaced by an `extern` declaration, because generated code still calls it |
| `one_command`, `add_history`, `history`, `show_scripts`, `display`, `prep`, `help_summary`, `help_summary_part_1..7` | definition deleted, because only the library or its table refers to it |
| `cnt`, `did_prep`, `inscript`, `prog_fd`, `dflt`, `specialcase`, `prefix`, `suffix`, `source`, `raw`, `scripts`, `h_last` | `pub var X: T = init;` becomes `pub extern var X: T;`; `state.zig` defines it |
| `table` | deleted; `table.zig` owns the only table |
| `mark`, `next`, `back`, `stretch`, `inspect`, `jump`, `contains`, `extend`, `clear`, `eval`, `readf`, `undo`, `findtype`, `fcts`, `pre_scan`, `do_script`, `try_read` | `pub fn` becomes `pub export fn`; body unchanged |

Why this mix: a forwarding stub would leave the generated file owning a symbol
it no longer implements. "Export and drop" is used exactly where the copy still
needs the name. The three generated helpers the dispatcher calls (`pre_scan`,
`do_script`, `try_read`) and the fourteen generated handlers whose address the
answer table stores are only made linkable — no body changes. The state move is
what makes the command layer one owner: `one_command` resets `cnt`, `pre_scan`
reads `inscript`, `list` reads `source`/`raw`, and all address the same storage.

The tool is count-checked and fails loudly: every function must be found once,
every state declaration must be found once, and the table must exist. It
appends a marker and refuses to run twice on one file, so a repeated or cached
build cannot double-apply the edits. It always runs on the copy
`patch_workers` just wrote from the reference tree.

## 4. Wiring

`build.zig` creates a named module `zibra_library` (root
`src/library_entry.zig`), attaches the shared units, adds it to the
executable's root module, and `main.zig` imports it in the `comptime` block.
The trace target keeps the wholly generated command layer:
`tools/instrument.zig` strips the `zibra_library` import from the traced
`main.zig`, so the traced binary uses
`reference/generated/src/cobra_lib.zig` for both the command layer and the
pthread handoff, as stream 9 documented. `patch_library` depends on
`patch_workers`; both have `has_side_effects`.

`test-src` gains a root of its own (`src/library_test.zig`) because the
library declares the engine's globals and `emalloc` as `extern`; the root
defines the five qualifier flags, the two text pointers, `verbose`, `no_match`
and an `emalloc` served from a fixed buffer. Nothing else is stubbed, so the
tests exercise the real scanner and history code.

## 5. Behaviour preserved deliberately

* `one_command` keeps the C's order: default substitution, the qualifier reset
  exception for `%{` and an open program file, `did_prep`/`cnt` reset, `def`
  capture, `pre_scan`, two `nextarg` calls, the one-expression check, the table
  scan, the `do_script` fallback and the match counter.
* `nextarg` returns the pointer *after* the token it consumes, exactly as the
  C does; `one_command` therefore leaves `mark\0foo\0bar` and passes `foo` and
  `bar` to the handler. This subtlety is covered by a test.
* The `scripts`/`stretch` skip in the table scan is kept even though the two
  names cannot match the same prefix length.
* `rev_print` was recursive in C; the rewrite walks back to the oldest entry,
  then forward — same order, same `%3d` counter, no recursion, with a 2^20
  entry bound so a corrupt chain panics instead of hanging.
* `nextarg` was recursive in C; the rewrite loops over the same six-entry
  qualifier list.
* The help summary is data: the format strings are the generated unit's own
  (` %c  %8s  %s\n`, `  %8s  %c %s\n`, literal), so spacing cannot drift.

A first attempt added a precondition `start[0] != 0` to `next_segment`; the
MCP `analyze` test caught it on a comment-only script line, where the C
accepts an empty segment. The assert was removed and the empty line is now an
explicit input invariant in the code comment. The byte-for-byte checks in §7
were rerun after the fix.

## 6. Deviations

1. **`help` text follows the generated unit, not the pinned C.** The generated
   `help_summary_part_3` prints a Zibra `ticks` line the pinned `cobra_lib.c`
   does not. Differential parity is against the built reference, so the port
   keeps the generated text. Recorded so nobody "fixes" it against the C.
2. **Seven ported functions gain external linkage** (`one_line`, `nextarg`,
   `trimline`, `skipwhite`, `help`, `ps_help`, `rev_print`): they were internal
   symbols of the generated translation unit and the copy now declares them
   `extern`.
3. **Fourteen generated handlers gain external linkage** (`mark`, `next`, ...).
   Their bodies and C signatures are unchanged; the library's table stores
   their addresses. No name collides with another unit (checked with
   `nm -g --defined-only` on the linked binary).
4. **`nextarg` compares qualifiers with libc `strncmp`** instead of the
   generated prelude's `zb_strncmp`. Same C semantics, fewer instructions
   (§8).
5. **`trimline` guards `r-1` below the buffer start.** The C reads `*(r-1)`
   even when `r == buf`; the rewrite compares addresses first. The only
   observable difference would be a line beginning with `;` immediately
   preceded by a backslash byte in the caller's buffer, which cannot occur: the
   line starts at `buf` or after whitespace.
6. **`rev_print` and `nextarg` bounds.** `rev_print` panics after 2^20 history
   entries instead of recursing to stack exhaustion; `nextarg`'s loop is
   bounded by the six-entry qualifier list. Both are stated in the modules.
7. **`abi.text` uses `@constCast` on string literals**, exactly like the
   generated unit, because the C declares `char *`. Nothing writes through
   them.
8. **`display`/`prep` assert their two arguments non-null**, which the C does
   not; the dispatch path always passes a valid `nextarg` result. Invalid
   direct calls would panic in safe builds instead of dereferencing null.

## 7. Gates

All commands ran in the worktree above, one at a time, with logs under
`/tmp/opencode/rw10lib/`. (`/tmp/opencode` is shared with other agents; an
earlier log path collided with another worktree's run, so every result below
was re-run into a private directory.)

### 1. `zig build --release=safe -j1`

Exit 0, no output. With `--summary all`:

```text
Build Summary: 5/5 steps succeeded
install success
+- install zibra cached
   +- compile exe zibra safe x86_64-linux-musl cached 14ms MaxRSS:51M
      +- run /usr/bin/zig success 115ms
         +- run /usr/bin/zig success 22ms
```

Also checked from a deleted `intermediate/generated/` (fresh-checkout path):
exit 0, the copy is recreated, the binary runs.

### 2. `zig build test-src --release=safe -j1`

Exit 0.

```text
Build Summary: 7/7 steps succeeded; 233/233 tests passed
test-src success
+- run test 213 pass (213 total) 3s MaxRSS:45M
|  +- compile test safe native cached 16ms MaxRSS:50M
+- run test 9 pass (9 total) 8ms MaxRSS:2M
|  +- compile test safe native cached 25ms MaxRSS:48M
+- run test 11 pass (11 total) 862us MaxRSS:2M
   +- compile test safe native cached 24ms MaxRSS:49M
```

The 11 new tests are the `src/library_test.zig` root (was 222/222 before this
stream).

### 3. `zig build test --release=safe -j1`

Exit 0.

```text
Build Summary: 130/130 steps succeeded; 31/31 tests passed
```

The log contains the four replay lines (§4), the differential suite, the
focused suites and the repository style gate:

```text
SUMMARY	funcs=2487	over_len=11	over_cols=47	low_assert=1063	uppercase=133	lines_over_cols=102	unvalidated=0
```

### 4. `zig build test-replay --release=safe -j1`

Exit 0.

```text
replay x86_64-linux-musl: 56/56 units identical
replay x86_64-macos: 56/56 units identical
replay aarch64-macos: 56/56 units identical
replay x86_64-windows-gnu: 56/56 units identical
Build Summary: 19/19 steps succeeded
```

### 5. `zig build test-modes --release=safe -j1`

Exit 0.

```text
Build Summary: 9/9 steps succeeded; 5/5 tests passed
```

### 6. `zig build test-tools --release=safe -j1`

Exit 0.

```text
Build Summary: 33/33 steps succeeded
```

(25 `All N tests passed` groups in the log, including 19 and 14 test groups.)

### 7. `zig build test-schedules --release=safe -j1`

Exit 0.

```text
Build Summary: 8/8 steps succeeded; 1/1 tests passed
```

### 8. `zig build apps --release=safe -j1`

Exit 0.

```text
Build Summary: 74/74 steps succeeded
```

### 9. `zig build distribution --release=safe -j1`

Exit 0.

```text
Build Summary: 126/126 steps succeeded
```

### 10. `zig build test-web --release=safe -j1`

Exit 0.

```text
ℹ tests 17
ℹ pass 17
ℹ fail 0
Build Summary: 8/8 steps succeeded
```

### 11. `zig fmt --check`

```sh
zig fmt --check src/library/*.zig src/library_entry.zig src/library_test.zig \
  tools/patch_library.zig build.zig main.zig tools/instrument.zig \
  src/build/sources.zig
```

Exit 0, no output.

### 12. Style scan on `src/library`

```sh
zig run tools/tiger_style_scan.zig -- src/library
```

Exit 0. Exact summary:

```text
SUMMARY	funcs=30	over_len=0	over_cols=0	low_assert=0	uppercase=0	lines_over_cols=0	unvalidated=0
```

The scan of the two new files outside `src/library` is not part of this gate
but is reported: `tools/patch_library.zig` and `src/library_test.zig` together
give `funcs=23 over_len=0 over_cols=0 low_assert=6 lines_over_cols=3`. The six
low-assert rows are the test bodies and `patch_library.expose`; the repository
`--gate` run inside gate 3 reports `unvalidated=0` and passes.

### 13. Symbol comparison

```sh
zig build-obj -O ReleaseSafe -lc reference/generated/src/cobra_lib.zig -femit-bin=gen_lib.o
zig build-obj -O ReleaseSafe -lc --dep zibra_workers -Mroot=<copy>/cobra_lib.zig \
  -Mzibra_workers=src/workers_entry.zig -femit-bin=patched_lib.o
zig build-obj -O ReleaseSafe -lc src/library_entry.zig -femit-bin=library.o
nm -g --defined-only <object> | awk '$2 ~ /^[TDBR]$/ {print $3}' | sort -u
```

`nm -g --defined-only` counts: generated object 32, patched copy 49, library
object 23.

* **Removed from the copy's global set: none.** `comm -23 gen patched` is
  empty, so every C-ABI symbol of `cobra_lib` is still defined by the copy:
  `and_mode b_cmd check_run clear_range CobraDot cobra_main display_mode
  FsmDot global_n global_t inside_range inverse list no_caller_info noreturn
  nr_marks nr_marks_range regex_match reproduce restore_range run_bup_threads
  run_threads save_range set_cnt set_regex ShowDot show_error ShowFsm top_only
  top_up view_mode yytext`.
* **New external linkage in the copy (17):** `back clear contains do_script
  eval extend fcts findtype inspect jump mark next pre_scan readf stretch
  try_read undo`. Bodies unchanged.
* **Defined by the library (23):** the eleven ported functions (`display help
  history nextarg one_line prep ps_help rev_print show_scripts skipwhite
  trimline`) and the twelve moved state variables (`cnt dflt did_prep h_last
  inscript prefix prog_fd raw scripts source specialcase suffix`).
* **Owner change per ported function.** Local symbol present in the generated
  object, absent from the patched copy, defined by the library:

  ```text
  one_line       gen=1 patched=0 library=1
  nextarg        gen=1 patched=0 library=1
  trimline       gen=1 patched=0 library=1
  skipwhite      gen=1 patched=0 library=1
  help           gen=1 patched=0 library=1
  ps_help        gen=1 patched=0 library=1
  rev_print      gen=1 patched=0 library=1
  history        gen=1 patched=0 library=1
  show_scripts   gen=1 patched=0 library=1
  display        gen=1 patched=0 library=1
  prep           gen=1 patched=0 library=1
  ```

  `one_command` and `add_history` already had no symbol of their own in the
  generated object (both inlined into their callers); they live in
  `dispatch.zig`/`history.zig` and are inlined the same way there.
* **Linked binary:** every symbol defined by the patched copy or the library is
  present in `zig-out/bin/zibra` (`comm -23 (patched ∪ library) binary` is
  empty). No C-ABI symbol changed owner.

## 8. Ir before/after

Corpus `/tmp/opencode/rw10lib/perf_script.txt` (1,517 command lines: 160
`help`/`?`/`? mark`/`help ps`, 200 `m main; l; next; back`, 150 qualifier and
expression forms, 250 `display/pre/list/history/scripts`, one `def ... end`
script and its call) against `docs/evidence/aux-positive.c`. Both runs produced
byte-identical stdout (80,975 lines) and stderr.

```sh
valgrind --tool=callgrind --toggle-collect=zibra_engine_entry \
  --callgrind-out-file=cg.out <binary> -f perf_script.txt docs/evidence/aux-positive.c
```

| build | Ir (inside `zibra_engine_entry`) |
|---|---:|
| before (generated command layer) | 138,648,211 |
| after (hand-written command layer) | 138,468,134 |
| delta | **−180,077 (−0.13 %)** |

Own-symbol Ir (exclusive, per function; callgrind `fn=` attribution, summed
over inlined clones of the same name):

| symbol | before | after | delta |
|---|---:|---:|---:|
| `help` | 7,426,742 | 7,421,559 | −5,183 |
| `nextarg` | 603,554 | 130,477 | −473,077 |
| `rev_print` + `history` | 971,150 | 815,200 | −155,950 |
| `ps_help` | 1,692 | 886 | −806 |
| `one_line` | 24,308 | 27,340 | +3,032 |
| `trimline` | 21,238 | 22,755 | +1,517 |
| `skipwhite` | 77 | 38,113 | +38,036 |
| `display` / `prep` | 200 / 200 | 400 / 400 | +200 / +200 |
| `show_scripts` | 950 | 950 | 0 |
| **sum of the ported set** | **9,050,111** | **8,458,080** | **−591,031 (−6.5 %)** |

Two caveats, stated rather than hidden:

* `skipwhite` was inlined everywhere in the generated unit, so it cost almost
  nothing on its own; it is now an out-of-line exported symbol the copy calls,
  which moves ~38 k Ir from its callers into its own frame. The callers
  correspondingly shrink, which is why the program total still falls.
* `nextarg`'s drop is partly the qualifier comparison moving from the generated
  prelude's own `zb_strncmp` to libc's `strncmp`: `zb_strncmp` fell from
  4,062,705 to 2,829,181 Ir overall, while `strlen` rose by 247,596 Ir because
  the library uses libc's `strlen` where the generated unit used its own
  shorter loop.

## 9. Keep or revert

**Keep.** The output is byte-identical on the differential suite, the replay
oracle, the 1,517-line command corpus, stdin sessions, script files and the
MCP review script; every gate passes; the whole-program Ir on a command-heavy
corpus falls 0.13 % and the ported functions' own Ir falls 6.5 %. The two
per-symbol regressions (`skipwhite` out-of-line, small call overhead in
`one_line`/`trimline`) are the cost of the module seam, and they are more than
paid back by `nextarg`, `history` and the shared table.

This is explicitly **not** full parity for `cobra_lib.c`: `cobra_main`,
`pre_scan` and the token-range workers are still generated, and `cobra_prep.c`
is untouched.

## 10. Remaining work

1. `cobra_main`: the interactive loop, the `-c`/`-f`/stdin plumbing and the
   `%{ ... %}` inline-program capture.
2. `pre_scan`: 635 lines of non-table commands (`ps`, `pe`, `dp`, `comments`,
   `source`, `json`, `track`, `seed`, ...). It needs the `Named`/`Match`
   records and the pattern-set API from `cobra_te`.
3. `one_script`, `try_read`, `do_script`, `read_scripts`, `parse_args`,
   `check_list`, `cnt_delta`, `replace_args`: the named-script machinery.
4. The token-range workers (`mark`, `next`, `contains`, `undo`, ...): each is a
   `run_threads` callback over `tokrange`, and they are where most of
   `cobra_lib.c` lives.
5. `fcts`, `findtype`, `browse`, `xchange`, `prep_print`, `load_map`: the
   remaining output-oriented commands.
6. `cobra_prep.c` (the other file the plan assigns to stream 10).
