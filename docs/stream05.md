# Stream 0.5 — shared types and ownership

Status: **delivered on `rw05-types` (HEAD 1648d0c1), not committed.** Stream 1a
paid 2.43× against its C because nothing above it existed: `Token` and its
enums were declared in `src/token/token.zig`, `Pattern` in
`src/pattern/pattern.zig`, and the second module re-exported the first. This
stream puts every shared declaration in `src/types.zig`, states ownership for
every reference field in `src/owner.zig`, adds the interned-name table, and
moves the token and pattern pools onto `std.bit_set.Static`. Nothing under
`reference/` changed; nothing was committed.

## What moved

| Before (HEAD 1648d0c1) | After | Why |
|---|---|---|
| `src/token/token.zig` (254 lines): `Token`, `Kind`, `Operator`, `Side`, `operator_count`, `nesting_depth_max`, `operator_of`, `side_of` | `src/types.zig` for the types and helpers, `src/constants.zig` for `nesting_depth_max` | one declaration point; `NDEPTH` is a limit, and limits live in `constants.zig` with a comptime assert |
| `src/pattern/pattern.zig` `pub const Pattern = struct { … }` (132 lines) and `pub const Prim = Pattern` | `src/types.zig` | the chain root is a shared record, not an algorithm |
| `src/pattern/pattern.zig` re-exports `Token`, `Operator`, `Side`, `Kind`, `nesting_depth_max`, `operator_count` | deleted; consumers import `src/types.zig` | a re-export is how stream 1a hid the duplication |
| `src/token/token_tests.zig` (12 tests) | `src/types_tests.zig` (7 token-record tests, unchanged assertions) + `src/token/token_pool_tests.zig` (4 pool tests, unchanged assertions, plus 1 new) | companion file beside the module each one tests |
| `src/memory/pool.zig`: `std.bit_set.Integer` free set | `std.bit_set.Static` free set | `Integer`'s size parameter is a `u16`; `Static` has no such ceiling |
| `src/memory/pool_chunked.zig`: chunks of `Integer` pools | chunks of `Static` pools, kept only above the stated mask budget | the helper is no longer needed at engine capacities |
| `src/token/token_pool.zig`, `src/pattern/pattern_pool.zig`: always chunked | flat `Static` pool at engine capacities, chunked form kept and tested | one free set, no chunk scan on release |

New files:

| File | Lines | Purpose |
|---|---:|---|
| `src/types.zig` | 400 | `Token`, `Pattern`/`Prim`, `Operator`, `Side`, `Kind`, `operator_of`, `side_of`; invariants and accessors only |
| `src/owner.zig` | 199 | `Holder`, the ownership table, the comptime completeness check, `NameTable`, `intern_token`, `holds` |
| `src/stdx/string_map.zig` | 198 | the generic fixed-capacity interning table (`intern`, `lookup`, `owns`) |
| `src/types_tests.zig` | 205 | token-record contract + ownership table enforcement |
| `src/owner_tests.zig` | 155 | interning, exhaustion, the `acquire_interned` path |
| `src/token/token_pool_tests.zig` | 97 | pool contract + real engine capacities |

## Ownership table

`owner.Holder` is who frees the referent (or who must keep it valid when nobody
frees it); the lifetime is how long a reference may be used.

| Shared type | Field | Holder | Lifetime | C field |
|---|---|---|---|---|
| `Token` | `filename` | `interned` — `owner.NameTable` arena | the run | `fnm` (borrowed from `Files`) |
| `Token` | `class` | `interned` — `owner.NameTable` arena | the run | `typ` (`hmalloc`+`strcpy`) |
| `Token` | `text` | `source` — the lexer's source buffer | the run | `txt` (`hmalloc`+`strcpy`) |
| `Token` | `next` | `pool` — `token/token_pool.zig` | until the slot is released | `nxt` |
| `Token` | `previous` | `pool` | until the slot is released | `prv` |
| `Token` | `bounds` | `pool` | until the slot is released | `mbnd[4]` |
| `Token` | `bound` | `pool` | until the slot is released | `bound` |
| `Token` | `jump` | `pool` | until the slot is released | `jmp` |
| `Pattern` | `first` | `pool` — `token/token_pool.zig` | until the slot is released | `prim` |
| `Pattern` | `last` | `pool` | until the slot is released | `plst` |
| `Pattern` | `cursor` | `pool` | until the slot is released | `cur` |

The `""` and `null` field defaults are static values with no owner; they cannot
dangle. The `Pattern` root itself is owned by `pattern/pattern_pool.zig`. A
released `Token` has every reference cleared by the pool before its slot can be
reused, so a row cannot outlive its referent through a recycled slot.

