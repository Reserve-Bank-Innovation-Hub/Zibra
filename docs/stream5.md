# Stream 5 — hand-written constraint expression evaluator

This stream replaces the translated `cobra_eval.c` unit (`reference/generated/src/cobra_eval.zig`,
2,251 lines of C before translation) with hand-written Zig under `src/eval/`.
The pinned C source and the generated unit are unchanged: the C build stays the
independent comparison reference and the generated file remains the replay
oracle.

Everything below was run in the worktree at
`/home/a/.local/share/opencode/worktree/544560/rw5-eval` with Zig 0.17.1. No
change is committed. No claim of full parity follows from the sampled tests
below; the sections state exactly what was executed.

## Module map

| file | lines | replaces |
|---|---:|---|
| `src/eval/value.zig` | 194 | ABI aliases, token/field numbers, C externs, `field_type`, `lookup`, `dot_derive`, token allocation |
| `src/eval/lexer.zig` | 233 | `eval_lex`, `isregexp`, `yyerror`; `iscan`, `last_tok`, `yychar`, `yylval`, `yynerrs` |
| `src/eval/command.zig` | 322 | the `cobra_eval.y` grammar (LALR tables replaced by a shunting-yard), `yyparse`, `prep_eval`, `do_eval`; `parse_error`, `e_tree` |
| `src/eval/evaluate.zig` | 375 | `evaluate`, now an explicit frame machine instead of recursion |
| `src/eval/operator.zig` | 353 | `field_cmp` (with `numeric_cmp`), `dot_match`, `bound_reference`, `do_bound` |
| `src/eval_entry.zig` | 40 | module root: imports the units and forces the exports into the link |

The plan named four modules; the lexer got a file of its own because the
lexer and the parser are two programs meeting at a token stream, and one
`command.zig` would have exceeded the 400-line module limit. Every file is
below 400 lines.

Imports: `command` → `evaluate`, `lexer`, `value`; `evaluate` → `operator`,
`value`; `operator` → `value`; `value` → `zibra_pattern` (the shared ABI
records). No cycles, no recursion, no `goto`.

## C to Zig mapping

