# The two `parallel_sort` examples in hand-written Zig

`reference/generated/rules/version5/parallel_sort/{qsort,rand}.zig` were the last
translated units any build compiled. `zig build apps` built them as
`zibra-qsort` and `zibra-rand` (`zig build distribution` also installs them as
`qsort` and `rand`), and `src/build/platforms.zig`'s `add_cross_standalone`
compiled the same two files for every cross target. They are now
`src/examples/qsort.zig` and `src/examples/rand.zig`, rows in
`src/build/apps.zig`'s `utilities` table, and **no build step compiles a file
under `reference/generated/` any more**. The generated files stay in the tree,
unedited, as the replay oracle: `zig build test-replay` still regenerates the
tree and compares it, `56/56 units identical` on all four targets.

Patch `/tmp/opencode/rw-examples-1.patch`. Branch `rw-examples`, from
`3cf11c5c`. Worktree
`/home/a/.local/share/opencode/worktree/544560/rw-examples`.

| program | C source | C lines | Zig lines | state |
|---|---|---:|---:|---|
| `zibra-qsort` | `reference/upstream/rules/version5/parallel_sort/qsort.c` | 64 | 160 | hand-written |
| `zibra-rand` | `reference/upstream/rules/version5/parallel_sort/rand.c` | 20 | 127 | hand-written |

## 1. Design choice: (a) the C's behavior, not (b) a program that drives the engine

Neither C file is a Cobra rule program: they are the two standalone utilities
Cobra ships *beside* the `version5` parallel-sort rules, and both have their own
`main` and no `cobra_main`.

* `qsort.c` has `main(void)`: no `argv`, no input file, no `cobra_main`, no token
  list. Its whole input is `data[i] = 100 - i`, and its whole output is the swap
  trace and the sorted array.
* `rand.c` has `main(argc, argv)`: it reads two decimal arguments with `atoi`,
  seeds the C library's generator from `time(0)` and prints `rand() % mod`.

So there is nothing for the engine to be handed — no source text, no rule, no
`cobra_main` the driver could call — and nothing the engine computes is printed,
with one deliberate exception: `rand`'s *sequence* is the C library's, and the
differential suite pins it with a fixed clock
(`src/testing/fixed_clock.zig` overrides `time` for both the pinned C build and
the candidate). Reproducing that sequence is the observable contract, so
`srand`/`rand`/`atoi`/`time`/`printf` stay the C library's calls, exactly as
`src/apps/stmnt_per_line.zig` keeps `printf`/`fgets`.

The faithful port is therefore **(a): a Zig program that reproduces the C
program's observable behavior directly**. Driving the engine would add a token
list, a heap and a `cobra_main` that nothing observes, and would make `rand`'s
bytes dependent on the engine's own build instead of on the C library the C
program used. Choosing (b) would also have been impossible for `qsort` without
inventing an input the C never reads.

What is observable, byte for byte, is now:

| program | stdout | stderr | status |
|---|---|---|---|
| `qsort` | 2,549 swap lines of `%c %d\t%d\n` (6–10 bytes), then `Sorted array in ascending order: \n`, then `%d  ` × 100 and `\n` (20,741 bytes) | empty | 0, for every `argv` |
| `rand` | one `%d\n` per `rand() % mod` | `usage: rand nr mod\n` and nothing else | 1 on a usage error, 255 when every write fails, the last `printf`'s count otherwise, and the low byte of `time(0)` when the loop does not run (§3) |

## 2. `zibra-qsort`

The C's five functions map one to one:

| C | port | note |
|---|---|---|
| `swap(char, int *, int *)` | `swap(tag: u8, first: *c_int, second: *c_int)` | prints before exchanging, as the C does. The postcondition (`first`/`second` really exchanged) is asserted |
| `partition(int[], int, int)` | `partition(*[100]c_int, c_int, c_int)` | last-element pivot, `<=` keeps equal keys in place, `A` tag for the pivot swap |
| `quickSort(int[], int, int)` | `quick_sort(*[100]c_int)` | recursion replaced by an explicit stack (§7.3) |
| `printArray(int[], int)` | `print_array(*const [100]c_int)` | `%d  ` for each element, then `\n` |
| `main(void)` | `main() u8` | fills `100 - i`, sorts, reports, returns 0 |

