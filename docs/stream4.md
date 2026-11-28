# Stream 4 — hand-written inline-program parser

Status: **linked**. The parser half of `cobra_prog.y` is a hand-written
recursive-descent parser in `src/parse/`, behind the same parser entry point
(`xxparse`). Since 2026-11-28 the `zibra` executable links it as `zibra_parse`
and the translated evaluator half of the same unit as `zibra_prog`, sharing one
set of file-scope statics. §7 records the link, the defects it exposed and the
differential proof; `docs/evidence/parser-link-plan.md` holds the inventory,
the symbol diff and the module map.

Sections 1–6 below are the original (pre-link) stream report and are kept
because they describe the modules, the grammar mapping and the reasoning that
produced them. Where they say "not linked", §7 is authoritative.

## 1. Module map

All paths are relative to the worktree root. The "C source" column names the
grammar/actions the module replaces.

| Module | Lines | Concept | C source |
|---|---:|---|---|
| `src/parse_entry.zig` | 33 | Module root and the one exported parser symbol (`xxparse`). | `all: c_prog` |
| `src/parse/context.zig` | 318 | Shared ABI records, token numbers, parser globals and the five parser-side C exports. | `cobra_prog.y` prelude, `cobra_prog.h` |
| `src/parse/lexer.zig` | 304 | `prog_lex`: token scanner, string literal, `fixstr`. | `prog_lex`, `string`, `fixstr` |
| `src/parse/lexer_tables.zig` | 156 | `key[]`/`ops[]` spelling tables. | `cobra_prog.y` lines 480–616 |
| `src/parse/state.zig` | 133 | One-token lookahead state and token predicates. | Bison `yychar`/`yylval` |
| `src/parse/errors.zig` | 38 | Syntax-error reporting. | `yyerror` |
| `src/parse/parser.zig` | 46 | Top-level `all` production and `xxparse` driver. | `all: c_prog` |
| `src/parse/block.zig` | 96 | Blocks, `prog`, `cmpnd_stmnt`, `optelse`. | `c_prog`, `prog`, `cmpnd_stmnt`, `optelse` |
| `src/parse/statement.zig` | 75 | `stmnt`: compound statements, `FOR`, `FOREACH`, labels. | `stmnt` |
| `src/parse/b_stmnt.zig` | 302 | The `b_stmnt` productions (statements ending in `;`). | `b_stmnt` |
| `src/parse/declaration.zig` | 131 | `FUNCTION`, `GLOBAL`, `glob_list`, `glob_nm`. | `FUNCTION`, `GLOBAL`, `glob_list`, `glob_nm` |
| `src/parse/expression.zig` | 121 | Precedence climbing, `e_list`, `optcond`, `n_or_s`. | `expr`, `e_list`, `optcond`, `n_or_s` |
| `src/parse/primary.zig` | 347 | Primary-expression productions. | `expr` non-operator alternatives |
| `src/parse/lvalue.zig` | 175 | `p_lhs`, `b_name`, `opt_dot`, `fld`, `p_ref`, `t_ref`, `s_ref`. | `p_lhs`, `b_name`, `opt_dot`, `fld`, `p_ref`, `t_ref`, `s_ref` |
| `src/parse/calls.zig` | 67 | `params`, `par_list`, `actuals`, `args`, call expressions. | `params`, `par_list`, `actuals`, `args`, call productions |
| `src/parse/tree.zig` | 398 | Tree actions: `new_lex`, loop builders, labels, diagnostics. | `new_lex`, `set_break`, `add_return`, `mk_for`, `mk_foreach`, `mk_lab`, `find_label`, `check_global` |
| `src/parse/vars.zig` | 360 | Name hashing, variable tables, `mk_var`, `rm_var`, `ini_vars`, `mk_varpool`, `ini_blocks`. | `hash2`, `hash2_cum`, `check_var`, `mk_var`, `rm_var`, `ini_vars`, `mk_varpool`, `ini_blocks` |

Total: 3,100 lines across 17 files. No file exceeds 400 lines. The largest
single function is below 70 lines after the `primary.zig` split.

Test support lives outside `src/parse/`:

| File | Lines | Purpose |
|---|---:|---|
| `src/parse_tests.zig` | 87 | Two focused smoke tests plus the Cobra symbols the parser calls. |
| `src/parse_pattern_shim.zig` | 21 | Test-only stand-in for `zibra_pattern` (ABI records and `array.new_array`). |

