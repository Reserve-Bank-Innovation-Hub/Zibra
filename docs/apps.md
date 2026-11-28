# Auxiliary checkers in hand-written Zig

`reference/generated/src_app/` holds 39 translated units (69,047 lines) from 37
C files in `reference/upstream/src_app/` (8,892 lines). They build the 22
auxiliary checkers `zig build apps` installs (`zibra-abstract`, `zibra-cwe`,
`zibra-find_taint`, …). This is the running record of replacing them one
program at a time.

Status: **in progress**. Twenty-two of the 23 auxiliary programs are
hand-written (`ident_check`, `ident_length`, `flatten`, `switch_default`,
`ifelseif`, `deref`, `nr_cases`, `fct_param_counts`, `abstract`, `nomacros`,
`igrep`, `lf`, `float`, `find_stats`, `misra2004`, `binop`, `rule23_rule31`,
`cfg`, `duplicates`, `scope_check`, and the whole `cwe` family with `c_util`),
plus the two standalones `stmnt_per_line` and `json_convert`. One checker still
runs translated units: `find_taint` (its 3 units). By C lines, 5,864 of the
8,892 are ported and 3,028 are not: 3,178 are the `cwe` family with `c_util`
(ported in round 8) and 2,338 are `find_taint` + `find_taint_tbl` +
`find_taint_cfg`.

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
| `zibra-cwe` | 0 | 1 | 0 | 4 |
| `zibra-find_taint` (unported) | 2 | 0 | 1 | 0 |

So a ported checker binary is made of the same engine units as `zibra` plus its
own `src/apps/<name>.zig`; an unported one still carries the translated engine.
`zibra-cwe` also went from 108 `reference.generated.src_app.*` symbols to none:
the whole family — the driver, the ten rule units and `c_util` — is
`src/apps/cwe.zig` and `src/apps/cwe/`, and the temporary module root
`cwe.zig` at the repository root (which only existed so the last translated
units could be imported) is deleted.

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
| `cwe` (driver, `cwe.c`) | 188 | 249 | hand-written | 75 corpus/mode cases, 5×56-file sweep, 8 stable `-N` cases | −9.2 / −39.7 % ³ |
| `cwe_468` | 99 | 119 | hand-written | as `cwe` | — |
| `cwe_134` | 206 | 229 | hand-written | as `cwe` | — |
| `cwe_170` | 218 | 267 | hand-written | as `cwe` | — |
| `cwe_805` | 255 | 297 | hand-written | as `cwe` | — |
| `cwe_131` | 285 | 317 | hand-written | as `cwe` | — |
| `cwe_197` | 312 | 413 | hand-written | as `cwe` | — |
| `cwe_416` | 370 | 553 | hand-written | as `cwe` | — |
| `cwe_457` | 454 | 650 | hand-written | as `cwe` | — |
| `cwe_120` | 481 | 511 | hand-written | as `cwe` | — |
| `cwe_119` | 599 | 729 | hand-written | as `cwe` | — |
| `c_util` (shared by `cwe*`) | 359 | 899 | hand-written | as `cwe` | — |
| `find_taint` (+`_tbl`, `_cfg`) | 1,612 + 726 | — | translated | — | — |

`c_util.c` (359 lines) has left the frontend archive (`front`) with the `cwe`
family: its operations are `src/apps/cwe/lists.zig` (the four list
operations), `marks.zig` (`mark_fcts`, `clear_marks`), `ranges.zig`
(`set_multi`), `pool.zig` (the arena) and `chain.zig` (`cwe_119_3`'s use
chain), with `abi.zig`, `cursor.zig` and `report.zig` shared by the rules: 942
lines together.
`json_convert` (484 lines) is a standalone program built through
`standalone_names`; its own row is in the utilities table above.

³ The two `cwe` ratios are whole-program `callgrind` counts for
`-n docs/evidence/aux-input.txt` (−9.2 %) and for
`-n reference/upstream/src/cobra_prep.c` (−39.7 %, 162.9 M → 98.2 M). The
second input is the one that pays for the C's per-node `hmalloc` chains:
`c_util.c` allocated a `TrackVar` and an `Lnrs` per name and line, and the port
hands both out of one arena reserved before the first rule (33,480 bytes used
of a 2,995,456-byte capacity on that file).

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

### 3.1 The `cwe` family

