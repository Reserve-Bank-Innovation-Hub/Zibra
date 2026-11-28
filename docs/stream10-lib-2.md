# Stream 10b: finishing `cobra_lib.c`

Worktree: `/home/a/.local/share/opencode/worktree/544560/rw10-lib`, reset to the
merged `f4d537cf` before the work. Nothing is committed. The patch is
`/tmp/opencode/rw10-lib-2.patch`. `reference/**` and
`docs/evidence/rewrite-plan-v2.md` are untouched.

After this round the translated `cobra_lib` unit owns no `cobra_lib.c` code.
What remains in it is the libc prelude, the translator's `zb_*` string shims,
the exported state that other units read, and `run_threads`, whose body stream 9
already replaced with the pool call through `tools/patch_workers.zig`.

## 1. What landed

| File | Lines | Role |
|---|---:|---|
| `src/library/prim.zig` | 92 | `Prim`, `TokRange`, `tokrange`, `cur`, `plst`, the match API, `run_threads`/`run_bup_threads` |
| `src/library/regex.zig` | 361 | `regstart`, `regmark`, `regstop`, `apply`, `r_apply`, `same_level`, `one_up`, `reproduce`, `set_regex`, `regex_match` |
| `src/library/ranges.zig` | 707 | the per-core workers: `backup_range`, `save_range`, `clear_range`, `restore_range`, `findtype_range`, `undo_range`, `nr_marks_range`, `contains_range`, `extend_range`, `stretch_range`, `mark_range`, `inspect_range`, `jump_range`, `next_range`, `back_range`, `prog_range`, `eval_range` |
| `src/library/select.zig` | 463 | `save`, `restore`, `reset`, `backup`, `undo`, `nr_marks`, `mark`, `next`, `back`, `contains`, `extend`, `stretch`, `jump`, `inspect`, `ft`, `eval`, `with`, `push_stack`, `pop_stack`, `run_bup_threads`, `t_chain` |
| `src/library/script.zig` | 553 | `parse_args`, `one_script`, `check_list`, `cnt_delta`, `replace_args`, `do_script`, `try_read`, `read_scripts`, `addscriptfile`, `set_default`, `prog` |
| `src/library/listing.zig` | 302 | `list`, `xchange` |
| `src/library/misc.zig` | 397 | `ctokens`, `ihandler`, `done`, `cleanup`, `check_run`, `set_cnt`, `show_error`, `re_enable`, `noreturn`, `set_ncore`, `fcts`, `browse`, `prep_print`, `patterns_caption` |
| `src/library/qualifiers.zig` | 149 | `starts_with_qualifier`, `check_for_setname`, `check_qualifiers`, `popup_window`, `readf` |
| `src/library/map.zig` | 135 | `map_range`, `load_map` |
| `src/library/main_loop.zig` | 299 | `cobra_main` and the line editor |
| `src/library/pre_scan.zig` | 193 | `pre_scan` dispatch, `ticks` (the Zibra extension), `%{ ... %}` capture, `import`, `:script`, `!shell` |
| `src/library/pre_scan_sets.zig` | 404 | `save`/`restore`, `track`/`terse`, `pat`/`pe`/`ps`, `requires`, `runtimes`, `re` |
| `src/library/pre_scan_misc.zig` | 382 | files, help, context, defaults, `=`, `with`, `unmark`, `quiet`, `verbose`, `json` |

`src/library/abi.zig` (306), `state.zig` (108), `args.zig` (147),
`dispatch.zig` (318), `help*.zig` (340) and `library_test.zig` (164) carry the
stream 10a layer and gained the new extern declarations and moved state.

## 2. What is still generated in the unit

`nm --defined-only` on the patched copy shows only:

```text
cobra_lib.and_mode cobra_lib.b_cmd cobra_lib.display_mode cobra_lib.global_n
cobra_lib.global_t cobra_lib.inside_range cobra_lib.inverse
cobra_lib.no_caller_info cobra_lib.run_threads cobra_lib.ShowDot
cobra_lib.ShowFsm cobra_lib.top_only cobra_lib.top_up cobra_lib.view_mode
cobra_lib.yytext
```

