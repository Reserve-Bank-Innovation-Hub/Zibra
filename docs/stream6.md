# Stream 6 — Thompson-NFA regex engine (`cobra_te.c`)

Status: **hand-written port complete and wired as `zibra_te`; keep.**
This stream replaces the translated unit `reference/generated/src/cobra_te.zig`
with hand-written Zig under `src/te/`. The generated file is untouched and is
still used by the pinned cross-build target trees; the native executable, the
thread-trace target and the focused test steps link the hand-written module.

The claims below are limited to what was measured. The differential suite is
sampled, replay is sampled, and the style numbers are a mechanical scan; none of
them proves full parity.

## 1. What replaced what

| Path | Lines | Role |
|---|---:|---|
| `src/te_entry.zig` | 60 | Module root; imports every unit below and forces them into the link. |
| `src/te_try.zig` | 12 | Standalone compile probe for the module. |
| `src/te/abi.zig` | 377 | C ABI: extern globals, engine callbacks, libc seams, helpers. |
| `src/te/records.zig` | 186 | `ThreadLocal`, `State`, `Trans`, `NdStack`, `List`, … plus size checks. |
| `src/te/errors.zig` | 32 | `te_error` and `fatal`. |
| `src/te/ranges.zig` | 58 | `[ … ]` range sets (`range`, `new_range`). |
| `src/te/regex.zig` | 67 | `regexec` wrapper for `/…/` patterns. |
| `src/te/regapi.zig` | 56 | `te_regstart`/`te_regstop` compiled-regex cache. |
| `src/te/syntax.zig` | 300 | Shunting-yard: pattern text to reverse-polish nodes and the construction stack. |
| `src/te/automaton.zig` | 373 | Graph passes: `clear_visit`, `loop_back`, prep, clone. |
| `src/te/construct.zig` | 317 | Reset, constraints, `thompson`, `mk_fsa`. |
| `src/te/dot.zig` | 103 | Graphviz dump (`show_fsm`, `show_state`, `show_transition`). |
| `src/te/state.zig` | 375 | States, transitions, active sets, snapshots. |
| `src/te/bindings.zig` | 153 | `get_store`, `saveas`, `recall`. |
| `src/te/primitives.zig` | 171 | Brace/bracket stack, primitive marks, snapshots. |
| `src/te/moves.zig` | 387 | Per-transition moves (epsilon, recall, range, `or`, single, finish). |
| `src/te/search.zig` | 175 | `pe_search`, `pe_search_range`, `pe_search_run`. |
| `src/te/constraints.zig` | 175 | Position constraints (`<n>`), escapes, `<…>` positions. |
| `src/te/sets.zig` | 347 | Set operations (`union`, `difference`, interval sets, slice). |
| `src/te/patterns.zig` | 225 | Named-set display, `modify_match`, `preserve_matches`, `tp_desc`. |
| `src/te/report.zig` | 263 | Match formatting helpers (`report_match`, `json_report`, …). |
| `src/te/matched.zig` | 176 | `pattern_matched` and `pattern_full` entry points. |
| `src/te/commands.zig` | 327 | `json_convert`, `undo_matches`, `patterns_create/json/list/rename/delete`. |
| `src/te/display.zig` | 156 | `dp_help`, `dp_filter`, `dp_named`, `dp_numbered`, `dp_all`. |
| `src/te/cobra.zig` | 369 | `cobra_te`, `check_pattern`, `run_build`, `run_search`, reporting. |

Every module is below 400 lines; the largest is `src/te/moves.zig` at 387.
There is no copy of the generated unit anywhere under `src/`. `docs/te_draft/`
was the staging area for the hand-written draft; its code has been moved,
rewritten and split into the modules above and the directory was deleted.

## 2. Wiring

`build.zig` creates `zibra_te` from `src/te_entry.zig`, imports
`zibra_pattern` into it (the ABI record types live there), imports it into
`zibra` and into the traced executable in `add_schedules`, and passes it to the
schedule wiring. `src/pattern_entry.zig` re-exports `pattern/abi.zig` so the
engine and the pattern units name the same records. `tools/instrument.zig`
copies `src/te/` and `src/te_entry.zig` into the generated trace tree, the same
way it copies `src/core`, `src/lang`, `src/mcp` and `src/stdx`. `main.zig` no
longer imports `reference/generated/src/cobra_te.zig`.

The pinned cross builds (`x86_64-macos`, `aarch64-macos`,
`x86_64-windows-gnu`) build from `reference/generated/targets/…`, exactly as
they do for the hand-written lexer and pattern units. They are not switched to
`src/te` in this stream.

## 3. Symbol gate

Both units were compiled to standalone objects and compared with
`nm -g --defined-only`. The candidate object also contains the 30 C symbols of
`zibra_pattern`, because a Zig module root pulls its imports in; those symbols
belong to the pattern units, not to this unit, so the gate subtracts the symbol
set of a standalone `src/pattern_entry.zig` object first.