The shim is never imported by the production build.

## 2. Grammar-to-module mapping

| Grammar rule (`cobra_prog.y`) | Zig entry point |
|---|---|
| `all: c_prog` | `parser.run`, `parser.parse_all` |
| `c_prog: '{' prog '}'` | `block.parse_c_prog` |
| `prog: stmnt \| stmnt prog` | `block.parse_prog` |
| `cmpnd_stmnt: IF … \| WHILE …` | `block.parse_cmpnd_stmnt` |
| `optelse: empty \| ELSE c_prog \| ELSE cmpnd_stmnt` | `block.parse_opt_else` |
| `stmnt: cmpnd_stmnt \| FOR … \| FOREACH … \| FUNCTION … \| NAME ':' stmnt \| b_stmnt ';'` | `statement.parse_stmnt` |
| `FOR '(' NAME IN NAME ')' c_prog` | `statement.parse_for` |
| `FOREACH opt_type '(' NAME IN NAME ')' c_prog` | `statement.parse_foreach` |
| `FUNCTION NAME '(' params ')' c_prog` | `declaration.parse_function` |
| `GLOBAL glob_list` | `declaration.parse_global` |
| `glob_nm: NAME \| NAME '[' ']'` | `declaration.parse_glob_name` |
| `glob_list: glob_nm \| glob_list ',' glob_nm` | `declaration.parse_glob_list` |
| `b_stmnt` alternatives | `b_stmnt.parse_b_stmnt` and its `parse_*` helpers |
| `src_ln: SRC_LN \| SRC_NM` | `b_stmnt.parse_src_ln` |
| `t_ref: p_ref \| NAME '.' fld \| NAME \| '.' fld \| '.'` | `lvalue.parse_t_ref` |
| `params: empty \| par_list` | `calls.parse_params` |
| `par_list: NAME \| params ',' NAME` | `calls.parse_params` (comma loop) |
| `actuals: empty \| e_list` | `calls.parse_actuals` |
| `args: expr \| args expr` | `calls.parse_args` |
| `b_name: NAME \| NAME '[' e_list ']'` | `lvalue.parse_b_name` |
| `expr` operator alternatives | `expression.parse_expr` / `parse_unary` |
| `expr` primary alternatives | `primary.parse_primary` and its `parse_*` helpers |
| `n_or_s: NAME \| STRING` | `expression.parse_n_or_s` |
| `optcond: empty \| WITH '(' expr ')' \| WITH STRING` | `expression.parse_opt_cond` |
| `s_ref: expr \| '*'` | `lvalue.parse_s_ref` |
| `p_ref: BEGIN \| END \| FIRST_T \| LAST_T` | `lvalue.parse_p_ref` |
| `p_lhs: b_name opt_dot \| '.' \| '.' fld opt_dot` | `lvalue.parse_p_lhs` |
| `opt_dot: empty \| '.' fld opt_dot` | `lvalue.parse_opt_dot` |
| `e_list: expr \| e_list ',' expr` | `expression.parse_e_list` |
| `fld: BOUND \| MBND_D \| … \| TYP` | `lvalue.is_field` / `state.is_field` |
| `prog`/`cmpnd_stmnt` actions | `block.parse_prog`, `block.parse_cmpnd_stmnt` |
| `FOR`/`FOREACH` actions | `tree.mk_for`, `tree.mk_foreach`, `tree.mk_foreach_token_in_pattern` |
| `set_break`/`add_return`/`replace_break`/`replace_continue` | `tree.zig` |
| `check_global`/`mk_lab`/`find_label` | `tree.zig` |
| `handle_global`/`mk_var`/`rm_var`/`ini_vars`/`mk_varpool`/`ini_blocks` | `declaration.zig`, `vars.zig` |

## 3. Gate output

### Build

```
$ zig build --release=safe -j1
BUILD_EXIT=0
```

### Parser module

```
$ zig build parse-check -j1
PARSE_CHECK_EXIT=0
```

`parse-check` compiles `src/parse_entry.zig` as a standalone static library. It
does not link the parser into the `zibra` executable.

### Focused parser tests

```
$ zig build parse-test --release=safe -j1
Build Summary: 3/3 steps succeeded; 2/2 tests passed
```

The two tests parse `{ print 1; }` and `{ x = 1; }` and assert the resulting
tree tags and leaf values. They use a test-only `zibra_pattern` shim and a small
set of Cobra stubs, so they do not exercise the evaluator or the generated
parser. They are a smoke test, not a differential comparison.

