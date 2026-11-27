# Stream 8 — the JSON output unit, hand-written

`cobra_json.c` is replaced by hand-written Zig modules under `src/output/`,
behind the same exported C symbols. The unit is a named module `zibra_output`
(root `src/output_entry.zig`) attached to the executable and to the diagnostic
thread-trace target; `main.zig` imports `zibra_output` instead of
`reference/generated/src/cobra_json.zig`.

All work was done in the worktree
`/home/a/.local/share/opencode/worktree/544560/rw8-output` at base commit
`09398694`. Nothing was committed. `reference/**`, `deps/**` and
`docs/evidence/rewrite-plan-v2.md` are untouched.

## 1. Module map

| file | lines | concept |
|---|---:|---|
| `src/output_entry.zig` | 35 | module root; re-exports the output modules and references their exports |
| `src/output/engine.zig` | 103 | C ABI records, the `FILE` stand-in, libc externs and the token accessor |
| `src/output/state.zig` | 54 | the exported JSON flags, buffers and globals |
| `src/output/escape.zig` | 102 | `cleaned_up`, `cobra_export`, `check_bvar` |
| `src/output/bounds.zig` | 67 | `put_bound`, `clear_bounds`, `get_bound` |
| `src/output/sets.zig` | 145 | `findset`, `setexists`, `new_named_set`, `del_pattern` |
| `src/output/records.zig` | 129 | `json_add`, `json_add2`, the `isspace` helper |
| `src/output/import.zig` | 293 | `json_import` and its field parsers |
| `src/output/report.zig` | 267 | `json_match`, `do_markups`, `json` |
| `src/output/text.zig` | 135 | `marker`, `scrub_header`, `scrub_line`, `json_line`, `show_line` |

The split into `records.zig` and `import.zig` keeps both files under 400 lines
and separates record emission from record reading. The 405-line single file
from the first draft was split at the `json_import` boundary; `records.zig`
exports `json_add` and `json_add2` for `import.zig` to call.

## 2. C → Zig mapping

The C file has 17 functions. Twelve are exported; five are `static` and stay
private to the unit.

| C function | Zig module | Exported? |
|---|---|---|
| `cleaned_up` | `escape.zig` | static |
| `check_bvar` | `escape.zig` | static |
| `cobra_export` | `escape.zig` | static |
| `put_bound` | `bounds.zig` | yes |
| `clear_bounds` | `bounds.zig` | yes |
| `get_bound` | `bounds.zig` | yes |
| `findset` | `sets.zig` | yes |
| `setexists` | `sets.zig` | yes |
| `new_named_set` | `sets.zig` | yes |
| `del_pattern` | `sets.zig` | yes |
| `json_add` | `records.zig` | static |
| `json_add2` | `records.zig` | static |
| `json_import` | `import.zig` | yes |
| `json_match` | `report.zig` | yes |
| `do_markups` | `report.zig` | yes |
| `json` | `report.zig` | yes |
| `show_line` | `text.zig` | yes |

The C globals are reproduced in `state.zig`: `bvars`, `cobra_texpr`,
`json_format`, `json_msg`, `json_plus`, `matches`, `namedset`, `nr_json`,
`old_matches`, `p_matched`, `scrub_caption`, `stream`, `unnumbered`, `glob_te`.
The `FILE` stand-in and the libc externs are in `engine.zig`. The ABI records
(`Files`, `Prim`, `Bound`, `Match`, `Named`) are re-exported from
`src/pattern/abi.zig`; the one new record is `Files`, added there because the
importer needs it and the pattern units do not.

## 3. Symbol comparison

The generated unit and the rewritten unit were compiled to objects and their
global defined symbols compared:

```
$ zig build-obj -OReleaseSafe -femit-bin=/tmp/opencode/rw8/sym3/gen.o \
    reference/generated/src/cobra_json.zig -lc
$ printf 'pub const abi = @import("abi.zig");\n' > src/pattern/abi_export.zig
$ zig build-obj -OReleaseSafe -femit-bin=/tmp/opencode/rw8/sym3/new.o \
    --dep zibra_pattern -Mroot=src/output_entry.zig \
    -Mzibra_pattern=src/pattern/abi_export.zig -lc
$ rm -f src/pattern/abi_export.zig
$ nm -g --defined-only /tmp/opencode/rw8/sym3/gen.o | awk '{print $2, $3}' | sort > gen.names
$ nm -g --defined-only /tmp/opencode/rw8/sym3/new.o | awk '{print $2, $3}' | sort > new.names
$ diff gen.names new.names
SYM_DIFF_EXIT=0
```

Both tables have 26 entries and are identical:

```
B bvars
B cobra_texpr
B json_format
B json_msg
B json_plus
B matches
B namedset
B nr_json
B old_matches
B p_matched
B stream
B unnumbered
D glob_te
D scrub_caption
T clear_bounds
T del_pattern
T do_markups
T findset
T get_bound
T json
T json_import
T json_match
T new_named_set
T put_bound
T setexists
T show_line
```

The object sizes differ (`gen.o` 4,566,344 bytes; `new.o` 4,477,704 bytes);
the symbol table does not. The rewritten object is smaller because it no longer
contains the generated unit's inlined libc helpers.

## 4. Gates

All `zig build` commands were run from the worktree root with
`--release=safe -j1`; the object builds in section 3 used `-OReleaseSafe`.
Every gate exited 0.

### 4.1 Build

```
$ zig build --release=safe -j1 --summary all
Build Summary: 3/3 steps succeeded
install success
+- install zibra cached
   +- compile exe zibra safe x86_64-linux-musl cached 18ms MaxRSS:51M
GATE1_EXIT=0
```

### 4.2 Source tests

```
$ zig build test-src --release=safe -j1 --summary all
Build Summary: 3/3 steps succeeded; 213/213 tests passed
GATE2_EXIT=0
```

### 4.3 Differential and style gate

```
$ zig build test --release=safe -j1 --summary all
Build Summary: 125/125 steps succeeded; 31/31 tests passed
SUMMARY	funcs=1893	over_len=11	over_cols=45	low_assert=761	uppercase=133	lines_over_cols=97	unvalidated=0
GATE3_EXIT=0
```

The style scan's `unvalidated=0` is the gate's condition. The other counters
are pre-existing repo-wide findings in files this stream does not touch. The
three pre-existing unvalidated functions that made the base commit fail this
gate were fixed with master's minimal asserts:

- `src/lang/engine_map.zig` `index_of`: `assert(name.len > 0);`
- `src/lex_entry.zig` `install`: `assert(profile.table_count <= profile.tables.len);`
- `src/lex_entry.zig` `resolve_with`: `assert(@intFromPtr(resolver) != 0);`

### 4.4 Replay

```
$ zig build test-replay --release=safe -j1 --summary all
Build Summary: 19/19 steps succeeded
replay x86_64-linux-musl: 56/56 units identical
replay x86_64-macos: 56/56 units identical
replay aarch64-macos: 56/56 units identical
replay x86_64-windows-gnu: 56/56 units identical
GATE4_EXIT=0
```

### 4.5 Web UI

```
$ zig build test-web --release=safe -j1 --summary all
Build Summary: 6/6 steps succeeded
ℹ tests 17
ℹ pass 17
ℹ fail 0
GATE5_EXIT=0
```

### 4.6 Editor integration

```
$ zig build test-editors --release=safe -j1 --summary all
Build Summary: 3/3 steps succeeded
test-editors success
GATE6_EXIT=0
```

### 4.7 Auxiliary applications

```
$ zig build apps --release=safe -j1 --summary all
Build Summary: 74/74 steps succeeded
apps success
GATE7_EXIT=0
```

### 4.8 Distribution

```
$ zig build distribution --release=safe -j1 --summary all
Build Summary: 124/124 steps succeeded
distribution success
GATE8_EXIT=0
```

### 4.9 Editor packages

```
$ zig build editors --release=safe -j1 --summary all
Build Summary: 6/6 steps succeeded
editors success
GATE9_EXIT=0
```

### 4.10 Formatting

```
$ zig fmt --check src/output src/output_entry.zig build.zig main.zig \
    src/lex_entry.zig src/lang/engine_map.zig
GATE10_EXIT=0
```

### 4.11 Tiger Style scan

```
$ zig run tools/tiger_style_scan.zig -- src/output/*.zig src/output_entry.zig
path	function	start	end	lines	asserts	max_cols
src/output/engine.zig	c_text	99	103	5	2	62
src/output/escape.zig	cleaned_up	24	40	17	3	67
src/output/escape.zig	cobra_export	49	71	23	3	84
src/output/escape.zig	check_bvar	79	102	24	3	95
src/output/import.zig	handle_type	38	64	27	2	97
src/output/import.zig	handle_message	67	81	15	2	69
src/output/import.zig	handle_source	85	99	15	2	69
src/output/import.zig	handle_file	102	128	27	2	85
src/output/import.zig	handle_line	131	156	26	2	70
src/output/import.zig	handle_cobra	159	213	55	2	88
src/output/import.zig	run_pass	216	228	13	2	79
src/output/records.zig	isspace	28	32	5	2	73
src/output/records.zig	json_add	39	89	51	3	82
src/output/records.zig	json_add2	92	129	38	3	82
src/output/text.zig	marker	24	28	5	2	66
src/output/text.zig	scrub_header	31	36	6	2	97
src/output/text.zig	scrub_line	39	58	20	2	75
src/output/text.zig	json_line	62	83	22	2	54
SUMMARY	funcs=20	over_len=0	over_cols=0	low_assert=0	uppercase=0	lines_over_cols=0	unvalidated=0
GATE11_EXIT=0
```