`zibra-cwe` is one program with fourteen entry points, so its differential runs
the whole binary, and each unit is compared by the part of the output it owns;
the harness (`/tmp/opencode/rw-cwe/diff.sh`, described in §3.2) runs the three
binaries with identical `argv` in the same directory and compares stdout, stderr
and the exit status byte for byte. The corpus is 75 strict cases:

* the two repository fixtures (`docs/evidence/aux-input.txt`,
  `aux-control.txt`), two hand-written CWE fixtures (one shape per rule, and a
  second one with nested control flow around a free and an uninitialised use),
  an empty file, a comments-only file, a file without a final newline, and a
  6,095-token file of 40 repeated functions;
* real sources: `src_app/cwe.c`, `cwe_119.c`, `cwe_120.c`, `cwe_416.c`,
  `cwe_457.c`, `c_util.c`, and `src/cobra_stub.c`, `cobra_prim.c`,
  `cobra_sym.c`, `cobra_prep.c`, `cobra_lex.c`;
* one- and two-file runs, `-v`, `--json`, `--json+`, `-terse`, `-terse -v`,
  every `--cweNNN` and `--cweNNN_M` option alone and in groups, `--json --json+`,
  the C's `--jsonx` quirk, `--help`, three unknown-option forms (`--bogus`,
  `--cwe999`, `-cwe`), a missing file, a missing file after a good one, a bare
  file name with no options, `-eol`, `-prune`, `-C++`, and `-N1`.

Result: **75/75 byte-identical to the pinned C build and to the pre-change
translated binary.**

The 11 `-N2/-N3/-N4` cases cannot use the same rule, because the oracle is not
deterministic there (deviation 23). Each binary runs three times; a case is
compared only when the C and the pre-change binary each produced the same bytes
three times, and the candidate must be stable in every case. Result: 8 cases
identical to both; in the other 3 an oracle itself changed between runs (the
candidate was stable in all 3 and matched the pre-change binary wherever that
one was stable), reported as `ORACLE-RACES`.)

Two `-N>1` modes are deliberately outside every comparison, because they cannot
match between two processes: `-runtimes` prints the elapsed time per rule, and
`-v` with more than one core prints the window table including the addresses of
the first and last token of each window. Measured: the pinned C and the
pre-change binary differ from each other on both, in the same way the port
differs from them. With one core (the default) `-v` prints only the
`cwe <rule>` lines and is compared.

### 3.1.1 The repository-wide sweep