### Tests

```
$ zig build test -j1
```

The suite exits non-zero on two pre-existing differential failures that are
unrelated to this parser:

- `differential.test.random generator executes under the same fixed clock`
- `differential.test.boundary interpreter strings arrays recursion loops and
  diagnostics`

Both reproduce against the generated unit and are recorded in
`docs/evidence/linux-boundary-build-first.txt`; the parser module is not linked
into the test binary.

The parser module's only tests are the two focused smoke tests above. The
`parse-test` step is also a dependency of `zig build test`. The
replay/differential authority has **not** been run against the hand-written
parser.

### Tiger Style scan

```
$ zig run tools/tiger_style_scan.zig -- src/parse src/parse_entry.zig
SUMMARY  funcs=141  over_len=0  over_cols=0  low_assert=81  uppercase=0  lines_over_cols=0  unvalidated=0
```

`over_len=0`, `over_cols=0`, `uppercase=0`, `unvalidated=0`. `low_assert=81`
is informational: many small parser helpers carry fewer than two assertions.
The repository gate only rejects `unvalidated` inputs.

Scanning the two test-support files as well gives `funcs=145`, `over_len=0`,
`over_cols=0`, `uppercase=0`, `unvalidated=0` and `low_assert=82`.

### Line counts

```
33   src/parse_entry.zig
38   src/parse/errors.zig
46   src/parse/parser.zig
67   src/parse/calls.zig
75   src/parse/statement.zig
96   src/parse/block.zig
121  src/parse/expression.zig
131  src/parse/declaration.zig
133  src/parse/state.zig
156  src/parse/lexer_tables.zig
175  src/parse/lvalue.zig
302  src/parse/b_stmnt.zig
304  src/parse/lexer.zig
318  src/parse/context.zig
347  src/parse/primary.zig
360  src/parse/vars.zig
398  src/parse/tree.zig
```

## 4. Deviations and limitations

These are the material differences from the generated unit. None is claimed to
be byte-identical.

1. **Not linked.** The `zibra` executable still imports
   `reference/generated/src/cobra_prog.zig`. The generated unit defines all 17
   exported symbols, including `xxparse`. The hand-written parser also defines
   `xxparse`, so linking both would be a duplicate-symbol error. `build.zig`
   therefore compiles the parser as `parse-check` only.

2. **Evaluator half is still generated.** The hand-written module provides 6 of
   the 17 exported symbols: `xxparse`, `Cdepth`, `xxchar`, `xxdebug`, `xxlval`,
   `xxnerrs`. The evaluator-side symbols (`derive_string`, `eval_prog`,
   `exec_prog`, `has_stop`, `prep_prog`, `reset_int`, `rm_var`,
   `set_string_type`, `slice_set`, `what_type`, `stop_threads`) remain in the
   generated unit. `src/parse/vars.zig` also implements `rm_var`, but it is a
   plain `pub fn`, not an export, so the generated `rm_var` is still the one
   that would be linked.

3. **Separate parser globals.** `src/parse/context.zig` declares its own copies
   of `p_tree`, `v_names`, `functions`, `break_out`, `lab`, etc. The generated
   unit has its own static copies. The two trees do not share state. A real
   integration would need one set of globals, or the parser's tree would be
   invisible to the evaluator.

4. **`ini_blocks` is incomplete.** `src/parse/vars.zig` only allocates the block
   arrays when `c.block == null`. The C version also handles `Ncore > maxb`,
   recovers leaked blocks, and pre-fills `n_blocks + 2` blocks per core. The
   parser's version is not a drop-in replacement for the evaluator's
   `ini_blocks`.

5. **No differential validation.** The parser has two focused smoke tests
   (`zig build parse-test`) but has not been replayed against the C reference.
   The generated unit's own differential failures are pre-existing and
   unrelated.

6. **Lexer deviations.** The hand-written lexer follows the C `prog_lex`
   closely, including `C_FLOAT`, the `elif` rewrite, the `#` comment rule and
   `fixstr`. It has not been fuzzed against the generated lexer. The token
   stream is assumed identical but not proven.

7. **Recursive descent vs. Bison.** The parser uses recursive descent instead of
   Bison's state machine. The grammar's error recovery is not reproduced: the
   hand-written parser stops at the first syntax error. The C grammar's
   `yyerror`/`yyerrok` paths are simplified.

