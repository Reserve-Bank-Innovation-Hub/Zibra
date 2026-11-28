# Auxiliary checkers in hand-written Zig

`reference/generated/src_app/` holds 39 translated units (69,047 lines) from 37
C files in `reference/upstream/src_app/` (8,892 lines). They build the 22
auxiliary checkers `zig build apps` installs (`zibra-abstract`, `zibra-cwe`,
`zibra-find_taint`, …). This is the running record of replacing them one
program at a time.

Status: **in progress**. Twenty-one of the 22 checkers are hand-written
(`ident_check`, `ident_length`, `flatten`, `switch_default`, `ifelseif`,
`deref`, `nr_cases`, `fct_param_counts`, `abstract`, `nomacros`, `igrep`, `lf`,
`float`, `find_stats`, `misra2004`, `binop`, `rule23_rule31`, `cfg`,
`duplicates`, `scope_check`), plus the two standalones `stmnt_per_line` and
`json_convert`. Two checkers still run translated units: `cwe` (its 11 units plus
`c_util`) and `find_taint` (its 3 units). By C lines, 2,686 of the 8,892 are
ported and 6,206 are not: 3,178 are the `cwe` family with `c_util` and 2,338 are
`find_taint` + `find_taint_tbl` + `find_taint_cfg` (the 690 listed in the table
are the `cwe` family's own units).

## 1. How a checker is wired now

The C kept the split by linking `src_app/<name>.c` against the engine; the C
file defined only `cobra_main`. The rewrite keeps the same split:

| file | role |
|---|---|
| `src/build/apps.zig` | one table row per program: name and the module root that owns its `cobra_main`, or `null` while it still runs the translated unit |
| `apps_entry.zig` | the process entry every port shares: `main` forwards the process `argv` to the hand-written driver, `pub export fn cobra_main` runs `checker.run()` |
| `src/apps/<name>.zig` | one module per checker; exports exactly one function, `run` |
| `src/apps/checker/token.zig` | the `c_api.h` walk (`NEXT`, `LAST`, `MATCH`, `TYPE`, `FIND`, `cobra_txt`, `cobra_bfnm`, …) as Zig functions over the same globals |
| `src/build/engine.zig` | the engine as one reusable set of modules, shared by `zibra` and by every checker |

Before this work the native `apps` step compiled the checkers against
`reference/generated/src/{cobra_lex,cobra_prep,cobra_prim,cobra_heap,
cobra_links,cobra_json,cobra_stub,cobra_match}` and `src_app/c_util`: a checker
binary contained translated engine bodies even when its own `cobra_main` had
been written by hand. `src/build/engine.zig` now builds the engine once from the
hand-written modules (`zibra_pattern`, `zibra_lex`, `zibra_eval`,
`zibra_output`, `zibra_heap`, `zibra_driver`, `zibra_library`,
`zibra_analysis`, `zibra_te`, `zibra_parse`, `zibra_eval_prog`) plus the three
patched copies `zibra` itself links (`zibra_engine_lib`, `zibra_engine_prep`,
`zibra_prog`), and `zibra` and every ported checker import the same instances.

What a ported checker binary therefore contains, beyond its own `run`:

* the hand-written engine modules, reachable from `main` → `zibra_driver` →
  `cobra_main` → the checker;
* the three patched copies. They are the same files `zibra` links: their
  bodies are one-line delegations to hand-written code, what stays is the
  exported ABI seam (`intermediate/generated/…`, produced by `tools/patch_*.zig`);
* `reference/generated/src/cobra_prim.zig`, which defines the token list, the
  cursor and the `cobra_*` accessors. `zibra` links it too; it is hand-written
  code's declared ABI, not a `src_app` body.

No `src_app` translated body is left in a ported checker, and no translated
*engine* body either. Measured on the installed binaries (`nm`), the count of
`cobra_lex.nextchar` (the generated lexer) and `cobra_prep.typedefs` (the
generated driver) is:

| binary | `cobra_lex.nextchar` | `lex.source.nextchar` (hand-written) | `cobra_prep.typedefs` | `driver.typedefs` |
|---|---:|---:|---:|---:|
| `zibra` | 0 | 1 | 0 | 4 |
| `zibra-ident_check` | 0 | 1 | 0 | 4 |
| `zibra-find_stats` | 0 | 1 | 0 | 4 |
| `zibra-cfg` (unported) | 2 | 0 | 1 | 0 |
| `zibra-cwe` (unported) | 2 | 0 | 1 | 0 |
| `zibra-find_taint` (unported) | 2 | 0 | 1 | 0 |

So a ported checker binary is made of the same engine units as `zibra` plus its
own `src/apps/<name>.zig`; an unported one still carries the translated engine.

One name had to move for this to link: `src/library/main_loop.zig` used to
`export` the interactive `cobra_main`. A checker defines the same C symbol, so
the loop is now a plain function and each process entry binds the name —
`main.zig` for the CLI, `apps_entry.zig` for a checker. `tools/instrument.zig`
removes that binding from the thread-trace copy, which links the generated
`cobra_lib` and its own `cobra_main`.

## 2. The table

`C` is the pinned C file's line count, `Zig` the port's. `Ir` is
`callgrind` whole-program instruction count for `-n docs/evidence/aux-input.txt`
(new ÷ pre-change translated binary), `ReleaseSafe`, x86_64-linux-musl.

| checker | C | Zig | state | differential | Ir |
|---|---:|---:|---|---|---:|
| `ident_check` | 15 | 46 | hand-written | 18/18 corpus, 5/5 edge | −8.7 % |
| `ident_length` | 16 | 36 | hand-written | 18/18 corpus, 5/5 edge | −8.7 % |
| `flatten` | 21 | 46 | hand-written | 18/18 corpus, 5/5 edge | −8.6 % |
| `switch_default` | 27 | 73 | hand-written | 18/18 corpus, 5/5 edge | −8.7 % |
| `ifelseif` | 36 | 78 | hand-written | 18/18 corpus, 5/5 edge | −8.7 % |
| `deref` | 42 | 82 | hand-written | 18/18 corpus, 5/5 edge | −8.7 % |
| `nr_cases` | 42 | 83 | hand-written | 18/18 corpus, 5/5 edge | −8.7 % |
| `fct_param_counts` | 44 | 69 | hand-written | 18/18 corpus, 5/5 edge | −8.7 % |
| `abstract` | 49 | 129 | hand-written | 18/18 corpus, 5/5 edge | −8.6 % |
| `igrep` | 63 | 95 | hand-written | 18/18 corpus, 5/5 edge, 6 `-e`/`-f` cases | −8.6 % |
| `lf` | 68 | 139 | hand-written | 18/18 corpus, 5/5 edge, 5 `-f` cases | −8.6 % |
| `float` | 71 | 153 | hand-written | 18/18 corpus, 5/5 edge, 3 division cases | −8.8 % |
| `find_stats` | 76 | 190 | hand-written | 18/18 corpus, 5/5 edge | −8.7 % |
| `misra2004` | 90 | 156 | hand-written | 18/18 corpus, 5/5 edge, 3 rule cases | −9.7 % |
| `nomacros` | 42 | 97 | hand-written | 18/18 corpus, 5/5 edge, `-cpp` usage | −8.7 % |
| `stmnt_per_line` (standalone) | 54 | 128 | hand-written | 6/6 (empty, 255/256 `;`, 4094-byte line, missing file) | — |
| `rule23_rule31` | 115 | 168 | hand-written | 18/18 corpus, 5/5 edge, 4 directive cases | −8.3 % |
| `binop` | 162 | 269 | hand-written | 18/18 corpus, 5/5 edge, 6 mix cases | −10.4 % |
| `cfg` | 173 | 385 | hand-written | 18/18 corpus, 5/5 edge, 7 `-f`, 6 DOT | −9.7 % |
| `duplicates` | 561 | 931 | hand-written | 18/18 corpus, 5/5 edge, 16 modes | ¹ |
| `scope_check` | 477 | 617 | hand-written | 18/18 corpus, 5/5 edge, 8 modes | −8.8 / −18.1 % |
| `json_convert` (standalone) | 484 | 809 | hand-written | 14 fixtures, 7 options | +86 % ² |
| `cwe_468` | 99 | — | translated | — | — |

| `cwe` (+10 `cwe_*` units) | 188 + 2,819 | — | translated | — | — |
| `c_util` (shared by `cwe*`) | 359 | — | translated | — | — |
| `cwe_134` | 206 | — | translated | — | — |
| `cwe_170` | 218 | — | translated | — | — |
| `cwe_805` | 255 | — | translated | — | — |
| `cwe_131` | 285 | — | translated | — | — |
| `cwe_197` | 312 | — | translated | — | — |
| `find_taint` (+`_tbl`, `_cfg`) | 1,612 + 726 | — | translated | — | — |
| `cwe_416` | 370 | — | translated | — | — |
| `cwe_457` | 454 | — | translated | — | — |
| `cwe_120` | 481 | — | translated | — | — |
| `cwe_119` | 599 | — | translated | — | — |

`c_util.c` (359 lines) lives in the frontend archive (`front`), which only
translated checkers and the reference build still use. Every `cwe_*` unit links
it; it moves with the `cwe` family. `json_convert` (484 lines) is a standalone
program built through `standalone_names`; its own row is in the utilities
table above.

² `json_convert` costs 106.8 M Ir against the C's 57.4 M on a 2,000-record
file (`-sarif`). It reads the file twice, as the C does; the rest is the
substring search: glibc's `strstr` is SSE2 and Zig's `std.mem.indexOf` is not
(musl's `strstr` measured slower still, 116.7 M, and was reverted). The five
per-line scans are the C's own five.

¹ `duplicates` has no Ir ratio: the pre-change translated binary *aborts* under
`callgrind` (its null-value panic fires at a heap layout valgrind produces), so
the two totals are not comparable. The new binary's whole-program total on
`-n --MinLength=10 dup/one.c dup/two.c` is 665,118,673 Ir, most of it the C's
own 2²⁶-bucket walk.

Shared code: `src/apps/checker/token.zig` (230 lines) is the walk and the C
accessors, `src/apps/checker/emit.zig` (44) the two printing helpers
(`cobra_tag`, `cobra_range`) that `igrep`, `lf` and `float` used.

## 3. Differential method

Per checker, three binaries run with identical `argv` and the same working
directory, and stdout, stderr and the termination status are compared byte for
byte:

1. the pinned C build — `zig cc -O2 -std=c99 -UNDEBUG -DYY_NO_INPUT -fcommon`
   over `reference/upstream/src_app/<name>.c` plus the eight engine units,
   `src_app/c_util.c`, `-lm -lpthread`;
2. the pre-change translated binary (`zig-out/bin/zibra-<name>` at
   `fad7714e`);
3. the new binary.

The corpus is 18 cases per checker: `docs/evidence/aux-input.txt`, a
control-flow fixture with nested `switch`/`else if`/dereference/parameter-list
shapes, `empty.c`, a comments-only file, an identifier-length file, a
function-pointer file, `reference/upstream/src/cobra_stub.c` and
`cobra_prim.c` (real sources), two multi-file runs, `-C++`, `-text`, `-n -tok`.

The edge cases are 5 per checker: a missing file (the C reads a null head —
SIGSEGV 139), an unbalanced `switch`, an unclosed `if` body, a file whose last
line is `int f(`, and a two-file run.

The rule-specific cases are: `float` on a declaration list with `*`, arrays,
initialisers, `/=`, and a division by a non-float; `igrep` with and without
`-f`, a target that is not found, and two files; `lf` with `-v` and with
`-f` names that appear in several files; `misra2004` on a file with a C++
comment, a nested comment, a trigraph in a string and a `#include` after code,
and with `-cpp`; `nomacros` with `-cpp` (usage and exit 1); `find_stats` on
`reference/upstream/src/cobra_sym.c` (the documented SIGSEGV regression).

In-tree, `zig build test`'s `every background checker …` test now runs every
checker over `docs/evidence/aux-input.txt` **and** a new
`docs/evidence/aux-control.txt`, comparing the C reference against the
candidate — so a future engine change that alters a checker's output fails the
suite, ported or not.

## 4. Deviations found, and decisions

1. **`ident_check` starts at the cursor, not at the head.** The C assigns
   `q = prim` (the head, the default answer) but walks from `cur`, which
   preprocessing may have moved. The first port rewound to `prim` and printed a
   different identifier for `#define` input; the differential corpus caught it.
2. **A null head ends on SIGSEGV, in both.** With no tokens at all (a file that
   cannot be opened) the C reads `q->txt` through null and dies with status
   139. `ReleaseSafe` Zig turns that read into a checked panic (status 134, what
   the translated binary did). `token.die_like_c` raises `SIGSEGV` instead, so
   stdout is as empty, stderr as silent and the status identical to the C.
   `ifelseif` and `fct_param_counts` use it for the same reason (a body that
   runs off the token list, a parameter list with no first token).
3. **Function-local `static` state is not kept.** `deref.c`'s `last_op` is a
   `char *` that only ever holds `"*"` or `""`; it is a `bool` in the port.
4. **No allocation in a checker.** `ident_check` and the other seven allocate
   nothing; every buffer they need is the engine's token list. `abstract.c`,
   which builds a name table, will allocate once at start-up from the token
   count when it is ported.
5. **The checkers' `argv` is the process's own.** `apps_entry.zig` takes
   `std.process.Init.Minimal`, so no arena, environment map or I/O layer is
   created, and `-F` file lists are edited in place exactly as the C edited the
   real `argv`. This is also why the whole-program Ir drop is uniform (−8.7 %)
   across eight different checkers: the translated binaries paid for a
   `SafeAllocator` arena, and the ports do not.
6. **Two pre-existing translated-vs-C differences are gone.** For stdin input
   the translated `ident_check` printed `EOF` where the C prints `int`; the port
   matches the C. For a missing file the translated binary aborted (134) where
   the C segfaults (139); the port matches the C.
7. **`lf` cannot hang, by design.** `lf.c`'s statement rewind is
   `do { LAST; } while (!MATCH(";") && !MATCH("}") && !TYPE("cpp"))`. When the
   requested function is the file's first token there is no such boundary
   before the head: the C steps off the front, gets a null cursor, matches
   nothing, and spins forever. Measured on the pinned build: `lf -f f` on
   `int f(int a) { return a; }` as the whole file never terminates; the same
   function after `int pre;` prints three lines. The port treats the head as
   the statement start and prints from there (three lines), so it terminates
   where the C did not; every input on which the C terminates is unaffected.
   This is the only behaviour difference in the two batches, and it exists
   because Tiger Style forbids an unbounded loop.
8. **`abstract` and `float` reserve their name tables once.** The C `malloc`s
   one block per new name and grows a linked list without a bound. Both ports
   `emalloc` one open-addressing table at the start of `run`, sized `2 ×
   (tnew + 1)` entries (a power of two) from the engine's token count: the
   number of distinct names cannot exceed the number of tokens, so the table
   cannot fill, and a fill would panic with a message rather than corrupt the
   numbering. The caller ids are 121 and 122; they are only visible in the
   heap's `-MaxMem` diagnostics, where the C showed libc's `malloc`.
9. **`find_stats` keeps four C null dereferences.** A file that ends inside a
   preprocessor line, a `type` token with no predecessor, a `type` at the end of
   the list, and an identifier as the last token all make the C read through
   null; the port dies with `die_like_c`, so `-n reference/upstream/src/cobra_sym.c`
   terminates on SIGSEGV (139) exactly as the C and the translated unit do.
10. **`stmnt_per_line` borrows its file names and keeps the C's `assert`.** The
    C `malloc`s a copy of each name; the port stores the `argv` pointer (nothing
    writes to `argv`, and the strings outlive the report). A line with 256 or
    more semicolons trips `assert(cnt < NRMAX)`; the port calls `__assert_fail`
    with the C's expression, file, line and function, so the musl message and
    the SIGABRT status are the reference's. The file name in that message is the
    relative path the reference build was compiled with, which is also what the
    translated unit printed.
11. **`duplicates` keeps the C's 2²⁶-bucket table and its null reads.**
    `frag[1 << 26]` stays 512 MiB, because that request is what `-MaxMem`
    measures: with `-MaxMem 20` the C stops with `cobra: exceeding max memory of
    20 MB` and exits 1, and a smaller table would let the run continue. The
    index/remainder split is the C's (`26 + 38` bits of the same `u64`), the
    empty bucket is zero (the heap clears the block, as the C's `emalloc` does),
    and node 0 is the null index so the C's own "stop at the sentinel" loops map
    1:1. Where the C reads a null token pointer — the forward walk in
    `extend_matches` past the end of a file, which happens whenever one file
    repeats a block — the port dies with SIGSEGV 139, measured on
    `dup/q1.c dup/q2.c` (`ref==new status=139`) while the translated binary
    aborts 134. The one branch no fixture reached is the patch *printing*
    (`patch_cnt > 0`): every constructed corpus either found no consecutive
    pair within `GapLimit` (`1 duplicates found, 0 are patches` in both) or made
    the C itself crash. The guards before it are transcribed 1:1 and compared in
    both directions. Under `-MaxMem` the heap's `out of memory (N bytes …)`
    count differs by 16–48 bytes between the C, the translated binary and this
    build — all three differ pairwise, so it is the engine heap's accounting,
    not this port.
12. **`cfg`'s frames replace its recursion.** `cfg.c`'s `graph()` and `block()`
    call each other once per nested block. The port keeps the suspended
    `graph()` frames in one fixed array (`max_frames = 1 << 16`, 40 bytes each,
    `.bss`), the way `src/te/automaton.zig` keeps clone frames, and panics by
    name on overflow. Measured: the capacity cannot be reached before the
    engine gives up — a file nesting 9,000 blocks makes the pinned C *and* the
    port die in the same place (both SIGSEGV, before `cobra_main`), and at
    70,000 the hand-written lexer panics with an integer overflow in `zibra`,
    the pre-change checker and the port alike. The DOT text is compared by
    building a copy of the C with the `no_match` gate removed and the port with
    the same gate temporarily bypassed: six functions, 27/4/10/8/13/7/13 lines,
    byte-identical.
13. **`binop`'s nesting bound.** `binop.c` indexes `N[256]` with
    `q->round + q->bracket`; a nesting deeper than 255 writes past the array.
    The port states the bound and panics with a message instead of corrupting
    its own tables. No input in the corpus or the repository's sources reaches
    it (255 nested `(`/`[]` levels in one expression).
16. **`rule23_rule31`'s recursive print is a loop.** The C lists the open
    `#if`s with a recursive `reverse_print`; the port walks its own stack from
    the bottom, which is the same order, and the stack itself is a reserved
    array rather than an `emalloc` chain with a free list.
18. **`scope_check` is one bucket walk, not `Ncore` threads.** The C starts one
    `pthread` per core over the 4096 identifier buckets and sums the per-core
    counters after the join. Every `checkit` writes only into its own
    identifier's token, and the report's order is the token order of the three
    print passes, so the serial walk produces the same bytes; measured with
    `-N1`, `-N2` and the default on four sources, byte-identical to the C.
    `set_multi()` is not called: it reserves `tokrange`, `t_id` and `thrl`,
    which neither this program nor the JSON writer reads. `-runtimes` prints
    wall-clock time and is therefore not compared (the format is the C's).
19. **`json_convert` counts before it allocates.** The C `malloc`s a report per
    record; the port runs the parser's own scan once with `counting` set to
    reserve one record array, one set array and one string area (upper bounds:
    every report comes from one field event, every copy is one field buffer),
    then reads the file once more in the phase the counts select — two passes,
    like the C's own two phases. A field value longer than 511 bytes is
    truncated and terminated (the C's `strncpy` leaves no terminator and its
    next `strlen` runs past the buffer). `-V` prints `argv[0]`, so the two
    binaries' lines differ only in the path, as they always did.
20. **A false assertion found and removed.** `token.rewind` asserted that the
    head has no predecessor. Preprocessing can leave `prim` on a token whose
    `prv` is set, and `scope_check` rewinds after it: the assertion panicked
    (`measured` on `int x;`). It is removed and replaced by the field-layout
    check, with the reason written in `token.zig`.
17. **Helper functions that the C left with external linkage are private.**
    `deref.c`'s `s_match`, `abstract.c`'s `newname`, `find_stats.c`'s
    `add_type`/`report`, `misra2004.c`'s `s_match` and the two `cobra_line`
    functions are global in the C only because the file forgot `static`;
    nothing outside the program can call them and `c_api.h` declares none of
    them. The ports make them private.

## 5. Gates (batches 1–6)

One at a time, `-j1`, after `free -g`, in
`/home/a/.local/share/opencode/worktree/544560/rw-apps` (branch `rw-apps`):

| step | result |
|---|---|
| `zig build --release=safe -j1` | exit 0 |
| `zig build apps --release=safe -j1` | exit 0 |
| `zig build test --release=safe -j1 --summary all` | `132/132 steps succeeded; 31/31 tests passed` |
| `zig build test-replay --release=safe -j1` | `56/56 units identical` on all four targets |
| `zig build test-src --release=safe -j1 --summary all` | `9/9 steps succeeded; 240/240 tests passed` |
| style gate (`--gate src web integrations tools main.zig apps_entry.zig`) | `unvalidated=0`; `over_len=12 over_cols=47 lines_over_cols=103` are the pre-existing baseline (unchanged) |

`src/apps` + `apps_entry.zig`: 243 functions, `over_len=0 over_cols=0
low_assert=0 lines_over_cols=0 unvalidated=0`, 2.0 assertions per function.

`test-replay` needs the retained intermediates (`intermediate/src`,
`intermediate/src_app`, `intermediate/rules`, `intermediate/targets/*`), which
are build products of the translation run and are not checked in; they were
copied from the pinned checkout, as in earlier streams. No generated file was
edited.

## 6. Not ported yet, and why

Two checkers are still translated. Each was read before it was deferred; the
reason is a concrete structural obstacle, not its size alone.

* **`cwe` + `cwe_119` … `cwe_805` (11 units, 188 + 2,819 C lines)** share
  `c_util.c` (359 lines): `mark_fcts`, `reset_fcts`, `clear_marks` and the
  `cwe_args` hand-off. `c_util.c` is compiled into the frontend archive that
  only translated checkers and the C reference use. The family is one program:
  porting `cwe` alone would leave the ten rules translated, and porting the ten
  without `c_util` is impossible. They move together, with `c_util`.
* **`find_taint` + `find_taint_tbl` + `find_taint_cfg` (2,338 lines)** was this
  round's target. **Round 7 ported none of it**: the three units are 74 C
  functions — `find_taint.c` 51 (12 thread sites, 17 JSON sites, its own
  `Cfg`/`C_BASE` configuration and the five taint phases), `find_taint_tbl.c` 8
  and `find_taint_cfg.c` 15 — and that is more than one round's verified work.
  `zibra-find_taint` still links the three translated units and defines 59
  family symbols. The measured plan is in §7 below; nothing was started
  because a half-ported family is still a translated binary, and an unverified
  phase rewrite would have to be reported as such anyway.

The cross-target mirror (`src/build/platforms.zig`, `add_cross_app`,
`add_cross_standalone`) still builds the translated units for every checker.
Those trees cannot be built at all yet (`docs/tasks.md`), so switching them
without being able to run them would be unverified; the native `apps` step is
what this record covers.

## 7. `find_taint`: the measured plan

The family is one program in three units, and the app links all three, so the
unit is the step: porting one unit only pays off with the other two done. What
follows is what was measured this round, so the next round starts with numbers
rather than guesses.

### 7.1 What has to move

| unit | C lines | functions | what it owns |
|---|---:|---:|---|
| `find_taint.c` | 1,612 | 51 | the five phases (`phase_zero` … `phase_three`), the source/target/propagator searches, `find_taints`, `find_taintable`, the warnings and `cobra_main` |
| `find_taint_tbl.c` | 315 | 8 | the two taint tables and their lookups: `t_hash`, `TaintedReturn`, `taint_init`, `param_is_tainted`, `is_param_tainted`, `search_returns`, `is_return_tainted`, `reset_tables` |
| `find_taint_cfg.c` | 411 | 15 | the rule tables read from `$C_BASE`/`--cfg`: `new_config`, `handle_taintsources`, `handle_importers`, `is_propagator`, `cfg_ignore`, `start_args`, `pick_arg`, `next_arg`, `taint_configs`, … |

Dependencies that already exist hand-written: `src/library/` (`json_match`,
`show_bindings` is taint's own), `src/analysis/` (the token marks it reads),
`src/workers/` (a pool, but shaped for token ranges — see below).

### 7.2 The tables, and the bit budget

The C's tables are **not** open addressing. `find_taint_tbl.c` has

```c
#define TPSZ 128          // must be a power of 2
Tainted *tainted_param[TPSZ];    // one array per core
Tainted *tainted_return[TPSZ];   // one array per core
```

with `index = t_hash(name) & (TPSZ - 1)`: **7 index bits**, and a *sorted
linked chain* per bucket (insertion keeps `strcmp` order; `is_param_tainted`
stops at the first name greater than the one it wants). The arrays are filled
only through `hmalloc`, so the C's table never "fills": the chain grows, and the
only limit is the per-core heap, whose `emalloc` on exhaustion prints
`"<caller>: out of memory (<used> bytes - wanted <n> more)"`, then `memusage()`,
then `exit(1)` — with caller 13/14 for `TaintedReturn`'s node and name, 15/16
for `param_is_tainted`'s.

The port therefore keeps the C's shape — 7-bit bucket index, sorted chain,
insertion after the predecessor — because the order is observable:
`param_is_tainted` stores *several* entries per name (one per `src` position),
and `is_param_tainted` scans them and picks the one with the smallest
`|src->seq - cur->seq|`, not the first in chain order. Open addressing would
have to visit every entry for a name; a bucket chain already does.

The capacity is the one bound the C's structure admits: every `Tainted` node is
one `(name, src token, pos)` triple, so **one node per token** is an upper bound
(`sizeof(Tainted)` is 40 bytes on x86_64). The port reserves
`tokens + 1` nodes once, from the engine heap, and panics by name on
exhaustion — unreachable, since the input has at most `tokens` tokens. Nothing
allocates afterwards; `reset_tables` clears the 128 heads per core, which is the
C's `memset` of the whole array.

### 7.3 The phases and the threads

`find_taint.c` starts work through `run_threads` (from `c_util.c`) at twelve
sites: `save_set_run`, `pre_scope_run`, `check_scope_run`, `prop_calls_run`,
`prop_params_run`, `prop_returns_run`, each with a `*_range(from, upto, cid)`
worker that walks one core's token range from `tokrange`. That is the *token
range* shape `src/workers/` already implements, so the pool can serve it — but
the workers write token marks (`mset` tags, `mark`, `bound`) and read the shared
taint tables under `do_lock`, so the marks have to agree with what
`src/analysis/` sets for the same tokens, which is the agreement the port must
prove per phase.

### 7.4 How to land it without a big-bang rewrite

The engine's own port used copy-and-patch: a tool copies the generated unit to
`intermediate/` and replaces each ported body with a one-line delegation
(`tools/patch_prep.zig`, `patch_library.zig`, `patch_workers.zig`,
`patch_prog.zig`). The taint family is the same shape: one module
(`zibra_taint`), one tool (`tools/patch_taint.zig`) that declares the ported
functions `extern` in the copy, and the app step compiling the *copies*. The
order that keeps every step verifiable:

1. `find_taint_tbl.c` — 8 functions, no threads, no JSON: the tables first, and
   the tool with them.
2. `find_taint_cfg.c` — 15 functions, pure parsing of the rule tables.
3. `find_taint.c` — the 51 functions of the phases, one phase per step, each
   compared against the pinned C on the rule/taint fixtures before the next.

Until step 3 is finished the checker still links translated bodies, and this
document says so per round.

### 7.5 The wiring the tool needs (worked out, not built)

The ported checkers use `apps_entry.zig`, which *defines* `cobra_main` and calls
`checker.run()`. A patched taint family cannot use it: the family's own
`cobra_main` is the program (it is the C file's entry, with its five phases),
and two definitions of the symbol do not link. So the app needs a second entry
root — `main` only, no `cobra_main`, `comptime { _ = @import("backend"); }` —
where `backend` is the aggregation the tool writes
(`intermediate/generated/src_app/taint.zig`, importing its three siblings
relatively, which a module rooted in that directory may do). The driver's call
to `cobra_main` then reaches the family's own, exactly as the C linked it.

The app step gets one more shape beside `add_port`: hand-written engine (as for
every ported checker) + that aggregation as `backend` + the entry without the
export. `zibra_taint` is attached to the aggregation, so the patched copies'
delegations resolve.