The trace's order is the recursion's order: `partition` is called, then the left
range, then the right. A LIFO stack reproduces that by pushing the right range
first and popping until empty. The C's recursion is 99 frames deep on this
input, because descending data with a last-element pivot degenerates to
one-element steps. The port pops a range before pushing its two halves, so it
holds at most one range at a time here, and in general at most 100 disjoint
non-empty ranges. `stack_frames` is 128, so the bound cannot be reached.

The emitted binary defines `main` only.`swap`, `partition`, `quick_sort`,
`print_array` and `push` are internal and inlined (the pre-change binary
exported the C names because the translated unit did). `nm` finds no
`reference.generated.*` symbol in either binary, before or after: those
functions were private to the translation unit already.

## 3. `zibra-rand`

| C | port |
|---|---|
| `atoi(argv[1])`, `atoi(argv[2])` | libc `atoi` on the two argument bytes |
| `srand((unsigned) time(0))` | libc `srand`/`time`, the seed truncated to `c_uint` exactly as the C's cast |
| `printf("%d\n", rand() % mod)` | libc `printf`, with `@rem` for the C's truncating `%` |
| `fprintf(stderr, "usage: rand nr mod\n"). Exit(1)` | `fprintf(stdio.stderr(), …); exit(1)`, the stream through `zibra_compat` |
| `argc != 3` | `std.process.Args.Iterator`: one program name, exactly two arguments, nothing after |

Two details need stating because they are not the translated unit's behavior:

**The exit status.** `rand.c` declares `void main(...)`. The C leaves the status
to whatever the last call left in `%eax`. Measured on the pinned build, that is
the last `printf`'s return (so 255 under `/dev/full`) or, when `nr <= 0`, the low
byte of `time(0)` — `./ref/rand 0 10` exits 159 while `date +%s % 256` is 159.
The port computes that value and returns it instead of inheriting a register, so
the status is the reference's whatever the compiler does with the loop. The
fixed-clock fixture therefore also matches for `nr = 0` (both answer the low byte
of 1700000000, 0).

**`mod == 0`.** The C's `idiv` raises `SIGFPE`. The translated unit's `@rem`
panicked (status 134 with a Zig trace). The port checks the divisor and raises
`SIGFPE` itself, with `std_options.enable_segfault_handler = false` so Zig's
signal handler cannot turn it into a 134 with a stack trace. The result is the
C's 136 with empty stdout and stderr. `nr <= 0` never divides, so
`rand 0 0` does not trap, as in the C.

## 4. The wiring

* `src/build/apps.zig`: `utilities` gained `qsort` → `src/examples/qsort.zig`
  and `rand` → `src/examples/rand.zig`. `src/build/apps_tests.zig` already
  requires a `utilities` row's file to exist and to define `pub fn main(`. Both
  new rows satisfy it, and the two translated examples no longer have a fallback
  row.
* `build.zig`: `standalone_names` is unchanged (the pinned C path still names the
  reference), `add_standalone_app` resolves the module through
  `find_utility("qsort"/"rand")`, and the fixed-clock fixture
  (`add_rand_fixtures`) now imports `src/examples/rand.zig` as `subject` with the
  compat seam, so `zig build test`'s 36 fixed-clock cases and the
  `rand-output-failure` case compare the **port** against the pinned C program.
  `src/testing/rand_candidate.zig` repeats `std_options` because the standard
  library reads it from the root module.
* `build.zig` also lost the last way to compile generated code: the native
  `apps` step's Zig frontend archive (`zibra-frontend`: nine
  `reference/generated/src/*.zig` objects plus `src_app/c_util`) and
  `translated_app` are deleted, and `add_aux_app` now asserts that every
  checker row has a hand-written module instead of falling back. The C
  reference archive (`cobra-frontend-reference`, built from
  `reference/upstream/**/*.c`) is unchanged.
* `src/build/platforms.zig`: `add_cross_standalone` already resolved through
  `find_utility`. The two rows now resolve to the hand-written modules, and the
  compat seam is attached on every target (the C stream is `__acrt_iob_func` on
  the UCRT, not an ELF `stderr` object).

## 5. Differential

Three binaries, identical `argv`, same working directory, stdout/stderr/status
compared byte for byte: the pinned C build
(`zig cc -target x86_64-linux-musl -std=c99 -UNDEBUG -O2`, plus `-ffreestanding`
for `rand`), the pre-change translated binary (`zig-out/bin/zibra-{qsort,rand}`
built at `3cf11c5c`), and the new binary. Harness:
`/tmp/opencode/rw-examples/diff.sh`, 37 strict cases.