Beyond the corpus, every C file under `reference/upstream/` (56 files: the
engine's `src/`, the `src_app/` units and the `rules/` examples) was run
through the pinned C build and the candidate with `-n` and with each of
`-terse`, `--json`, `--json+` and `-v`:

| mode | files | byte-identical |
|---|---:|---:|
| `-n` | 56 | 56 |
| `-n -terse` | 56 | 56 |
| `-n --json` | 56 | 56 |
| `-n --json+` | 56 | 56 |
| `-n -v` | 56 | 55 |

The single `-v` difference is `reference/upstream/src/cobra_heap.c`: the
verbose token count is 2,166 in the C and 2,163 in the candidate, printed by
the *engine's* `set_ranges`, before any checker code runs. It is not this
port's: `zibra-ident_check`, hand-written in an earlier round and not touched
here, prints the same 2,163, and the pre-change translated `zibra-cwe` prints
the C's 2,166 because it ran the translated engine. It is the hand-written
engine's preprocessing difference on that file, recorded here rather than
claimed as a `cwe` result.

### 3.2 The harness

`diff.sh` takes the candidate, runs `REF` (the pinned C build), `PRE` (the
pre-change translated binary) and `NEW` three times per case, and prints
`strict=<n> identical=<n> multicore=<n> identical=<n> unstable=<n>
failed=<n>`; `unstable` counts cases where one of the two oracles changed
between runs (reported as `ORACLE-RACES`, with which streams differ). It is not
checked in: it lives outside the tree because it needs the pinned C build and
the pre-change binary, both of which are build products, and the two CWE
fixtures it uses are described in §3.1 rather than shipped.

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

21. **The `cwe` family was ported one unit at a time, and the last one closed
    the seam.** While a rule was still translated, the app's module root was
    `cwe.zig` at the repository root — the only place from which a module may
    import both `src/apps/` and `reference/` — which pulled in the remaining
    translated units and called `run` in `src/apps/cwe.zig`. Each batch moved
    one rule from "linked as a translated unit" to "imported as a Zig module"
    and deleted its `comptime` import, so the binary linked fewer translated
    units after every batch and the differential above compared the whole
    program each time. When the last rule moved, `cwe.zig` was deleted and the
    table row became `src/apps/cwe.zig`. `build.zig`'s `translated_app` lost the
    branch that named `cwe.zig` (4 lines); nothing else outside `src/apps/cwe*`
    and `src/build/apps.zig` changed.
22. **`set_multi` is the C's own window division, and `run_threads` is the
    worker pool.** The fourteen entry points call `run_threads(f)` and the port
    does the same through `src/workers/`, which submits one task per window with
    the C's callback and core index and joins before returning; its single-core
    path is the C's direct call with timer `A`. Nothing in a report depends on
    the schedule: every rule writes only its own core's list and its own tokens'
    marks, the reports walk the token list, and the `-terse` counters are summed
    in core order after the join. `set_multi` publishes the same `count/Ncore`
    windows through the engine's `tokrange`, in one reserved array. The C's
    `set_thread()` (the `thrl` block) is not called: nothing in the family reads
    it, as `scope_check` already recorded.
23. **The C is not deterministic under `-N`, and the port is.** Measured on the
    pinned build with two input files and `-N2`: four runs in ten end on
    `error: double lock by 0, caller 10` and `cwe: … cobra_heap.c:285: …
    Assertion 'lock_held != ix' failed` (status 134); the other six print either
    1,614 or 1,521 bytes. The pre-change translated binary varies too (one abort
    in ten, and three distinct outputs in ten at `-N4`). Ten runs per `-N` on
    the two fixtures give 2–4 distinct outputs for the C and for the old binary;
    the port gives one at `-N1`, `-N2`, `-N3`, `-N4` and `-N8`, and that output
    is the one the oracles print when they do not race. Two independent causes,
    both pre-existing: `cwe_134`, `cwe_120_1` and `cwe_120_3` call
    `store_var`/`store_simple` with heap index **0** from every core, so two
    workers bump core 0's heap while holding different locks; and the engine's
    own preprocessing prints `cobra: internal error, nesting: n=1`
    nondeterministically at `-N4` (the C does this in 4 of 6 runs; the port
    prints it in the same proportion, because it is the same engine work). The
    port's arena has no per-core split and no lock (deviation 24), so the first
    cause is gone; the second is the engine's, not this family's. The
    differential rule that follows is in §3.1: strict at the default core count
    (which is 1 — `cobra_prep.c` has `int Ncore = 1;`) and at `-N1`; `-N>1` only
    where the oracle is stable.
24. **One arena replaces the per-core heaps.** `c_util.c` called
    `hmalloc(size, cid, n)` per record, so the records of a rule were spread over
    the per-core heaps and a later rule could not reuse them. The port reserves
    `tokens × 192 + Ncore × 4096` bytes once, before the first rule, and resets
    a single atomic bump cursor at the start of every rule (`pool.zig`). 192
    bytes per token covers six 32-byte records per token, which is the most one
    rule holds for one token (`cwe_120` keeps four call lists, `cwe_119_2` and
    `cwe_119_3` two each). Exhaustion panics with the rule's name and the
    capacity instead of growing a heap; measured peak on
    `reference/upstream/src/cobra_prep.c` (15,580 tokens) is 33,480 bytes of a
    2,995,456-byte capacity, 1.1 %, and on the 6,095-token fixture 8,960 bytes.
    The arena is the one place a `-MaxMem` run can differ from the C: the C's
    `out of memory (N bytes …)` diagnostic depends on its per-node allocation
    sequence, which the port does not reproduce; no `-MaxMem` case is in the
    corpus, and this is the same class of difference `scope_check` and
    `duplicates` recorded.
25. **`c_util.c`'s `reset_fcts` is not ported.** Nothing in `src_app/` calls it;
    it is dead code in the C. `reset_fcts` cleared every `mark`, which no rule
    would want (`mark_fcts` runs once on purpose).
26. **Two C overflows are bounds with names.** `cwe_170` indexes its per-core
    `Curly[128]` with `mycur->curly + 1` and `cwe_416`/`cwe_457` index
    `t[]`/`v[]`/`r[]` with the DFS depth, all without a bound; past the end the C
    writes into the next core's counters or its own frame slots. The port panics
    with `cwe_170: block nesting beyond 128 levels`, `cwe_416: walk deeper than
    1024 levels` or `cwe_457: walk deeper than 1024 levels` and exits 1.
    Measured on generated files: 140 nested blocks (`cwe_170`) give the pinned C
    a normal 95-byte report from a heap it has just written past, the pre-change
    binary a panic (134, `index out of bounds: index 128, len 128`), and the port
    exit 1 with the named message; 1,100 nested `if`s give the C an empty
    report and status 0, the pre-change binary the same 128 panic (it reaches
    `cwe_170` before `cwe_457`), and the port the same named exit. These are the only
    inputs found where the port refuses and the C "works": the C works by
    corrupting the core's neighbouring memory, which is not reproducible on
    purpose. The deepest brace nesting in `reference/upstream/src/`,
    `src_app/` and `rules/` is 12 (`cobra_te.c`), so the 128 bound is ten times
    further than any real source.
27. **`cwe_119_3`'s per-token chain is materialised, as the C did.** The C copied
    one 120-byte `Prim` per declaration line onto the token's `bound` chain and
    the report walks that chain oldest-first, warning once per declaration. The
    port keeps the same order and the same count in 24-byte `Link` records
    (`chain.zig`): the same Lnrs list is walked head-to-tail and each entry is
    prepended, which reverses it exactly as the C's prepend did. The chain is
    found through a table indexed by the token's `seq` (reserved once, 8 bytes
    per token) rather than through `Prim.bound`, because `bound` holds a token
    pointer in every other rule and the two kinds of value would otherwise have
    to be distinguished by the reader. The corpus reaches this rule (the
    fixtures print `cwe_119_3` lines with and without `cf lnr`), and the output
    is byte-identical.