8. **Recursion.** Several productions are recursive (`prog`, `opt_dot`,
   `parse_expr`, `parse_prog`). Tiger Style prefers explicit iteration; the
   parser keeps recursion for grammar fidelity. The recursion depth is bounded
   by the input, not by an explicit parser limit.

9. **Tiger Style.** The parser modules pass the repository's gate
   (`unvalidated=0`, `over_len=0`, `uppercase=0`). The `low_assert=81` count is
   informational. The parser does not claim full Tiger Style compliance from
   the scan alone.

10. **`build.zig` change.** The parser module is created as `zibra_parse`,
    attached to `zibra_pattern` and the shared units, and `parse-check` and
    `parse-test` are new steps. The main build, trace build and cross builds
    still use the generated unit. No cross build was attempted for the parser.

## 5. Keep or revert

**Recommendation: keep as a separate, non-production module; do not wire it into
the main binary yet.** The parser is a useful, style-clean prototype of the
grammar and lexer, but it is not a replacement for `cobra_prog.c` until the
following are done:

1. Split the evaluator half out of the generated unit so the parser and
   evaluator can share one set of globals and one `xxparse`.
2. Reconcile the parser's `context.zig` globals with the evaluator's globals
   (`p_tree`, `v_names`, `functions`, `break_out`, `lab`, `sep`, `Cdepth`).
3. Complete `ini_blocks` and any other evaluator-facing helpers the parser
   duplicates.
4. Add a differential test that parses the same inputs with the hand-written
   parser and the generated parser and compares the resulting trees and token
   streams. The two smoke tests are a floor, not a substitute.
5. Re-run the replay/differential authority and the full test suite.

If those steps are out of scope for this stream, the honest state is: the
parser compiles and is style-clean, but it is not a byte-identical replacement
and should not be merged as one. The `parse-check` and `parse-test` steps can
stay as a compilation guard and smoke test; the main binary should keep the
generated unit.

## 6. Files changed

- Added `src/parse/` (16 modules) and `src/parse_entry.zig`.
- Added `src/parse_tests.zig` and `src/parse_pattern_shim.zig`.
- Added `parse-check` and `parse-test` wiring in `build.zig`.
- Re-exported `pattern/abi.zig` from `src/pattern_entry.zig`.
- Added input assertions in `src/lang/engine_map.zig` and `src/lex_entry.zig`
  required by the style gate.
- Added `docs/stream4.md` (this file).

No files under `reference/**`, `deps/**` or
`docs/evidence/rewrite-plan-v2.md` were modified. No commit was made.

## 7. Stream 4b — the link (2026-11-28)

`zig build` now builds the patched generated copy
`intermediate/generated/src_prog/cobra_prog.zig` as the module `zibra_prog`
(`tools/patch_prog.zig` produces it mechanically: the 24 shared statics become
`extern`, the five parser-side globals become `extern`, and `xxparse` becomes
an `extern` declaration). The hand-written module `zibra_parse` owns their
definitions (`pub export var` in `src/parse/context.zig`) and the `xxparse`
symbol. `main.zig` imports both. `reference/**` is untouched, so `test-replay`
still compares the untouched generator output.

Because `xxparse` is no longer defined in the generated copy, the Bison parser
(`yyparse`, its tables and the parser-only helpers) is unreachable and is not
emitted; `prep_prog` calls the hand-written parse.

### 7.1 Deviations from §4, updated

| §4 item | State after the link |
|---|---|
| 1. Not linked | Linked in the Linux executable and the thread-trace target. Windows/macOS native builds still compile the whole generated engine (`src/build/platforms.zig` `core_parts`); not run here. |
| 2. Evaluator half generated | Still generated, as intended for this stream: `what_type`, `derive_string`, `reset_int`, `set_string_type`, `slice_set`, `eval_prog`, `rm_var`, `exec_prog`, `prep_prog`, `stop_threads`, `has_stop`. |
| 3. Separate parser globals | **Gone.** One definition per static, in `src/parse/context.zig`; the generated copy declares them `extern`. 24 new global symbols, no collisions. |
| 4. `ini_blocks` incomplete | Unchanged: the production path calls the generated `ini_blocks`, and `src/parse/vars.zig`'s partial one is still untested. |
| 5. No differential validation | 170-program inline corpus (quiet and `-d`) and 13 shipped rule programs: byte-identical against the pinned C build except two pre-existing cases (`hash`, `.5`) that the unlinked build also fails. `zig build test` exit 0; replay 56/56 × four targets. |
| 6. Lexer not fuzzed | The `-d` corpus compares the full token trace, including EOF position, for every case. No fuzzer was added. |
| 7. No Bison error recovery | Kept deliberately and now matched exactly: one syntax error, one `yyerror`, `sep[0].T_stop` incremented once, then the parse unwinds. |
| 8. Recursion | Unchanged (`prog`, `opt_dot`, `parse_expr`, `parse_prog`); `parse_prog` unwinds at the first syntax error. |
| 9. Tiger Style | Still `over_len=0 over_cols=0 uppercase=0 unvalidated=0` on `src/parse`; the new tools scan clean. |
| 10. `build.zig` change | `zibra_prog` module + `patch_prog` step added; `zibra_parse` attached to the executable and to the trace target. |