`qsort` (8 cases): no arguments, `-N1`, `-N2`, `-N4`, `-N16`, `--help`,
`-v -n`, and two junk arguments. The program ignores `argv`, so every case must
produce the same 20,741 bytes and status 0 — and every multi-core spelling does.

`rand` (25 cases): no/one/three/four arguments (usage, status 1).`nr` of 0, 1,
2, 3, 5, 10, 100, 128, 200 and negative.`mod` of 1, 10, 97, 1000,
2147483647, `-7`, `-1`.`mod == 0` with `nr = 1` and `nr = 3` (SIGFPE) and with
`nr = 0` (no division).`atoi` edges (`abc`, `" 7"`, `+3`, `007`, a value past
`LONG_MAX`, `0 abc`).

Four `/dev/full` cases make 37: `rand` with 3, 3 and 4,096 failed writes, and
`qsort`'s report.

Result:

| class | cases |
|---|---:|
| byte-identical to **both** the pinned C and the pre-change binary | 35 |
| identical to the pinned C, different from the pre-change binary | 2 (`rand 3 0`, `rand 1 0`) |
| identical to the pre-change binary only | 0 |
| neither | 0 |

Two `atoi` overflow spellings were probed separately, with stdout to
`/dev/null` because the run is 2.1 billion lines: `rand 2147483648 10` takes the
same 58 s and exits 2 in both, which is the C library's `atoi` clamping to
`INT_MAX` in both (the same call, so the same count). `rand -2147483648 10`
prints nothing and exits with the low byte of the clock in both.

The two exceptions are the `mod == 0` trap: the C exits 136 with no output, the
translated unit exited 134 with a 654-byte Zig panic trace, and the port matches
the C. That is the same contract `docs/apps.md` records for the checkers' null
reads (deviation 2): where the C's behavior is a signal, the port reproduces the
signal, not the translated unit's panic.

