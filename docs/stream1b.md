# Stream 1b — `cobra_list.c` and `cobra_match.c` in hand-written Zig

Worktree: `/home/a/.local/share/opencode/worktree/544560/rw1-listmatch`,
HEAD `903a141a`. Nothing is committed; `reference/**`, `deps/**`, `src/lang/**`,
`src/lsp/**`, `src/core/**` and the lockfiles are untouched. The only tracked
files changed are `main.zig` (the engine imports), `build.zig` (one module) and
`src/zibra.zig` (two test imports); everything else is new under `src/pattern/`.

## 1. What landed

| File | Lines | C reference | C lines | What it is |
|---|---:|---|---:|---|
| `src/pattern/list.zig` | 412 | `cobra_list.c` | 226 | per-worker named token lists |
| `src/pattern/match.zig` | 370 | `cobra_match.c` | 174 | match/bound records and streaming output |
| `src/pattern/types.zig` | 141 | `cobra_prim.h`, `cobra_fe.h`, `cobra_te.h` | — | the ABI records both units share |
| `src/pattern/pattern.zig` | 23 | — | — | the module root that puts both units in the link |
| `src/pattern/list_tests.zig` | 458 | `cobra_list.c` | — | 14 behaviour tests |
| `src/pattern/match_tests.zig` | 447 | `cobra_match.c` | — | 18 behaviour tests |
| `src/pattern/engine_stubs.zig` | 423 | — | — | fake heap/locks/bounds/stdio for the unit tests |

Line composition (blank / comment / code), measured with a line counter:

| File | Total | Comment | Code | Code/C |
|---|---:|---:|---:|---:|
| `list.zig` | 412 | 109 | 275 | 1.22× |
| `match.zig` | 370 | 80 | 270 | 1.55× |

The totals are 1.82× and 2.13× of the C. That is above the plan's 0.87× target
and it is reported as such: these are the two smallest units in the engine, so
the fixed cost — a 30-line rationale header each, the ABI discussion, one
comment per exported symbol, and the style's one-assertion-per-branch — is
spread over only 226 and 174 C lines. The code-only ratio (1.22× / 1.55×) is
the number that will hold as larger units are rewritten.

The plan lists `engine/list.zig` (351 lines) and `engine/match.zig` (427 lines)
as reusable drafts. **They do not exist in this worktree**: `engine/` contains
only `goto_samples.zig` and `samples.zig`, and `git log --all -- engine/list.zig
engine/match.zig` is empty. Both units were therefore written from the C.

## 2. Symbol table

Every `pub export fn` and `pub var` of the generated units, and the same set for
the replacements. Objects built with
`zig build-obj <file> -OReleaseSafe` (the build's only optimisation mode — see
§5), then `nm -g --defined-only | sort`.

`reference/generated/src/cobra_list.zig` vs `src/pattern/list.zig`:

```
add_bot        add_bot
add_top        add_top
bot            bot
ini_lists      ini_lists
list_stats     list_stats
llength        llength
obtain_el      obtain_el
pop_bot        pop_bot
pop_top        pop_top
release_el     release_el
top            top
unlist         unlist
```

`diff` of the two sorted lists: empty. 12 symbols, identical.

`reference/generated/src/cobra_match.zig` vs `src/pattern/match.zig`:

```
add_match      add_match
add_pattern    add_pattern
put_match      put_match
```

`diff`: empty. 3 symbols, identical. The generated units export no `pub var`;
the C statics (`tlst`, `freed_els`, `freed_tlists`, `nalloc`, …, `free_match`)
are file-private in both ports, so they are absent from `nm -g` on both sides.

All 15 symbols are also present exactly once in the linked binary:

```
$ for s in add_bot add_top bot ini_lists list_stats llength obtain_el pop_bot \
           pop_top release_el top unlist add_match add_pattern put_match; do
    printf "%-12s %s\n" "$s" "$(nm --defined-only zig-out/bin/zibra | awk -v s=$s '$3==s {print $2}')"
  done
add_bot      T
add_top      T
bot          T
ini_lists    T
list_stats   T
llength      T
obtain_el    T
pop_bot      T
pop_top      T
release_el   T
top          T
unlist       T
add_match    T
add_pattern  T
put_match    T
```

