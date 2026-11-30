# Stream 11 — the evaluator half of `cobra_prog.y` in hand-written Zig

Status: **landed in this worktree**. `src/eval_prog/` now owns every evaluator
function of `cobra_prog.c` (C lines 3207–8685) and every evaluator static.`tools/patch_prog.zig` replaces each translated body with an `extern`
declaration, deletes the Bison skeleton and the parser half's leftover actions,
and leaves the generated copy as declarations only. `reference/**` is
untouched, so `zig build test-replay` still compares the generator's output.

Worktree `/home/a/.local/share/opencode/worktree/544560/rw-eval-prog`, branch
`rw-eval-prog`, based on `5e2a28e0`. Patch: `/tmp/opencode/rw-eval-prog-1.patch`.

## 1. Module map

| Module | Lines | Owns (C function) |
|---|---:|---|
| `src/eval_prog_entry.zig` | 119 | module root. The reference that keeps every export in the link |
| `src/eval_prog/externs.zig` | 228 | every C symbol the evaluator calls, declared once (`FILE`, `regex_t`, libc, engine, the globals the copy still defines) |
| `src/eval_prog/state.zig` | 107 | the evaluator's own statics (`re_lst`, `re_free`, `argfrst`, `arglast`, `argcnt`, `r_str`, `r_free`, `ncommas`, `nr_tbl`) and the heap helpers |
| `src/eval_prog/walk.zig` | 70 | the thread-local, re-entrant, bounded frame stacks every walk uses |
| `src/eval_prog/token.zig` | 68 | accessors for `Prim`'s optional links |
| `src/eval_prog/guard.zig` | 117 | C's `Assert` macro, `assert()` (`__assert_fail`), the stop counter, `(int)` |
| `src/eval_prog/value.zig` | 131 | `what_type`, `str2val`, `val2str`, `set_string_type`, `reset_int`, `nr_marks_int`, `doindent` |
| `src/eval_prog/compare.zig` | 80 | `eval_eq` |
| `src/eval_prog/strings.zig` | 487 | `split`, `gsub`, `strrstr`, `do_common`/`do_strstr`/`do_strrstr`, `do_strcmp`, `substr`, `disambiguate`, `match_anywhere`, `match_at_start`, `set_pre`, `re_matches`, `prog_regstart`, `prog_regmatch` |
| `src/eval_prog/derive.zig` | 171 | `convert2string`, `derive_string` |
| `src/eval_prog/arith.zig` | 659 | `hash2_cum`, `hash3`, `plus`, `Binexp`, the five binary classes, `do_and`, `do_or`, `do_incr_decr`, `sum_var`, `do_sum`, `get_cumulative`, `name_to_set`, `convert_list2set` |
| `src/eval_prog/assign.zig` | 775 | `do_assignment` (four LHS shapes), `get_field`, `do_dot`, `dot_chain` |
| `src/eval_prog/vars.zig` | 372 | `set_var`, `get_var`, `map_var`, `set_actuals`, `new_scalar`, `new_global`, `handle_global`, `bad_ref`, `handle_arg` |
| `src/eval_prog/calls.zig` | 271 | `cpush`, `cpop`, `unwind_stack`, `bad_param_counts`, `count_commas`, `ref_at_type`, `save_int`, `restore_int`, `fcts_int` |
| `src/eval_prog/print.zig` | 530 | `print_args`, `format_string`, `addargs`, `print_format` |
| `src/eval_prog/operators.zig` | 262 | the operator/value nodes of `eval_prog` (`.` , `print`, `name`, `++`, `=`, fields) |
| `src/eval_prog/statements.zig` | 284 | the value actions of `eval_prog` and the shared `fail` label |
| `src/eval_prog/control.zig` | 133 | `if`/`if2`, function calls, `return`, `break` and the separators |
| `src/eval_prog/io.zig` | 220 | `open`, `close`, `unlink`, `exec`, `puts`, `gets` |
| `src/eval_prog/sets.zig` | 240 | `add_pattern`/`del_pattern`, `pset`, `hasharray`, `hash`, `is_pattern`, `assert`, `src_ln`/`src_nm` |
| `src/eval_prog/misc.zig` | 197 | `fcts`/`reset`/`save`/`restore`, `match`, `toStr`, `atoi`, `[`, separators, `a_unify`, `newtok`, `disambiguate`, `global` |
| `src/eval_prog/lists.zig` | 82 | `top`/`bot`/`obtain_el`/`release_el`/`pop_*`/`add_*`/`unlist`/`llength` |
| `src/eval_prog/program.zig` | 198 | `eval_prog`: the driver, the `-debug 2` traces and the tail |
| `src/eval_prog/exec.zig` | 332 | `exec_prog`, `streamable`, `prep_prog`, `stop_threads`, `has_stop`, `has_stop_cmd`, `tok_prog2eval`, `convert_prog2eval`, `slice_set` |
| `src/eval_prog/debug.zig` | 228 | `tok2txt` (the parser's printer), `draw_ast`, `draw_fsm`, `dump_graph` |

`src/parse_entry.zig` gained `pub const stack` and `pub const lexer_tables`
(imports only). `src/parse/tree.zig`'s `tok2txt` is now the single printer and
gained `is_ascii_printable` (§5).

## 2. Symbol table

"Ported" = hand-written in `src/eval_prog/`; "delegated" = the copy declares it
`extern`; "removed" = deleted from the copy because nothing can call it.

| C symbol | state |
|---|---|
| `what_type`, `str2val`, `val2str`, `set_string_type`, `reset_int`, `nr_marks_int`, `doindent`, `eval_eq` | ported |
| `split`, `gsub`, `strrstr`, `do_common`, `do_strstr`, `do_strrstr`, `do_strcmp`, `substr`, `disambiguate`, `match_anywhere`, `match_at_start`, `set_pre`, `re_matches`, `prog_regstart`, `prog_regmatch` | ported |
| `convert2string`, `derive_string`, `count_commas`, `bad_param_counts`, `ref_at_type`, `save_int`, `restore_int`, `fcts_int` | ported |
| `plus`, `Binexp`, `do_and`, `do_or`, `do_incr_decr`, `sum_var`, `do_sum`, `get_cumulative`, `name_to_set`, `convert_list2set`, `hash3`, `hash2_cum` | ported |
| `do_assignment`, `get_field`, `do_dot`, `dot_chain` | ported |
| `set_var`, `get_var`, `map_var`, `set_actuals`, `new_scalar`, `new_global`, `handle_global`, `bad_ref`, `handle_arg`, `cpush`, `cpop`, `unwind_stack` | ported |
| `print_args`, `format_string`, `addargs`, `print_format` | ported |
| `eval_prog`, `exec_prog`, `prep_prog`, `streamable`, `stop_threads`, `has_stop`, `has_stop_cmd`, `tok_prog2eval`, `convert_prog2eval`, `slice_set` | ported |
| `tok2txt`, `draw_ast`, `draw_fsm`, `dump_graph` | ported (all iterative) |
| `hash2`, `new_lex`, `find_label`, `mk_var`, `check_var`, `rm_var`, `ini_vars`, `ini_blocks`, `mk_varpool`, `fix_while`, `opt_fsm`, `mk_fsm`, `find_fct`, `push_context`, `pop_context`, `bfree`, `dup_tree`, `clr_marks` | delegated to `zibra_parse` (stream 4c) |
| `set_break`, `add_return`, `replace_break`, `replace_continue`, `mk_foreach_token_in_pattern`, `mk_foreach`, `mk_for`, `check_global`, `mk_lab`, `expect`, `fixstr`, `prog_lex`, `string`, `add_fct`, `xxerror`, `xxlex` | removed: the hand-written parser and lexer own them, and the Bison parser that called them is gone |
| `yysymbol_name`, `yy_symbol_value_print`, `yy_symbol_print`, `yy_stack_print`, `yy_reduce_print`, `yydestruct` | removed |
| `yytranslate`, `yyrline`, `yytname`, `yypact`, `yydefact`, `yypgoto`, `yydefgoto`, `yytable`, `yycheck`, `yystos`, `yyr1`, `yyr2` | removed |
| `dump_tree`, `indent`, `clr_tags`, `clean_tree`, `prog_regstop` | were never compiled (`#ifdef DEBUG`, `#if 0`) |

After the patch the copy is 26,652 → 3,818 lines and defines no C function of
`cobra_prog.c`: what remains is the translator's own libc/math scaffolding
(`strlen`, `strcmp`, `strncmp`, `strchr`, `strstr`, `strncpy`, `__isspace`,
`float_bits`, `double_bits`, `__isless*`), type declarations and `extern`
declarations.

`tools/patch_prog.zig` (round 11) applies six marker-checked steps: the 24
shared statics and five parser-side globals become `extern`.`xxparse` becomes
a declaration. The 18 stream-4c delegations. The 77 evaluator delegations. The
8 evaluator statics become `extern` (`eval_vars`) and `nr_tbl`'s whole
declaration is replaced (`moved_tables`). And the Bison functions/tables plus
the parser leftovers are removed (`bison_functions`, `bison_tables`,
`parser_leftovers`). Every step fails the build (`error.DelegatedShapeChanged`,
`error.UnreachableShapeChanged`, `error.SharedVarCountChanged`) when a marker
appears zero or more than once. The brace scanner now skips string, character
and multiline literals and `//` comments, so a body containing `"}"` cannot
truncate a removal.

## 3. Tiger Style notes

* **No recursion.** `get_var`'s single self-call is a loop.`set_actuals`,
  `handle_global` (left-spine descents) are two-pass walks that count the depth
  and then re-walk it, so they need no storage and stay re-entrant. Every tree
  walk (`derive_string`, `print_args`, `addargs`, `count_commas`,
  `has_stop_cmd`, `streamable`, `draw_ast`, `draw_fsm`, `dump_graph`) uses
  `src/eval_prog/walk.zig`: one thread-local array for each element type,
  `frames_max = 8192` frames shared by all nesting, `begin`/`finish` around
  each walk so a nested `print` inside a `print` starts above the outer one,
  and a named panic on exhaustion.
* **No `goto`.** `eval_prog`'s `goto next` is the loop of `Driver`, and each
  node's `restart` flag.`do_assignment`'s `more:`/`bad:` are `assign_chain`'s
  loop and `fail_bad`.
* **Allocation** happens only through the engine heap (`state.bytes`,
  `state.dupe`, `state.new_prim`), which the C already used. The evaluator
  reserves no memory of its own after start-up except the thread-local frame
  arrays, which are static storage.
* **Assertions.** 135 functions in `src/eval_prog/`, 79 with fewer than two
  assertions (mostly one-line setters and accessors). `src/eval_prog` scans
  `over_len=0 over_cols=0 uppercase=0 lines_over_cols=0 unvalidated=0`.
* **Functions ≤ 70 lines, lines ≤ 100 columns** in the new tree. The
  whole-tree scan is back at the baseline (`over_len=12 over_cols=47
  lines_over_cols=102`, all in other units).

## 4. Behaviour

All comparisons are against the pinned C build
(`zig cc -O2 -std=c99 -UNDEBUG -DYY_NO_INPUT` over the 16 units, `-lm
-lpthread`), comparing stdout, stderr and the termination status byte for byte.

| corpus | result |
|---|---|
| 170 inline programs (`docs/evidence/parse-link-corpus.txt`) | `SUMMARY cases=170 passed=168 failed=2` |
| the same with `-d` (token trace) | `SUMMARY cases=170 passed=168 failed=2` |
| 84 evaluator-heavy inline programs (`docs/evidence/eval-prog-corpus.txt`, new) | `SUMMARY cases=84 passed=84 failed=0` |
| the same with `-d` | `SUMMARY cases=84 passed=83 failed=1` (pre-existing, §6) |
| 13 shipped rule programs | `SUMMARY same=13 differ=0` |
| the same 84 with `-v -d` (`p_debug == 2`, the full evaluation trace) | byte-identical |
| `-preserve` dot dumps (AST and FSM) on a while/if program | identical |

The 84 new programs cover assignment (plain, indexed, `.field`, chained
`q.a.b.field`, cursor moves), arithmetic and precedence, integer/float edges,
`%`/`/` by zero, string operators, `split`/`gsub`/`substr`/`strcmp`, `hash`,
`hasharray`, `save`/`restore`, `marks`, `with` (`@`, `/regex/`, string),
`~`/`^`, `for k in a`, `foreach` (nested), recursion (`fib(15)`, `fact(10)`,
100-deep), five-argument calls, wrong argument counts, `print` formats
(`%d %s %f`, widths, too many arguments, unknown specifier), `newtok`,
`unset`, `Begin`/`End`, `. = .nxt`, and twelve evaluator diagnostics
(undefined variable, bad field, bad add/del, `assert 0`, …).

### Gates

One at a time, `-j1`, after `free -g` (logs in `/tmp/opencode/gate-*.log`):

| step | result |
|---|---|
| `zig build --release=safe -j1` | exit 0 |
| `zig build parse-check --release=safe -j1` | exit 0 |
| `zig build parse-test --release=safe -j1` | exit 0 |
| `zig build test-src --release=safe -j1 --summary all` | `9/9 steps; 240/240 tests` |
| `zig build test --release=safe -j1 --summary all` | `132/132 steps; 31/31 tests` |
| `zig build test-replay --release=safe -j1 --summary all` | `56/56 units identical` on `x86_64-linux-musl`, `x86_64-macos`, `aarch64-macos`, `x86_64-windows-gnu`.`19/19 steps` |
| `zig build apps --release=safe -j1 --summary all` | `74/74 steps` |
| Tiger Style gate (`--gate src web integrations tools main.zig`) | `funcs=2977 over_len=12 over_cols=47 low_assert=1273 uppercase=133 lines_over_cols=102 unvalidated=0` |

`test-replay` needs the retained intermediates (`intermediate/src`,
`intermediate/src_app`, `intermediate/rules`, `intermediate/targets/*`), which
are build products of the translation run and are not checked in. They were
copied from the pinned checkout at `5e2a28e0` because this worktree had never
run a full regeneration. No generated file was edited.

## 5. Defects found while porting

1. **`tok2txt` printed `'y'` for token 377.** The hand-written printer called
   libc `isprint`, which for a token number above 255 indexes outside the range
   C allows. The translated unit had lowered `isprint` to
   `(unsigned)(c - 32) < 95` and printed `377`. Once the evaluator used the
   hand-written printer, `- -5 ~5` differed from the C (found by the 170-case
   corpus with `-d`). Fixed in `src/parse/tree.zig` with `is_ascii_printable`,
   which is the translator's own predicate.
2. **`derive_string`'s scratch contract.** `rm_aname_el` passes a 512-byte
   for each worker buffer so an index in a removal loop does not leak. The port keeps
   that: below `SZ_STATS` the caller's buffer is written, otherwise a new string
   is allocated.
3. **`gets`'s unbounded growth.** The C allocates a fresh 512-byte buffer on
   every `gets` whose current string is shorter than 512 characters, which is
   every call. The shipped `sieve1` waits for its channel by retrying `gets`,
   so the C only survives because it spins slowly. The faster evaluator hit the
   1 GB heap cap under the harness's single-CPU pinning and `zig build test`
   failed deterministically. `gets` now reads into a stack buffer and stores a
   string of the line's length. The variable ends up with the same bytes and the
   same 511-character truncation, and the retry loop no longer allocates 512
   bytes for each attempt.
4. **`convert_list2set` assigns the token number `STOP`** (275), not the value
   type `STP`, when its arguments are wrong. That is a C bug with an observable
   consequence (`eval_prog`'s tail then treats the value as live), so it is
   reproduced, not fixed.
5. **`c_assert`.** Content-driven C `assert`s now call `__assert_fail` with the
   grammar's file/line and the C function's name, so a program that trips one
   aborts with `Assertion failed: <expression>` and SIGABRT as it did before
   (`numeric-regex-type-error` checks exactly that). The `ix >= 0 && ix < Ncore`
   guards remain Zig assertions: they can only fail on a caller bug the ABI
   cannot produce.

## 6. Deviations and limits

1. **The two pre-existing corpus failures stay**: `hash("abc")` (the translated
   `hash` starts from the same constant but the C build's `ulong` path differs)
   and `print .5` (prints a heap address). Both fail identically on the
   pre-change binary.
2. **`-d` on `gsub(1, 2, 3)`**: our run prints one extra `'{'` in the token
   trace. The pre-change binary prints it too (checked against
   `/home/a/research/zibra/zig-out/bin/zibra` at `5e2a28e0`), so it is a
   pre-existing parser-side trace difference, not a regression.
3. **`__assert_fail` is musl's.** The message is
   `Assertion failed: <expr> (cobra_prog.y: <function>: <line>)`. The C build,
   being a glibc binary, prints `prog: cobra_prog.y:line: <prototype>: Assertion
   '<expr>' failed.` The translated unit was already a musl binary and printed
   musl's form, and the differential test matches on the musl text.
4. **The C function prototype** in the assert message is replaced by the bare
   function name. Only the `Assertion failed: <expression>` part is compared by
   the suite.
5. **`gets` allocation size** (defect 3): the variable's buffer is the line
   length instead of 512 bytes. Nothing reads the capacity. The heap's
   accounting differs.
6. **Order of the Bison removals** is fixed in the tool (functions before
   tables). A change in the generator's ordering would fail the build rather
   than produce a half-patched unit.
7. **Windows and macOS native builds** still compile the whole engine from
   `src/build/platforms.zig`. Only the Linux/musl link and the four replay
   targets were exercised here.

## 7. Cost

`callgrind`, same machine, `ReleaseSafe`. Baseline is
`/home/a/research/zibra/zig-out/bin/zibra` built at `5e2a28e0`.

| corpus | Ir before | Ir after | change |
|---|---:|---:|---:|
| w800 whole program (`-n -solo -f`) | 97,527,596 | 88,759,717 | **−9.0 %** |
| w800 `exec_prog` (`--toggle-collect=exec_prog`) | 32,390,780 | 23,625,129 | **−27.0 %** |
| w800 `prep_prog` (`--toggle-collect=prep_prog`) | 52,122,572 | 52,122,572 | 0 |
| `fib(20)` inline program | 228,172,326 | 105,261,509 | **−53.9 %** |
| `factorial` rule over `cobra_sym.c` | 3,644,943 | 3,554,810 | −2.5 % |
| `trygsub` rule over `cobra_sym.c` | 3,405,921 | 3,400,399 | −0.2 % |

`prep_prog` is identical because this stream did not touch the parser or the
prepare passes.`exec_prog` is 27 % cheaper on the evaluation-heavy corpus and
54 % cheaper on the call-heavy one. The first measurement of the port was
407.6 M Ir on w800: `set_actuals` was keeping its pair stack in a local array of
`2 * tree_depth_max` frames, and a safe build fills `undefined` with `0xAA`, so
each of the 800 calls memset 2 MB. The stack is now thread-local and re-entrant
(`walk.zig`) and the descent needs no storage at all.

Binary size: 8,230,488 → 7,944,976 bytes (−285,512, −3.5 %): the Bison tables
and the parser half's dead actions are gone.

## 8. What remains

* The translated unit still defines the option globals and the libc/math
  scaffolding. Those belong to the generated prelude, not to `cobra_prog.c`.
* Four modules are still above the 400-line target: `assign.zig` (775: the four
  left-hand shapes of `=`, `get_field`, `do_dot`, `dot_chain`), `arith.zig`
  (659: the operators and the four hashes/cumulative helpers), `print.zig`
  (530) and `strings.zig` (487). Each is one concept but several C functions.  splitting them along those functions is mechanical and does not change
  behavior.
* `sieve1` remains timing-sensitive: with `gets` no longer leaking it passes
  under single-CPU pinning, but its workers retry `open`/`gets` until their
  upstream closes, so its wall time still depends on scheduling (0.5–0.9 s
  pinned here, against 0.18 s for the pre-change binary and 0.12 s for the C).