| C (`cobra_eval.c` / `cobra_eval.y`) | Zig |
|---|---|
| `eval_lex` | `lexer.eval_lex` plus `isregexp`, `expect_pair`, `single_char_name`, `quoted_name`, `number`, `name`, `at`, `is_space`/`is_digit`/`is_alpha` |
| `yyerror` | `lexer.yyerror` (the caller keeps C's `parse_error++`) |
| Bison tables + `yyparse` | `command.yyparse`: `operand`/`binary` states, `precedence`, `reduce_one`, `reduce_for`, `close_paren`, `finish` |
| grammar actions `$2->lft/$2->rgt` | the lexer's own `Lextok` becomes the operator node; `reduce_one` attaches children |
| `. NAME` / `: NAME` / `SIZE NR` / `SIZE ( NR )` | `dotted_operand`, `bound_operand`, `size_operand` |
| `REGEX` action (`set_regex($1->s+1)`) | `operand` on a `REGEX` token |
| `prep_eval`, `do_eval` | `command.prep_eval`, `command.do_eval` |
| `evaluate` (recursive) | `evaluate.evaluate`: `Stack`/`Frame` machine in `Phase` order, `enter`/`finish_*` |
| `field_cmp`, `numeric_cmp` macro | `operator.field_cmp`, `identity_cmp`, `numeric_cmp`, `compare_values` |
| `dot_match` | `operator.dot_match` = `resolve_sides` + `text_match` |
| `dot_derive`, `lookup`, `field_type` | `value.dot_derive`, `value.lookup`, `value.field_type` |
| `bound_reference`, `do_bound`, `is_bound`, `binop` | `operator.bound_reference`, `operator.do_bound`, `evaluate.is_bound`, `finish_binary` |
| `tokenname` (used only by the disabled `if (0)` debug print) | dropped; it was not an exported symbol |
| `#if 0 dt` | dropped |
| file statics `iscan`, `last_tok`, `parse_error`, `e_tree` | module variables in `lexer.zig` / `command.zig` |

The token numbers are Bison's (`SIZE` 258 … `UMIN` 271), the field numbers are
the `enum` from the grammar, and `Lextok`/`Prim` are the shared records from
`src/pattern/abi.zig`, read through the `zibra_pattern` module so the file is
not compiled into two modules.

## Exported symbols

`main.zig` now imports the named module `zibra_eval` instead of
`reference/generated/src/cobra_eval.zig`. `build.zig` creates the module,
attaches `zibra_pattern`, and adds it to both the executable and the
thread-trace target.

Symbol comparison, generated object vs the new unit:

```
$ nm -g --defined-only -S /tmp/opencode/s5/gen_eval.o | sort -k4
0000000000000000 0000000000000033 T do_eval
0000000000000040 0000000000000847 T evaluate
0000000000056c20 0000000000000042 T prep_eval
0000000000000014 0000000000000004 B yychar
0000000000000018 0000000000000008 B yylval
0000000000000020 0000000000000004 B yynerrs
0000000000056c70 000000000000278a T yyparse

$ nm -g --defined-only -S /tmp/opencode/s5/ours_final.o | grep -E ' (do_eval|evaluate|prep_eval|yychar|yylval|yynerrs|yyparse)$'
000000000019b890 00000000000000ec T do_eval
0000000000000000 0000000000000962 T evaluate
00000000001ae090 0000000000000066 T prep_eval
0000000000002bc0 0000000000000004 B yychar
0000000000002b80 0000000000000008 B yylval
0000000000002b90 0000000000000004 B yynerrs
00000000001ae190 0000000000000484 T yyparse
```

The set is identical: the same seven names, the same T/B bindings, and the
same data sizes (`yychar` 4, `yylval` 8, `yynerrs` 4). Code sizes differ
(ours are smaller); code size is not part of the symbol contract. The object
was built with `zig build-obj -lc --dep zibra_pattern -Mroot=src/eval_entry.zig
-Mzibra_pattern=src/pattern_entry.zig`; because that command compiles the whole
module graph into one object, the symbol sets were differenced against a
pattern-only object:

```
$ comm -23 ours.syms pattern.syms
do_eval
evaluate
prep_eval
yychar
yylval
yynerrs
yyparse
$ comm -13 ours.syms pattern.syms      # (empty)
```

So the new sources add exactly the seven expected globals and nothing else.
The installed executable defines each of them once:

```
$ nm -g --defined-only zig-out/bin/zibra | grep -cE ' (do_eval|evaluate|prep_eval|yyparse)$'
4
$ nm -g --defined-only zig-out/bin/zibra | grep -E ' (eval_lex|field_cmp|dot_match|bound_reference|do_bound|tokenname)$'
(no output)
```

## Gates

| command | status |
|---|---|
| `zig build --release=safe -j1` | exit 0, no output |
| `zig build test-src --release=safe -j1` | exit 0, no output (213/213; see the note below) |
| `zig build test --release=safe -j1` | exit 1, one failed step: pre-existing `test-replay` `FileNotFound` |
| `zig build test-replay --release=safe -j1` | exit 1, same pre-existing `FileNotFound` |
| `zig build apps --release=safe -j1` | exit 0, no output |
| `zig fmt --check src/eval src/eval_entry.zig build.zig main.zig` | exit 0 |
| `zig run … tools/tiger_style_scan.zig -- --gate src/eval src/eval_entry.zig` | exit 0 |

`zig build test` reported:

```
Build Summary: 119/126 steps succeeded (1 failed); 31/31 tests passed
```

One `zig build test-src` run, made while `zig build` was rewriting
`zig-out/bin/zibra`, reported three MCP tests that spawn the engine failing
"without output" (210/213); two later runs, including the final one, passed
213/213 with exit 0. None of the failing tests touches the evaluator sources.

The single failure in `zig build test` is the replay preparation, not this
stream. `zig build test-replay` on the final tree reproduces it directly:

```
error: FileNotFound
failed command: cd . && ZIBRA_ZIG=/usr/bin/zig /usr/bin/zig run -O ReleaseSafe tools/replay.zig --global-cache-dir deps/cache14 -- x86_64-linux-musl --prepare
```

The replay tool reads generated build state that this worktree does not have:
`intermediate/src_app/*` and `intermediate/rules/version5/parallel_sort/*`
(and the same units under `reference/generated/`) are absent. The same failure
was present before this stream; it is not caused by, and cannot be fixed by,
the evaluator sources. No other step failed.

Style scan of the new unit:

```
SUMMARY	funcs=61	over_len=0	over_cols=0	low_assert=29	uppercase=0	lines_over_cols=0	unvalidated=0
```

Full-tree summary in `zig build test`: `funcs=1968 over_len=11 over_cols=45
low_assert=790 uppercase=133 lines_over_cols=97 unvalidated=0`. Against the
pre-stream baseline (`funcs=1907 over_len=11 over_cols=45 low_assert=761
uppercase=133 lines_over_cols=97 unvalidated=0`) the new files add 61 functions
and 29 low-assert functions, add no line-length or function-length violations,
and leave `unvalidated=0`.

## Behavioural validation

Reference: the C build of the pinned sources
(`.zig-cache/o/af9f8f9fb59ffa090138849830a81f04/cobra-reference`, built by
`add_references` with `-O2 -UNDEBUG`). Candidate: `zig-out/bin/zibra`.
Comparisons used identical input, `C_BASE=reference/upstream/rules`, and no
`-terse` filtering of the engine's own output. All of the following had **zero**
stdout, stderr and exit-status differences:

1. 65 `-f` scripts of the form `eval (<expression>);` covering: precedence and
   associativity, unary `-`/`!`, `size N`, `size(N)`, `size ( N )`,
   `size 3 4`, dotted fields, quoted strings with escapes, unterminated
   strings, `/regex/`, two regular expressions, invalid bytes (`& | = ~ ? @`),
   `{}[]` names, `"."`/`":"` forms, unbalanced parentheses, empty input,
   adjacent operands and trailing operators. This checked `yyerror` output,
   the caret column and the `<char>` value, e.g. `eval (1 2)`:
   ```
   expr: syntax error
   (1 2 )
       ^
   <32>
   ```
2. 30 interactive command lines `m @ident; w (<expr>); l|p` on
   `reference/upstream/src/cobra_sym.c`, evaluating 147 marked tokens per
   filter: numeric and string fields, `+ - * / %`, unary minus and `!`,
   `&&`/`||`, `size`, regular expressions, `:`-free comparisons,
   `division by zero`, `modulo by zero`, unknown symbols.
3. 18 `pe … @1 (…:x…)` cases exercising bound variables (`:x`, `:x.len`,
   `:x.curly`, `:x.txt`, `:x.fnm`), bound-to-field comparisons in `te_call`
   mode, bound regex comparisons and an invalid bound field.
4. Three shipped rule scripts (`rules/version5/idents.cobra`,
   `count.cobra`, `longest_identifier.cobra`) run with `-f` over
   `cobra_sym.c`: identical output.
5. The callgrind corpus below.

These corpora were run from `/tmp`; they are not yet part of
`src/testing/differential.zig`, because that harness has no stdin-piping path
for the interactive `w`/`m` command form. Wiring an eval-focused differential
test into the committed suite is the obvious follow-up (see Remaining work).

Why error positions agree: the grammar has no `error` rule, so the Bison
skeleton reports one syntax error and aborts. Every state in this grammar has
at least one shift action, so the offending token is always the lookahead when
the error is detected, and a one-token-lookahead parser reports at the same
`iscan`. The 65-case corpus is evidence for that argument, not a proof.

## Performance (callgrind, Ir)

Method: both binaries run the same interactive corpus on
`reference/upstream/src/cobra_sym.c`:

```
m @ident
w (.lnr > 5)      w (.lnr + 1 > 6)   w (.lnr * 2 >= 12)  w (- .lnr < -5)
w (!(.lnr == 5))  w (.lnr > 5 && .len > 1)  w (.lnr > 5 || .len > 2)
w (.txt == /^[a-z]/)  w (.txt != /zzz/)  w (.curly == 0)  w (size 3 > 2)
w (.lnr == .seq)  w (.fnm == .fnm)  eval (1+2*3)  eval (.lnr > 1)
eval (size 3)
l
```

`valgrind --tool=callgrind --quiet <bin> -n <file> < corpus` was run for the
generated unit (baseline binary built by temporarily restoring the generated
import in `main.zig`) and for the new unit. The corpus makes 1,054 + 3
`do_eval` calls and 16 `prep_eval` calls.

| metric | generated | hand-written | change |
|---|---:|---:|---:|
| `do_eval` inclusive + `prep_eval` inclusive | 571,998 | 547,004 | −4.4% |
| unit-attributed direct Ir (incl. unidentified lines) | 342,703 | 337,214 | −1.6% |
| whole-program Ir | 6,524,691 | 6,499,624 | −0.4% |

The first two designs were worse and were discarded: a two-stack work machine
with the stacks as safe-mode `undefined` locals cost 662k (the compiler
pattern-fills 160 KB of undefined stack per call); splitting leaves into
helper calls cost 684k. The kept design uses one frame stack in thread-local
storage, zero-filled once by the loader, one frame per pending operator, and
evaluates a node's value at entry when it is a leaf. Stdout and stderr of the
corpus are identical between the two binaries.

The measurement is one eval-heavy corpus, not a general performance claim; the
conclusion is the narrower one the stream required: on this corpus the unit is
not worse than the generated unit.

## Deviations and remaining work

* **Module count.** Five units instead of four; see the module map.
* **Arithmetic overflow.** `+ - *` and numeric literals wrap, matching the
  reference binary on x86_64. The generated unit traps on overflow in
  ReleaseSafe; the reference is the authority here.
* **`INT_MIN / -1`.** C leaves this pair undefined and x86 `idiv` raises
  SIGFPE; `@divTrunc` raises a Zig safety panic (SIGABRT). `INT_MIN % -1`
  reaches SIGFPE in both. A `#define`-level signal simulation was not added;
  this is a recorded gap, not a silent one.
* **Evaluator depth.** The evaluator holds 8192 frames (four times the 2048
  token maximum of a grammar line) in thread-local storage and aborts with
  `eval: expression too deep` beyond that, instead of growing the C stack
  without limit. The parser stacks are sized from `strlen(b_cmd) + 1` and are
  taken from `emalloc` per parse (as `Lextok` allocations already are), so no
  input-length limit is introduced.
* **`evaluate` is not reentrant on a thread.** No caller evaluates from inside
  an evaluation; the per-thread stack has an `in_use` flag that turns nesting
  into a caught invariant.
* **`set_regex` timing.** Called when the `REGEX` token is lexed. The Bison
  state after `REGEX` has only the one reduction, so it reduces immediately;
  the observable order relative to syntax errors is unchanged (confirmed by
  the two-regex cases).
* **`prep_eval`/`do_eval` quirks preserved.** `yyparse` returns 1 for success
  and for failure, `prep_eval` returns the (possibly stale) `e_tree` either
  way, and `do_eval` returns 0 when `parse_error` is set.
* **Dotted bound names.** `dot_match` still truncates `:x.field` at the dot
  and does not restore it; `bound_reference` restores it. Both are reference
  behaviour, not leaks of the port.
* **`assert(ix < Ncore)`.** Kept on `evaluate`/`do_eval` as the generated unit
  had it; the C had no such assertion.
* **Windows native wiring.** `src/build/platforms.zig` still lists
  `src/cobra_eval` for the `test-native-windows` artifact; that path was not
  run here and still builds the generated unit. Switching it to the new module
  is a follow-up.
* **Replay input.** `zig build test-replay` (and one step of `zig build test`)
  fails with `FileNotFound` because this worktree lacks the generated
  `intermediate/` inputs for `src_app/` and `rules/version5/parallel_sort/`.
  This predates the stream and is untouched.
* **Committed eval tests.** The differential corpora above are ad hoc. Adding
  an eval-focused test needs stdin support in `src/testing/differential.zig`.

## Keep or revert

**Keep.** On the evidence gathered here:

* the seven exported symbols are identical in name, binding and data size, and
  no other global is added;
* every differential corpus above produced byte-identical stdout/stderr and
  the same exit status;
* the unit's instruction count on the eval-heavy callgrind corpus is 4.4%
  lower (inclusive through the entry points) and the whole program is 0.4%
  lower (25,067 instructions);
* `zig build`, `zig build test-src`, `zig build apps`, `zig fmt --check` and the
  Tiger Style gate pass; `zig build test` passes 31/31 differential tests and
  fails only on the pre-existing replay input gap;
* no source under `reference/` and no file under `docs/evidence/` was changed.

The caveats above are the limits of that conclusion: sampled behaviour, not
proof of full parity; one performance corpus; the `INT_MIN / -1` signal
difference; and the Windows-native wiring still pointing at the generated unit.