The table is code, not prose: `owner.token_rows` and `owner.pattern_rows` are
the rows above, and `owner.require_complete(Type, rows)` is called from
`src/types_tests.zig`. It refuses to compile when a reference field has no row,
when a row names no field, when a row names a non-reference field, or when two
rows name one field. Proved by adding a field to `Token` for one build:

```
$ zig test src/zibra.zig -OReleaseSafe     # with `stray: ?[]const u8 = null` added
src/owner.zig:119:17: error: src/owner.zig: types.Token.stray holds a reference but has no ownership row
                @compileError("src/owner.zig: " ++ @typeName(T) ++ "." ++
                ^~~~~~~~~~~~~
referenced by:
    test.types: every reference field of Token and Pattern has an ownership row: src/types_tests.zig:176:27
    test_0: src/zibra.zig:27:17
```

The field was removed again; `grep stray src/types.zig` is empty.

## Interning

`src/stdx/string_map.zig` is a fixed-capacity interned string table with no
allocation after init: an arena of `bytes_max` bytes, packed in intern order,
plus per-slot offset, length and an open-addressed index (linear probing, no
deletion, so no tombstones). Equal bytes always yield the same slice, and
equality of interned names holds by pointer as well as by value.

Sized from `constants.zig`: `name_count_max` (65,536 distinct names),
`name_bytes_max` (1 MiB of arena), one name at most `path_max` (4,096) bytes.
Comptime relationship: `name_bytes_max >= file_count_max * path_max`, because
every open file's full path must fit, plus the class names beside them.
`@sizeOf(owner.NameTable)` is 1.6 MiB (1 MiB arena, 256 KiB offsets, 128 KiB
lengths, 256 KiB index).

Failure is a value, never a crash: `error.NameTooLong`, `error.TableFull`,
`error.OutOfBytes`. A hit is served even when the table is full or the arena
exhausted, so re-interning a known name can never fail. Interning is monotonic:
a failed `intern_token` leaves the names it already stored, which costs slots
and never correctness.

The table locks its own address on the first intern (`home`) and asserts it on
every later call, so copying a live table panics instead of silently splitting
the name set into two arenas; a copy may still *read* the original's slices.

`token_pool.acquire_interned(pool, names, text, class, filename, line, sequence)`
is the production path: it takes a slot, interns `class` and `filename`, and
releases the slot again if interning fails, so an error cannot leak capacity.
`token_pool_type`/`pattern_pool_type` and every stream-1a function keep their
signatures.

## Pools: `std.bit_set.Static`

`std.bit_set.Integer` takes a `u16` size, which is why stream 1a needed
`memory/pool_chunked.zig`. `std.bit_set.Static(count_max)` is an array of
`count_max / 64` words inside the pool object, with no size-parameter ceiling.
Measured with Zig 0.17.1 on this tree, masks only (`@sizeOf`), not assumed:

```
bits=1<<22 masks_bytes=524288
bits=1<<24 masks_bytes=2097152
bits=1<<26 masks_bytes=8388608
bits=1<<28 masks_bytes=33554432
bits=1<<30 masks_bytes=134217728
bits=1<<32 masks_bytes=536870912
```

A pool at 2^22 slots also ran (`available=4194303`), and a 2^26 pool of `u8`
overflowed the *stack* (64 MiB of storage), not the bitset. So the threshold is
a budget, not a compiler limit: this stream sets
`memory.static_slot_count_max = 2^24` (2 MiB of masks) as the largest flat free
set and keeps `memory/pool_chunked.zig` only above it. No capacity in
`constants.zig` comes near: `token_count_max` is 2^22 (512 KiB of masks) and
`pattern_count_max` is 2^21 (256 KiB), so both production pools are flat and
`release` no longer scans a chunk list. The chunked forms
(`token_pool_chunked_type`, `pattern_pool_chunked_type`) remain, are documented
as the above-threshold fallback, and are still tested with forced chunk sizes.

## Tests

Run through `src/zibra.zig`, which is the only legal test root under 0.17.1:

```
zig test src/zibra.zig -OReleaseSafe --test-filter "types:"     All 3 tests passed.
zig test src/zibra.zig -OReleaseSafe --test-filter "owner:"     All 10 tests passed.
zig test src/zibra.zig -OReleaseSafe --test-filter "token:"     All 13 tests passed.
zig test src/zibra.zig -OReleaseSafe --test-filter "pattern:"   All 13 tests passed.
zig test src/zibra.zig -OReleaseSafe                            All 119 tests passed.
```

