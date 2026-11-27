# Interpreter rewrite plan

Goal: replace the translated engine with hand-written Zig that follows Tiger
Style, keeps byte-exact Cobra behavior, and is materially smaller.

## Where the 86,958 lines go

Measured with `tools/tiger_style_scan.zig` and `grep` over
`generated/src/cobra_*.zig`.

### 1. Translation artifacts — 12,052 lines (13.9 %)

| Pattern | Lines |
|---|---:|
| `continue :__zibra_machine` | 4,397 |
| `__zibra_pc = N;` | 3,919 |
| `_ = &x;` argument/`&` noise | 2,476 |
| `var x = arg_x;` parameter copies | 945 |
| hoisted `__zibra_v*` temporaries | 286 |

Every one of these disappears in a hand rewrite: no goto lowering, no PC
switch, no copy-to-local idiom.

### 2. Duplicated C interface prelude — 4,188 lines (4.8 %)

Each unit repeats the same libc/typedef block. Sum of the lines before the
first function per unit: 4,188 (`cobra_heap` 437 and `cobra_prep` 512 are the
largest).

`cobra_stub.zig` is the extreme: **24 C lines become 1,443 Zig lines**, all of
which are declarations —

```
384 extern fn decls
 60 extern var decls
 38 extern structs
  7 @compileError stubs
  4 real function bodies
```

That file disappears entirely; its four real bodies belong to their owners.

### 3. Per-unit expansion ratio

| Unit | C lines | Zig lines | Ratio |
|---|---:|---:|---:|
| cobra_stub | 24 | 1,443 | 60.1× |
| cobra_sym | 119 | 1,871 | 15.7× |
| cobra_match | 174 | 1,892 | 10.9× |
| cobra_list | 226 | 1,895 | 8.4× |
| cobra_cfg | 283 | 2,017 | 7.1× |
| cobra_json | 783 | 3,169 | 4.0× |
| cobra_lex | 1,300 | 4,643 | 3.6× |
| cobra_prog | 8,685 | 26,385 | 3.0× |
| cobra_te | 4,471 | 8,804 | 2.0× |
| all 17 units | 29,662 | 86,958 | 2.9× |

The 2.9× ratio is the size to attack. Only 4 function names are duplicated
across units (22 instances), so the inflation is *per-statement*, not
per-function duplication.

## Target: about 35,000–40,000 lines (a 55–60 % reduction)

Budget:

| Component | Estimate |
|---|---:|
| hand-written logic at ~1.1–1.3× the C source | 33,000–38,000 |
| shared `engine/c.zig` interface, written once | ~1,000 |
| **total** | **~35,000–39,000** |

## Architecture

Unix composition: one module per concern, narrow interfaces, one thing per
file. Tiger Style governs internals.

```
engine/
  c.zig        libc + C type declarations, written once (absorbes cobra_stub)
  state.zig    the only owner of mutable program state (pre[], thrl[], Ncore, tokrange)
  heap.zig     allocation and accounting
  list.zig array.zig match.zig prim.zig sym.zig     containers
  lex.zig      tokenizer
  eval.zig     expression evaluation
  links.zig cfg.zig fcg.zig                         link/graph analyses
  json.zig     machine-readable output
  te.zig       regular-expression engine
  prep.zig     preprocessing and driver front end
  lib.zig      interactive command layer
  prog.zig     interpreter core
  main.zig     entry point
```

Rules for every module:

1. No `extern var` cross-talk. Shared state lives in `state.zig` and is passed
   or accessed through it explicitly.
2. Functions ≤ 70 lines, lines ≤ 100 columns, `snake_case`, `zig fmt`.
3. Two meaningful assertions per function on average; preconditions on
   arguments, postconditions on results.
4. Bounded loops with a stated bound; Cobra's recursive walks become explicit
   stacks.
5. Errors return; only genuine invariants assert.
6. One owner per piece of state; no module writes another's fields directly.

## Landing strategy

Units already link through exported symbols, so a rewrite can land **one unit
at a time** without touching the rest:

- `engine/<unit>.zig` exports the same symbol names and signatures.
- The build prefers `engine/<stem>.zig` when the file exists, otherwise
  `generated/<part>.zig`. Removing a file reverts that unit to the reference.
- Parity gate per unit: the full differential suite plus the platform replay
  must stay green after swapping it in. `tools/replay.zig` continues to protect
  the generator itself and is unaffected by rewrites.

## Work partition for parallel agents