28. **The report line formats are per rule, and the port keeps each one.** The
    C writes `"%s:%d: cwe_468: %s\n"` for one rule, `"%s:%d: cwe_197a, %s\n"`
    (a comma, not a colon) for another, `"%s:%d:  cwe_131: %s\n"` with two
    spaces for the 1310 mark, `"%s:%d: cwe_416: %s?\n"` (a question mark the
    message does not have) for `cwe_416`, `"%s:%d: cwe_120_3 %s\n"` (no colon)
    for `cwe_120_3`, and `cwe_197b` **without a newline**, so its line runs into
    the next one. `report.line(prefix, at)` therefore takes the C's prefix, and
    the two rules whose format is not `"%s:%d: <prefix>%s\n"` print through
    `printf` themselves. All of them are compared byte for byte.
29. **Fewer tokens than cores ends on SIGSEGV in both.** With `-N16` on a
    three-token file, `span` is 0 and every window but the last is
    `prim .. prim->prv`, whose `upto` is null; the first rule that compares
    `mycur->seq` against it dies. Measured: the pinned C and the port both exit
    139 with empty stdout; the pre-change translated binary aborted (134) on the
    same input. The port keeps the C's shape (`ranges.limit_of`) rather than
    repairing the window, because a repaired window would change which tokens
    each core visits.
30. **`cwe_457`'s report and `cwe_119_3`'s report use the C's own frames.** The
    other reports pre-scan for a mark and print `[` before the first line;
    `cwe_457` prints `[` lazily at the first record it writes and closes on
    whether it wrote one (`first_one`), and `cwe_119_3` walks the global cursor
    (`w` is `cur` in the C) to clear the 11930 marks. Both shapes are kept,
    because in JSON mode a mark can exist without a record (`no_display`) and
    the brackets then differ.

31. **`cwe_119_3`'s chain rides on `bound`, stale value included.** The C
    prepends one `Prim` copy per declaration line to `mycur->bound`, and
    `cwe_119_2` leaves a `bound` (a *token* pointer) on tokens it did not
    print — it clears the field only in the branch that prints. When a token
    carries both, the C's chain walk continues from the last `Prim` copy into
    the token list itself, reading each token's `lnr`, `jmp` and `nxt`. On
    `reference/upstream/src/cobra_prog.c` this makes the C's `-terse` count 0
    where a clean chain counts 9 (measured with a debug build of `cwe_119.c`
    that prints the chain length: every chain is length 1, and the report still
    walks 11,243 elements). The first port of this rule kept the chain in a side
    table and printed 9; the repository sweep caught it (`-terse` on
    `cobra_prog.c`). The chain is now `Prim` nodes on `bound`, exactly as the C
    built it, and `cobra_prog.c` matches in all five modes. The two places the
    C reads a chain element's `jmp` without checking it are the two places the
    port ends on SIGSEGV — the same `die_like_c` contract as every other null
    read in the family.

