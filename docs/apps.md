# Auxiliary checkers in hand-written Zig

`reference/generated/src_app/` holds 39 translated units (69,047 lines) from 37
C files in `reference/upstream/src_app/` (8,892 lines). They build the 22
auxiliary checkers `zig build apps` installs (`zibra-abstract`, `zibra-cwe`,
`zibra-find_taint`, …). This is the running record of replacing them one
program at a time.

Status: **complete**. All 22 checkers and all four standalone programs (two
utilities and the two `parallel_sort` rule examples) are hand-written. No build
step compiles a file under `reference/generated/`. `nm zig-out/bin/zibra`,
`zibra-cwe`, `zibra-find_taint` and
`zibra-cfg` each report 0 `reference.generated.src_app.*` symbols, 0
`cobra_lex.*`, one `lex.source.nextchar` and four `driver.typedefs` — the same
hand-written engine as the CLI. By C lines, 8,892 of 8,892 are ported. The
last 2,338 were `find_taint` + `find_taint_tbl` + `find_taint_cfg`.

The checkers: `ident_check`, `ident_length`, `flatten`, `switch_default`,
`ifelseif`, `deref`, `nr_cases`, `fct_param_counts`, `abstract`, `nomacros`,
`igrep`, `lf`, `float`, `find_stats`, `misra2004`, `binop`, `rule23_rule31`,
`cfg`, `duplicates`, `scope_check`, the whole `cwe` family with `c_util`, and
`find_taint`. Plus the standalones `stmnt_per_line` and `json_convert`.

## 1. How a checker is wired now

The C kept the split by linking `src_app/<name>.c` against the engine. The C
file defined only `cobra_main`. The rewrite keeps the same split:

| file | role |
|---|---|
| `src/build/apps.zig` | one table row for each program: name and the module root that owns its `cobra_main` (no row is `null` any more) |
| `apps_entry.zig` | the process entry every port shares: `main` forwards the process `argv` to the hand-written driver, `pub export fn cobra_main` runs `checker.run()` |
| `src/apps/<name>.zig` | one module for each checker. Exports exactly one function, `run` |
| `src/apps/checker/token.zig` | the `c_api.h` walk (`NEXT`, `LAST`, `MATCH`, `TYPE`, `FIND`, `cobra_txt`, `cobra_bfnm`, …) as Zig functions over the same globals |
| `src/build/engine.zig` | the engine as one reusable set of modules, shared by `zibra` and by every checker |

Before this work the native `apps` step compiled the checkers against
`reference/generated/src/{cobra_lex,cobra_prep,cobra_prim,cobra_heap,
cobra_links,cobra_json,cobra_stub,cobra_match}` and `src_app/c_util`: a checker
binary contained translated engine bodies even when its own `cobra_main` had
been written by hand. That Zig frontend archive (`zibra-frontend`) is deleted:
with every checker ported nothing depended on it, and deleting it is what makes
"no build step compiles a file under `reference/generated/`" structural rather
than a property of the current table. `src/build/engine.zig` now builds the engine once from the
hand-written modules (`zibra_pattern`, `zibra_lex`, `zibra_eval`,
`zibra_output`, `zibra_heap`, `zibra_driver`, `zibra_library`,
`zibra_analysis`, `zibra_te`, `zibra_parse`, `zibra_eval_prog`) plus the three
patched copies `zibra` itself links (`zibra_engine_lib`, `zibra_engine_prep`,
`zibra_prog`), and `zibra` and every ported checker import the same instances.

What a ported checker binary therefore contains, beyond its own `run`:

* the hand-written engine modules, reachable from `main` → `zibra_driver` →
  `cobra_main` → the checker.* the three patched copies. They are the same files `zibra` links: their
  bodies are one-line delegations to hand-written code, what stays is the
  exported ABI seam (`intermediate/generated/…`, produced by `tools/patch_*.zig`).* `reference/generated/src/cobra_prim.zig`, which defines the token list, the
  cursor and the `cobra_*` accessors. `zibra` links it too. It is hand-written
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
| `zibra-find_taint` | 0 | 1 | 0 | 4 |

So a ported checker binary is made of the same engine units as `zibra` plus its
own `src/apps/<name>.zig`. An unported one still carries the translated engine.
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
| `find_taint` + `_tbl` + `_cfg` | 2,338 | 3,554 | hand-written | 54 strict cases + 3 racy sets (57/57) | −1.5 / −45.8 % ³ |
| `json_convert` (standalone) | 484 | 809 | hand-written | 14 fixtures, 7 options | +86 % ² |
| `find_taint` (+`_tbl`, `_cfg`) | 1,612 + 726 | 3,554 | hand-written | 57 corpus cases, 15 real sources, `-N2/3/4`, 12 `-MaxMem` thresholds | −1.5 / −45.8 % ⁴ |

⁴ Whole-program `callgrind` for `taint-positive.c` (−1.5 %) and
`reference/upstream/src/cobra_lib.c` (−45.8 %, 219.8 M → 119.1 M). The family is
reached through 74 marker-guarded delegations that `tools/patch_taint.zig`
writes into copies under `intermediate/generated/taint/`. The copies stay in
the link as declaration and delegation shells, with no generated body.

`c_util.c` (359 lines) has left the frontend archive with the `cwe`
family: its operations are `src/apps/cwe/lists.zig` (the four list
operations), `marks.zig` (`mark_fcts`, `clear_marks`), `ranges.zig`
(`set_multi`), `pool.zig` (the arena) and `chain.zig` (`cwe_119_3`'s use
chain), with `abi.zig`, `cursor.zig` and `report.zig` shared by the rules: 942
lines together. `find_taint` took four of its functions and carries its own
copies in `src/apps/find_taint/util.zig` (§7.6, deviation 2). Folding them back
into `src/apps/cwe/` is a cleanup, not a parity item.
`json_convert` (484 lines) is a standalone program built through
`standalone_names`. Its own row is in the utilities table above.

