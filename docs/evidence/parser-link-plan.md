# Parser link plan and record

Status: **landed** in the `rw-parse-link` worktree. The `zibra` executable now
parses every inline program with the hand-written parser in `src/parse/`
(`zibra_parse`) and keeps the translated evaluator half of `cobra_prog.y` for
everything that walks or executes the tree. The two halves share one set of
file-scope statics, so the tree the parser builds is the tree `prep_prog`,
`exec_prog`, `eval_prog`, `slice_set` and `rm_var` read.

This file is both the plan that was followed (sections 1–4) and the record of
what was executed (sections 5–8).

## 1. Inventory: who owned what before the link

`reference/generated/src/cobra_prog.zig` is one translated unit that contains
three things: the Bison parser (`yyparse` and its tables), the inline-program
lexer (`prog_lex`) and the tree actions, then the evaluator
(`what_type` … `has_stop`). Counting with `nm -g --defined-only` on the built
executable, the unit owned these 17 exported symbols and 6 exported globals:

| Symbol | Kind | 17 exported symbols of `cobra_prog.c` |
|---|---|---|
| `xxparse` | T | parser entry (`#define xxparse yyparse`) |
| `what_type` | T | evaluator |
| `derive_string` | T | evaluator (called by `cobra_array.c`) |
| `reset_int` | T | evaluator |
| `set_string_type` | T | evaluator (called by `cobra_te.c`) |
| `slice_set` | T | evaluator (called by `cobra_te.c`) |
| `eval_prog` | T | evaluator (called by `cobra_array.c`) |
| `rm_var` | T | evaluator (called by `cobra_array.c`) |
| `exec_prog` | T | evaluator (called by `cobra_lib.c`) |
| `prep_prog` | T | evaluator + `xxparse` call (called by `cobra_lib.c`) |
| `stop_threads` | T | evaluator (called by `cobra_lib.c`) |
| `has_stop` | T | evaluator (called by `cobra_lib.c`) |
| `Cdepth` | B | shared with `cobra_array.c` |
| `xxchar` | B | Bison lookahead, kept for ABI |
| `xxdebug` | B | Bison debug flag |
| `xxlval` | B | Bison lookahead value |
| `xxnerrs` | B | Bison error counter |

The unit also owned 36 module-level statics. They are the grammar's
file-scope state, and the evaluator reads most of them at run time:

| Static | Read by the parser half | Read by the evaluator half |
|---|---|---|
| `p_tree` | yes (publish the tree) | `prep_prog`, `exec_prog`, `has_stop` |
| `v_names`, `v_free` | yes (`mk_var`, `check_var`, `rm_var`) | `mk_var`, `check_var`, `rm_var`, `sum_var`, `ini_vars` |
| `functions` | yes (`add_fct`) | `find_fct` (through `map_var`) |
| `lab_lst` | yes (`mk_lab`, `find_label`) | `find_fct` |
| `in_fct_def` | yes | `find_fct` |
| `block`, `b_free` | yes (`ini_blocks`) | `push_context`, `pop_context`, `ini_blocks`, `mk_fsm` |
| `cstack`, `c_free` | yes (`ini_vars`) | `cpush`, `cpop`, `unwind_stack` |
| `none` | yes | `map_var`, `set_var`, `mk_varpool`, `prep_prog` |
| `sep` | yes (`yyerror`) | 60+ evaluator functions |
| `my_tree` | yes (`ini_vars`) | `exec_prog`, `prep_prog` |
| `break_out`, `break_nm` | yes (`set_break`, loops) | — |
| `has_lock`, `t_stop` | yes (`ini_vars`) | `eval_prog`, `ini_vars` |
| `nest`, `p_lnr`, `p_seq` | yes | `eval_prog`, `doindent`, `new_lex`, `prep_prog` |
| `n_blocks`, `a_cnt`, `v_cnt` | yes | `mk_varpool`, `ini_blocks`, `prep_prog` |
| `pfd` | yes (the input stream) | `prep_prog` |
| `key`, `ops`, `nr_tbl` | yes (lexer tables) | `val2str` (`nr_tbl` only) |
| `re_lst`, `re_free` | no | `prog_regstart`, `prog_regmatch` |
| `argfrst`, `arglast`, `argcnt` | no | `addargs`, `print_format` |
| `r_str`, `r_free` | no | `plus` |
| `ncommas` | no | `count_commas`, `bad_param_counts` |