The scan skips `pub export` declarations by design (it treats them as the C
seam), so the twelve exported functions are not in this table. They were
checked separately with the same scanner after rewriting `pub export fn` to
`pub fn` in a copy of the tree:

```
SUMMARY	funcs=32	over_len=0	over_cols=0	low_assert=3	uppercase=0	lines_over_cols=0	unvalidated=0
```

All 32 functions are at or under 70 lines and 100 columns. Three exported
functions (`json_match`, `do_markups`, `json`) carry one assertion each; the
average over all 32 is 2.13 assertions, so the "at least two on average"
requirement holds. The three one-assertion functions are the thin C entry
points; their helpers carry the heavier validation.

### 4.12 Symbol comparison

The comparison in section 3 is the twelfth gate; `diff` exited 0.

## 5. Byte-level differential output

Both binaries were built from the same base commit: the baseline is the
pre-rewrite binary with the generated `cobra_json.zig`, the candidate is the
rewritten binary. The corpus is `reference/upstream/src/cobra_lib.c` with
`-pattern if`.

```
$ /tmp/opencode/rw8/zibra-baseline -n -json -pattern 'if' \
    reference/upstream/src/cobra_lib.c > base.json 2> base.err
$ ./zig-out/bin/zibra -n -json -pattern 'if' \
    reference/upstream/src/cobra_lib.c > cand.json 2> cand.err
$ diff base.json cand.json && echo JSON_OUT_IDENTICAL
JSON_OUT_IDENTICAL
$ diff base.err cand.err && echo JSON_ERR_IDENTICAL
JSON_ERR_IDENTICAL
$ wc -c base.json
77909 base.json
```

`-json+` (the `json_plus` path) is also byte-identical:

```
$ /tmp/opencode/rw8/zibra-baseline -n -json+ -pattern 'if' \
    reference/upstream/src/cobra_lib.c > base_plus.out
$ ./zig-out/bin/zibra -n -json+ -pattern 'if' \
    reference/upstream/src/cobra_lib.c > cand_plus.out
$ diff base_plus.out cand_plus.out && echo PLUS_IDENTICAL
PLUS_IDENTICAL
$ wc -c base_plus.out
101270 base_plus.out
```

The `seed`/`import` path reads the JSON back through `json_import` and
produces the same bytes:

```
$ /tmp/opencode/rw8/zibra-baseline -n -json -pattern 'if' \
    -c 'seed /tmp/opencode/rw8/seed.json' \
    reference/upstream/src/cobra_lib.c > base_seed.out
$ ./zig-out/bin/zibra -n -json -pattern 'if' \
    -c 'seed /tmp/opencode/rw8/seed.json' \
    reference/upstream/src/cobra_lib.c > cand_seed.out
$ diff base_seed.out cand_seed.out && echo SEED_IDENTICAL
SEED_IDENTICAL
```

The earlier corpus (`gui`, `json`, `jsonpe`, `jsonplus`, `jsonret`, `markups`,
`scrub`, `seed`, `seedjson`, `text`, `twofile`) was also compared before the
final split; every `.out` and `.err` pair was identical. The split only moved
code; the final JSON, JSON+ and seed runs above were repeated after the split
and remain identical.

## 6. Ir and own-symbol cost

`valgrind --tool=callgrind` on the same corpus and flags. The numbers are the
`I refs` totals; the candidate's output is byte-identical to the baseline's.

| corpus | baseline Ir | rewritten Ir | delta |
|---|---:|---:|---:|
| `-json` | 125,608,357 | 125,445,092 | **−163,265 (−0.13 %)** |
| `-json+` | 379,961,974 | 373,737,016 | **−6,224,958 (−1.64 %)** |

The unit's own exclusive cost was taken from `callgrind_annotate` on the same
captures. The generated unit's own symbols in the `-json` run:

| generated `cobra_json.zig` function | Ir |
|---|---:|
| `json` | 259,429 |
| `json_match` | 80,890 |
| `cleaned_up` | 104,372 |
| `do_markups` | 5,416 |
| `check_bvar` | 11,298 |
| `strstr` (generated helper) | 7,022,878 |
| `strlen` (generated helper) | 1,106,211 |

The rewritten unit's exclusive cost in the same run:

| `src/output/` function | Ir |
|---|---:|
| `report.zig:json` | 165,045 |
| `escape.zig:cleaned_up` | 104,372 |
| `report.zig:json_match` | 47,344 |
| `escape.zig:json_match` | 23,862 |
| `report.zig:do_markups` | 5,413 |
| `escape.zig:json` | 3,766 |

The named rewritten functions sum to about 350k Ir, against about 461k for the
generated unit's own functions once the generated `strstr`/`strlen` helpers are
excluded. The generated helpers are not part of the rewritten unit: the
rewritten code calls libc directly. The total program Ir, which includes the
libc helpers, is still lower in both corpora. The `-json+` run shows the same
direction: the rewritten `json`/`json_match`/`show_line` path is cheaper than
the generated one, and the total drops by 1.64 %.

The split of `report.zig` into `json_match`, `do_markups`, `json` and the
`emit_patterns`/`emit_marked` helpers did not change the totals; the final
`-json` run is 163k Ir below the baseline and the `-json+` run is 6.2M below.

## 7. Deviations and deliberate C-faithful behaviour

1. **`json_add` null dereference.** The C walks one token past the requested
   range and writes `mark` without a null check. A record whose range runs past
   the end of the token list therefore dereferences null. The rewrite reproduces
   that: the module documents the hazard and does not add a bounds check that
   would change the observable outcome.

2. **`findset` colon truncation.** The C casts away const and writes a `\0` at
   the first colon. The rewrite truncates at the first colon in the same place,
   so the caller sees the same bytes.

3. **`clear_bounds` is iterative.** The C walks the bound chain with a loop; the
   rewrite uses an iterative loop rather than recursion. The two are equivalent
   for the acyclic chains the C builds. No recursion remains in the unit.

4. **`records.zig` and `import.zig` are separate.** The first draft kept both
   in one 405-line file. The split keeps the emission and import concepts apart
   and both files under 400 lines. `records.zig` makes `json_add` and `json_add2`
   `pub` so `import.zig` can call them; they remain `static` in the C sense
   because only the unit imports them.

5. **`src/pattern/abi.zig` gains `Files`.** The importer needs the C `Files`
   record. It is added to the shared ABI file with size and offset asserts, not
   copied into `src/output/`. `src/pattern_entry.zig` re-exports `abi` so
   `src/output/engine.zig` can name it through `zibra_pattern`.

6. **The style scan skips `pub export`.** The repo's scanner treats `pub export`
   as the C seam and does not count those declarations. The twelve exported
   functions were checked with the same scanner in a copy where `pub export fn`
   was rewritten to `pub fn`; all are within 70 lines and 100 columns, and the
   average assertion count is 2.13. Three exported entry points carry one
   assertion each; their helpers carry two or three.

7. **`do_markups` is at the 70-line cap.** It is exactly 70 lines and 95
   columns, so it passes the numeric gate without a split. The `json` function
   is 11 lines; its two helpers are 67 and 27 lines.

8. **Cross builds stay generated.** `src/build/platforms.zig` compiles the
   cross-target units from `reference/generated/targets/<tag>`, as it does for
   the lexer. The hand-written `zibra_output` module is wired into the native
   executable and the diagnostic thread-trace target, matching the lexer's
   treatment. The cross builds were not switched to the hand-written module.

9. **ABI records come from `src/pattern/abi.zig`, not `src/types.zig`.** The
   output unit crosses the C ABI, so it needs the C-spelled `Prim`, `TList`,
   `Bound`, `Match`, `Store`, `Named` and `ThreadLocal_te` records. Those live
   in `src/pattern/abi.zig`; `src/types.zig`'s rewrite records use slices and
   Zig field names and cannot be passed to the translated engine. The unit
   reuses the pattern ABI rather than duplicating it.

## 8. Wiring

- `build.zig` creates `zibra_output` with root `src/output_entry.zig`, imports
  `zibra_pattern`, attaches the shared units through `src/build/units.zig`, and
  adds it to `exe.root_module`.
- `main.zig` imports `zibra_output` instead of
  `reference/generated/src/cobra_json.zig`.
- `add_schedules` takes the `output` module and adds it to
  `translated_trace.root_module`, so the diagnostic trace compiles the
  hand-written unit.
- `src/build/platforms.zig` continues to use the generated units for the cross
  targets, as the lexer does.

## 9. Recommendation

**Keep.** The rewritten unit is byte-identical to the generated unit on the
JSON, JSON+ and seed/import corpora. The symbol table is identical (26/26).
All twelve gates pass. The total Ir is lower in both measured corpora
(−0.13 % on `-json`, −1.64 % on `-json+`), and the unit's own named functions
are cheaper once the generated `strstr`/`strlen` helpers are excluded. The
remaining deliberate deviations are C-faithful unsafe behaviours or structural
splits, not behaviour changes.