³ The two `cwe` ratios are whole-program `callgrind` counts for
`-n docs/evidence/aux-input.txt` (−9.2 %) and for
`-n reference/upstream/src/cobra_prep.c` (−39.7 %, 162.9 M → 98.2 M). The
second input is the one that pays for the C's for each node `hmalloc` chains:
`c_util.c` allocated a `TrackVar` and an `Lnrs` for each name and line, and the port
hands both out of one arena reserved before the first rule (33,480 bytes used
of a 2,995,456-byte capacity on that file).

² `json_convert` costs 106.8 M Ir against the C's 57.4 M on a 2,000-record
file (`-sarif`). It reads the file twice, as the C does. The rest is the
substring search: glibc's `strstr` is SSE2 and Zig's `std.mem.indexOf` is not
(musl's `strstr` measured slower still, 116.7 M, and was reverted). The five
for each line scans are the C's own five.

³ `find_taint` is measured on two corpora, because they weigh its phases
differently: `docs/evidence/taint-positive.c` (14 lines, 3.66 M Ir against the
pre-change 3.71 M, −1.5 %) and `reference/upstream/src/cobra_lib.c` (4,100
lines, 119.1 M against 219.8 M, −45.8 %). The C reference is 3.74 M and 205.4 M
on the same two. §7.4 has the for each batch totals.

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

1. the pinned C build — `zig cc -target x86_64-linux-musl -O2 -std=c99
   -UNDEBUG -DYY_NO_INPUT -fcommon` over `reference/upstream/src_app/<name>.c`
   plus the eight engine units, `src_app/c_util.c`, `-lm -lpthread` (the
   target matters: the checker's own target is musl, and an assertion message
   is printed by the C library).2. the pre-change translated binary (`zig-out/bin/zibra-<name>` at
   `fad7714e`).3. the new binary.

The corpus is 18 cases for each checker: `docs/evidence/aux-input.txt`, a
control-flow fixture with nested `switch`/`else if`/dereference/parameter-list
shapes, `empty.c`, a comments-only file, an identifier-length file, a
function-pointer file, `reference/upstream/src/cobra_stub.c` and
`cobra_prim.c` (real sources), two multi-file runs, `-C++`, `-text`, `-n -tok`.

The edge cases are 5 for each checker: a missing file (the C reads a null head —
SIGSEGV 139), an unbalanced `switch`, an unclosed `if` body, a file whose last
line is `int f(`, and a two-file run.

The rule-specific cases are: `float` on a declaration list with `*`, arrays,
initializers, `/=`, and a division by a non-float.`igrep` with and without
`-f`, a target that is not found, and two files.`lf` with `-v` and with
`-f` names that appear in several files.`misra2004` on a file with a C++
comment, a nested comment, a trigraph in a string and a `#include` after code,
and with `-cpp`.`nomacros` with `-cpp` (usage and exit 1).`find_stats` on
`reference/upstream/src/cobra_sym.c` (the documented SIGSEGV regression).`find_taint`'s 50-case corpus is §7.5.

In-tree, `zig build test`'s `every background checker …` test now runs every
checker over `docs/evidence/aux-input.txt` **and** a new
`docs/evidence/aux-control.txt`, comparing the C reference against the
candidate — so a future engine change that alters a checker's output fails the
suite, ported or not.

### 3.1 The `cwe` family

`zibra-cwe` is one program with fourteen entry points, so its differential runs
the whole binary, and each unit is compared by the part of the output it owns. The harness (`/tmp/opencode/rw-cwe/diff.sh`, described in §3.2) runs the three
binaries with identical `argv` in the same directory and compares stdout, stderr
and the exit status byte for byte. The corpus is 75 strict cases:

* the two repository fixtures (`docs/evidence/aux-input.txt`,
  `aux-control.txt`), two hand-written CWE fixtures (one shape for each rule, and a
  second one with nested control flow around a free and an uninitialized use),
  an empty file, a comments-only file, a file without a final newline, and a
  6,095-token file of 40 repeated functions.* real sources: `src_app/cwe.c`, `cwe_119.c`, `cwe_120.c`, `cwe_416.c`,
  `cwe_457.c`, `c_util.c`, and `src/cobra_stub.c`, `cobra_prim.c`,
  `cobra_sym.c`, `cobra_prep.c`, `cobra_lex.c`.* one- and two-file runs, `-v`, `--json`, `--json+`, `-terse`, `-terse -v`,
  every `--cweNNN` and `--cweNNN_M` option alone and in groups, `--json --json+`,
  the C's `--jsonx` quirk, `--help`, three unknown-option forms (`--bogus`,
  `--cwe999`, `-cwe`), a missing file, a missing file after a good one, a bare
  file name with no options, `-eol`, `-prune`, `-C++`, and `-N1`.

Result: **75/75 byte-identical to the pinned C build and to the pre-change
translated binary.**

The 11 `-N2/-N3/-N4` cases cannot use the same rule, because the oracle is not
deterministic there (deviation 23). Each binary runs three times. A case is
compared only when the C and the pre-change binary each produced the same bytes
three times, and the candidate must be stable in every case. Result: 8 cases
identical to both. In the other 3 an oracle itself changed between runs (the
candidate was stable in all 3 and matched the pre-change binary wherever that
one was stable), reported as `ORACLE-RACES`.)