Undefined symbols (the contract the unit consumes), old → new:

* `cobra_list.o`: `emalloc hmalloc Ncore printf stderr verbose` + libc
  `memset strcpy fwrite memcpy memmove` + `__divti3 getauxval
  __zig_probe_stack`. New: the same minus `strcpy` (Zig's `@memcpy` copies the
  list names) and minus `memmove`. No symbol was added.
* `cobra_match.o`: 40 engine/libc symbols. New: the same minus `strcpy`,
  `strcat`, `strlen` (replaced by `std.mem` operations), and minus
  `__assert_fail` (Zig's `assert` panics instead of calling the C helper). No
  symbol was added.

The signatures are unchanged as well: the exported functions keep
`callconv(.c)`, `[*c]` pointers, `c_int` worker indices and identical parameter
order, which is what lets the generated unit be dropped without touching
`cobra_prep.zig`, `cobra_prog.zig`, `cobra_te.zig` or `cobra_lib.zig` — they
all declare these fifteen names as `extern fn`.

## 3. Wiring diff

```diff
diff --git a/build.zig b/build.zig
index 06102768..e0f042e7 100644
--- a/build.zig
+++ b/build.zig
@@ -38,6 +38,17 @@ pub fn build(b: *std.Build) void {
         .linkage = .static,
     });
     b.installArtifact(exe);
+    // `cobra_list.c` and `cobra_match.c` are hand-written now. They are reached
+    // through a named module instead of a relative path because the diagnostic
+    // trace step recompiles a copy of `main.zig` from another directory, where
+    // `src/pattern/...` would not resolve; the module keeps both trees on the
+    // same sources.
+    const pattern = b.createModule(.{
+        .root_source_file = b.path("src/pattern/pattern.zig"),
+        .target = target,
+        .optimize = optimize,
+    });
+    exe.root_module.addImport("zibra_pattern", pattern);
     const distribution = @import("src/build/distribution.zig").add_distribution(b, exe);
     distribution.dependOn(@import("src/build/editors.zig").add_editors(b, exe));
     _ = @import("src/build/web.zig").add_web(b, exe);
@@ -66,7 +77,7 @@ pub fn build(b: *std.Build) void {
     const tool_zig_help = "Zig executable used for translation-tool unit tests";
     const tool_zig = b.option([]const u8, "tool-zig", tool_zig_help) orelse b.graph.zig_exe;
     add_tools_step(b, test_step, tool_zig);
-    add_schedules(b, target, optimize, launcher, trace, test_step, tool_zig);
+    add_schedules(b, target, optimize, launcher, trace, test_step, tool_zig, pattern);
     const apps_step = b.step("apps", "Build every translated auxiliary application and example");
     add_apps_step(b, target, optimize, distribution, opts, apps_step);
 }
@@ -137,8 +148,10 @@ fn add_schedules(
     trace: *std.Build.Step.Compile,
     test_step: *std.Build.Step,
     tool_zig: []const u8,
+    pattern: *std.Build.Module,
 ) void {
     assert(tool_zig.len <= 64 * 1024 * 1024);
+    assert(pattern.root_source_file != null);
     // The cache flag must precede the script path; after it, zig would treat it as
     // a program argument.
     const instrumentation = b.addSystemCommand(&.{
@@ -158,6 +171,10 @@ fn add_schedules(
         }),
     });
     translated_trace.step.dependOn(&instrumentation.step);
+    // The traced `main.zig` imports the same hand-written units; the traced
+    // copy has no `src/pattern/` of its own by design (only `src/` trees the MCP
+    // dispatch needs are copied), so the modules are attached here.
+    translated_trace.root_module.addImport("zibra_pattern", pattern);
     const paths = b.addOptions();
     paths.addOptionPath("launcher", launcher.getEmittedBin());
     paths.addOptionPath("reference", trace.getEmittedBin());
diff --git a/main.zig b/main.zig
index 3e9d9a28..a4d06a5f 100644
--- a/main.zig
+++ b/main.zig
@@ -30,12 +30,11 @@ comptime {
     _ = @import("reference/generated/src/cobra_cfg.zig");
     _ = @import("reference/generated/src/cobra_links.zig");
     _ = @import("reference/generated/src/cobra_array.zig");
-    _ = @import("reference/generated/src/cobra_list.zig");
+    _ = @import("zibra_pattern"); // cobra_list.c and cobra_match.c, hand-written
     _ = @import("reference/generated/src/cobra_eval.zig");
     _ = @import("reference/generated/src/cobra_prog.zig");
     _ = @import("reference/generated/src/cobra_json.zig");
     _ = @import("reference/generated/src/cobra_te.zig");
-    _ = @import("reference/generated/src/cobra_match.zig");
 }
 
 /// Cobra sometimes dies by signal on malformed input (a missing option value
--- a/src/zibra.zig
+++ b/src/zibra.zig
@@ -16,6 +16,8 @@ pub const mcp = @import("mcp/main.zig");
 test {
     _ = @import("core/core_tests.zig");
+    _ = @import("pattern/list_tests.zig");
+    _ = @import("pattern/match_tests.zig");
     _ = @import("mcp/mcp_tests.zig");
```

Three notes on the shape of that diff:

* `main.zig` loses the two generated imports and gains one module import.
  A relative `@import("src/pattern/list.zig")` does **not** work: the
  `test-schedules` step recompiles a copy of `main.zig` in
  `intermediate/thread-trace/`, where `tools/instrument.zig` copies only
  `src/{core,lang,mcp,stdx}` — the first attempt failed there with
  `unable to load "list.zig": FileNotFound`. `tools/instrument.zig` is outside
  this stream's file set, so `build.zig` (which is in it) attaches the same
  sources as a named module to both compilations. Wiring them as two modules was
  rejected by the compiler — `types.zig: file exists in modules
  'zibra_pattern_list' and 'zibra_pattern_match'` — hence the one
  `zibra_pattern` module rooted at `src/pattern/pattern.zig`, whose comptime
  block is what forces both units' exported symbols into the link.
* `src/pattern/types.zig` exists because both units dereference the same records
  (`Prim`, `TList`, `Bound`, `Match`, `Store`, `Named`, `ThreadLocal_te`). It
  holds the declarations, the field-for-field ABI comment and a comptime block
  that fails the build if a size or offset moves (120/40/32/40/48/48/120 bytes;
  offsets taken from `gcc` against the pinned headers). Importing it pulls in no
  symbols.
* `engine_stubs.zig` provides `emalloc`, `hmalloc`, the worker locks, the bound
  pool, the named-set table, `printf`/`fprintf`/`sprintf` and `json_match` for
  the unit tests only; the engine binary never imports it (it is reached from the
  `test` block in `src/zibra.zig`).

## 4. Gates

### 4.1 Build

```
$ zig build --release=safe -j1
(no output)
BUILD_EXIT=0          # 22.3 s cold; 0.04 s when everything is cached
```

Note on the flag: `build.zig` declares `preferred_optimize_mode = .ReleaseSafe`,
and `std.Build.standardOptimizeOption` returns that mode for *any* `--release`,
so `--release=fast` also compiles `-Osafe`. `-Doptimize` is not an option in
this build. ReleaseSafe is therefore the only engine build, before and after.

### 4.2 Differential suite (`zig build test`)

```
$ zig build test --release=safe -j1
(tool unit tests, replay, platform tests, differential and schedule tests)
real 4m38.664s
TEST_EXIT=0
```

The same command on the pre-swap tree: `TEST_EXIT=0`, `real 8m8.653s` (that run
was cold; the test-suite duration is dominated by the tooling unit tests and is
not a performance signal — `tools/bench.sh` is).

The differential suite proper is the `run test` step over
`src/testing/differential.zig`; its focused subsets are separate steps. Spot
check of one subset after the swap:

```
$ zig build test-modes --release=safe -j1 --summary all
Build Summary: 7/7 steps succeeded; 5/5 tests passed
test-modes success
+- run test 5 pass (5 total) 608ms MaxRSS:63M
```

The streaming path this stream rewrote is covered there by the
`stdin-stream`, `stdin-text` and `mode-stream-command` /
`mode-stream-pattern` cases, which compare candidate and pinned C reference
byte for byte (stdout, stderr and exit status).

`--summary all` on the same command, to show which steps ran:

```
$ zig build test --release=safe -j1 --summary all
Build Summary: 124/124 steps succeeded; 31/31 tests passed
test success
+- run test 30 pass (30 total) 9s MaxRSS:876M      <- src/testing/differential.zig
...
+- test-tools success                               <- translator unit tests
|  +- test-replay success                           <- 4 × 56/56
+- test-schedules success
   +- run test 1 pass (1 total) 446ms MaxRSS:72M    <- four forced schedules
real 4m10.586s
TEST_EXIT=0
```

### 4.3 Unit tests for the new modules (`zig build test-src`)

```
$ zig build test-src --release=safe -j1 --summary all
Build Summary: 3/3 steps succeeded; 114/114 tests passed
+- run test 114 pass (114 total) 3s MaxRSS:34M
```

34 of those 114 are new: 14 list cases, 18 match cases, and 2 tests for the fake
engine itself. Counting them inside the combined binary:

```
$ zig test src/zibra.zig -OReleaseSafe --test-filter "list_tests"   -> All 15 tests passed.
   (14 list cases; the runner also counts the root `test` block as zibra.test_0)
$ zig test src/zibra.zig -OReleaseSafe --test-filter "match_tests"  -> All 19 tests passed.
   (18 match cases; the same root block)
```

`test-src` compiles `src/zibra.zig` as one module, so both files share a single
fake-engine instance, exactly as the two C units share the real one.
`SRC_EXIT=0`.

Individually, on the real engine's absence of symbols:

```
$ zig test src/pattern/list_tests.zig -OReleaseSafe    -> All 16 tests passed.
$ zig test src/pattern/match_tests.zig -OReleaseSafe   -> All 20 tests passed.
```

### 4.4 Generator replay

```
$ zig build test-replay --release=safe -j1
replay x86_64-linux-musl: 56/56 units identical
replay x86_64-macos: 56/56 units identical
replay aarch64-macos: 56/56 units identical
replay x86_64-windows-gnu: 56/56 units identical
REPLAY_EXIT=0        (real 21.8 s)
```

`reference/generated/` is still generated byte-identically for all four targets,
so the translator remains the fallback engine and the replay oracle.

### 4.5 Style gate

```
$ zig fmt --check src/pattern/*.zig build.zig main.zig src/zibra.zig   -> clean
$ zig run tools/tiger_style_scan.zig -- src/pattern/list.zig \
      src/pattern/match.zig src/pattern/types.zig
SUMMARY funcs=18 over_len=0 over_cols=0 low_assert=9 uppercase=0 lines_over_cols=0
```

The scanner counts only file-private `fn` bodies (it skips `export fn`, as it
skips `extern`). Counting every function in the two units, including the
exported entry points it does not list:

```
src/pattern/list.zig    functions=21 asserts=42  (2.00 per function)
src/pattern/match.zig   functions=12 asserts=25  (2.08 per function)
```

No `goto`, no recursion (`node_find`, the bound chains and the variable list are
all bounded walks; `put_match` breaks a self-linked binding the way the C does),
every line ≤ 100 columns, every function ≤ 70 lines.

### 4.6 Byte-level spot check on the benchmark corpus

```
$ ./zig-out/bin/zibra -n -c 'm int; p' reference/upstream/src/cobra_lib.c
$ cmp base_stdout.txt after_stdout.txt   -> identical (480 lines)
```


## 5. Ir and wall clock

Measurement environment: x86_64-linux, 16 cores, Zig 0.17.1, valgrind 3.25.1,
`zig build --release=safe` (the build's only mode, see 4.1). The machine was not
idle: load average 3.0–4.5 throughout, because of an unrelated `python3` process
that has held one core since 00:21 and other sessions' builds. Wall clock was
taken with `taskset -c 0`, alternating the two binaries inside one run, so the
noise hits both equally.

### 5.1 Instructions (`Ir`)

`valgrind --tool=callgrind <zibra> -n -c 'm int; p' reference/upstream/src/cobra_lib.c`

| | Ir | |
|---|---:|---|
| before (generated units) | 180,863,737 | two runs, identical |
| after (hand-written units) | 181,007,031 | three runs, identical |
| difference | **+141,294** | **+0.078 %** |

Independent confirmation with hardware counters
(`perf stat -e instructions -r 3`, two runs each):

```
before: 180,866,867 and 180,866,866
after:  181,010,691 and 181,059,086
```

Where the instructions go (callgrind per-function self cost, before → after):
every function in the profile has an identical cost except one,
`reference/generated/src/cobra_lex.zig:c_lex`: 54,965,417 → 55,109,225
(+143,808, which is the whole program delta to within 18 Ir in `memcpy`).
That function is unchanged generated code and calls neither unit. Its
normalised disassembly is identical in the two binaries (3,116 instructions,
0 differences after masking addresses and branch targets).

Three checks were run to attribute the delta:

1. **Deleting every assertion from both units** (temporary experiment,
   reverted) changes the total by +664 Ir — the difference remains
   (181,007,695). It is therefore not the cost of the added assertions.
2. **The delta scales with source lines, not with matches or list work**: on a
   one-line input it is +41 Ir; on the 4,152-line corpus it is +143,808, i.e.
   ≈ 35 instructions per line inside the lexer frame. The corpus run produces
   480 reported matches, so it does not scale with `add_match`/`get_match`
   calls, the only per-match path of these units on this command.
3. Removing the units' matching/list calls is not possible without changing
   behaviour, so this could not be tested further.

Conclusion of the measurement: the swap costs 0.078 % more instructions, and
the cost appears inside a function the swap did not modify, not in the rewritten
units' own paths.

### 5.2 Wall clock

`tools/bench.sh reference/upstream/src/cobra_lib.c 41`, `taskset -c 0`, the two
binaries alternated in one session (before, after, before, after), 41 runs each:

```
before runs: 14 14 14 15 13 13 13 13 13 13 14 13 13 13 14 14 13 13 13 13 13 13
             12 13 13 13 14 14 13 12 13 12 12 12 12 12 12 12 12 12 12
before median_ms: 13
after  runs: 13 12 13 13 12 12 12 12 13 13 12 13 12 12 12 12 12 12 12 13 13 13
             14 16 15 15 15 14 13 13 12 12 13 12 12 12 12 12 12 13 12
after  median_ms: 12
before runs: 12 14 14 13 12 12 13 12 12 12 12 12 12 12 12 13 12 13 13 12 12 12
             13 13 13 13 12 12 13 12 12 12 12 13 13 12 12 12 12 13 12
before median_ms: 12
after  runs: 13 13 12 13 12 12 12 12 12 12 12 12 12 13 12 12 12 13 14 15 14 15
             13 13 12 12 12 14 13 12 12 13 12 12 13 12 12 13 12 12 12
after  median_ms: 12
```

Medians: 13/12 (first pair) and 12/12 (second pair). At a 12 ms runtime and
1 ms resolution this is not a measurable difference; nothing suggests the swap
is slower in wall clock, and nothing suggests it is faster.


## 6. Behaviour: what the tests pin down

`src/pattern/list_tests.zig` (14 tests over `engine_stubs.zig`):

* empty: a name that was never opened answers `top`/`bot` null and `llength` 0;
  `pop_top`, `pop_bot` and `unlist` on it are no-ops that allocate nothing.
* single: one element is both ends, popping it leaves an empty list on the
  chain (`top`/`bot` null, `llength` 0), and the token is the next hand-out for
  that worker.
* append: `add_bot` keeps insertion order, `add_top` prepends, `prv`/`nxt`
  agree along the whole chain in both directions.
* pop ends: `pop_bot` peels the tail, `pop_top` the head, an emptied list keeps
  answering empty, extra pops are no-ops.
* unlist: every member goes to the free chain last-first, the next hand-outs are
  exactly those tokens and allocate nothing.
* removal during scan: removing while a scan holds `nxt` (forward) or `prv`
  (backward) visits every token exactly once; a popped-out list reopens from the
  head.
* `obtain_el`: a fresh token is zeroed, `mark`, `mset`, `mbnd` and `lnr`
  included, with `fnm == typ == txt` pointing at one empty literal, allocated
  from the worker heap with caller tag 121.
* recycling: `mark`/`txt`/`lnr` survive a recycle, only `nxt`/`prv` are cleared,
  and recycling allocates nothing.
* double free: `release_el` on the free-chain head prints exactly
  `list: double free of token\n` and drops the token; a token that `pop_top`
  already freed is that same case.
* workers: the same list name is independent per worker index.
* names: `nm` and `nmx` are different lists; dropping one keeps the other.
* header recycling: a dropped header is reused; only the name copy allocates.
* statistics: silent at `verbose <= 1`, printed at `-vv`, and the deltas for
  two fresh tokens, three frees and one recycle match the C's counters.

`src/pattern/match_tests.zig` (18 tests):

* `add_match`: one binding per store, pushed onto the head (so store order is
  reversed), `bdef`/`ref`/`aref` copied from the store, `p_matched` incremented,
  the record taken from `hmalloc` with caller tag 105.
* `add_match` with no stores leaves `bind` null; `Ncore == 1` takes the global
  heap (`emalloc`) like `Emalloc`.
* `put_match`: releases every binding (`put_bound` count), clears `from`/`upto`/
  `bind`/`nxt`, and the next `add_match` reuses both the record and its bindings
  without allocating.
* `put_match` clears the `bound` chain of the `aref` token (the C passes
  `b->aref`, not `b->ref`), and reports a self-linked binding with
  `internal error: put_match\n` and stops.
* parallel (`pe != 0`) results go to `thrl[ix].t_matches` and never to the
  global `matches`.
* the worker lock is taken only when the caller does not already hold it (the
  fake turns a nested lock into a failure, as the C semaphore would deadlock).
* `add_pattern`: creates the set, copies the message (caller tag 107, `null`
  message stays null), restores the ambient `matches` chain, counts the match
  twice (`add_pattern` and the `add_match` it calls, as the C does), records a
  given token range once and pushes new ranges onto the set's chain.
* streaming: plain mode prints token-then-prefix (`stdin:7: int x \nstdin:8: ;
  \n`), prints nothing without `-stream`, JSON mode frames `[ {…}, {…}` through
  `json_match`, formats `lines 5..5`, `lines a.c:3..b.c:9` and `lines 0:9`, fills
  `bvars` as `a, b`, prints `bound variables matched : a` under `-verbose`, and
  sends everything to `track_fd` when it is set.

Two tests belong to the stub itself (heap zeroing/poisoning and the `%d`/`%s`
formatter), so `zig build test-src` reports 34 tests for these files.

## 7. Deviations, and the reference defects they expose

Everything below is either unreachable or is the C's behaviour kept on purpose.

1. **`add_bot` on a popped-out list — C defect preserved.** `cobra_list.c` line
   180 does `t->tail->nxt = n` with no null check, so appending to a list whose
   members were all popped (the header stays on the chain, empty) dereferences
   null and dies of SIGSEGV; `add_top` guards the same case. The port keeps the
   null dereference through a C pointer (`last.*.nxt = token`), so the process
   dies of the same signal instead of turning the crash into a silent repair.
   No in-process test can observe a signal; the `add_top` side is tested.
   This is reachable from a rule program through `list_pop_top` + `list_append`.
2. **A fresh `Match` is cleared.** `get_match` allocates with `Emalloc`, which is
   `hmalloc` for more than one worker; `hmalloc` does not zero, and the C only
   gets zeroed fields because the chunk it slices was `emalloc`ed (zeroed)
   earlier. `cobra_te.c` reads `Match.msg` — which only `add_pattern` writes —
   through `matches_suppress`, so the dependency is real but not in any
   interface. The port clears the fresh record (`std.mem.zeroes`), which removes
   an uninitialised read and changes nothing reachable. The unit test proves it:
   the fake `hmalloc` fills with `0xAA`.
3. **`ini_lists` zeroes its three arrays explicitly.** The C relied on `emalloc`
   zeroing; the port says so in code so the free chains still start empty if the
   allocator ever stops zeroing.
4. **The list-name leak is preserved.** `newlist` re-`hmalloc`s the name of a
   recycled header and never frees the old one; so does the port, one string per
   list creation, all during start-up.
5. **`release_el`'s double-free check is only a check for the chain head**, as in
   the C: a second free of a token that is not the head still corrupts the chain
   in both implementations. Reported in the test suite as the exact C case.

## 8. Decision

**Recommendation: revert the swap before merging; keep the sources.**

The stream's gate is unconditional: "After each stream: differential suite green,
replay green, `Ir` and wall clock not worse; a stream that does not beat its
generated unit is reverted." Two of the three hold:

| clause | result |
|---|---|
| behaviour identical | **yes** — differential suite green, `test-src` green, replay 56/56 × 4, corpus stdout byte-identical |
| wall clock not worse | **yes** — medians 12–13 ms both ways, alternating, no trend |
| `Ir` not worse | **no** — 180,863,737 → 181,007,031, **+0.078 %** |

The `Ir` clause is not met by 141,294 instructions, so the swap is not kept on
its own terms. What the numbers also say, and why this is worth a second
attempt rather than a rewrite of the rewrite:

* the extra instructions are inside `c_lex`, a function this stream did not
  touch and which calls neither unit; its code is byte-identical between the
  two binaries;
* the delta does not come from the two units' assertions (removing all of them
  leaves 181,007,695 instead of 181,007,031);
* the delta scales with source lines (≈ 35 instructions per line), not with
  matches (480 on this corpus), so it is not `add_match`/`get_match` work.

So the unit is not measurably slower in what it does; the program executes a
little more per source line somewhere in the lexer frame, and that has not been
attributed. Candidates worth testing next, in order: (a) the two units now live
in their own Zig module, so the whole-program inlining decisions differ even
though the units' own code is small; (b) the new module's data and code shift
static addresses/alignment of the buffers the lexer's inlined
`memset`/`strncmp` helpers walk; (c) `-n` mode reads the file into a buffer
whose address depends on the allocation order, and my `ini_lists`/`get_match`
allocations differ in number from the C's in this run.

To apply the revert in this worktree:

```sh
git checkout -- main.zig build.zig src/zibra.zig
rm -r src/pattern            # the units are untracked; keep them elsewhere if useful
```

The worktree is deliberately **left with the swap wired** so every number above
can be reproduced without re-doing the wiring: `zig build --release=safe -j1`
builds the candidate, `valgrind --tool=callgrind zig-out/bin/zibra -n -c 'm int; p'
reference/upstream/src/cobra_lib.c` reproduces 181,007,031, and
`tools/bench.sh reference/upstream/src/cobra_lib.c 41` reproduces the wall clock.
Swapping `zig-out/bin/zibra` for the pre-swap binary gives the other column.

### What this stream does establish regardless of the swap decision

* The two C units can be replaced behind the `@export` seam with **no change to
  any other engine unit**: identical symbol sets, identical signatures, no new
  undefined symbols, `cobra_prep`/`cobra_prog`/`cobra_te`/`cobra_lib` untouched.
* Their behaviour is pinned by 32 unit tests that run without the translated
  engine, and the full differential suite and the generator replay stay green.
* Two reference defects surfaced and are recorded rather than hidden: the
  `add_bot` null dereference on a popped-out list (§7.1, preserved) and the
  dependency of a fresh `Match` on `hmalloc` returning zeroed memory (§7.2,
  repaired because it is an uninitialised read with no reachable behaviour).
* The remaining gap is one measurement, not a behaviour question: 141,294
  instructions (0.078 %) that live outside the rewritten units.