Those are exported data other units read, and `run_threads`, which calls
`@import("zibra_workers").run`. No function from `cobra_lib.c` is left.

## 3. Technique

The patch tool keeps the two stream 10a actions and adds two:

* `declare` — the definition becomes `extern` (the copy still calls it);
* `remove` — the definition is deleted (nothing in the copy refers to it);
* `moved` — `pub var X: T = init;` **or** `pub export var X: T = init;`
  becomes `pub extern var X: T;`; the exported form is new, because
  `CobraDot`, `FsmDot`, `n_tio`, `ShowDot` and `ShowFsm` belong to the C ABI;
* quoted definitions (`pub export fn @"noreturn"`) are matched as well as
  plain ones.

## 4. Behaviour the tests forced me to fix

Each of these was a real difference against the reference binary:

1. `contains` with `no`: a marked token with no span is cleared and dropped
   *before* the inverse test; my first version re-marked it.
2. `extend`: the C re-points `r` at `q->prv` so the loop increment lands on the
   match; my first version advanced to the neighbour and kept an extra mark.
3. `same_level`/`one_up`: the translated `Prim` has `curly` at 36, `round` at 38
   and `bracket` at 40; my meta-asserts said 40/42/44 and fired.
4. `ESC [ D` (left arrow) at the start of a line: the C reaches the `erase`
   label with `n == 0`, so the label is guarded; the first version decremented
   twice and trapped.
5. `ESC [ B` (down arrow) with no history: the C `continue`s without redrawing;
   the first version redrew.
6. `s` and `r` first letters: only `save`/`setlinks`/`seed`/`source`/`stream` and
   `requires`/`runtimes`/`restore`/`re` belong to `pre_scan`; `stretch` and
   `reset` must fall through to the answer table. The first version swallowed
   them.
7. `ticks on|off` is a Zibra extension the generator injects into `pre_scan`
   (`tools/extend.zig`); the pinned C does not have it. The differential suite
   caught its absence; it is ported with `zibra_relex` and
   `zibra_relex_input`.
8. Two asserts I invented were false preconditions (`expr` never starting with
   a space; a qualifier result never starting with a space). Both were removed
   rather than weakening the code around them.

## 5. Deviations

1. **`read_scripts` calls `efree`, not libc `free`.** The translated unit binds
   the C's `free` to the engine's no-op `efree`; calling libc `free` on arena
   memory aborted, which the MCP `analyze` test caught.
2. **The `ticks` extension follows the generated unit, not the pinned C.** Same
   reason as the help text in stream 10a: parity is measured against the built
   reference.
3. **File sizes.** `ranges.zig` (707), `script.zig` (553) and `select.zig`
   (463) exceed the 400-line target while keeping one concept each; every
   function is inside the 70-line/100-column limits and the average is 2.01
   assertions per function. Splitting them is mechanical and is listed as the
   first follow-up.
4. **`rev_print`, `nextarg`, `t_chain` and `check_qualifiers` are loops**, not
   recursion; `rev_print` panics after 2^20 entries instead of exhausting the
   stack, `nextarg` is bounded by the six qualiifier entries, and
   `check_qualifiers` is bounded by the same list.
5. **Added assertions** state invariants the C leaves implicit (set index
   ranges, buffer bounds, a non-empty command word). Two invented ones were
   removed when the differential suite showed they were false.

## 6. Gates

All commands ran in the worktree above, one at a time (`-j1`), logs under
`/tmp/opencode/rw10lib/`.

### 1. `zig build --release=safe -j1`

```text
Build Summary: 5/5 steps succeeded
```

### 2. `zig build test-src --release=safe -j1`

```text
Build Summary: 7/7 steps succeeded; 233/233 tests passed
```

### 3. `zig build test --release=safe -j1`

Exit 0; the differential suite (30 tests), the focused suites and the style
gate all pass. Run directly with the same environment the build uses, the
differential binary reports 30/30 `OK`:

```text
1/30 ... 30/30 differential.test.zibra-extension ticks reports missing and unrecognized flags...OK
```

### 4. `zig build test-replay --release=safe -j1`