Two `-N>1` modes are deliberately outside every comparison, because they cannot
match between two processes: `-runtimes` prints the elapsed time for each rule, and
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
pre-change translated binary) and `NEW` three times for each case, and prints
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
   different identifier for `#define` input. The differential corpus caught it.
2. **A null head ends on SIGSEGV, in both.** With no tokens at all (a file that
   cannot be opened) the C reads `q->txt` through null and dies with status
   139. `ReleaseSafe` Zig turns that read into a checked panic (status 134, what
   the translated binary did). `token.die_like_c` raises `SIGSEGV` instead, so
   stdout is as empty, stderr as silent and the status identical to the C.
   `ifelseif` and `fct_param_counts` use it for the same reason (a body that
   runs off the token list, a parameter list with no first token).
3. **Function-local `static` state is not kept.** `deref.c`'s `last_op` is a
   `char *` that only ever holds `"*"` or `""`. It is a `bool` in the port.
4. **No allocation in a checker.** `ident_check` and the other seven allocate
   nothing. Every buffer they need is the engine's token list. `abstract.c`,
   which builds a name table, will allocate once at start-up from the token
   count when it is ported.
5. **The checkers' `argv` is the process's own.** `apps_entry.zig` takes
   `std.process.Init.Minimal`, so no arena, environment map or I/O layer is
   created, and `-F` file lists are edited in place exactly as the C edited the
   real `argv`. This is also why the whole-program Ir drop is uniform (−8.7 %)
   across eight different checkers: the translated binaries paid for a
   `SafeAllocator` arena, and the ports do not.
6. **Two pre-existing translated-vs-C differences are gone.** For stdin input
   the translated `ident_check` printed `EOF` where the C prints `int`. The port
   matches the C. For a missing file the translated binary aborted (134) where
   the C segfaults (139). The port matches the C.
7. **`lf` cannot hang, by design.** `lf.c`'s statement rewind is
   `do { LAST; } while (!MATCH(";") && !MATCH("}") && !TYPE("cpp"))`. When the
   requested function is the file's first token there is no such boundary
   before the head: the C steps off the front, gets a null cursor, matches
   nothing, and spins forever. Measured on the pinned build: `lf -f f` on
   `int f(int a) { return a; }` as the whole file never terminates. The same
   function after `int pre;` prints three lines. The port treats the head as
   the statement start and prints from there (three lines), so it terminates
   where the C did not. Every input on which the C terminates is unaffected.
   This is the only behavior difference in the two batches, and it exists
   because Tiger Style forbids an unbounded loop.
8. **`abstract` and `float` reserve their name tables once.** The C `malloc`s
   one block for each new name and grows a linked list without a bound. Both ports
   `emalloc` one open-addressing table at the start of `run`, sized `2 ×
   (tnew + 1)` entries (a power of two) from the engine's token count: the
   number of distinct names cannot exceed the number of tokens, so the table
   cannot fill, and a fill would panic with a message rather than corrupt the
   numbering. The caller ids are 121 and 122. They are only visible in the
   heap's `-MaxMem` diagnostics, where the C showed libc's `malloc`.
9. **`find_stats` keeps four C null dereferences.** A file that ends inside a
   preprocessor line, a `type` token with no predecessor, a `type` at the end of
   the list, and an identifier as the last token all make the C read through
   null. The port dies with `die_like_c`, so `-n reference/upstream/src/cobra_sym.c`
   terminates on SIGSEGV (139) exactly as the C and the translated unit do.
10. **`stmnt_per_line` borrows its file names and keeps the C's `assert`.** The
    C `malloc`s a copy of each name. The port stores the `argv` pointer (nothing
    writes to `argv`, and the strings outlive the report). A line with 256 or
    more semicolons trips `assert(cnt < NRMAX)`. The port calls `__assert_fail`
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
    call each other once for each nested block. The port keeps the suspended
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
    `q->round + q->bracket`. A nesting deeper than 255 writes past the array.
    The port states the bound and panics with a message instead of corrupting
    its own tables. No input in the corpus or the repository's sources reaches
    it (255 nested `(`/`[]` levels in one expression).
16. **`rule23_rule31`'s recursive print is a loop.** The C lists the open
    `#if`s with a recursive `reverse_print`. The port walks its own stack from
    the bottom, which is the same order, and the stack itself is a reserved
    array rather than an `emalloc` chain with a free list.
