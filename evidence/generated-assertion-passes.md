# Generated assertion passes — remaining safe classes

Derived from the upstream-evidence audit. Each class is disjoint from the
context-ID pass (`0 <= id < Ncore`), the `N_max` preprocessor pass, and the
`2*(Ncore+1)` timer/lock pass, which are implemented by the `assert-context`
agent.

## Pass 2 — fixed-size index domains (10 functions, 20 assertions)

- regex slots `0 <= index < 16`: cobra_lib `regstart` (p), `regmark` (p),
  `r_apply` (w), `t_chain` (w), `regex_match` (n). Evidence: MAX_RE=16 at
  `upstream/src/cobra_lib.c:42-55`, assertions at `:182`, `:209`, `:271`,
  `:3836`.
- file-hash slots `0 <= arg_n < 256`: cobra_prim `seen_one`,
  `already_there`. Evidence: NHASH=256 at `upstream/src/cobra_pre.h:14`,
  assertions at `cobra_prim.c:422`, `:882`.
- mark-backup `0 <= arg_n < 4`: cobra_lib `backup`. Evidence:
  `cobra_lib.c:551-557`; callers pass zero.
- allocation callers `0 <= caller < 200`: cobra_heap `emalloc`, `hmalloc`.
  Evidence: 200-entry `Emu` at `cobra_heap.c:27-30`, max literal caller 159 at
  `cobra_links.c:775`.
- preamble selector `0 <= arg_n <= 1`: cobra_lib `preamble`. Evidence: every
  call passes literal zero or one at `cobra_lib.c:2888-3351`.

## Pass 3 — parser symbol/rule indices (6 functions, 12 assertions)

- cobra_prog `yysymbol_name`, `yy_symbol_value_print`, `yy_symbol_print`,
  `yydestruct`: `0 <= symbol <= 173` (last symbol `YYSYMBOL_fld=173` at
  `cobra_prog.c:230-408`).
- cobra_prog `yy_reduce_print`: `1 <= arg_yyrule <= 187` (YYNRULES=187 at
  `cobra_prog.c:740-741`).
- cobra_eval `yydestruct`: `0 <= arg_yykind <= 30` (last symbol
  `YYSYMBOL_expr=30` at `cobra_eval.c:187-217`).

## Pass 4 — FSA state bounds in cobra_te (12 functions)

`list_states`/`prep_initial`/`leave_state`/`copy_list`/`free_list`:
`0 <= list < 3`. `mk_states`: `arg_nr == Seq + 1`. `copy_snapshot`,
`mk_active`: `<= Seq+1`. `mk_trans`: `src < nr_states`, `dest <= nr_states`.
`is_accepting`: `s <= nr_states`. `mark_prim`, `check_match`: `d <= Seq`.
Evidence: `upstream/src/cobra_te.c:1202-1203`, `:1272`, `:1387-1390`,
`:1432-1437`, `:1528`, `:1535-1540`, `:1714-1729`.

## Pass 5 — buffer contracts (4 functions)

- cobra_lib `one_script`: `arg_fd != null`, `arg_sz == 1024`
  (`cobra_lib.c:1276-1285`).
- cobra_lib `check_list`: `arg_len > 0`, `arg_s != arg_c`
  (`cobra_lib.c:1174-1181`).
- cobra_lib `cnt_delta`: `arg_len != null`, `arg_len.* > 0`
  (`cobra_lib.c:1161-1165`).
- cobra_prep `set_tmpname`: `arg_n >= 0 and
  std.mem.len(arg_t) + 13 <= @as(usize, @intCast(arg_n))`
  (`cobra_prep.c:993-997`, 32/64-byte callers).

## Pass 6 — guaranteed-nonnull returns (16 functions, 22 sites)

`emalloc`, `hmalloc`, `obtain_el`, `get_match`, `get_bound`, `new_lex`,
`replace_args`, `add_return`, `check_var`, `mk_var`, `new_range`,
`get_store`, `get_prim`, `mk_el`, `epsilon`, `v_new`. Each returns either a
nonnull recycled entry or an allocation that exits on failure.

