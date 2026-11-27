# Stream 1a — token and pattern foundation

Scope: `src/token/token.zig`, `src/token/token_pool.zig`,
`src/pattern/pattern.zig`, `src/pattern/pattern_pool.zig`, plus the tests and
one new helper named in "Deviations". The C source is
`reference/upstream/src/cobra_prim.c` (1,012 lines) and its header
`cobra_prim.h`. `reference/generated/**` and `reference/upstream/**` are
untouched; the only existing file changed is `src/zibra.zig` (two test imports).

## Field-by-field mapping: `struct Prim` → `Token`

Cobra has no separate `Token`; `struct Prim` is the one record used for tokens
and for pattern nodes. `Token` is that record. Field declaration order is the C
declaration order (checked by `@typeInfo(Token).@"struct".field_names` in the
tests); Zig does not promise physical offsets and they are not asserted.

| C field | C type | Zig field | Zig type | Invariant / note |
|---|---|---|---|---|
| `fnm` | `char *` | `filename` | `?[]const u8` | null = C would print `""`; borrowed from the source |
| `typ` | `char *` | `class` | `[]const u8` | token class (`ident`, `oper`, …); borrowed |
| `txt` | `char *` | `text` | `[]const u8` | `text.len <= token_text_max` (2048); borrowed |
| `lnr` | `int` | `line` | `i32` | `>= 0` |
| `seq` | `int` | `sequence` | `i32` | `>= 0`; non-decreasing along the chain |
| `mark` | `int` | `mark` | `i32` | user-definable bits, unconstrained |
| `curly` | `short` | `curly` | `i16` | `0 .. 256` (`NDEPTH`) |
| `round` | `short` | `round` | `i16` | `0 .. 256` |
| `bracket` | `short` | `bracket` | `i16` | `0 .. 256` |
| `len` | `short` | — (`length()`) | `usize` | derived from `text.len`; never stored, cannot disagree |
| `nxt` | `Prim *` | `next` | `?*Token` | `next.previous == token` |
| `prv` | `Prim *` | `previous` | `?*Token` | `previous.next == token` |
| `mset[4]` | `short[4]` | `marks` | `[4]i16` | four sets, slot 0 is "undo" |
| `mbnd[4]` | `Prim *[4]` | `bounds` | `[4]?*Token` | four sets matching `marks` |
| `bound` | `Prim *` | `bound` | `?*Token` | chosen by evaluation; no kind constraint |
| `jmp` | `Prim *` | `jump` | `?*Token` | same bracket family, opposite side; not necessarily symmetric (see below) |

`Token.validate` asserts the text bound, non-negative line/sequence, the depth
range for all three families, back-link symmetry, and the jump kind/side rules.
`Token.is_valid` is the same predicate as a bool (no panic) so tests can prove
each violation is rejected. `Token.init` is `new_prim`'s field setup.

## Bracket kinds and operators

`cobra_prim.c:single` switches on the **first byte** of the token text. The
rewrite does the same, not a full-string compare (the two differ only for
impossible multi-byte bracket tokens; the test pins `"{}"` → `curly_open`).

| C | Zig |
|---|---|
| `CURLY_b 0`, `ROUND_b 1`, `BRACKET_b 2` | `Operator { curly = 0, round = 1, bracket = 2 }` |
| `NDEPTH 256` | `nesting_depth_max = 256` |
| `Put(a,b)` | `PrimitiveStack.open` |
| `Lnk(a,b)` | `PrimitiveStack.close` + `link` |
| `Px.lex_range[3][256]`, `lex_curly/roundb/bracket` | `PrimitiveStack.openers/depth` (one per worker) |
| `sanitycheck` imbalance mask `1 << CURLY_b`, … | `PrimitiveStack.reset() u8` |
| `rebind_curly` + heap `JumpTbl` | `rebind_curly` + fixed `[256]*Token` LIFO |
| `prim`, `plst`, `count`, `cur` | `Pattern.first/last/count/cursor` |
| `cobra_nxt/prv/txt/fnm/lnr/typ/rewind` | `Pattern.next/previous/text/filename/line/class_name/rewind` |
| `cobra_range` (prints) | `range_count` and `range_at` (no I/O) |

## Where layout matters

These are not style choices; the C indexes or links by them, and later passes
(`cobra_cfg.c`, `cobra_eval.c`, `cobra_fcg.c`) depend on the result:

1. `Operator` numeric values are `CURLY_b`/`ROUND_b`/`BRACKET_b`, and `reset`
   returns the C imbalance mask indexed by them.
2. Each opener column has exactly 256 slots, indexed by the level **before** an
   opener increments it. A closer uses the level **after** it decrements, which
   is why a matched pair shares one level.
3. A closer does not clear its slot. An extra closer at level 0 therefore
   relinks the most recent stale opener: in `()` followed by `)`, both closers
   point at the first `(` and the first `(` points at the second `)`. The
   property test pins this C behaviour; `Token.validate` deliberately does not
   assert `jump.jump == token` because of it.
4. `NDEPTH` is the sentinel for "no more openers recorded"; the rewrite turns
   the C's silent link loss past 256 into `error.NestingTooDeep`.

The ABI is **not** preserved: C stores `char *` plus separately allocated text;
Zig stores slices. `reference/generated/src/cobra_prim.zig`'s `struct_Prim`
remains the `@export` seam until a later stream adds an extern adapter or
replaces the consumers. A direct object-level substitution is not claimed.

## Deviations and things not expressed

- **`len` is derived.** The C keeps it in a `short` for text-buffer recycling;
  there is no buffer to recycle here (see next point).