`src/parse/` was a standalone module (`zig build parse-check`) defining
`xxparse`, `Cdepth`, `xxchar`, `xxdebug`, `xxlval`, `xxnerrs` and a *second*,
private copy of every shared static in `src/parse/context.zig`. `zig build`
never imported it, so two independent copies of the state existed and only the
generated one was used.

## 2. Design chosen: one definition, `extern` on the translated side

Three designs were considered:

| Design | Rejected because |
|---|---|
| Sync the two copies at the `xxparse` boundary | The evaluator mutates `v_names`, `lab_lst`, `block` and `cstack` through the whole run (`set_var`, `check_var`, `cpush`, `cpop`); copying at one boundary would diverge on the first function call. |
| Let `zibra_parse` import the generated module and write through its `pub var`s | The generated unit would have to keep *defining* `xxparse` (a duplicate symbol), and every one of the ~2,900 uses of a static inside the generated file would have to be rewritten. |
| **Chosen:** the parser module owns the definitions, the generated copy declares them `extern` | — |

The definitions live in `src/parse/context.zig` as `pub export var`, with the C
names, so the translated half binds to the same storage. `tools/patch_prog.zig`
rewrites the generated unit mechanically (see §3). Nothing in
`reference/upstream/**` or `reference/generated/**` changes, so `test-replay`
still compares the untouched generator output.

After the link, the generated copy no longer references the Bison parser at
all: `xxparse` is an `extern` declaration, so `yyparse`, its 12 KB of tables and
the parser-only helpers are unreachable and are not emitted. `prep_prog` calls
the hand-written `xxparse`. The evaluator keeps its own `mk_var`, `check_var`,
`rm_var`, `new_lex`, `fix_while`, `mk_fsm`, `map_var`, `find_fct`, `dup_tree`,
`cpush` and `cpop`; the parser has its own copies of the actions Bison called
(`new_lex`, `set_break`, `mk_for`, `mk_foreach`, `mk_lab`, `add_fct`, …). Both
sets operate on the shared tables, so the split is behavioural, not structural;
deduplicating the two implementations is recorded as follow-up work in §8.

## 3. Regeneration: the mechanical post-step

`tools/patch_prog.zig` writes `intermediate/generated/src_prog/cobra_prog.zig`
(it has a directory of its own because Zig refuses to compile one file into two
modules and `cobra_lib.zig` already owns `c_builtins.zig` from
`intermediate/generated/src/`). It applies exactly two rewrites and fails the
build if either does not match the expected count:

1. `pub var NAME: TYPE = INIT;` → `pub extern var NAME: TYPE;` for the 24
   shared statics listed in `shared_vars`, and
   `pub export var NAME: TYPE = INIT;` → `pub extern var NAME: TYPE;` for the
   five parser-side globals (`Cdepth`, `xxchar`, `xxdebug`, `xxlval`,
   `xxnerrs`). A missing or duplicated declaration aborts with
   `error.SharedVarCountChanged`.
2. The whole `pub export fn xxparse() c_int { … }` definition (found by brace
   matching) becomes `pub extern fn xxparse() c_int;`.

Re-run:

```sh
zig run --global-cache-dir deps/cache14 tools/patch_prog.zig
```

`zig build` and the trace target run the same step (`patch_prog` replaces the
earlier comment in `build.zig` that said the parser was not linked).

`build.zig` creates the module `zibra_prog` from the patched copy, attaches
`zibra_pattern` and the shared units, adds it and `zibra_parse` to the
executable and to the thread-trace target, and `main.zig` imports both instead
of `reference/generated/src/cobra_prog.zig`. `parse-check` and `parse-test`
stay.

## 4. Which behaviour the parser had to keep

Everything the C unit does between `prep_prog` entering and `prep_prog`
returning: `xxparse` must leave `p_tree`, `n_blocks`, `v_cnt`, `a_cnt`,
`p_lnr`, `p_seq`, `v_names`, `lab_lst`, `functions` and `sep[0].T_stop` exactly
where the translated actions would have left them, because `prep_prog` then
calls `mk_varpool`, `ini_blocks`, `fix_while`, `mk_fsm` and `dup_tree` on them.
It also has to report syntax errors the way Bison does: one `yyerror`, which
prints `line N: <message> <token>` on stdout and increments `sep[0].T_stop`;
`prep_prog` prints `[T_stop]` and the source line on stderr.

## 5. Defects found and fixed while linking