In-tree, `zig build test`'s `standalone conversion and sorting utilities preserve
observations` compares `zibra-qsort` and the `rand` usage path, and `random
generator executes under the same fixed clock` compares 36 deterministic
`rand` runs plus the `/dev/full` failure — all against the pinned C builds, so a
future change to either example fails the suite even without the harness above.

## 6. Ir

`callgrind`, whole program, `ReleaseSafe`, x86_64-linux-musl, same input.

| program | corpus | C | pre-change | new | new ÷ pre | new ÷ C |
|---|---|---:|---:|---:|---:|---:|
| `qsort` | no arguments | 5,377,670 | 5,401,263 | 5,409,017 | +0.14 % | +0.58 % |
| `rand` | `1000 1000` | 905,069 | 905,215 | 918,001 | +1.41 % | +1.43 % |

`qsort`'s +7,754 Ir is the assertions the port adds: three for each swap (2,549
swaps), the frame checks for each range, and the 100-element sorted check before the
report. The program is 2,549 `printf` calls. The port is within a third of a
percent of the translated unit on the bytes that matter. `rand`'s is 13 Ir for each printed line: `print_number` asserts the C return
is a plausible byte count and `remainder` asserts the remainder's sign and bound.
Tiger Style forbids deleting an assertion to reduce instruction count, so the
cost is recorded rather than removed. On the same corpus the C is cheaper still
because its `%` has no check.

## 7. Deviations

1. **The C's `void main` status is stated, not inherited.** §3. A run that prints
   nothing exits with the low byte of `time(0)` in both. A run that prints exits
   with the last `printf`'s count in both (255 when the writes fail).
2. **`mod == 0` raises SIGFPE.** §3. The translated unit aborted 134 with a panic
   trace. The port is the C's 136 with no output. Zig's signal handler is turned
   off in the root (`std_options`), the same way `apps_entry.zig` turns it off
   for `SIGSEGV`.
3. **`qsort`'s recursion is a bounded stack.** The C recurses to depth 99 on its
   only input. The port keeps suspended ranges in `[128]Range` and pops them in
   the same order. Live ranges are disjoint and non-empty, so at most 100 can be
   on the stack and the capacity cannot be reached. Exhaustion would be a panic
   naming `stack_frames`, not a corrupt trace. No other input exists: the array is
   compile-time fixed.
4. **No allocation at all.** Neither program allocates. `rand`'s argument
   iterator allocates only on Windows (`initAllocator`, the UTF-16 conversion) and
   is deinitialized before the loop. On POSIX it borrows the process's own vector.
5. **`rand`'s `argv` is portable.** `stmnt_per_line` and `json_convert` still
   raise `@compileError` for a non-POSIX `argv`.`rand` uses
   `std.process.Args.Iterator`, so the example builds for
   `x86_64-windows-gnu` (PE32+ 875,008 B) where the translated unit could not link
   (`undefined symbol: stderr`, the pinned file's own ELF `extern`).
6. **Two assertions the C does not have, both real.** `print_array` checks the
   array is non-decreasing before printing it, because the report is the
   program's only claim about the sort.`swap` checks the exchange happened.
   `usage_exit` checks the message ends in a newline.
7. **`divide_by_zero` on Windows aborts.** There is no POSIX `SIGFPE`. The UCRT
   reports the same fault as an exception, which an unexecuted target is not held
   to. Nothing was run on Windows (no Wine on this host).

## 8. Gates

All in the worktree above, one at a time, `-j1`, `--release=safe`, after
`free -g`:

| step | result |
|---|---|
| `zig build --release=safe -j1` | `7/7 steps succeeded` |
| `zig build apps --release=safe -j1` | `58/58 steps succeeded` |
| `zig build test --release=safe -j1` | `114/114 steps succeeded; 31/31 tests passed` |
| `zig build test-replay --release=safe -j1` | `20/20 steps succeeded`, `56/56 units identical` on all four targets |
| `zig build test-src --release=safe -j1` | `11/11 steps succeeded; 245/245 tests passed` |
| `zig build test-tools --release=safe -j1` | `35/35 steps succeeded` |
| `zig build -Dtarget=x86_64-windows-gnu --release=safe -j1` | `17/17 steps succeeded` (`zibra.exe`, PE32+ x86-64) |
| `zig build distribution --release=safe -j1` | `108/108 steps succeeded`. Installs `zibra-qsort`, `qsort`, `zibra-rand`, `rand` |
| `zig fmt --check` on every edited or new Zig file | exit 0 |
| style scan over `src/examples` | `funcs=12 over_len=0 over_cols=0 low_assert=1 uppercase=0 lines_over_cols=0 unvalidated=0`. 2.5 assertions for each function |

The one `low_assert` function is `divide_by_zero`, whose remaining assertion
(the C `int` width) is the only precondition it has. No assertion was added to
make a count.

`zig build test-src` prints four lines to its stderr from a **passing** step —
`error: the number of \( (1) and \) (0) meta-symbols don't match`, `input: \(a`,
and the build runner echoing the test's own `failed command:`. The pristine
tree at `3cf11c5c` prints the same four lines (measured with the four edits
stashed), so they are not from this change and the step exits 0 with 245/245.

## 9. What is still compiled translated, and what still does not build

**Nothing in the build compiles a translated unit, and no build-graph step can.**
The last two — these examples — are ported, and the checker fallback went with
them: the `zibra-frontend` archive and `translated_app` are deleted, so a table
row without a module is a build-graph panic rather than a silent link of
generated code. `grep -rn "reference/generated" --include=*.zig build.zig src/`
finds one string, the `test-replay` step's help text.`reference/generated/**`
is read by `tools/replay.zig` (the oracle) and the generators only. Measured:
touching `reference/generated/src/cobra_lex.zig` and
`reference/generated/src_app/abstract.zig` and rerunning `zig build apps`
re-runs no step. The patched copies
under `intermediate/generated/` remain declaration and delegation shells, as
`docs/prim.md` records. They hold no generated body.

`zig build -Dtarget=x86_64-windows-gnu apps` still fails, with **24** errors
instead of the previous 25:

| count | file | blocker |
|---:|---|---|
| 21 | `apps_entry.zig:87` | `@compileError("a checker needs a POSIX argv; …")` — the 21 checkers built through `apps_entry.zig` |
| 1 | `find_taint_entry.zig:69` | the same guard |
| 1 | `src/apps/json_convert.zig:164` | `@compileError("json_convert needs a POSIX argv; …")` |
| 1 | `src/apps/stmnt_per_line.zig:63` | `@compileError("stmnt_per_line needs a POSIX argv; …")` |

The twenty-fifth was `zibra-rand`'s `lld-link: undefined symbol: stderr`. It is
gone, and both examples now link for `x86_64-windows-gnu`. No Windows or macOS
binary was executed: compilation and linking are the whole claim.