- **Text is borrowed.** `new_prim` copies into `hmalloc`; the rewrite keeps
  slices owned by the lexer's source buffer. The future lexer stream owns that
  buffer and its lifetime. Releasing a token zeroes the record, as the C
  `memset` does, but does not retain text for a length-bucket free list.
- **Depth overflow is handled.** C's `Put` keeps incrementing `lex_curly` past
  256 and stops recording openers; a token's `curly` can then exceed `NDEPTH`.
  The rewrite returns `error.NestingTooDeep` instead, so `Token.curly` is
  always `<= 256`. `rebind_curly` has the same bound (C's `JumpTbl` is heap
  allocated and unbounded).
- **`try_fix` / `fix_imbalance` are deferred.** They need the file registry
  (`Files`), `hmalloc`, and the type table; `rebind_curly` is the token-only
  part and is implemented.
- **No printing.** `cobra_range` and `cobra_tag` write to stdout. `range_count`
  and `range_at` provide the same traversal for the output stream to drive.
- **No base-name helper.** `cobra_bfnm` strips the directory from `fnm`;
  `filename` returns the full path. That belongs with output/library.
- **`count` is `u32`,** not `int`; bounded by `std.math.maxInt(u32)`.
- **Pools do not own text or chains.** `TokenPool` owns `Token` records;
  `PatternPool` owns chain roots and does not free the chain's tokens.
- **The production pools are types, not globals.** `TokenPool` is
  `token_pool_type(constants.token_count_max)`; the program instantiates it on
  the stack/heap-free storage at startup. No allocation happens in these files.
- **C block-by-length recycling (`free_tokens[128]`), `stream` gating,
  `tfree`/`tnew`, and per-worker `hmalloc` accounting are not expressed.**
  They are allocation diagnostics tied to `cobra_heap.c`, which this stream
  replaces with fixed pools.

### Foundation conflict (new helper)

`src/memory/pool.zig` (stream 0, not modified) backs its free set with
`std.bit_set.Integer(count_max)`, whose size parameter is `u16`; instantiating
it with `token_count_max = 4,194,304` or `pattern_count_max = 2,097,152` fails
to compile. Adding `src/memory/pool_chunked.zig` composes foundation pools into
fixed chunks (at most 65,535 slots each) with one `in_use` cap, so the exact
capacities from `constants.zig` work without touching stream 0. Recommended
follow-up: switch `memory/pool.zig` to `std.bit_set.Static`, then the helper can
collapse to one pool. This is the one file delivered outside the requested list.

## Tests

`token_tests.zig` (12 tests): construction/defaults, field declaration order,
all six operators plus non-operators, operator numeric values, one negative
case per `is_valid` invariant, matched-pair validation, depth accessors, pool
exhaustion/reuse/clear, the production capacity, and the multi-chunk path.

`pattern_tests.zig` (13 tests): append/cursor/accessors, all six operators
linked in one nested sequence, unmatched closes, unmatched opens and reset
masks, the C stale-opener relink, `NDEPTH` overflow, `rebind_curly`, pool
exhaustion/reuse, the multi-chunk path, and two seeded property tests:
`Put`/`Lnk` against an independent level-history model (512 random tokens over
all eight choices), and `rebind_curly` against a level recount over 64 random
balanced braces.

### Gate note

Zig 0.17.1 refuses `zig test src/token/token_tests.zig` with
`import of file outside module path`, because a file used as a test root may
only import inside its own directory. This is structural and already true for
`src/core/core_tests.zig`. The same tests are run at the real module root:

```
/usr/bin/zig test src/zibra.zig --test-filter "token:"     All 12 tests passed.
/usr/bin/zig test src/zibra.zig --test-filter "pattern:"   All 13 tests passed.
/usr/bin/zig build test-src --release=safe -j1             exit 0
```

## Size

Measured with `tools/tiger_style_scan.zig` (funcs include test blocks; the
production rows below are the non-test files):

| File | Lines | Funcs | Asserts | C source replaced (lines) | Ratio |
|---|---:|---:|---:|---:|---:|
| `src/token/token.zig` | 254 | 9 | 32 | `new_prim`+`basic_prim`+`single` = 116 | 2.19× |
| `src/token/token_pool.zig` | 86 | 6 | 20 | `recycle_token` = 42 | 2.05× |
| `src/pattern/pattern.zig` | 367 | 22 | 73 | `Put`/`Lnk`+accessors+`cobra_range`+`rebind_curly`+`sanitycheck` = 133 | 2.76× |
| `src/pattern/pattern_pool.zig` | 83 | 6 | 20 | no single C function (root `hmalloc` sites) | — |
| `src/memory/pool_chunked.zig` | 95 | 5 | 26 | foundation workaround, no C counterpart | — |
| **production total** | **885** | **48** | **171** | **291** | **3.04×** |
| `src/token/token_tests.zig` | 229 | 12 | 66 | C has no tests | — |
| `src/pattern/pattern_tests.zig` | 315 | 13 | 81 | C has no tests | — |

Excluding the two pool helpers (which have no direct C counterpart) the mapped
code is 707 Zig lines for 291 C lines, **2.43×**, not the plan's 0.87× target.
Against the whole of `cobra_prim.c` the production total is 885/1,012 = 0.87×,
but about 600 C lines (file registry, grep helpers, `post_process`, …) are
still owned by later streams, so that figure is not a like-for-like claim.
Style: `over_len=0 over_cols=0 low_assert=0 uppercase=0 lines_over_cols=0`
across the seven files.