| Group | Modules | Reference lines |
|---|---|---:|
| 1 | `c.zig`, `state.zig` (foundation, lands first) | 5,631 removed |
| 2 | `heap`, `list`, `array`, `match`, `prim` | 10,840 |
| 3 | `lex` | 4,643 |
| 4 | `eval`, `sym`, `stub` | 8,313 |
| 5 | `links`, `cfg`, `fcg` | 8,595 |
| 6 | `json` | 3,169 |
| 7 | `te` | 8,804 |
| 8 | `prep` | 6,663 |
| 9 | `lib` | 9,546 |
| 10 | `prog` (largest; can be split by function cluster) | 26,385 |

Groups 2–6 are independent of each other and depend only on foundation.
Group 10 depends on containers and `eval`.

## Can the rewrite be smaller than the C source? Yes — measured

The C baseline is 29,662 lines, but only **22,156** are code:

```
3,272  brace-only lines      (Zig needs none: `{` stays on the construct)
1,041  comment lines
3,193  blank lines
22,156 code lines
```

So a one-statement-to-one-statement Zig translation of the code lines lands at
**0.75×** before any library compression, and the translation artifacts listed
above (12,052 lines) never exist at all.

### Zig stdlib features that compress this specific code

Verified in the pinned toolchain at
`/home/a/research/nozlop/.tooling/zig-x86_64-linux-0.14.1/lib/std`:

| C idiom in Cobra | Occurrences | Zig replacement | File:line |
|---|---:|---|---|
| `malloc` + `free` pairs | 232 alloc / 238 free | `ArenaAllocator` + `defer`, or `ArrayList`/`create`/`destroy` | `heap/arena_allocator.zig:43,47` |
| `memset(p, 0, sizeof *p)` | 47 | `p.* = .{}` or `var x: T = @splat(0)` | — |
| `strlen(s)` + index loops | 329 | slices carry length; `for (s) |b|` | — |
| `strcmp` ladders | 428 | `std.mem.eql` + comptime table, or `std.meta.stringToEnum` | `mem.zig:696`, `meta.zig:17` |
| hand-rolled grow arrays | — | `std.ArrayList(T)` | `array_list.zig:14` |
| symbol tables | — | `std.StringHashMap(T)` | `hash_map.zig:63` |
| 64-bool flag structs | — | `std.StaticBitSet(n)` | `bit_set.zig:43` |
| `int` tag + switches | — | tagged unions, exhaustive `switch` | — |
| `-1` sentinel returns | — | `?T` + `orelse` | — |
| `int` error codes | — | `error{...}` unions + `try` | — |
| `goto done` cleanup | — | `defer` / `errdefer` | — |
| manual string splitting | — | `std.mem.tokenizeScalar/splitScalar` | `mem.zig:2293,2490` |
| `sizeof(T)` | many | `@sizeOf(T)` | — |

Generic `anytype` helpers also collapse repeated near-identical functions (Cobra
has families of `*_int`/`*_aname` accessors differing only in element type).

### Revised target

| Quantity | Now | C source | Rewrite target |
|---|---:|---:|---:|
| Total lines | 86,958 | 29,662 | ~22,000–25,000 |
| Ratio to C | 2.9× | 1.0× | **0.75–0.85×** |
| Reduction from now | — | — | **~72 %** |

## Naming: Cobra identifiers become Zibra identifiers

No Cobra-specific spelling survives in `engine/`. Rules:

1. Drop the `cobra_` prefix: `cobra_lex.c` → `engine/lex.zig`.
2. Drop Unix/C abbreviations: `Lextok` → `Token`, `Rtype` → `Value`, `Prim` →
   `Pattern`, `Pre` → `Preprocessor`, `Lextok *` → `*Token`.
3. No `yy*` names: Bison's `yysymbol_name`, `yytable` become `symbol_name`,
   `state_table`.
4. No type-encoded Hungarian prefixes: `S_…`, `X_…`, `c_…` become plain words.
5. Globals become `snake_case` nouns: `Ncore` → `core_count`, `tokrange` →
   `token_ranges`, `pre[]` → `preprocessors`, `Px` → `preprocessor`.
6. Functions become verbs: `set_ncore` → `set_core_count`, `lex` → `tokenize`,
   `hmalloc` → `heap_alloc`, `run_threads` → `run_workers`.
7. Keep upstream C names only in `upstream/` (the oracle), never in `engine/`.

## Per-part plans with worked recipes

Targets assume the recipes above; the reference column is the current
translated size.

| Part | C | Now | Target | Main levers |
|---|---:|---:|---:|---|
| `list` | 226 | 1,895 | ~150 | one `[]PerCore` instead of three parallel arrays; `?*Token` removes `?x:0` ternaries; free-list kept for accounting parity |
| `match` | 174 | 1,892 | ~140 | same shape as `list`; `std.StaticBitSet` for the mark bitmap |
| `sym` | 119 | 1,871 | ~120 | `std.StringHashMap` for the symbol table |
| `cfg` | 283 | 2,017 | ~200 | table-driven label handling |
| `lex` | 1,300 | 4,643 | ~900 | keyword table + `std.meta.stringToEnum`; slices replace `yytext`+length pairs |
| `heap` | 1,012* | 1,211 | ~450 | `ArenaAllocator` for region frees; keep the public accounting counters |
| `array` | 874 | 2,955 | ~700 | `ArrayList` + generics over element type |
| `json` | 783 | 3,169 | ~600 | `std.json` writer, `std.fmt.allocPrint` instead of `sprintf` |
| `prog` | 8,685 | 26,385 | ~7,000 | exhaustive `switch` over tagged unions replaces PC switch; explicit stacks replace recursion |

\* `heap` measured against `upstream/src/cobra_heap.c`.

### Worked example — `cobra_list.c` allocation

Cobra allocates three parallel per-core pointer arrays (6 lines, 3 allocation
calls) and frees each element with a matching `free`:

```c
if (Ncore > vmax)
{   tlst = (TList **) emalloc(Ncore * sizeof(TList *), 108);
    freed_els = (Prim **) emalloc(Ncore * sizeof(Prim *), 108);
    freed_tlists = (TList **) emalloc(Ncore * sizeof(TList *), 108);
    vmax = Ncore;
}
```

Zig: one allocation, one `defer`, no `sizeof`, no per-core bookkeeping:

```zig
const Core = struct { lists: ?*List = null, free_tokens: ?*Token = null, free_lists: ?*List = null };
var cores: []Core = &.{};
// growth: cores = try allocator.realloc(cores, core_count);  (1 line)
```

## Corrected for Zig 0.17.1 (authoritative toolchain)

The build and the engine compile with `/usr/bin/zig` = **0.17.1** (`zig env`
reports `lib_dir: /usr/lib/zig`, `version: "0.17.1"`). Only the pinned
translation tools run under 0.14.1 via `-Dzig14`. The recipe table above was
researched against 0.14.1 and is **superseded** by this section.

Verified in `/usr/lib/zig/std` on 0.17.1:

| Conept | 0.14.1 (wrong for us) | 0.17.1 (correct) | Source |
|---|---|---|---|
| growable array, stored allocator | `std.ArrayList(T).init(a)` | `std.array_list.Managed(T).init(a)` | `array_list.zig:11` |
| growable array, default | `std.ArrayListUnmanaged(T)` | `std.ArrayList(T)` **is unmanaged**; allocator per call | `std.zig:52` |
| search | `std.mem.indexOf` | `std.mem.find(T, hay, needle)` | `mem.zig:1487` |
| enum ↔ int | `@intFromEnum` / `@enumFromInt` | `@backingInt` / `@fromBackingInt` | release notes |
| array fill | `[1]T{v} ** n` | `@splat(v)` (operator removed) | release notes |
| void literal | `void{}` | `{}` | release notes |
| errdefer capture | `errdefer \|err\|` | not allowed; wrap in an inner `!void` fn | release notes |
| type punning extern struct | `@bitCast(extern_struct)` | `@ptrCast` or an `extern union` | release notes |
| bitset | `std.StaticBitSet(n).initEmpty()` | `std.bit_set.Integer(n)` with `.empty` (no `initEmpty`) | `bit_set.zig:59,340` |
| allocator type | `std.mem.Allocator` (unchanged) | `std.mem.Allocator` | `mem/Allocator.zig:22` |
| allocation calls | — | `allocator.create/destroy/alloc/free/realloc/dupe` | `mem/Allocator.zig:170-480` |
| formatted print | `std.fmt.allocPrint` | still available (`fmt.zig:625`), or `allocator.allocPrint` | `fmt.zig:625` |
| map | `std.StringHashMap(V)` | unchanged | `hash_map.zig:64` |
| arena | `std.heap.ArenaAllocator` | unchanged | `heap.zig:12` |

Other 0.17 changes that affect a rewrite:

- `@cImport` is removed and `std.Build.Step.TranslateC` is deprecated in favour
  of an explicit `translate-c` package dependency.
- `std.builtin` is deprecated in favour of `std.lang`; `lang.OptimizeMode` is
  now `lang.Optimize`.
- `std.DebugAllocator` is replaced by `std.heap.SafeAllocator`.
- `std.heap.StackFallbackAllocator` became `std.heap.BufferFirstAllocator`.
- `std.meta.fieldInfo/fieldNames/fieldTypes` are deprecated for `@typeInfo`.
- `@hasDecl` is true only for public declarations.

Line-count impact: neutral to slightly better. The unmanaged `ArrayList` costs
one extra argument per call but removes a stored allocator field; `@splat`
shortens initialisers; `std.mem.find` removes hand-written search loops.

### Verified by compilation

`tools/zig017_probe.zig` compiles and passes 10/10 tests with `/usr/bin/zig`
(0.17.1), covering every idiom above: unmanaged `ArrayList` with per-call
allocator, `array_list.Managed`, `mem.find`, `create/destroy` and `alloc/free`,
`@splat`, `@backingInt`/`@fromBackingInt`, `bit_set.Integer(...).empty`,
`StringHashMap`, `@ptrCast` punning of an extern struct, and arena-based
release. The probe caught one stale idiom (`initEmpty` removed) that the
written notes had wrong, which is why the briefs now cite working code rather
than prose.

## Measured reduction: C code → Zig (0.17.1)

Method: four real Cobra functions were rewritten in Zig using the verified
0.17.1 idiom set and kept compilable (`engine/samples.zig`, test passes), then
counted. C counts are raw source lines including brace-only lines.

| Function | C lines | Zig lines | Ratio |
|---|---:|---:|---:|
| `cobra_list.c find_list` | 11 | 8 | 0.73 |
| `cobra_list.c ini_lists` | 9 | 9 | 1.00 |
| `cobra_match.c get_match` | 20 | 11 | 0.55 |
| `cobra_match.c put_match` | 21 | 15 | 0.71 |
| **sample total** | **61** | **43** | **0.70** |

`ini_lists` is the instructive one: it hits the C line count exactly, because
Zig's `realloc` leaves the new tail undefined whereas Cobra's `emalloc` gave
zeroed memory, so the rewrite must initialise it:

```zig
const grown_from = heap.cores.len;
heap.cores = try heap.allocator.realloc(heap.cores, count);
for (heap.cores[grown_from..]) |*core| core.* = .{};
```

That single line is the only place the probe found Zig *adding* a line, and it
is a real correctness requirement, not verbosity.

### Function population of the C source

| Category | Functions | Lines | Share |
|---|---:|---:|---:|
| with `goto` | 23 | 5,288 | 18 % |
| without `goto` | 615 | 16,181 | 55 % |
| non-function code (types, tables, declarations) | — | ~2,600 | 9 % |

The remaining lines are comments, blanks and brace-only lines already counted
in the 29,662 total.

### Whole-program estimate

| Part | Basis | Zig lines |
|---|---|---:|
| 615 plain functions | 16,181 × 0.70 (measured) | ~11,300 |
| 23 `goto` functions | 5,288 × 1.0–1.2 (explicit state, **unmeasured**) | 5,300–6,300 |
| shared `engine/c.zig` + `state.zig` | replaces 4,188 duplicated prelude + `cobra_stub` 1,443 | ~1,000 |
| entry point | — | ~200 |
| **total** | | **~17,800–18,800** |

Against the current engine that is **78–79 % smaller** (86,958 → ~18,000).
Against the C source it is **0.60–0.63×**.

Caveat: the `goto` factor is an assumption, not a measurement. The 23
`goto` functions are exactly the lowered state machines, and they may land
above 1.2×; if they reach 1.5× the total rises to ~20,000, still 0.67× of C.
Shared type declarations also grow slightly because a hand-written engine
names its types once instead of re-declaring them per unit.

## `goto` elimination — measured, and yes it was budgeted

Tiger Style forbids `goto` and Zig has no `goto`, so the 23 functions that use
it (5,288 lines, 18 % of the C) cannot be translated — they must be
restructured into loops, labelled blocks and state. The earlier estimate
budgeted exactly that at **1.0–1.2×**, and it was explicitly flagged as an
unmeasured assumption. Two rewrites now measure it.

`engine/goto_samples.zig` (compiles, test passes) contains:

| C body | C lines | Zig replacement | Zig lines | Ratio |
|---|---:|---|---:|---:|
| `cobra_prog.c cpush` (`goto giveup` from two sites) | 41 | `cpush` 40 + shared `give_up` 4 | 44 | **1.07** |
| `cobra_te.c modify_match` (`goto again` restart) | 26 | `modify_match` 18 + `has_unmarked` 10 | 28 | **1.08** |

Both are **slightly larger** than the C, because the shared exit becomes a
named helper and the restart becomes a labelled loop — and because the rewrite
states the null handling the C left implicit. The measured factor replaces the
assumption: **1.08×**.

What the rewrite does *not* reproduce is the `goto` itself: `cpush`'s two
`goto giveup` sites become two `return give_up(...)`, and `modify_match`'s
`goto again` becomes `continue :restart` on a labelled loop. No unstructured
control flow survives, which is the Tiger Style requirement.

### Revised total

| Part | Basis | Zig lines |
|---|---|---:|
| 615 plain functions | 16,181 × 0.70 (measured) | ~11,300 |
| 23 `goto` functions | 5,288 × 1.08 (measured) | ~5,700 |
| shared `engine/c.zig` + `state.zig` | replaces 4,188 prelude + `cobra_stub` 1,443 | ~1,000 |
| entry point | — | ~200 |
| **total** | | **~18,200** |

That is **0.61× the C source** and **79 % below the current engine**.

Unmodelled upside: two of the `goto` functions are Bison-generated parsers
(`yyparse` 1,323 and 584 lines, 36 % of the `goto` mass). A hand-written or
table-driven parser should be considerably smaller than generated LALR code,
so 5,700 is likely conservative.

## Revised estimate under the full Tiger Style ruleset

Source: <https://github.com/tigerbeetle/tigerbeetle/blob/main/docs/TIGER_STYLE.md>.
The earlier 0.61× figure assumed only that `goto`, brace-only lines and the
per-unit prelude disappear. Tiger Style adds requirements that **cost** lines.
Driver counts below are measured in `upstream/src/*.c`; the deltas are
justified multipliers, not measurements.

| Tiger Style rule | Measured driver | Effect | Δ lines |
|---|---:|---|---:|
| "assertion density ... average a minimum of two assertions per function"; "split compound assertions" | 662 functions | 2 assertion lines per function | **+1,324** |
| "split compound conditions into simple conditions using nested `if/else`" | 400 `if` lines contain `&&` or `||` | ~2 brace/branch lines each | **+800** |
| "split complex `else if` chains into `else { if { } }` trees" | 142 `else if` | one brace line each, plus re-wrap | **+200** |
| "hard limit of 70 lines per function" | 53 functions exceed it, needing ~113 splits | signature + braces + return per helper | **+700** |
| "all memory must be statically allocated at startup. No memory may be dynamically allocated (or freed and reallocated) after initialization" | 241 `emalloc`/`hmalloc`/`Realloc` sites, 3 `free` | capacity-bounded pools, exhaustion branches, startup sizing | **+400** |
| "Do not abbreviate variable names" + 100-column hard limit | mean C identifier 6.1 chars; descriptive Zibra names ~2.5× longer | more wrapped lines | **+1,700** |
| "Always motivate, always say why" — comments are required prose | 1,041 comment lines in C today | motivation comments ≈15 % of code | **+2,500** |

| Line | Lines |
|---|---:|
| Base rewrite (measured 0.70 plain / 1.08 `goto` / shared interface) | 18,200 |
| Tiger Style additions | +7,624 |
| **Revised total** | **~25,800** |
| vs C source (29,662) | **0.87×** |
| vs current engine (86,958) | **−70 %** |

### Why the ratio rises above the 0.61× estimate

The earlier figure measured *translation* of existing control flow. Full Tiger
Style conformance is a stricter specification than the C it replaces:

- Assertions alone (−1,324) exceed the savings from removing every `goto`.
- Splitting compound conditions and long functions deliberately trades lines
  for locality; the rules say so explicitly.
- Required explanatory comments and unabbreviated names are the two largest
  single drivers (+4,200 combined) and are pure additions.
- Static-only memory removes 3 `free` sites but adds capacity plumbing.

So the honest expectation is **~26,000 lines (0.85–0.90× of C, ±20 %)**, not
below 1.0×. It remains a ~70 % reduction against the current 86,958-line
engine, because that engine pays translation artifacts *on top of* every one
of these costs.

### What could push it back under 1.0×

- The two Bison parsers (`yyparse`, 1,907 lines combined) are generated LALR
  code; a table-driven hand-written parser should be far smaller.
- Cobra's 241 allocation sites mostly become single pool `acquire()` calls,
  which may remove more lines than the capacity plumbing adds.
- Comments can be dense but are written once per rationale, not per line.