```text
$ zig build-obj -OReleaseSafe --dep zibra_pattern \
    -Mroot=src/te_entry.zig -Mzibra_pattern=src/pattern_entry.zig \
    -femit-bin=te.o
$ zig build-obj -OReleaseSafe src/pattern_entry.zig -femit-bin=pattern.o
$ zig cc -c -O2 -std=c99 -DYY_NO_INPUT -UNDEBUG \
    -I reference/upstream/src reference/upstream/src/cobra_te.c -o original.o
$ nm -g --defined-only te.o      | awk '{print $3}' | sort > te.syms
$ nm -g --defined-only pattern.o | awk '{print $3}' | sort > pattern.syms
$ comm -23 te.syms pattern.syms > unit.syms
$ nm -g --defined-only original.o | awk '{print $3}' | sort > original.syms
$ wc -l unit.syms original.syms
20 unit.syms
20 original.syms
$ diff -u original.syms unit.syms
$ echo $?
0
```

The 20 symbols are identical to the original's:

```text
bound_prim        bound_text        clr_matches       cobra_te
constraints       cp_pset           dp_help           is_pset
json_convert      patterns_create   patterns_delete   patterns_display
patterns_json     patterns_list     patterns_rename   pe_help
setname           set_operation     thrl              undo_matches
```

## 4. Recursion removal

Nine C functions recurse. Each is replaced by an explicit frame stack or by
structured control flow, with the same visit order, because sequence numbers
and verbose output depend on it.

| C function | Port |
|---|---|
| `show_transition` + `show_state` | `dot.zig`: `show_state` walks a frame stack; `show_transition` skips epsilon chains with a loop. |
| `merge_constraint` + `check_constraints` | `construct.zig`: `MergeMachine` with `.merge`/`.check`/`.deliver` steps; `check` records which child is next and `&&` short-circuiting is preserved. |
| `clear_visit` | `automaton.zig`: explicit node stack. |
| `loop_back` | `automaton.zig`: frame stack with stages, plus the iterative `loop_back_tail`. |
| `prep_transitions` | `automaton.zig`: frame stack (left child, then right child, then the epsilon edge). |
| `prep_initial` | `automaton.zig`: frame stack with the `idone` counter. |
| `clone_nd_stack` | `automaton.zig`: `CloneMachine` over `.nd`/`.node` frames with two result registers. |
| `patterns_reversed` | `patterns.zig`: reverse the links, print, reverse back. |
| `reverse_delete` | `patterns.zig`: list walk. |

A scan of every function body in the unit (using the scanner's line ranges for
the bodies) found no self-call and no call cycle. No `goto` exists in the Zig,
by construction.

## 5. Tiger Style measurement

Scanned with the repository's scanner over the unit only:

```text
$ zig run --global-cache-dir deps/cache14 tools/tiger_style_scan.zig -- \
    --gate src/te src/te_entry.zig src/te_try.zig
SUMMARY funcs=188 over_len=0 over_cols=0 low_assert=117 uppercase=0 lines_over_cols=0 unvalidated=0
```

* every function is at most 70 lines (the limit counted physical lines);
* no line exceeds 100 columns;
* every public function with parameters validates at least one input;
* `low_assert=117` is reported honestly: those functions have fewer than the
  two assertions Tiger Style prefers, mostly one-line accessors and printers.
  None of them is unvalidated.

The whole-repository gate still exits 1, but for three pre-existing functions
that this stream does not touch (`src/core/core_tests.zig`,
`src/lang/engine_map.zig`, `src/lex_entry.zig`). The base commit
`09398694` shows the same three and the same failure.

## 6. Differential suite and replay

Focused steps:

```text
$ zig build test-modes       EXIT=0
$ zig build test-numeric     EXIT=0
$ zig build test-extensions  EXIT=0
$ zig build test-boundaries  EXIT=1   (4 pre-existing SEGV-parity cases, see §8)
```

Full suite on this stream:

```text
$ zig build test
Build Summary: 122/125 steps succeeded (2 failed); 29/31 tests passed (2 failed)
error: 'differential.test.random generator executes under the same fixed clock' failed:
error: 'differential.test.boundary interpreter strings arrays recursion loops and diagnostics' failed:
   case boundary-split-type-error: TestUnexpectedResult
   case boundary-split-separator-error: TestUnexpectedResult
   case boundary-gsub-empty-error: TestUnexpectedResult
   case boundary-gsub-replacement-error: TestUnexpectedResult
```

Both failing tests fail identically at the base commit `09398694`, built and
run in a separate worktree for this comparison:

```text
$ (base worktree) zig build test
+- run test 28 pass, 2 fail (30 total)
error: 'differential.test.random generator executes under the same fixed clock' failed:
       DIFFERENCE rand-fixed-0-1-1: original=exited with code 2, translated=exited with code 1
       DIFFERENCE rand-fixed-1700000000-128-97: original=exited with code 3, translated=exited with code 128
error: 'differential.test.boundary interpreter strings arrays recursion loops and diagnostics' failed:
       DIFFERENCE boundary-split-type-error: original=terminated with signal SEGV, translated=exited with code 0
       DIFFERENCE boundary-split-separator-error: original=terminated with signal SEGV, translated=exited with code 0
       DIFFERENCE boundary-gsub-empty-error: original=terminated with signal SEGV, translated=exited with code 0
       DIFFERENCE boundary-gsub-replacement-error: original=terminated with signal SEGV, translated=exited with code 0
```