## 5. Gates (batches 1–6)

One at a time, `-j1`, after `free -g`, in
`/home/a/.local/share/opencode/worktree/544560/rw-apps` (branch `rw-apps`).
The `cwe` round's gates are in §5.1:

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
The `cwe` family's own files: 263 functions, 539 assertions, **2.05 per
function**; `over_len=0 over_cols=0 lines_over_cols=0 unvalidated=0` (the
whole-tree summary's `over_len=12 over_cols=47 lines_over_cols=103` is the
pre-existing baseline).

`test-replay` needs the retained intermediates (`intermediate/src`,
`intermediate/src_app`, `intermediate/rules`, `intermediate/targets/*`), which
are build products of the translation run and are not checked in; they were
copied from the pinned checkout, as in earlier streams. No generated file was
edited.

### 5.1 The `cwe` round (round 8)

One at a time, `-j1`, after `free -g`, in
`/home/a/.local/share/opencode/worktree/544560/rw-cwe` (branch `rw-cwe`, from
`3bdabe41`). Three batches: (1) `c_util`, the driver and `cwe_468`; (2)
`cwe_134`, `cwe_170`, `cwe_805`, `cwe_131`, `cwe_197`, `cwe_416`, `cwe_457`,
`cwe_120`; (3) `cwe_119`, the final switch (the root `cwe.zig` deleted, the
table row moved to `src/apps/cwe.zig`) and this record. Every batch passed the
same six gates before the next one started; the numbers below are the last
run's, on the final tree:

| step | result |
|---|---|
| `zig build --release=safe -j1` | exit 0 |
| `zig build apps --release=safe -j1` | exit 0 |
| `zig build test --release=safe -j1 --summary all` | `133/133 steps succeeded; 31/31 tests passed` (`run test 30 pass (30 total)`: the checker differential suite is among the 30) |
| `zig build test-replay --release=safe -j1` | `56/56 units identical` on all four targets |
| `zig build test-src --release=safe -j1 --summary all` | `9/9 steps succeeded; 240/240 tests passed` |
| style gate | `unvalidated=0`; `over_len=12 over_cols=47 lines_over_cols=103` are the pre-existing baseline (unchanged) |

`nm` on the installed binary: 0 `reference.generated.src_app.*` symbols (108
before), 0 `cobra_lex.nextchar`, 0 `cobra_prep.typedefs`.

Differential, per §3.1: **75/75 strict cases byte-identical** to both oracles;
of the 11 multi-core cases, 8 where the oracles were stable and identical, 3
where an oracle itself varied run to run (§3.1.1 for the sweep, which is 56
files × 5 modes). Ir: −9.2 % on `aux-input.txt`, −39.7 % on `cobra_prep.c`.

## 6. Not ported yet, and why

One checker is still translated.

* **`find_taint` + `find_taint_tbl` + `find_taint_cfg` (2,338 lines)** was
  round 7's target. **Round 7 ported none of it**: the three units are 74 C
  functions — `find_taint.c` 51 (12 thread sites, 17 JSON sites, its own
  `Cfg`/`C_BASE` configuration and the five taint phases), `find_taint_tbl.c` 8
  and `find_taint_cfg.c` 15 — and that is more than one round's verified work.
  `zibra-find_taint` still links the three translated units and defines 59
  family symbols. The measured plan is in §7 below; nothing was started
  because a half-ported family is still a translated binary, and an unverified
  phase rewrite would have to be reported as such anyway.

The `cwe` family's structural obstacle — `c_util.c` was compiled into the
frontend archive that only translated checkers use, so the ten rules could not
move without it — is gone: round 8 ported the whole family, `c_util.c`
included, in one branch with one differential run per unit (deviation 21), and
`c_util.c` is no longer in the frontend archive for the native build.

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