### 7.2 Defects the link exposed

Eight behavioural defects were found by the differential work and fixed; the
table is in `docs/evidence/parser-link-plan.md` §5. In summary: double error
reporting and a doubled `T_stop`, two infinite loops after an error, a panic on
EOF in `args`, the uninstalled lexer error hook, the unterminated-string token
text, `unlink`/`exec` parsed with the wrong shape, missing post-`expect` guards,
and the `-d` token trace (absent, then one token too long).

### 7.3 Cost

`xxparse` inclusive 140.8M → 47.0M Ir (−66.6 %) and the whole program −48.2 %
on a parse-heavy corpus; `exec_prog` (unchanged source) +0.16 %. Binary
+22,424 bytes. Details in `docs/perf/results.md` §"Stream 4 — `cobra_prog.y`
parser half".

### 7.4 Open

Items 1 and 2 below were closed by §8 (2026-11-28). What is left:

1. `tok2txt` is still duplicated: the generated `draw_ast`/`draw_fsm`
   (debug-only, `-preserve` / `-debug 3`/`4`) call the translated copy while
   `yyerror` calls the hand-written one. They agree on every corpus case but
   the dot-dump path needs its own differential coverage before merging.
2. `hash2_cum` and `hash3` stay in the translated half (their callers are
   evaluator expressions); the dead hand-written copies were deleted in §8.
3. Windows/macOS native builds not attempted.

## 8. Stream 4c — one owner for the tree actions (2026-11-28)

The parser half and the translated evaluator half each still carried a copy of
the statements' shared actions. They are now single-owner: `zibra_parse`
defines `hash2`, `mk_var`, `check_var`, `rm_var`, `ini_vars`, `mk_varpool`,
`ini_blocks`, `new_lex`, `find_label`, `push_context`, `pop_context`, `bfree`,
`fix_while`, `opt_fsm`, `dup_tree`, `clr_marks`, `mk_fsm` and `find_fct`, and
`tools/patch_prog.zig` replaces the translated definitions with `extern`
declarations, one marker-checked name at a time.

New modules, all Tiger Style (≤70 lines/function, ≤100 columns, ≥2 assertions
per function on average, no recursion):

| Module | Owns |
|---|---|
| `src/parse/blocks.zig` | `push_context`, `pop_context`, `bfree` — the per-worker block stack |
| `src/parse/fsm.zig` | `mk_fsm`, `find_fct` — control-flow linking, as an explicit work stack |
| `src/parse/passes.zig` | `fix_while`, `opt_fsm`, `dup_tree`, `clr_marks` — the tree rewrites |
| `src/parse/stack.zig` | the fixed-capacity stack all four walks use (`tree_depth_max = 65536`, named panic on exhaustion) |

`src/parse/vars.zig` gained its full `ini_blocks` (reallocation when `ncore`
grows, leak recovery with the C's `recover block N` line, `n_blocks + 2`
pre-fill per worker) and lost the two hash helpers nothing called (`hash3`,
`hash2_cum`); `src/parse/tree.zig` exports `new_lex` and `find_label`.

Behaviour: 170-program inline corpus 168/170 (the two pre-existing `hash` /
`.5` cases) and 13/13 shipped rule programs, both also with `-d`; `zig build
test` 31/31, replay 56/56 × four targets. Symbol table: +17 globals, none
removed (`docs/evidence/parse-link-2-symbols.txt`). Cost: whole program
−7.90 %, `exec_prog` −23.3 %, prepare phase +3.0 % (the iterative
`fix_while` stack), recorded in `docs/perf/results.md` §Stream 4c. Details and
the code map are in `docs/evidence/parser-link-plan.md` §10.