The parser had only ever run against two shim-based smoke tests. Linking it to
the real evaluator exposed eight behavioural defects, each found by the
differential corpus, the replay suite or the supplied-rule differential test:

| # | Symptom | Cause | Fix |
|---|---|---|---|
| 1 | A syntax error printed twice and `T_stop` was 2, not 1 | after a failed `expect`, the caller kept parsing (`parse_stmnt` then expected `;` on the same token) | `Parser.stopped()`; `errors.unexpected` drops reports once `c.parse_failed`; every parse function returns early once stopped |
| 2 | `print + 1`, `print 3 /* … */` hung | `advance()` is a no-op while stopped, so `parse_expr`'s loop re-read the same operator forever | loop guards in `parse_expr`, `parse_e_list`, `parse_args`, `parse_params`, `parse_glob_list`, `parse_opt_dot` |
| 3 | `print "unterminated` panicked in `parse_args` | `starts_primary(-1)` asserted `tp >= 0`; EOF is `-1` | `starts_primary` accepts EOF and returns false |
| 4 | `unterminated string` was never reported | the lexer's `lexer_error_hook` was never installed | `parser.run` installs it to `tree.yyerror` |
| 5 | `unterminated string` printed `near ''` instead of the C's blank token | `string()` set `typ`/`s` only after scanning; the C sets `STRING` and `""` first | `string()` sets them before the loop |
| 6 | `unlink ichan;` was a syntax error | `UNLINK`/`EXEC` were parsed as `'(' expr ')'`; the grammar is `UNLINK expr` / `EXEC expr` | `parse_expr_stmnt` |
| 7 | callers could dereference a null `expect` result after an error | no post-`expect` checks | `if (p.stopped()) return …` after every `expect` group whose value is used |
| 8 | `-d` printed nothing for inline programs, then one token too many | the parser ignored `p_debug`, which makes the C `yylex` call `tok2txt` on every token, and it lexed the token after the closing `}` (the C `all` action returns first) | `Parser.fetch` prints when `p_debug == 1`; the top-level block stops lexing at its closing `}` |

## 6. Symbol gate

`nm -g --defined-only` on the executable before and after the link, sorted by
name and type:

```
$ diff baseline.name_type linked.name_type
> a_cnt B      > lab_lst B     > p_tree B     > v_cnt B
> b_free B     > my_tree B     > p_lnr D      > v_free B
> block B      > n_blocks B    > p_seq D      > v_names B
> break_nm B   > nest B        > sep B
> break_out B  > none B        > t_stop B
> c_free B     > pfd B
> cstack B
> functions B
> has_lock B
> in_fct_def B
```

24 additions, 0 removals, 0 type changes. The additions are the shared statics
that now have external linkage; `p_lnr` and `p_seq` are `D` because they start
at 1, the rest `B` because they start at 0. All 17 C entry symbols are still
defined exactly once, `xxparse` now inside `zibra_parse`. No name collides with
an existing global, and no libc symbol collides with the new ones.

## 7. Behavioural proof

Two corpora were run against three binaries — the linked candidate, the last
unlinked build (`zibra` before this stream) and the pinned C build of
`reference/upstream/src/*.c` — comparing stdout, stderr and the termination
status byte for byte.

### Inline-program corpus

`docs/evidence/parse-link-corpus.txt` (170 programs), driver
`tools/parse_link_diff.zig` (raw output: `docs/evidence/parse-link-results.txt`):

```
$ zig run tools/parse_link_diff.zig -- <linked> <unlinked> <c-reference> \
    docs/evidence/parse-link-corpus.txt
SUMMARY cases=170 passed=168 failed=2
```

The two remaining cases are `all_differ`: the unlinked build differs from the C
reference in the same way, so they are pre-existing, not parser regressions:

- `print hash("abc")` — the translated `hash` returns a different 64-bit value
  than the pinned C build (both zibra builds agree with each other).
- `print .5` — prints a pointer value, so the bytes depend on the address.

The same corpus run with `PARSE_LINK_EXTRA=-d` — the token trace the C `yylex`
prints for every token — is also 168/170 with the same two pre-existing
`all_differ` cases, which is what proves the trace order and the end of the
token stream.

The corpus covers: all `stmnt`/`b_stmnt`/`expr` productions, precedence,
`if`/`else if`/`while`/`for`/`foreach`, functions and recursion, labels and
`goto`, `break`/`continue`, globals, arrays, `print` formatting, `eval`,
`pc`-style dotted fields, regex primaries, comments, string escapes and 20
deliberately malformed programs (each of which must produce the same one-line
syntax error and the same `[N]` counter).