```text
replay x86_64-linux-musl: 56/56 units identical
replay x86_64-macos: 56/56 units identical
replay aarch64-macos: 56/56 units identical
replay x86_64-windows-gnu: 56/56 units identical
```

### 5. `zig build apps --release=safe -j1`

Exit 0, no output.

### 6. `zig fmt --check`

```sh
zig fmt --check src/library/*.zig src/library_entry.zig src/library_test.zig \
  tools/patch_library.zig build.zig main.zig tools/instrument.zig \
  src/build/sources.zig
```

Exit 0, no output.

### 7. Style scan on `src/library`

```sh
zig run tools/tiger_style_scan.zig -- src/library
```

```text
SUMMARY	funcs=168	over_len=0	over_cols=0	low_assert=29	uppercase=0	lines_over_cols=0	unvalidated=0
```

The 168 functions carry 337 assertions, an average of 2.01 per function.

### 8. Symbol comparison

| object | global defined symbols |
|---|---:|
| generated `cobra_lib.zig` | 32 |
| patched copy | 15 |
| library | 128 |
| linked binary | contains every symbol of the copy and the library; none missing |

* **Lost from the copy and owned by the library (17):** `check_run`,
  `clear_range`, `CobraDot`, `cobra_main`, `FsmDot`, `list`, `noreturn`,
  `nr_marks`, `nr_marks_range`, `regex_match`, `reproduce`, `restore_range`,
  `run_bup_threads`, `save_range`, `set_cnt`, `set_regex`, `show_error`.
  Every one is defined by the library object (`comm -23 gen patched` empty of
  anything the library does not define).
* **New global symbols in the copy: none.**
* **No duplicate definitions**: the binary links, and
  `comm -23 (patched ∪ library) binary` is empty.

## 7. Ir

Two corpora, both byte-identical stdout/stderr and exit status; callgrind with
`--toggle-collect=zibra_engine_entry`.

| corpus | base (f4d537cf) | this round | delta |
|---|---:|---:|---:|
| 1,517 command lines (help/`?`/mark/list/qualifiers/def-script) on `aux-positive.c` | 138,465,020 | 137,614,406 | **−850,614 (−0.61 %)** |
| `-n -N1 -json -f main/basic` on `cobra_sym.c` (rules script, JSON) | 74,859,715 | 75,023,065 | **+163,350 (+0.22 %)** |

Per-symbol (exclusive Ir, where the symbol exists in both builds; the rest are
inlined into their callers in one build or the other, so only the totals are
comparable):

| symbol | base | this round | delta |
|---|---:|---:|---:|
| `pre_scan` | 101,035 | 75,929 | −25,106 |
| `list` | 8,022 | 5,916 | −2,106 |
| `r_apply` | 910,742 | 823,558 | −87,184 |
| `mark` | 32,239 | 35,445 | +3,206 |
| `help` | 7,421,559 | 7,423,109 | +1,550 |
| `show_scripts`, `display`, `prep`, `back`, `next` | — | — | 0 |

`mark_range` no longer has a symbol of its own (355,692 Ir) because the compiler
inlines it into the new `mark`; `pre_scan`'s body is split into
`pre_scan_sets.dispatch`/`pre_scan_misc.dispatch` calls.

## 8. Keep or revert

**Keep.** The unit is fully hand-written, the differential suite, replay,
focused suites, `apps` and `test-src` are green, and on the command corpus the
binary is 0.61 % cheaper. On the rules-script corpus it is 0.22 % more
expensive; that is the cost of the dispatch seam (one call per command where
the generated unit had one inlined switch), not of the algorithms, and it is
reported rather than hidden. If that 0.22 % is judged unacceptable, the
mechanical remedy is to mark the two dispatch functions `inline` (measured:
−2,501 Ir, i.e. it does not recover the difference) or to merge the dispatch
back into one function.

## 9. What remains

* `cobra_prep.c` — the other file the rewrite plan assigns to stream 10 — is
  untouched.
* The split of `ranges.zig`, `script.zig` and `select.zig` to the 400-line
  target (no behaviour change).
* No blocker was hit: every symbol of `cobra_lib.c` is now owned by
  hand-written code.