The filters match test *names*, not files: the seven stream-1a token-record
tests keep their `token:` prefix after moving to `src/types_tests.zig`, so
`--test-filter "token:"` still selects them plus the five pool tests.

New behaviour under test: a name interned twice yields the same slice;
`lookup` hits and misses; capacity exhaustion is `error.TableFull` with the
existing names still readable; an over-long name is refused and never
truncated; arena exhaustion is `error.OutOfBytes`; `owns` rejects literals;
`intern_token` interns the class and file name while `text` stays outside the
table; a null file name stays null; a 4,096-byte path fits the real table; a
failed intern returns the token slot; both production pools are flat
`Static` sets at the real `constants.zig` capacities with one bit per slot.

## Gates (exact output)

```
$ /usr/bin/zig build test-src --release=safe -j1
EXIT=0

$ /usr/bin/zig test src/zibra.zig -OReleaseSafe
All 119 tests passed.

$ /usr/bin/zig build --release=safe -j1
BUILD_EXIT=0

$ /usr/bin/zig build test --release=safe -j1
replay x86_64-linux-musl: 56/56 units identical
replay x86_64-macos: 56/56 units identical
replay aarch64-macos: 56/56 units identical
replay x86_64-windows-gnu: 56/56 units identical
TEST_EXIT=0

$ /usr/bin/zig build test-replay --release=safe -j1
replay x86_64-linux-musl: 56/56 units identical
replay x86_64-macos: 56/56 units identical
replay aarch64-macos: 56/56 units identical
replay x86_64-windows-gnu: 56/56 units identical
REPLAY_EXIT=0

$ /usr/bin/zig fmt --check src/{types,owner,constants,zibra,types_tests,owner_tests}.zig \
    src/stdx/string_map.zig src/token/token_pool{,_tests}.zig src/pattern/*.zig src/memory/*.zig
FMT_EXIT=0

$ /usr/bin/zig run tools/tiger_style_scan.zig -- src/types.zig src/owner.zig \
    src/token/*.zig src/pattern/*.zig src/memory/*.zig
SUMMARY	funcs=82	over_len=0	over_cols=0	low_assert=0	uppercase=0	lines_over_cols=0

$ grep -rn "pub const Token\b\|pub const Pattern\b" src/
src/types.zig:10://! declaration point: `grep -c "pub const Token = struct" src/` is one, and the
src/types.zig:75:pub const Token = struct {
src/types.zig:262:pub const Pattern = struct {
```

The grep prints line 10 because the module header quotes the gate; the two
declarations are lines 75 and 262, both in `src/types.zig`, and no other file
declares either name.

Worktree prerequisite, as the plan's §"Operational prerequisite" predicts:
`zig build test-replay` first failed with `error: FileNotFound` from
`tools/replay.zig --prepare`, because `intermediate/` and the translator build
are gitignored and absent from a fresh worktree. They were copied read-only from
the main tree (`rsync -a …/intermediate/ ./intermediate/`, `rsync -a
…/deps/cache14/ ./deps/cache14/`, `cp -a …/deps/packages/translate-c/zig-out`),
after which the replay gate passed. Nothing in the failure was caused by this
change, and both copies are gitignored (`git status --short` lists only source
files).

### Style counts outside the gate's file list

The gate's globs miss three of this stream's files, so they were scanned
separately: `src/types_tests.zig`, `src/owner_tests.zig`,
`src/stdx/string_map.zig`, plus `src/constants.zig`:

```
SUMMARY	funcs=29	over_len=1	over_cols=0	low_assert=0	uppercase=0	lines_over_cols=0
```

The single `over_len` is the comptime factory `string_map_type` (158 lines,
41–198). A Zig container factory's body *is* the container: the 70-line rule
applies to runtime functions, and every runtime function in that file is ≤ 20
lines. `src/zibra.zig` shows a pre-existing scanner artefact identical at HEAD
(`//!_Zibra_source-tree_root.` counted as a 9–11-line "function" with no
asserts); it was not introduced here.

## Duplicate declarations deleted

1. `src/token/token.zig` (254 lines) — deleted. `Token`, `Kind`, `Operator`,
   `Side`, `operator_count`, `operator_of`, `side_of` now exist once, in
   `src/types.zig`.
2. `src/pattern/pattern.zig` — `pub const Pattern = struct { … }` and
   `pub const Prim = Pattern` moved to `src/types.zig`; the five re-exported
   names (`Token`, `Operator`, `Side`, `Kind`, `nesting_depth_max`,
   `operator_count`) were replaced by two one-line aliases to `types`
   (`nesting_depth_max`, `operator_count`) that pattern's own arithmetic and
   tests use. `Error` and `PrimitiveStack` stay in `pattern.zig`; they are that
   module's, not shared.