## Never assert (would be new behavior or false)

- `ix < Ncore` on `find_array`, `resize_array`, `get_array_element`
  (script-computed index at `cobra_array.c:716-729`).
- Nonnegative `array_ix`/`find_array_index` (script value at
  `cobra_prog.c:7336-7342`).
- `0 <= a <= 3` on `nr_marks_int`, `save_int`, `restore_int`.
- Range on `store_constraint.arg_n` (deliberate diagnosis at
  `cobra_te.c:2502-2511`).
- `n >= 1` on `Nthreads_set`/`set_ncore` (deliberate diagnosis).
- Generic boolean, `Renum`, or blanket pointer-return rules.
- `strlen(s) < 1024` on `t_chain`; `strlen(c) < len` on `check_list`.
- `regex_match` result in `0..1`.

## Pass 7 — exact per-function entry assertions (mechanism ready)

`tools/generated_entry_assertions.zig` adds the shape the bound table cannot
express: relations between two parameters, required capacities, and FSA state
ranges. Each rule is written as exact assertion text so it can be reviewed
against the upstream C, and the pass refuses to insert an assertion that names
an `arg_*` parameter the signature does not declare. That guard exists because
an earlier bound table referenced `n` where the parameter was `arg_n`, which
only appeared as a compile error after a full regeneration.

Currently tabled rules (all backed by an upstream assertion or allocation
size):

| Function | Assertions | Upstream |
|---|---|---|
| `cobra_lib.check_list` | `arg_len > 0`, `arg_s != arg_c` | `cobra_lib.c:1174-1181` |
| `cobra_lib.cnt_delta` | `arg_len != null` | `cobra_lib.c:1161-1165` |
| `cobra_lib.one_script` | `arg_fd != null`, `arg_sz == 1024` | `cobra_lib.c:1276-1285` |
| `cobra_prep.set_tmpname` | `arg_n >= 0` | `cobra_prep.c:993-997` |
| `cobra_te.list_states` | `0 <= arg_n < 3` | `cobra_te.c:158-164` |
| `cobra_te.prep_initial` | `0 <= arg_into < 3` | `cobra_te.c:1168-1170` |
| `cobra_te.leave_state` | `0 <= arg_into < 3` | `cobra_te.c:1387-1390` |
| `cobra_te.free_list` | `0 <= arg_n < 3` | `cobra_te.c:1535-1540` |
| `cobra_te.copy_list` | `0 <= arg_src`, `0 <= arg_dst < 3` | `cobra_te.c:1528`, `:1575` |

Not yet tabled because the parameter names must be confirmed against each
translated signature first: `mk_trans`, `copy_snapshot`, `mk_active`,
`is_accepting`, `mark_prim`, `check_match`, `mk_states`, and the sixteen
guaranteed-nonnull return postconditions (those need a return-value temporary,
a different transformation shape).

## Pass 8 — confirmed-parameter FSA state rules (staged)

Parameter names verified against `intermediate/src/cobra_te.raw.zig`, and
`nr_states`/`Seq` confirmed as `pub var` in the same unit
(`generated/src/cobra_te.zig:1392`, `:1396`), so bare-name references resolve.