The two failed *steps* are that test run and the whole-repository style gate,
which also fails at base on three functions outside this unit.

Replay is unchanged because no generated file was touched:

```text
$ zig build test-replay
All 2 tests passed.
replay x86_64-linux-musl: 56/56 units identical
replay x86_64-macos: 56/56 units identical
replay aarch64-macos: 56/56 units identical
replay x86_64-windows-gnu: 56/56 units identical
```

The differential cases that exercise this engine cover: literal and pattern
match (`-pe`, `-e`, `-pattern`), non-match (`-pe missing`, `-tgrep` misses),
sets and `dp`, JSON and gui paths, case folding, `-recursive`, `EOF`/`EOL`,
streaming, terse/quiet/scrub, and the extension tests. A manual verbose run with
position constraints and bindings was also compared byte for byte against the C
reference:

```text
$ cobra -n -v -pe 'x:@ident .* :x <1> @1 (.lnr == :x.lnr)' c.c
$ zibra  -n -v -pe 'x:@ident .* :x <1> @1 (.lnr == :x.lnr)' c.c
   diff shows only the printed heap addresses (they differ between any two
   processes); every other line and the exit status are identical
```

## 7. Ir

`valgrind --tool=callgrind`, same working directory, same relative corpus path
(`reference/upstream/src/cobra_lib.c`), same flags (`-n -pe 'int'`), two runs per
binary, identical totals each time. Baseline is the base commit `09398694` with
the generated unit; the C column is the pinned C reference built from
`reference/upstream/src/cobra_te.c`.

| binary | Ir | Δ vs baseline |
|---|---:|---:|
| C reference (`-O2`) | 261,466,702 | — |
| baseline `09398694` (generated `cobra_te.zig`) | 1,845,667,199 | — |
| this stream (hand-written `src/te`) | 1,430,650,382 | **−415,016,817 (−22.5 %)** |

The three runs print byte-identical stdout (`cmp` of the captures). Inside the
unit the drop is much larger: the frames attributed to the generated unit sum to
464,122,585 Ir, and the frames of `src/te` sum to 39,733,631 Ir. The rest of
the binary dominates both totals, and the hand-written unit is still far from
the optimized C because the surrounding translated engine is unchanged.

## 8. Deviations and limits

* **Fixed frame stacks.** The explicit stacks are `[4096]` (graph walks) and
  `[8192]` (`merge_constraint`), with an assertion on overflow.
  The C would recurse until the process stack runs out; a pattern deeper than
  these limits aborts in the port instead. No test or replay input reaches
  them.
* **`merge_constraint` shape.** The C's mutual recursion is a three-state
  machine. The C's `check_constraints` merges a node's children with
  `merge(left) && merge(right)`, so the machine records stage 0 (single child),
  1 (left pending) and 2 (right pending) and stops scheduling the right branch
  when the left returned 0. The three printed messages are byte-identical to
  the C's (`error: undefined constraint …`, `warning: state … has no node
  associated with it`, `lft: %d, rgt: %d -- to: %d`).
* **Allocation behaviour.** The port keeps the C's pools and lazy allocation
  (`emalloc`, `alloc_obj`, free lists). It does not satisfy Tiger Style's "no
  allocation after initialization"; that is a property of the original engine
  and changing it would change the allocation/sequence behaviour the tests
  observe.
* **Pre-existing test failures.** The same failures happen at the base commit:
  * `random generator executes under the same fixed clock` — 30 `rand-fixed`
    exit-code differences, identical at base.
  * `boundary interpreter …` — `split-type-error`,
    `split-separator-error`, `gsub-empty-error` and `gsub-replacement-error`.
    The C reference segfaults in `print_args` (its optimized `fprintf("%s", x)`
    becomes `fputs`, which dereferences the null result), while the translated
    binary prints `(null)` and exits 0. This path is in `cobra_prog.c`, not in
    `cobra_te.c`. The committed evidence files under `docs/evidence/` claimed a
    translated SEGV; building the base commit and running the same cases shows
    the same `(null)`/exit-0 result as this stream, so that recorded claim was
    stale, and `zig build test-boundaries` fails identically at base.
* **Verbose pointer values.** Verbose output that prints heap addresses differs
  between any two processes, including two runs of the same binary; the
  differential suite does not compare verbose output.
* **Cross builds.** The pinned target trees still compile the generated
  `cobra_te.zig`; switching them to `src/te` would require regenerating the
  target trees and is out of scope for this stream, exactly as it was for the
  lexer.

## 9. Recommendation

Keep the port. It removes the last mechanical copy of `cobra_te.c` from the
native link, passes every regression check the base commit passes, cuts the
unit's own instruction count by more than 90 % on the measured search workload,
and meets the module, line, column, validation and recursion rules for the
unit. The remaining failures are pre-existing, reproducible at base, and
outside this unit.