18. **`scope_check` is one bucket walk, not `Ncore` threads.** The C starts one
    `pthread` for each core over the 4096 identifier buckets and sums the for each core
    counters after the join. Every `checkit` writes only into its own
    identifier's token, and the report's order is the token order of the three
    print passes, so the serial walk produces the same bytes. Measured with
    `-N1`, `-N2` and the default on four sources, byte-identical to the C.
    `set_multi()` is not called: it reserves `tokrange`, `t_id` and `thrl`,
    which neither this program nor the JSON writer reads. `-runtimes` prints
    wall-clock time and is therefore not compared (the format is the C's).
19. **`json_convert` counts before it allocates.** The C `malloc`s a report per
    record. The port runs the parser's own scan once with `counting` set to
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
    functions are global in the C only because the file forgot `static`.    nothing outside the program can call them and `c_api.h` declares none of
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
    branch that named `cwe.zig` (4 lines). Nothing else outside `src/apps/cwe*`
    and `src/build/apps.zig` changed.
22. **`set_multi` is the C's own window division, and `run_threads` is the
    worker pool.** The fourteen entry points call `run_threads(f)` and the port
    does the same through `src/workers/`, which submits one task for each window with
    the C's callback and core index and joins before returning. Its single-core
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
    Assertion 'lock_held != ix' failed` (status 134). The other six print either
    1,614 or 1,521 bytes. The pre-change translated binary varies too (one abort
    in ten, and three distinct outputs in ten at `-N4`). Ten runs per `-N` on
    the two fixtures give 2–4 distinct outputs for the C and for the old binary.    the port gives one at `-N1`, `-N2`, `-N3`, `-N4` and `-N8`, and that output
    is the one the oracles print when they do not race. Two independent causes,
    both pre-existing: `cwe_134`, `cwe_120_1` and `cwe_120_3` call
    `store_var`/`store_simple` with heap index **0** from every core, so two
    workers bump core 0's heap while holding different locks. And the engine's
    own preprocessing prints `cobra: internal error, nesting: n=1`
    nondeterministically at `-N4` (the C does this in 4 of 6 runs. The port
    prints it in the same proportion, because it is the same engine work). The
    port's arena has no for each core split and no lock (deviation 24), so the first
    cause is gone. The second is the engine's, not this family's. The
    differential rule that follows is in §3.1: strict at the default core count
    (which is 1 — `cobra_prep.c` has `int Ncore = 1;`) and at `-N1`.`-N>1` only
    where the oracle is stable.
24. **One arena replaces the for each core heaps.** `c_util.c` called
    `hmalloc(size, cid, n)` for each record, so the records of a rule were spread over
    the for each core heaps and a later rule could not reuse them. The port reserves
    `tokens × 192 + Ncore × 4096` bytes once, before the first rule, and resets
    a single atomic bump cursor at the start of every rule (`pool.zig`). 192
    bytes for each token covers six 32-byte records for each token, which is the most one
    rule holds for one token (`cwe_120` keeps four call lists, `cwe_119_2` and
    `cwe_119_3` two each). Exhaustion panics with the rule's name and the
    capacity instead of growing a heap. Measured peak on
    `reference/upstream/src/cobra_prep.c` (15,580 tokens) is 33,480 bytes of a
    2,995,456-byte capacity, 1.1 %, and on the 6,095-token fixture 8,960 bytes.
    The arena is the one place a `-MaxMem` run can differ from the C: the C's
    `out of memory (N bytes …)` diagnostic depends on its for each node allocation
    sequence, which the port does not reproduce. No `-MaxMem` case is in the
    corpus, and this is the same class of difference `scope_check` and
    `duplicates` recorded.
25. **`c_util.c`'s `reset_fcts` is not ported.** Nothing in `src_app/` calls it.    it is dead code in the C. `reset_fcts` cleared every `mark`, which no rule
    would want (`mark_fcts` runs once on purpose).
26. **Two C overflows are bounds with names.** `cwe_170` indexes its for each core
    `Curly[128]` with `mycur->curly + 1` and `cwe_416`/`cwe_457` index
    `t[]`/`v[]`/`r[]` with the DFS depth, all without a bound. Past the end the C
    writes into the next core's counters or its own frame slots. The port panics
    with `cwe_170: block nesting beyond 128 levels`, `cwe_416: walk deeper than
    1024 levels` or `cwe_457: walk deeper than 1024 levels` and exits 1.
    Measured on generated files: 140 nested blocks (`cwe_170`) give the pinned C
    a normal 95-byte report from a heap it has just written past, the pre-change
    binary a panic (134, `index out of bounds: index 128, len 128`), and the port
    exit 1 with the named message. 1,100 nested `if`s give the C an empty
    report and status 0, the pre-change binary the same 128 panic (it reaches
    `cwe_170` before `cwe_457`), and the port the same named exit. These are the only
    inputs found where the port refuses and the C "works": the C works by
    corrupting the core's neighbouring memory, which is not reproducible on
    purpose. The deepest brace nesting in `reference/upstream/src/`,
    `src_app/` and `rules/` is 12 (`cobra_te.c`), so the 128 bound is ten times
    further than any real source.
27. **`cwe_119_3`'s for each token chain is materialised, as the C did.** The C copied
    one 120-byte `Prim` for each declaration line onto the token's `bound` chain and
    the report walks that chain oldest-first, warning once for each declaration. The
    port keeps the same order and the same count in 24-byte `Link` records
    (`chain.zig`): the same Lnrs list is walked head-to-tail and each entry is
    prepended, which reverses it exactly as the C's prepend did. The chain is
    found through a table indexed by the token's `seq` (reserved once, 8 bytes
    for each token) rather than through `Prim.bound`, because `bound` holds a token
    pointer in every other rule and the two kinds of value would otherwise have
    to be distinguished by the reader. The corpus reaches this rule (the
    fixtures print `cwe_119_3` lines with and without `cf lnr`), and the output
    is byte-identical.
28. **The report line formats are for each rule, and the port keeps each one.** The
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
    `prim .. prim->prv`, whose `upto` is null. The first rule that compares
    `mycur->seq` against it dies. Measured: the pinned C and the port both exit
    139 with empty stdout. The pre-change translated binary aborted (134) on the
    same input. The port keeps the C's shape (`ranges.limit_of`) rather than
    repairing the window, because a repaired window would change which tokens
    each core visits.
30. **`cwe_457`'s report and `cwe_119_3`'s report use the C's own frames.** The
    other reports pre-scan for a mark and print `[` before the first line.    `cwe_457` prints `[` lazily at the first record it writes and closes on
    whether it wrote one (`first_one`), and `cwe_119_3` walks the global cursor
    (`w` is `cur` in the C) to clear the 11930 marks. Both shapes are kept,
    because in JSON mode a mark can exist without a record (`no_display`) and
    the brackets then differ.

31. **`cwe_119_3`'s chain rides on `bound`, stale value included.** The C
    prepends one `Prim` copy for each declaration line to `mycur->bound`, and
    `cwe_119_2` leaves a `bound` (a *token* pointer) on tokens it did not
    print — it clears the field only in the branch that prints. When a token
    carries both, the C's chain walk continues from the last `Prim` copy into
    the token list itself, reading each token's `lnr`, `jmp` and `nxt`. On
    `reference/upstream/src/cobra_prog.c` this makes the C's `-terse` count 0
    where a clean chain counts 9 (measured with a debug build of `cwe_119.c`
    that prints the chain length: every chain is length 1, and the report still
    walks 11,243 elements). The first port of this rule kept the chain in a side
    table and printed 9. The repository sweep caught it (`-terse` on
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
| style gate (`--gate src web integrations tools main.zig apps_entry.zig`) | `unvalidated=0`.`over_len=12 over_cols=47 lines_over_cols=103` are the pre-existing baseline (unchanged) |

`src/apps` + `apps_entry.zig`: 243 functions, `over_len=0 over_cols=0
low_assert=0 lines_over_cols=0 unvalidated=0`, 2.0 assertions per function.
The `cwe` family's own files: 263 functions, 539 assertions, **2.05 per
function**.`over_len=0 over_cols=0 lines_over_cols=0 unvalidated=0` (the
whole-tree summary's `over_len=12 over_cols=47 lines_over_cols=103` is the
pre-existing baseline).

### Gates (round 8, `find_taint`)

One at a time, `-j1`, after `free -g`, in
`/home/a/.local/share/opencode/worktree/544560/rw-taint` (branch `rw-taint`,
from `3bdabe41`):

| step | result |
|---|---|
| `zig build --release=safe -j1 --summary all` | `7/7 steps succeeded` |
| `zig build apps --release=safe -j1 --summary all` | `79/79 steps succeeded` |
| `zig build test --release=safe -j1 --summary all` | `134/134 steps succeeded; 31/31 tests passed` |
| `zig build test-replay --release=safe -j1 --summary all` | `56/56 units identical` on all four targets, `19/19 steps succeeded` |
| `zig build test-src --release=safe -j1 --summary all` | `9/9 steps succeeded; 240/240 tests passed` |
| `zig build test-tools --release=safe -j1 --summary all` | `34/34 steps succeeded` |
| `zig fmt --check` on every new or edited Zig file | exit 0 |
| style gate over the family's files | `funcs=158 over_len=0 over_cols=0 low_assert=0 uppercase=0 lines_over_cols=0 unvalidated=0` |
| differential corpus (§7.5) | `57/57 cases identical` |

The style totals are for `src/apps/find_taint*.zig`, `find_taint_entry.zig` and
`tools/patch_taint.zig`. 158 functions, 2 or more assertions each, none over 70
lines or 100 columns. `src/build/apps.zig`, `src/build/apps_tests.zig` and
`build.zig` are the shared files this round touched (55, 17 and 3 lines).

`test-replay` needs the retained intermediates (`intermediate/src`,
`intermediate/src_app`, `intermediate/rules`, `intermediate/targets/*`), which
are build products of the translation run and are not checked in. They were
copied from the pinned checkout, as in earlier streams. No generated file was
edited.

### 5.1 The `cwe` round (round 8)

One at a time, `-j1`, after `free -g`, in
`/home/a/.local/share/opencode/worktree/544560/rw-cwe` (branch `rw-cwe`, from
`3bdabe41`). Three batches: (1) `c_util`, the driver and `cwe_468`; (2)
`cwe_134`, `cwe_170`, `cwe_805`, `cwe_131`, `cwe_197`, `cwe_416`, `cwe_457`,
`cwe_120`; (3) `cwe_119`, the final switch (the root `cwe.zig` deleted, the
table row moved to `src/apps/cwe.zig`) and this record. Every batch passed the
same six gates before the next one started. The numbers below are the last
run's, on the final tree:

| step | result |
|---|---|
| `zig build --release=safe -j1` | exit 0 |
| `zig build apps --release=safe -j1` | exit 0 |
| `zig build test --release=safe -j1 --summary all` | `133/133 steps succeeded; 31/31 tests passed` (`run test 30 pass (30 total)`: the checker differential suite is among the 30) |
| `zig build test-replay --release=safe -j1` | `56/56 units identical` on all four targets |
| `zig build test-src --release=safe -j1 --summary all` | `9/9 steps succeeded; 240/240 tests passed` |
| style gate | `unvalidated=0`.`over_len=12 over_cols=47 lines_over_cols=103` are the pre-existing baseline (unchanged) |

`nm` on the installed binary: 0 `reference.generated.src_app.*` symbols (108
before), 0 `cobra_lex.nextchar`, 0 `cobra_prep.typedefs`.

Differential, per §3.1: **75/75 strict cases byte-identical** to both oracles. Of the 11 multi-core cases, 8 where the oracles were stable and identical, 3
where an oracle itself varied run to run (§3.1.1 for the sweep, which is 56
files × 5 modes). Ir: −9.2 % on `aux-input.txt`, −39.7 % on `cobra_prep.c`.

## 6. Not ported yet, and why

Nothing is left translated. `src/build/apps.zig` has no `root = null` row, its
`utilities` table names a hand-written module for all four standalone programs,
and `reference/generated/` is read by the replay tool and the generators only.
The last family, `find_taint` + `find_taint_tbl` + `find_taint_cfg`
(2,338 lines, 74 C functions plus four helpers taken from `c_util.c` and
`cobra_stub.c`), is `src/apps/find_taint/` behind `tools/patch_taint.zig`.
Its tables keep the C's shape — 128 buckets, `t_hash & 127`, sorted chain —
with the nodes in one reserved pool of `tnew + 1` × 40 B and a named panic on
exhaustion. Threads stay: every rule runs through `src/workers/`, and the
`i == Ncore-1` abort is reproduced through `__assert_fail` byte for byte.

The `cwe` family's structural obstacle — `c_util.c` was compiled into the
frontend archive that only translated checkers use, so the ten rules could not
move without it — is gone: round 8 ported the whole family, `c_util.c`
included, in one branch with one differential run for each unit (deviation 21), and
`c_util.c` is now only a C source of the reference archive, not a Zig build input.

The two `parallel_sort` rule examples, the last generated code any build
compiled, are `src/examples/{qsort,rand}.zig`.`docs/examples.md` records the
design choice (both C files are standalone programs, so the port reproduces
their behavior rather than driving the engine), the differential (35/37
byte-identical to both the pinned C and the pre-change binary. The two `mod == 0`
traps match the C's SIGFPE, where the translated unit aborted) and the wiring.

The cross-target mirror (`src/build/platforms.zig`, `add_cross_app`,
`add_cross_standalone`) builds the same ported modules as the native `apps`
step. No for each target translated file is compiled. The three
`-Dtarget=… --release=safe` builds pass but no cross
binary has been run. `-Dtarget=x86_64-windows-gnu apps` still fails on the 24
deliberate POSIX-`argv` guards (`apps_entry.zig`, `find_taint_entry.zig`,
`json_convert.zig`, `stmnt_per_line.zig`). The `rand` example's own `stderr`
blocker is gone and both examples link for Windows.

## 7. `find_taint`: ported in round 8

The family is one program in three C units, and the app links all three, so
the unit of work was the whole family. It is now hand-written: no function
from `find_taint.c`, `find_taint_tbl.c` or `find_taint_cfg.c` is generated.

### 7.1 What moved, and in which order

| batch | unit(s) | functions | verification |
|---|---|---:|---|
| 1 | `find_taint_tbl.c`, `find_taint_cfg.c`, the four `c_util.c`/`cobra_stub.c` helpers | 8 + 15 + 4 | `zig build apps`, corpus 39/39 (the corpus had 39 cases then) |
| 2 | `find_taint.c`: printing, traceback, command line | 12 | corpus 50/50 |
| 3 | `find_taint.c`: source, scope, call and use propagation | 31 | corpus 50/50 |
| 4 | `find_taint.c`: taintable, taints, contamination, phases, `cobra_main` | 8 | corpus 50/50 |

74 delegations in the three copies, 78 hand-written functions (the four
`c_util`/`cobra_stub` helpers have no generated body to delegate from). The
files:

| file | lines | C source |
|---|---:|---|
| `src/apps/find_taint.zig` | 67 | the module root and its map |
| `find_taint/engine.zig` | 151 | `find_taint.h`'s extern surface |
| `find_taint/state.zig` | 174 | `find_taint.h`: tags, marks, globals |
| `find_taint/tbl.zig` | 482 | `find_taint_tbl.c` |
| `find_taint/cfg.zig` | 533 | `find_taint_cfg.c` |
| `find_taint/marks.zig` | 269 | `find_taint.c`: report and traceback |
| `find_taint/args.zig` | 173 | `find_taint.c`: `usage`, `sanity_check`, `handle_args` |
| `find_taint/scope.zig` | 376 | `find_taint.c`: `find_sources`, `pre_scope`, `check_scope`, `check_var`, `save_set`, `search_calls` |
| `find_taint/propagate.zig` | 305 | `find_taint.c`: `prop_calls`, `prop_params`, `prop_returns`, `prop_iterate`, `handle_propagators` |
| `find_taint/uses.zig` | 218 | `find_taint.c`: `handle_targets`, `percent_n_check`, `check_uses` |
| `find_taint/taints.zig` | 419 | `find_taint.c`: `find_taintable`, `find_taints`, `check_contamination` |
| `find_taint/main.zig` | 177 | `find_taint.c`: the five phases and `cobra_main` |
| `find_taint/util.zig` | 277 | `c_util.c`: `mark_fcts`, `set_multi`, `run_threads`.`cobra_stub.c`: `set_thread` |
| `find_taint_entry.zig` | 84 | the process entry (`main` only) |
| `tools/patch_taint.zig` | 671 | the copy-and-patch tool |

### 7.2 The wiring

`src/build/apps.zig`'s `add_family` is a second app shape beside `add_port`:
the hand-written engine, the aggregation `intermediate/generated/taint/taint.zig`
that `tools/patch_taint.zig` writes, and `find_taint_entry.zig`, which defines
`main` and imports the aggregation as `backend`. The aggregation keeps the
portal the C had — the copy's own `pub export fn cobra_main` calls
`zibra_taint.main.run` — so `apps_entry.zig` (which defines `cobra_main`) is
not used and the driver's `extern fn cobra_main` resolves to the copy, exactly
as it resolved to `src_app/find_taint.c` in the C.

The tool makes three kinds of edit, each marker-guarded and count-checked, and
always starts from the pinned source, so a re-run is byte-identical:

1. **delegation** — 74 function bodies become one
   `@import("zibra_taint").<module>.<function>(args)`. The arguments are read
   out of the generated signature, and every pointer argument is `@ptrCast`
   (the copy's `Prim` and `FILE` are its own declarations of the C structs, so
   the types are distinct to the compiler).2. **removal** — the state the port now owns is deleted from the copy: `thr`
   (the two tables), `configged`/`configmap` (the rule lists), and the nine
   `find_taint.c` globals plus its `marks[]`/`t_links[]` tables.3. **rename** — the copy's 7 references to `run_threads` become
   `find_taint_run_threads` (deviation 3).

The copies keep what the C's translation units had: the libc prelude
declarations, the `Prim`/`Tainted`/`ConfigDefs` record declarations, the
extern declarations of the engine's globals, the translator's `zb_*` string
helpers, and the `pub export` linkage of the 23 symbols the family defined.

### 7.3 The tables

The C's tables are kept as they are: `TPSZ 128` bucket heads for each core per
table, `index = t_hash(name) & 127`, one *sorted* chain for each bucket, insertion
after the predecessor. The shape is observable — `param_is_tainted` stores
several entries for each name (one for each call site) and `is_param_tainted` scans the
whole chain for the entry whose source token is nearest `mycur`, and it must
see every entry — so open addressing was not used.

The one change is where the nodes come from. A node is one
`(name, source token, position)` triple and a position is an argument slot of
one call site, so the number of distinct entries cannot exceed the number of
tokens: `taint_init` reserves `tnew + 1` nodes (40 B each, 2.9 MB for a 73,000
token file) once from the engine's global heap with caller id 30, and
`new_node` panics by name if the pool is ever full (`assert`-free C would
`hmalloc` without a bound). `reset_tables` empties the pool with one atomic
exchange because a worker of another core can still be allocating.

A node's name is the token's own text, not a copy: the C `hmalloc`ed a copy
for each node (caller id 14/16) from the worker heap. The token list outlives the
tables, so the copy bought nothing.

### 7.4 Cost: whole-program Ir

`callgrind` totals, `ReleaseSafe`, x86_64-linux-musl, same `C_BASE`, same
working directory. "pre" is the translated binary of `3bdabe41`. The C column
is the pinned reference built for the same target.

| corpus | C | pre | batch 1 | batch 2 | batch 3 | batch 4 |
|---|---:|---:|---:|---:|---:|---:|
| `-n taint-positive.c` | 3,744,169 | 3,713,846 | 3,668,790 | 3,664,806 | 3,662,954 | 3,657,171 |
| `-n cobra_lib.c` | 205,421,345 | 219,801,821 | 123,994,240 | 121,898,859 | 122,522,746 | 119,067,465 |
| `-n --json taint-positive.c` | — | 3,712,293 | — | — | — | 3,655,736 |

The small corpus is −1.5 % against the pre-change binary and −2.3 % against
the C. The large one is −45.8 % against the pre-change binary and −42.0 %
against the C. Two effects are mixed in the large number: the family's own
bodies are Zig now, and the app no longer links the translated frontend
archive. The second dominates — `zibra-find_taint` at `3bdabe41` was the only
checker whose translated `c_util.c` was linked, and the batch-1 step (which
replaced `tbl`, `cfg` and the four `c_util` helpers, the last being the
hot walk) is where most of the drop happens.

Per batch the two loops of phase one and two settle in a handful of rounds
(measured over every `reference/upstream/**/*.c`: phase one 1–4 rounds, phase
two 0–2. See §7.6 for the bound).

### 7.5 The differential corpus

50 cases, each run with identical `argv` (`argv[0]` is `find_taint` for all
three binaries, since the usage message prints it), the same working
directory and `C_BASE=<tree>/reference/upstream/rules`:

* **sources**: `docs/evidence/taint-positive.c` and `root-taint.c` (the taint
  fixtures: `gets`, `strcpy`, `fopen`, a stack buffer, a `%n`-free printf
  family), `aux-input.txt`, `aux-control.txt`, `boundary-files-empty.txt`, and
  the real `reference/upstream/src/*.c` and `src_app/*.c` files (15 of them,
  including `cobra_lib.c`, whose 4,100 lines exercise every phase).* **modes**: `--json`, `--json+`, `-v`, `-v -v`, `--limit5`, `--limitx`,
  `--sequential`, `--sanity`, `--exit`, `--help`, `--cfg=taint_cfg.txt`,
  `--cfg=<full path>`, `--cfg=/nonexistent.txt`, `-text`, `-C++`, `-tok`,
  stdin, a missing file, two- and three-file runs, `-N2`/`-N3`/`-N4`
  single-file runs.* **heap limits**: `-MaxMem 40`, `60` and `100` on `taint-positive.c`,
  `-MaxMem 10`, `50` and `100` on `cobra_lib.c` (one JSON), which is where the
  C's heap prints `cobra: exceeding max memory of …` and exits 1. Measured
  identical at 1, 2, 5, 10, 15, 20, 25, 30, 40, 50, 60 and 100 MB as well, so
  the node pool's one reservation (§7.3) does not move a threshold.* **racy sets**: three multi-file `-N2` cases, compared as the set of outcomes
  of up to 200 runs for each binary (§7.6, deviation 5).

Result: **57/57 identical** on stdout, stderr and exit status, over repeated
runs. The pre-change translated binary differs from the C on 4 cases
(`--help`, the usage path through `-tw`, stdin, and `-N2` two-file) — recorded
by the harness but not the gate.

### 7.6 Deviations

1. **The taint tables keep the C's shape. The nodes are one reserved pool.**
   §7.3. The pool's caller id is 30 (visible only in `-MaxMem` diagnostics,
   where the C showed `hmalloc`'s caller 13/14/15/16). The C's for each node name
   copies are gone. Exhaustion is a named panic, unreachable for a well-formed
   token list.
2. **`c_util.c`'s three functions are ported inside the family.** The app no
   longer links the translated frontend archive, so `mark_fcts`, `set_multi`,
   `run_threads` and `cobra_stub.c`'s `set_thread` are
   `find_taint/util.zig`. `set_multi` keeps the C's allocations, caller ids
   (6, 7, 8, 9) and window arithmetic, including the `i == Ncore-1`
   assertion. They move to a shared module when `cwe` is ported.
3. **`run_threads` is the family's own, under its own symbol.**
   `cobra_lib.c` defines a *different* `run_threads` (void. It stores the sum
   in the global `cnt`), and both are in the link. The C reference resolves
   `find_taint.c`'s calls to `c_util.c`'s int-returning one — measured by
   disassembling the reference: `run_threads` loads `tokrange[0]->param` into
   the return register. A Zig link would pick one silently, so the port
   exports its own as `find_taint_run_threads` and the tool renames the copy's
   declarations and calls (7 uses, count-checked).
4. **The workers stay threads.** Unlike `scope_check`, the windows are *not*
   independent: `check_var` marks forward past the window, `is_param_tainted`
   scans a whole function body, `prop_returns` marks behind its call, and
   `mset[0]`'s "seen" bits cross windows. Running them in one thread would be
   a different program. The C's `pthread_create`/`pthread_join` pair is kept,
   so `-N1` and `-N` runs schedule the way the C's did.
5. **`-N` over several files is a race in all three binaries.** Measured on
   `-n -N2 taint-positive.c root-taint.c`, 14 runs each: the C printed one
   file order 11 times, the other once, and aborted twice. The pre-change
   binary 11 and 3. The port 11 and 3 aborted. The two orders are the same
   text with the two files swapped, and the JSON form shows the same swap. The
   abort is `set_multi`'s `i == Ncore-1`: `count/Ncore` windows of a list
   whose for each file order is decided by two parser threads. These three cases
   are therefore compared as *sets* of outcomes over up to 200 runs, and the
   abort member is excluded from the set comparison but compared byte for byte
   on the runs that hit it (deviation 6). Everything else in the corpus is a
   strict single-run comparison.
6. **The `i == Ncore-1` failure is the C's own assertion.**
   `set_multi` calls `__assert_fail("i == Ncore-1",
   "reference/upstream/src_app/c_util.c", 218, "set_multi")`, so musl prints
   `Assertion failed: i == Ncore-1 (reference/upstream/src_app/c_util.c:
   set_multi: 218)`, stdout keeps only what was already flushed (`[
` in JSON
   mode) and the status is 134 — measured identical to the reference. The
   pre-change binary printed a different message (Zig's `__assert_fail` shim),
   so this is a case where the port matches the C and the translated binary
   did not.
7. **`lbuf[2048]` is bounded where the C overran it.** `find_taints` builds
   the statement text with `sprintf` and then `strcat`s each token under
   `len + strlen(txt) + 1 < sizeof(lbuf)`, where `len` is the length *before*
   the loop and never updated — so a call spanning many tokens can overrun
   the buffer. The port keeps the test and the appends, both through
   `snprintf`/`strcat` on the same 2048-byte buffer, so the first overrunning
   token is simply not appended. The C's behavior there was undefined. The
   corpus does not come near it: the longest statement text over every
   `reference/upstream/**/*.c` is 113 bytes (`cobra_lib.c`).
8. **The two fixed-point loops are bounded.** `phase_one`'s `while (cnt)` and
   `phase_two`'s `while (prop_iterate() != 0)` are the C's. Each continues
   only when at least one previously unset mark bit was set, so the port stops
   with `find_taint: phase one did not settle` after
   `tokens * 16 + 1` rounds. Measured rounds over all of
   `reference/upstream/**/*.c`: phase one 1–4, phase two 0–2. The C has no
   bound. The port's panic is a finding about the analysis, not an input
   limit.
9. **The family's globals live in `state.zig`.** The copy no longer defines
   `setlimit`, `Into`, `banner`, `ngets_bad`, `nfopen`, `first_e`, `ngets`,
   `warnings`, `Cfg`, `marks[]` or `t_links[]`. The port does, and keeps
   `ngets`, `warnings` and `Cfg` exported under the C names (the C's
   `find_taint.h` declared them). `Into` is a private `into`. `marks[]` and
   `t_links[]` are `state.mark_names`/`link_names`, rewritten rather than
   copied.
10. **`find_taintable`'s `goto findmore` is a loop**, and the C's null reads
    in it (an `alloca` as the file's first token, an initializer running off
    the end of the list, a `struct` body at the head) die as SIGSEGV, as the
    C's do.
11. **The `%s` walks differ between the two C files, and the port keeps
    both.** `find_taint_cfg.c`'s `mark_str_args` advances *two* bytes past each
    `%` before reading the conversion letter (`switch (*(++s))`), so it only
    marks an argument when the format holds `%%s`.`find_taint.c`'s
    `propagate_str_args` advances one (`switch (*s)`) and marks `%s`
    arguments. Both are transcribed as they are, and the differential corpus
    covers the paths where the difference shows (the `sscanf` at
    `cobra_lib.c:1484` for the second, and the `scanf` importer path for the
    first).
12. **A missing file is not a crash here.** The range workers test `mycur`
    before `upto`, so with an empty token list (`prim` is null) the loop never
    runs and `find_sources` finds nothing: the C prints
    `find_taint: no sources of external input found` and exits 0, and so does
    the port (`missing-file` case, identical).

### 7.7 Symbols and what is left generated

`nm -g --defined-only` on the installed binary against the pre-change one:
147 fewer symbols overall (the handler modules are compiled directly instead
of through the translated archive), and of the family's own: all 23 exported
names are present, minus the seven `c_util.c` functions the taint program never
called, plus `find_taint_run_threads`.

In the three copies the only definitions left are the translator's libc
prelude (`strcmp`, `strlen`, `zb_*` …), unreferenced and so not emitted, and
the 74 delegation shells. `nm` finds no `cobra_lex.*` and no
`cobra_prep.typedefs` in the binary: it carries the hand-written engine, like
every other ported checker.

`taint.zig` (the repository root) and `translated_app`'s `find_taint` branch
are no longer used by the build. They are left in place because
`LICENSING.md` names the file.