| Function | Signature (verified) | Assertions | Upstream |
|---|---|---|---|
| `mk_trans` | `(arg_src, arg_match, arg_pat, arg_dest, arg_cond)` | `arg_src >= 0`, `arg_src < nr_states` | `cobra_te.c:1272` |
| `copy_snapshot` | `(arg_from, arg_into, arg_ix)` | both `>= 0` and `<= Seq + 1` | `cobra_te.c:1202-1203` |
| `mk_active` | `(arg_bnd, arg_new, arg_orig, arg_src, arg_into, arg_ix)` | `arg_orig >= 0`, `arg_orig <= nr_states`, `arg_into >= 0`, `arg_into < 3` | `cobra_te.c:1432-1435` |
| `is_accepting` | `(arg_b, arg_s, arg_ix)` | `arg_s >= 0` | indexes `states[s]`, `cobra_te.c:1560` |
| `mark_prim` | `(arg_d, arg_m, arg_ix)` | `arg_d >= 0`, `arg_d <= Seq` | `cobra_te.c:1714-1720` |
| `check_match` | `(arg_d, arg_m, arg_old, arg_ix)` | `arg_d >= 0`, `arg_d <= Seq` | `cobra_te.c:1725-1729` |
| `mk_states` | `(arg_nr)` | `arg_nr > 0`, `arg_nr == Seq + 1` | only call is `mk_states(Seq+1)`, `cobra_te.c:1138` |

Deliberately not asserted, because upstream does not prove them at entry:
`mk_trans.arg_dest` (bounded later, not at entry), `is_accepting.arg_s` upper
bound, `mark_prim.arg_m`, `check_match.arg_m`/`arg_old`.

## Pass 9 — guaranteed-nonnull return postconditions (mechanism ready)

`tools/generated_return_assertions.zig` rewrites each counted `return X;` into a
labelled block that binds, asserts and yields the value:

```zig
return blk: { const __zibra_post = X;
    @import("std").debug.assert(__zibra_post != null);
    break :blk __zibra_post; };
```

`return null;` is never rewritten. Nesting is allowed because each `return` is
an independent statement — an earlier depth-1 restriction silently missed
`check_var` (returns at depth 5 and 1) and `mk_var` (depth 5, 2 and 1).

Verified against the real translated units; counts match upstream exactly:

| Unit | Postconditions |
|---|---:|
| `cobra_heap` (`emalloc`, `hmalloc`) | 2 |
| `cobra_list` (`obtain_el`) | 1 |
| `cobra_json` (`get_bound`) | 1 |
| `cobra_prog` (`new_lex`, `check_var` ×2, `mk_var` ×3) | 6 |
| `cobra_te` (`new_range`, `get_store`, `get_prim`, `mk_el`, `epsilon`) | 5 |
| `cobra_links` (`v_new`) | 1 |
| **total** | **16** |

Not tabled: `replace_args` (2 returns) and `add_return` (3 returns) because
their bodies must be confirmed before their counts are pinned.

## Why the assertion rule cannot be closed by these passes

Assertion-count distribution after every safe pass (measured with
`tools/tiger_style_scan.zig`):

| Assertions in function | generated/src | all four targets |
|---|---:|---:|
| 0 | **527** | **17,666** |
| 1 | 9 | 90 |
| 2 or more | 155 | 744 |

95.5 % of translated functions contain **no** assertion, and only 90 across all
targets sit at exactly one. So "add a second assertion to the one-assertion
functions" can reduce `low_assert` by at most 90 — from 17,756 to 17,666.

Reaching the Tiger Style average of two requires roughly **37,000** assertions.
Everything provable from upstream contracts has been tabulated: 145 context
rules, 9 buffer/FSA rules, 16 return postconditions, plus the generic
`arg_cid`/`arg_ix` bounds — a few hundred assertions. The remaining 17,666
functions are translate-c bodies whose only parameters are opaque pointers or
which take no parameters at all:

- `epsilon()` — no parameters; only the return postcondition exists, so a
  second invariant cannot be stated without inventing a contract.
- `mk_el(arg_n, arg_caller)` and `new_range(arg_s, arg_r)` — pointer
  parameters whose non-nullness is a call-site property, not an upstream
  assertion. Asserting it would encode a new contract that upstream does not
  state.

Consequently the assertion rule and the 70-line rule both require rewriting the
translated interpreter by hand, function by function, against the C reference.
No generic, count-checked pass can close them; the ones implemented here
(bounds, explicit domains, guarded entry assertions, return postconditions)
exhaust the mechanically provable surface.