3. `nesting_depth_max` (C `NDEPTH`) was declared in `src/token/token.zig`, i.e.
   a limit outside `constants.zig`. It now lives in `src/constants.zig` with a
   comptime assert (`> 0`, fits an `i16`, `<= scope_depth_max`) and is imported.

## Ratio against the C

Same convention as `docs/stream1a.md`: total file lines, production files only,
mapped against the same 291 C lines (`new_prim`+`basic_prim`+`single` = 116,
`recycle_token` = 42, `Put`/`Lnk`+accessors+`cobra_range`+`rebind_curly`+
`sanitycheck` = 133).

| File | Lines | C lines replaced | Ratio |
|---|---:|---:|---:|
| `src/types.zig` | 400 | `Token` 116 + `Pattern` 133 (chain root, accessors, `cobra_range`) | 1.61× |
| `src/token/token_pool.zig` | 125 | `recycle_token` 42 | 2.98× |
| `src/pattern/pattern.zig` | 229 | `Put`/`Lnk` + `rebind_curly` + `sanitycheck` (inside the 133) | — |
| **token + pattern production** | **754** | **291** | **2.59×** |
| `src/pattern/pattern_pool.zig` | 96 | none (root `hmalloc` sites only) | — |
| `src/owner.zig` + `src/stdx/string_map.zig` | 397 | the `hmalloc`+`strcpy` sites counted inside `new_prim` | one-time layer |
| `src/memory/pool.zig` + `pool_chunked.zig` | 247 | none (foundation) | — |

Honest reading: stream 1a's 2.43× is now **2.59×** on the same mapped code
(+47 lines: `types.zig` gained its own header and ownership pointers, and
`token_pool.zig` gained `acquire_interned` and one shared implementation for the
flat and chunked forms). The ownership layer is a further 397 lines, which puts
the *total* at 3.96× against the same 291 C lines — but that layer is paid once
for streams 1–10 and is what deletes the per-module `extern`/type prelude the
plan's calibration section (1.55×–2.45× drafts) blamed. The plan's rule for a
module above 2× is "say which shared layer is missing"; after this stream none
is missing for these types. No 0.87×-style promise is made for later streams.

## Refused, with reasons

1. **`Token.text` is not interned in production.** The C copies `txt` only to
   feed its `free_tokens[128]` recycle list, which the rewrite deletes; the
   lexer's source buffer already outlives every token of the run, so borrowing
   is the faithful and smaller equivalent. Interning every distinct token text
   would put a `TableFull`/`OutOfBytes` ceiling on inputs Cobra accepts, while
   `class` (a few dozen values) and `filename` (already shared in C via `Files`)
   gain dedup for free. `NameTable` is generic and interns any string within its
   bounds — a test interns a 4,096-byte name — so a later lexer stream that
   retires source buffers can route `text` through it, and must then change the
   `text` row, which the comptime check enforces.
2. **No `Borrowed(T)`/`Owned(T)` wrapper field types.** They would change
   `token.text` into `token.text.slice` and break stream 1a's field access and
   field-order contract (`@typeInfo(Token).struct.field_names`). The documented
   field-wrapper table (`Row`/`Holder`) plus the comptime completeness check and
   the runtime `NameTable.owns` predicate give the same guarantee without
   touching the record's shape.
3. **`memory/pool_chunked.zig` is not deleted.** The task allows keeping it only
   for capacities above a fixed words array; the flat free set is capped at
   `memory.static_slot_count_max` (2^24 slots, 2 MiB of masks) rather than at the
   measured compile ceiling (2^32 bits), so the helper still has a stated
   purpose and its two public wrappers keep their signatures. If the plan would
   rather delete it, `token_pool_chunked_type` and `pattern_pool_chunked_type`
   must go with it, and two stream-1a tests would have to be dropped.
4. **`TIGER_STYLE.md` was not edited.** Its "fixed-capacity buckets" example
   names `src/memory/pool_chunked.zig`, which still exists and still does what
   the rule says. `rewrite-plan-v2.md` was also left alone; stream status belongs
   to the parent.
5. **No commit.** As instructed, the work is left uncommitted on `rw05-types`.
6. **The C's allocation diagnostics are still not modelled**: `tfree`/`tnew`,
   per-worker `hmalloc` accounting and the 128-bucket text recycling are
   allocator bookkeeping for `cobra_heap.c`, which the fixed pools replace.
   Interning counts what it stores; it does not report "copies avoided".