### Supplied rule programs

The 13 programs the suite ships in `reference/upstream/rules/version5/`
(`trygsub` … `print_format`) run with `-f` over
`reference/upstream/src/cobra_sym.c`: 13/13 identical stdout, stderr and exit
status against the C reference, and 13/13 again with `-d` (the inline-program
token trace). This is the corpus that found defect 6 (`unlink`), inside
`sieve1.cobra`. Script: `docs/evidence/parse-link-rule-diff.sh`.

### Repository suite

- `zig build parse-check --release=safe -j1`: exit 0.
- `zig build parse-test --release=safe -j1`: 2/2 tests pass.
- `zig build test --release=safe -j1`: exit 0 (all steps, all 33 tests).
- `zig build test-replay --release=safe -j1`: 56/56 units identical on
  `x86_64-linux-musl`, `x86_64-macos`, `aarch64-macos` and
  `x86_64-windows-gnu` (the replay oracle is the generator, unchanged).
- Instruction counts (`docs/perf/results.md`, Stream 4): `xxparse` inclusive
  140,842,300 → 47,028,500 Ir (−66.6 %), `prep_prog` inclusive
  144,404,065 → 50,607,922 (−65.0 %), whole program −48.2 % on a parse-heavy
  corpus; `exec_prog`, which this stream did not change, moved +0.16 %.
- Tiger Style gate, whole tree
  (`zig run tools/tiger_style_scan.zig -- --gate src web integrations tools
  main.zig`): after `funcs=2452 over_len=11 over_cols=46 low_assert=1062
  uppercase=133 lines_over_cols=98 unvalidated=0`, against a pristine `HEAD`
  export of the same paths `funcs=2434 over_len=11 over_cols=46 low_assert=1057
  uppercase=133 lines_over_cols=98 unvalidated=0`. The link adds 18 functions
  and 5 low-assert functions and **no** line-length or column violations. The
  two new tools scan clean (`funcs=11 over_len=0 over_cols=0
  lines_over_cols=0`), and `src/parse` still scans with `over_len=0
  over_cols=0 uppercase=0 unvalidated=0`.

## 8. Open items

1. **Duplicate action implementations.** The parser and the evaluator each
   have their own `mk_var`, `check_var`, `rm_var`, `new_lex`, `find_label`,
   `fix_while`, `mk_fsm` and `dup_tree`. They share the tables, and the
   differential suites agree with the C build, but one definition each would be
   smaller and cannot drift. This needs the generated half to call exported
   hand-written symbols, which is the same mechanical pattern used here.
2. **`ini_blocks`.** `src/parse/vars.zig` has a partial `ini_blocks` that the
   production path never calls (the generated `prep_prog` calls the generated
   one). It stays untested; wiring it needs the same export treatment.
3. **Bison tables remain in the generated file** even though they are now dead
   code; they are not emitted into the binary. Nothing is copied into
   `src/parse/`.
4. **Windows and macOS native builds** (`src/build/platforms.zig`) still
   compile the whole generated engine from `core_parts`, including
   `src/cobra_prog`. They were not run here (no Wine/OSX toolchain in this
   environment); the Linux link is the only one proven.
5. **Two pre-existing behavioural differences** from the C reference remain
   (`hash`, `.5`); they are unrelated to the parser and predate the link.

## 9. Load sensitivity observed after the merge

During the first merged-tree `zig build test` (host load average 3–7, three
other agents building), the shipped rule program `sieve1` reported
`original=exited with code 0, translated=exited with code 1` and the translated
run printed `error: 'open c9 r' failed`.

Follow-up, with the pinned C sources compiled here (`zig cc -O2 -std=c99
-UNDEBUG -DYY_NO_INPUT`, `text 336,641`): the C binary and `zibra` both exit 0
on `sieve1` with byte-identical output, and `zibra` matched on 10/10 reruns at
load ~1.6. A repeated `zig build test` on the idle host exited 0. (The first
comparison used `zig-out/bin/cobra`, which is the translated build installed
under Cobra's name, not the C reference — that comparison proved nothing and is
superseded by the one above.)

`sieve1` forks `ncore` (25) children that hand off through files named `c1`…
`c25`, so it depends on file creation and fork ordering under load; the single
failure was not attributed to the parser link and did not reproduce. Any future
`sieve1` failure should be re-run alone before it is treated as a regression.
