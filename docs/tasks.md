# Task tracker

Living checklist for the Tiger Style refactor and the performance work that
follows it. Update this file when a task changes state; never claim a task done
without a command output recorded in `progress.md` or in the task's own notes.

Legend: `[ ]` not started · `[~]` in progress · `[x]` done and gated · `[!]` blocked

## A. Restructure (plan: `docs/evidence/tigerbeetle-restructure-plan.md`)

- [x] **P0** Delete `translate-c.tar.gz`, `session`, root `helpers.zig` / `c_builtins.zig`
      — gate: `zig build --release=safe`, replay 56/56 × four targets.
- [x] **P4.5** Core contract `src/core/` (`Request`/`Response`/`Core.handle`) + `engine_backend` seam
      — gate: 11 tests, no leaks.
- [x] **P4.9 (partial)** Language layer `src/lang/`: `token_class`, `language`, `registry`,
      **18 descriptors** (c, c++, objective-c, ada, java, python, rust, go, zig, odin, d,
      csharp, kotlin, swift, javascript, typescript, json, plain), advisories on every one
      — gate: 32 tests incl. C-table parity (35/99/64/27/22 keywords) and the emitted-class audit.
- [x] **Language-agnostic root** `src/zibra.zig` + `build_src.zig` (`zig build test-src`, 74/74),
      replacing the two symlink bridges the agents needed before this root existed.
- [x] **P4.7 (partial)** `src/mcp/` + `src/stdx/jsonrpc.zig`, `zig build src` → `zig-out/bin/zibra-mcp`
- [x] MCP `symbols` and `call_graph` implemented over the engine's own commands
      (`declarations`, `fcts; l`, `fcg`, `context`) with explicit errors for the
      engine's limits (no macros/typedefs, >32 functions without `fcg` edges)
- [x] `zibra mcp` subcommand: `main.zig` dispatches on the bare word `mcp` only when no
      file of that name exists, then calls `zibra_engine_main` (renamed from `main` by
      `tools/entry_name.zig`, 1 anchor in the engine unit) — verified live
- [x] **P4.6 (registry)** LSP reads `src/lang/registry.zig`; `zibra/languages` is the registry;
      advisories surface as `window/showMessage` (info) and a `--review` field
- [x] **P4.6** `integrations/server` → `src/lsp/`, `Backend` calls `src/core` (`engine_backend` is the only spawn site); `--engine PATH` overrides the engine binary, not the path
- [x] **P4.7** MCP tools all engine-backed (`symbols`, `call_graph` included)
- [x] **P4.9 (adapters)** Web UI parity with the Tk GUI: 17 endpoint tests green
- [x] **P4.9** Web UI onto the core: `web/engine.zig` has no argv; one `Request`/`Response`
      union serves web and LSP; `core.Language = registry.Language`
- [~] **P1** `src/` layout: `token/ lex/ parse/ pattern/ te/ eval/ analysis/ output/ library/`
- [x] **P1a** build system split into `src/build/{platforms,distribution,editors,web,sources}.zig`
      (the five root `build_*.zig` are gone) and the foundation modules moved to
      `src/{constants,config,static_allocator}.zig`, `src/memory/pool.zig`
      — gate: build, apps, distribution, editors, test-editors, test-tools, test-src, test-web
- [x] **P2** `reference/` move (`reference/upstream/`, `reference/generated/`, `reference/rules/`), 666 paths
      — gate: all four targets regenerated, replay 56/56 × four targets, and `test`, `test-modes`,
      `test-boundaries`, `test-numeric`, `test-extensions`, `test-platform-repairs`, `test-tools`,
      `apps`, `distribution`, `editors`, `test-editors`, `test-src`, `test-web`, `test-schedules` pass
- [x] **P3** `deps/` move: `tooling/` → `deps/` (1,292 paths at 100 % similarity; build, tools,
      caches, `.gitignore` and docs address `deps/`)
- [x] **P4** `src/platform/` move (`runtime/`), `src/testing/` move (`tests/`) — `git mv`, 45 paths:
      `runtime/cpu.zig` → `src/platform/cpu.zig` (merged beside the existing
      `io/`/`net/`/`platform_tests.zig`, not overwritten) and `runtime/windows/` →
      `src/platform/windows/` (31 paths, including the TRE C reference, the
      `{generated,host-generated}/` copies that keep their own `helpers.zig`,
      and `include/`); the whole `tests/` directory (13 units) → `src/testing/`,
      so `differential.zig`, `schedules.zig`, `launch.zig`, `rand_*`,
      `fixed_clock.zig` and the Windows trio moved together and their
      basename `@import`s still resolve; `runtime/` and `tests/` are gone.
      Every reader follows, 69 path references repointed: `build.zig` (8:
      four test roots, the launcher, the trace and rand fixtures, the CPU
      probe), `src/build/platforms.zig` (11: the compat headers, the three
      Windows adapter units, `runtime_tests.zig`, the Windows test sources and
      the TRE reference), `tools/{coverage,instrument,platform_notices,
      regenerate,regex_regenerate,regex_tests,windows}.zig` (30), the moved
      `src/platform/windows/README.md` (two relative links, now one `../`
      deeper, plus its `src/testing/windows_differential.zig` pointer), the
      `PLATFORMS.md` link, the live statements in `PROVENANCE.md` (5) and
      `LICENSING.md` (7), `docs/perf/simd-and-threading.md` (2) and the one live
      location row in `docs/evidence/c-policy.md`. No recorded result was
      rewritten: the frozen checkpoints (`.sha256`/`.paths`, `windows-validation.md`,
      `char-*` captures), the plan and the `progress.md` journal keep their
      recorded text.
      — gate: `zig build`, `test-platform-repairs`, `test-schedules`, `test-src`,
      `test-web` 17/17, `test-editors`, `apps`, `distribution`, `editors`,
      `zig test src/platform/platform_tests.zig` 38/38, `zig fmt --check` on the
      touched files (which needed a whitespace-only realignment of
      `src/testing/differential.zig`, 20 lines of column alignment, the one file
      that already failed `--check` at HEAD), and `test` at 117/124 steps /
      31/31 tests with the single remaining failure `test-replay`
      (`error: FileNotFound`), which needs the gitignored `intermediate/`
      retentions absent from this fresh worktree and fails identically on an
      untouched `git archive HEAD` copy — the same environment limit P5
      recorded, not a P4 regression.
- [x] **P5** `evidence/` → `docs/evidence/` (6,148 recorded paths, `git mv`, no recorded text
      rewritten; the only proof-record edits are the four `../` link targets in
      `docs/evidence/parity-style-review-2026-11-08.md`, which would otherwise leave
      `docs/evidence/` and dangle). Every writer and reader follows the move:
      `tests/differential.zig` writes `docs/evidence/diff-*`, `aux-*`, `statements-*`,
      `stdin-*`, `cli-*` and `extension-*` fixtures, `tests/{launch,schedules,
      windows_differential}.zig`, `tools/*.zig` and `.gitignore` name the new paths, and the
      four `docs/evidence/*/original.c` fixtures include `../../../reference/upstream/`
      (the same text `tools/control_flow_tests.zig` writes) — gate: `zig build`, `apps`,
      `distribution`, `test-src`, `test-web`, `test-editors`, `test-schedules`,
      `control_flow_tests` 19/19, `test-boundaries`, `test-numeric`, `test-modes`,
      `test-extensions`, and the `zig build test` harnesses, which rewrote 132 tracked captures
      in place (114 `docs/evidence/diff-*` records plus the regenerated fixtures under
      `docs/evidence/platforms/aliases/` and `docs/evidence/*-boundaries/`) and left no
      top-level `evidence/`.
      `test-replay` cannot run in a fresh worktree: it reads the gitignored
      `intermediate/*.c` / `*.raw.zig` retentions, which are local scratch, not tracked files;
      a pristine HEAD copy fails identically.
- [x] **P6 (stream 1a)** tokens and patterns: `src/token/{token,token_pool}.zig`,
      `src/pattern/{pattern,pattern_pool}.zig`, `src/memory/pool_chunked.zig` — 885 production lines,
      48 functions, 171 assertions, `over_len=0 low_assert=0`; 25 tests; `test-src` green.
      Recorded in `docs/stream1a.md`, including the 2.43× ratio on mapped code and every deviation.
- [x] **P6 (stream 1b)** `src/pattern/{list,match}.zig` replace `cobra_list`/`cobra_match` behind the `@export` seam: identical `nm` symbol sets, 412/370 lines, differential 31/31, replay 56/56 × 4
- [x] **P6 (stream 0.5)** shared types and ownership: one `Token`/`Pattern` declaration in
      `src/types.zig`, `src/owner.zig` with a comptime completeness check, `src/stdx/string_map.zig`
      interning, flat `std.bit_set.Static` pools at engine capacities; 153 tests, replay 56/56 × 4,
      Ir −0.0006 %, wall clock equal
- [x] **P6 (stream 3)** `src/pattern/{array,array_store,variable}.zig` replace `cobra_array`:
      `ARRAY_SET_IDENTICAL` (15 symbols), 1.00× code lines, fixed per-worker buckets;
      differential 31/31, test-src 169/169, replay 56/56 × 4, wall clock equal;
      **own symbols −8.67 % (−2,620,461 Ir)** on the 20,000-element path; the +0.246 %
      whole-program figure was traced entirely to `c_lex` self cost and is not a gate
- [x] **P6 (stream 3, follow-up)** `find_array` redundant asserts removed and then **restored**:
      the removal saved 158,180,014 → 157,960,042 Ir (−0.14 %) but deleted checks that
      `TIGER_STYLE.md` §Codebase structure now requires at every function boundary. The 0.14 %
      is the accepted cost of catching mistakes made elsewhere in the tree.
- [x] **Performance gate corrected** to per-unit own-symbol cost plus byte-identical behaviour;
      whole-program Ir is recorded as information only (`docs/evidence/rewrite-plan-v2.md` §Gate,
      `docs/perf/results.md` 2026-11-27 entries)
- [x] **P6 (stream 2)** `src/lex/` replaces `cobra_lex.c`: five exported symbols
      identical (`c_lex`, `t_lex`, `line`, `add_eof`, `zibra_lex_ticks`), differential
      suite and replay 56/56 × four targets pass, `Ir` 181.0 M → 96.8 M on the corpus
      (lexer frame 55.1 M → 8.0 M inlined). The generated `cobra_lex` unit is no longer
      linked. Recorded in `docs/stream2.md`
- [x] **P6 (stream 8)** `src/output/` replaces `cobra_json.c`: 26/26 symbols identical,
      `-json` and `-json+` output byte-identical (77,909 / 101,270 bytes), `Ir` −0.13 % and
      −1.64 %, style scan zero violations. Recorded in `docs/stream8.md`
- [x] **P6 (stream 7)** `src/analysis/` replaces `cobra_links`, `cobra_cfg`, `cobra_fcg`
      and `cobra_sym`: own-symbol Ir −30 % … −68 %, whole-command −17.5 %, symbols unique,
      output byte-identical; 10/10 gates pass. Recorded in `docs/stream7.md`
- [x] **P6 (stream 6)** `src/te/` replaces `cobra_te.c`: 25 modules, 20/20 symbols,
      recursion replaced by explicit stacks, replay 56/56 × 4, Ir −22.5 % on the
      pattern corpus (unit 464.1 M → 39.7 M). Recorded in `docs/stream6.md`
- [x] **P6 (stream 5)** `src/eval/` replaces `cobra_eval.c`: 7/7 symbols with matching
      bindings/sizes, non-recursive frame machine, 113 differential cases identical,
      Ir −4.4 % on eval-heavy input. Recorded in `docs/stream5.md`
- [x] **P6 (stream 4b)** the hand-written inline-program parser (`src/parse/`,
      `zibra_parse`) is linked into the executable and shares one set of grammar statics
      with the translated evaluator half (`zibra_prog`, produced mechanically by
      `tools/patch_prog.zig`). `xxparse` inclusive Ir −66.6 % and `prep_prog` −65.0 % on a
      parse-heavy corpus; 170-program inline corpus and 13 shipped rule programs
      byte-identical to the pinned C build (two pre-existing differences aside), also with
      the `-d` token trace; `zig build test` exit 0, replay 56/56 × four targets; symbol
      diff is 24 added globals and nothing removed. Recorded in `docs/stream4.md` §7 and
      `docs/evidence/parser-link-plan.md`. Merged into the tree as `c8bb4aeb` after
      hand-resolving `build.zig` against streams 10a/10b (both patch steps and both
      modules run); the merged tree passes `build`, `parse-check`, `parse-test`, `test`,
      `test-replay`, `test-src`, `test-schedules`, `test-tools`, `test-modes`,
      `test-web`, `test-editors`, `apps` and `distribution`, all exit 0.
- [x] **P6 (stream 4c)** the parser and the evaluator now share one definition of every
      statement action: `hash2`, `mk_var`, `check_var`, `rm_var`, `ini_vars`, `mk_varpool`,
      `ini_blocks`, `new_lex`, `find_label`, `push_context`, `pop_context`, `bfree`,
      `fix_while`, `opt_fsm`, `dup_tree`, `clr_marks`, `mk_fsm`, `find_fct` are exported by
      `zibra_parse` and `extern` in the translated copy (`tools/patch_prog.zig`). +17
      symbols, none removed; 170-program corpus 168/170 and 13/13 rule programs identical
      (also with `-d`); `zig build test` 31/31, replay 56/56 × 4; whole-program Ir −7.90 %,
      prepare phase +3.0 % (recorded). `docs/stream4.md` §8,
      `docs/evidence/parser-link-plan.md` §10
- [x] **P6 (stream 11)** `src/eval_prog/` replaces the evaluator half of `cobra_prog.c`
      (C 3207–8685): 77 functions and 8 statics are hand-written and the copy declares
      them `extern`; the Bison skeleton and the parser half's dead actions are deleted
      from the copy, which now defines no `cobra_prog.c` function. No recursion (thread-
      local bounded walks), no `goto`, asserts on every entry. 170-program corpus 168/170
      and 84 evaluator-heavy programs 84/84, 13/13 rule programs, `-preserve` dumps
      identical; `zig build test` 31/31, replay 56/56 × 4, apps 74/74; w800 whole program
      Ir −9.0 %, `exec_prog` −27.0 %, `fib(20)` −53.9 %. Recorded in `docs/eval-prog.md`.
- [x] **P6 (stream 11)** `src/eval_prog/` merged in `79d165f5`: the merged tree passes
      `build`, `test-src` (240), `test` (30 differential), `test-replay` 56/56 × four
      targets and `apps`; the copied unit is 3,818 lines and defines only libc/math
      scaffolding, type declarations and exported option data; recursive `fib`, substring,
      `while`/`continue` and `-v -d` traces match the locally built pinned C build
- [ ] **P6** remaining work
  - Cross-target builds: blocked on the pinned toolchain, not on a missing host. Two
    regressions from the restructure are fixed in `204b947b` (the translated Windows regex
    objects had lost their `.root_source_file`; `add_cross_app` asserted a `runtime` that
    is optional on macOS). With those fixed, both cross builds reach the frozen
    `reference/generated/targets/**` trees and fail there: they are missing the
    `stderr`/`__assert_fail` declarations the current Linux tree has, and Zig 0.17.1
    rejects a generated `index` shadowing. Regenerating them needs the pinned
    `0.17.0-dev.2320` translator, because `test-replay` compares those trees byte for
    byte (56/56 × 4): hand-editing them would break the oracle. `core_parts` therefore
    still compiles the whole generated engine for those targets.
  - Auxiliary checkers: merged in `e220ca9c` — 17 of the 22 checkers plus the
    `stmnt_per_line` utility are hand-written in `src/apps/` and compile against the same
    engine units as `zibra` (`nm` shows `lex.source.nextchar`/`driver.typedefs` and no
    generated engine symbol; `cfg`, `find_taint` still carry generated ones). Each ported
    checker matches the pinned C build and the pre-change binary on 18 corpus and 5 edge
    cases; `zig build test` compares every checker on two fixtures.
  - Auxiliary checkers, part 2: merged in `97800bc8` — `cfg` (mutual recursion replaced
    by one fixed 1<<16 frame array, DOT text byte-identical) and `duplicates` (the C's
    2²⁶-entry 512 MiB table kept because `-MaxMem` measures that request, C sentinel loops
    mapped 1:1, exit 139 where the C walks off a file end) are hand-written; 19 of 22
    checkers now compile against the hand-written engine (`nm` on `zibra-cfg` and
    `zibra-duplicates`: 5 hand-written engine symbols, 0 generated). `duplicates`'
    patch-printing branch is not covered by any corpus that does not crash the C; the
    guards are transcribed and compared in both directions. `docs/apps.md`
  - Auxiliary checkers, part 3: merged in `f3e3ce89` — `scope_check` (one ascending
    bucket walk instead of one pthread per core, tables as fixed arrays; 18/18 corpus, 5/5
    edge, 8 mode cases identical) and `json_convert` (a pure-libc program with its own
    main that allocates once at start-up; 10 fixture cases identical) are hand-written.
    A false assertion in `token.rewind` (`prim.prv == null`) was found by `scope_check`
    and removed, since preprocessing can leave a token with a predecessor.
  - Auxiliary checkers, part 4: merged in `5ddef03e` — the whole `cwe` family (driver,
    ten rules, and `c_util` as `src/apps/cwe/`) is hand-written. `nm zig-out/bin/zibra-cwe`:
    **0** `reference.generated.src_app.*` symbols (was 108), 0 `cobra_lex.*`, 1
    `lex.source.nextchar`. `cwe_416`/`cwe_457` recursion is one frame per level with the
    C's 1024 bound; rules run through `src/workers/` with the C's `count/Ncore` windows,
    and the port is deterministic where the C races under `-N>1` (deviation recorded).
    The dead root `cwe.zig` from the baseline (still importing nine translated units and
    referenced by nothing) is deleted. Differential 75/75 strict cases and 279/280 of a
    56-file × 5-mode sweep; Ir −9.2 % / −39.7 %.
  - Still translated among the checkers: **1 of 22** programs — `find_taint` with
    `find_taint_tbl` and `find_taint_cfg` (3 units, 2,338 C lines). The programme table in
    `src/build/apps.zig` marks it `root = null`; `src/build/apps_tests.zig` fails if a
    ported row has no module or an unported row's unit has gone. The other 21 checkers
    plus both utilities are hand-written and link the same engine modules as `zibra`.
  - `tok2txt` is now single-owner (`src/parse/tree.zig`); `hash2_cum`/`hash3` moved into
    `src/eval_prog/`.
  - Library: stream 10a merged in `9d9f841d` — `src/library/` owns `one_line`,
    `one_command`, `nextarg`, `skipwhite`, `trimline`, `add_history`, `rev_print`
    (non-recursive), `history`, `show_scripts`, `display`, `prep`, `help`, `ps_help`
    and the eight help summaries as a compile-time table; `tools/patch_library.zig`
    moves the 11 definitions and 12 globals out of the generated copy per symbol.
    `src/library` scan: `funcs=30 over_len=0 over_cols=0 lines_over_cols=0 unvalidated=0`.
  - Driver/CLI: stream 10b merged in `a5a3a854` — `src/driver/` owns the option loop,
    flag/value application, pattern negation and quoting, `-F`/`-r` preprocessor
    handling, file-list setup, the usage table and the entry prologue behind
    `tools/patch_prep.zig`'s copy-and-patch seam (23 bodies delegated, 13 globals
    widened). `src/driver` scan: `funcs=82 over_len=0 over_cols=0 lines_over_cols=0
    unvalidated=0`; 85 CLI cases plus `cwe`/`taint`, option-ordering and `-l` sweeps
    byte-identical (`docs/stream10-prep.md`).
  - Library, part 2: merged in `789d1995` — the range workers, the regex/expression
    helpers, the selection commands, the whole script machinery, `list`/`xchange`,
    the misc set, `readf`, the qualifier checks, `popup_window`, `load_map`, `cobra_main`
    with its line editor and `pre_scan` (including the Zibra `ticks` extension) are
    hand-written. The patched copy keeps only the libc prelude, the translator's
    `zb_*` shims, the exported state other units read, and `run_threads`. Generated
    object 32 global symbols → 15; `src/library` scan `funcs=168 over_len=0 over_cols=0
    lines_over_cols=0 unvalidated=0` (337 asserts, 2.01/function). Merged-tree gate:
    `build`, `test-src` (233/233), `test` (30 differential), `test-replay` 56/56 × four
    targets, `apps`. `docs/stream10-lib-2.md`
  - Driver, part 2: merged in `88276570` — `config` (`set_base`, `do_configure`,
    `list_checkers`), `html`, `python`, `comments`, `add_file` (stdin/`-cpp`/`-stream`),
    `typedefs`, `prune` and the whole post-option `main` body are hand-written;
    `tools/patch_prep.zig` emits 59 delegations and replaces `zibra_engine_entry`
    directly. Every remaining function in the copied unit is a one-line delegation or a
    `zb_*` shim — no `cobra_prep.c` body is left (verified by reading the copy). 46
    differential CLI cases (incl. `-recursive`, stdin, `cwe`/`taint`, `-configure` under
    a redirected `HOME`) identical to the pinned C build; merged-tree gate: `build`,
    `test-src` (240), `test` (30 differential), `test-replay` 56/56 × four targets, `apps`
    (`docs/stream10-prep-2.md`).
- [x] **P7** final byte-identical parity sweep on the restructured tree: 15/15 gate steps pass
      (`test-replay` 56/56 × four targets, `test`, `apps`, `distribution`, `editors`, `test-src` 80/80,
      `test-web` 17/17, `test-editors`, `test-schedules`, `test-tools`, `test-platform-repairs`,
      `test-modes`, `test-boundaries`, `test-numeric`, `test-extensions`)

## B. Rulesets

- [x] Tiger Style ruleset tree authored and validated against real fixtures
      (`reference/rules/tiger/`, 5 files, C/Java/Python/Rust variants)
- [x] Renamed our rulesets to `.zibra` (24 files) and taught the resolver `.zibra`
      beside `.cobra`/`.def` (`tools/ruleset_extension.zig`, 2 guards, all four targets)
- [x] MCP and LSP select the per-language script from the registry, so a new language
      brings its caveat-aware ruleset with it
- [x] `-L <language>` CLI flag: resolves names and aliases through the registry, injects the language token-map flag and its Tiger Style ruleset unless the user passed a rule-selection option; unknown names print a usage error and exit 1. Verified: `zibra -L java -n src/lsp/fixtures/java.java` reports the four `tiger_style_java` rules; `-L nonsense` exits 1 with `error: usage -L <language>`

## C. Interfacing packages (all config + prompts, no executable logic)

- [x] `integrations/claude-code/` — 9 files, schema validator + `claude plugin validate`
- [x] `integrations/codex/` — validator green after merge
- [x] `integrations/antigravity/` — validator green after merge
- [x] `integrations/opencode/` — validator green, V2 schema shape verified with `opencode debug config`
- [x] `integrations/cursor/` — validator green after merge
- [x] MCP reads `src/lang/registry.zig`: names, extensions and advisories come from the descriptors,
      a comptime check fails the build if a language lacks engine metadata, and `cpp`/`py`/`js`/
      `ts`/`tsx` aliases resolve
- [x] LSP moved onto the registry (18 languages, aliases for editor IDs)
- [x] Web reads the registry for language and extension detection
- [x] Objective-C++ (`.mm`) uses `-C++` while `.m` keeps the C map: the nuance lives once in
      `Language.extension_invocations` and `registry.engineFlagFor`, read by MCP, the LSP and `-L`
- [x] `zibra mcp` subcommand in the CLI, so every package's declared command resolves

## D. Web UI parity with the Cobra Tk GUI

- [x] Source pane with line numbers, line highlight, `?line=N` jump (from `window.tcl`)
- [x] File list, open, add source file
- [x] Four views: Tokens, Context, Marked, JSON
- [x] Predefined semantic queries: Function Def, Function Calls, Typedef, Macro Def,
      Struct/Union Def, Var Decl
- [x] Pattern sets: define, read from file, `+ - &` set operations
- [x] Save results / patterns / history
- [x] Options: line numbers, light/dark, show predefined checks
- [x] Docs links (manual, tutorial)
- [x] `web/test.js` covers every endpoint (17 tests, `zig build test-web` green)

## E. Performance (start only after the refactor gates are green)

- [x] Baseline harness `tools/bench.sh` (median of N, `taskset -c 0` when available, C-reference ratio)
- [x] callgrind baseline recorded in `docs/perf/results.md` (216,400,939 Ir on the 4.1k corpus)
- [x] Wall-clock baseline on a quiet host for the three corpora: 12/11 ms, 59/60 ms, 61/61 ms
      (ratios 1.091, 0.983, 1.000) recorded in `docs/perf/results.md`
- [x] Quiet-host wall-clock parity run (no agent active, `taskset -c 0`, 9 runs each)
- [x] callgrind profile recorded into `docs/perf/results.md`; `Ir` used as the primary signal
- [x] Optimise the recorded hot spots, one at a time, each with before/after `Ir` + wall time:
      - [x] `strcmp` / `strncmp` / `strlen` / `strchr` / `strstr` / `strncpy` →
            `tools/libc_scanners.zig`: 216,399,776 → 178,409,392 Ir (−17.56 %), output identical
      - [x] `mem.eqlBytes` and `mem.find__func_*` (the std paths behind `strstr`/`strcmp`) — subsumed
      - [x] `c_lex` own cost: closed by stream 2 — `src/lex/` replaces the unit, lexer
            frame 55.1 M → 8.0 M Ir, whole-program 181.0 M → 96.8 M on the corpus
      - [x] `memset`: investigated and **rejected** — a vectorised per-unit replacement rises Ir because LLVM
            rewrites the fill back into `compiler_rt.fastMemset`; the lever is the traffic
            (`process_line` resets a 116-byte `Prim` 28,259 times), which is P6 work. Recorded in `docs/perf/results.md`
      - [x] `printf_core` + `__fwritex` + `pad`: the recorded 16.0 % does not reproduce on
            the merged binary — measured 0.41 % / 0.17 % / 0.07 % on the 4k corpus and
            0.39 % / 0.15 % / 0.07 % on the 30k corpus. Closed with those measurements
            (`docs/perf/results.md`). `memset` is now the top cost (14.47 %); its lever is
            the `Prim` reset traffic in `process_line`/`new_prim`, which is stream 1/4 work
- [x] Hot loops are free functions with primitive arguments: the generated scanners (`tools/libc_scanners_impl.zig`) take `[*c]const u8`/`usize`, never a `self`, which is why the compiler keeps them in registers across `c_lex` (Ir −17.9 %)
- [x] I/O layer `src/platform/io/`: io_uring fast path + posix fallback, probed once at startup,
      `describe()` reports the backend; fallback proven by exhausting file descriptors (EMFILE);
      38 tests pass. `-io=`/`-verbose` flags still unwired (needs the engine rewrite)
- [x] Networking `src/platform/net/` + in-house HTTP parser/writer, loopback by default
      (`allow_remote` gate); malformed requests rejected with explicit statuses
- [x] SIMD scanners with a scalar fallback: `src/platform/cpu.zig` (runtime probe) and the generated
      page-safe scanners (comptime vector path on x86_64, scalar on aarch64), equivalence tested
- [x] Worker pool `src/workers/pool.zig`: bounded queue, futex park (no spin), wait group,
      output order independent of thread count; measured 39,723 → 321,415 chunks/s at `-N1` → `-N16`
- [x] Wire the pool into the engine's token scan: `run_threads` in the generated
      `cobra_lib` is replaced by a patched intermediate copy that calls
      `zibra_workers.run`; bounded queue, futex parking, chunked submission and
      wait-group completion. Output identical at `-N1`/`-N4`/`-N16`/`-N64`
      (SHA-256 `cd07dc46…`). Recorded in `docs/stream9.md`
- [x] No allocation after init proven under a run. `src/memory/heap.zig` replaces
      `cobra_heap.c` with a fixed 1 GiB boom arena built at start-up; the 16 heap
      symbols are unchanged. `src/heap_test.zig` locks the static allocator and shows
      zero parent allocations, and a real engine run under callgrind shows only the
      heap's own bump allocations — no `malloc`, `mmap` or page allocator. Caveat
      recorded in `docs/stream10a.md`: the generated Bison parser can still malloc a
      larger stack if it grows, which disappears when the parser/evaluator land.

## F. Correctness gates that must stay green throughout

- `test` (differential vs pinned Cobra C) · `test-replay` 56/56 × four targets ·
  `test-boundaries` · `test-numeric` · `test-modes` · `test-extensions` · `test-tools` ·
  `test-platform-repairs` · `test-schedules` · `apps` · `distribution` · `editors` ·
  `test-editors` · `web` · `test-web` · `test-src`

## G. Known debts and traps

- [x] Engine entry is `zibra_engine_entry` (`tools/entry_name.zig`), so `main.zig` owns
      `main`, dispatches `zibra mcp`, and keeps the C argc/argv/exit contract. The
      auxiliary apps resolve the entry from the frontend archive.
- [x] Crash-signal parity: `std_options.enable_segfault_handler = false`, because Zig's
      handler turns a deliberate SIGSEGV into SIGABRT and the differential suite compares
      termination signals (`-stream` must exit 139, not 134).
- [x] `tools/regenerate.zig` grew its report from the per-unit arena that is freed each
      iteration, which made regeneration segfault on the third unit; the report now uses
      a long-lived allocator. `tools/instrument.zig` also copies `src/{core,lang,mcp,stdx}`
      so the thread-trace CLI links the MCP dispatch.
- [x] **Input-validation gate** (`TIGER_STYLE.md` §Codebase structure "Every function validates its
      own inputs"): `tools/tiger_style_scan.zig` gained an `unvalidated` count — public functions
      that take parameters and contain no assertion — and a `--gate` mode that exits 1. Wired as
      `zig build style-gate`. Baseline on the authored tree: `unvalidated=118`; all five areas
      (`src/lang`, `src/lsp`, `src/platform`+`src/workers`, `web`+`tools`, `src/core`+`src/mcp`+
      `src/stdx`) are now at zero. The gate is attached to `test`; a tautological null check on a
      Zig pointer does not count — the check must be about the argument's contents.
- [x] Authored style debt from stream 7 closed: `src/analysis/` was split into small
      helpers and rewrapped — `SUMMARY funcs=97 over_len=0 over_cols=0 low_assert=68
      uppercase=0 lines_over_cols=0 unvalidated=0`. Behaviour unchanged: `test`,
      `test-replay` 56/56 × 4, `test-schedules`, `test-tools`, `test-src` all pass.
- [x] The `zibra` executable no longer compiles any translated unit body. After streams 10
      and 11 the three patched copies that the build imports are
      `intermediate/generated/prep` (80 functions: 59 delegations, 21 libc/`zb_*` shims),
      `intermediate/generated/src` (22: `run_threads` and the `zibra_relex`/
      `zibra_ticks_command` extension entries, the rest shims) and
      `intermediate/generated/src_prog` (38: libc/math declarations and `zb_*` shims). Every
      function body in them is a one-line delegation or a translator shim — verified by
      reading the copies, not by a count alone.
- [ ] The **generated source tree** still violates the numeric rules and is still built for
      other binaries. Measured with `tools/tiger_style_scan.zig`:
      `reference/generated/src` → `funcs=1031 over_len=85 low_assert=808`;
      `reference/generated/targets` → `funcs=20494 over_len=328 low_assert=19278`;
      `reference/generated/src_app` (39 units, 69,047 lines from 8,892 C lines) still
      supplies the five auxiliary checker binaries that are not ported yet — `cfg`,
      `scope_check`, `duplicates`, `cwe` (+10 `cwe_*` units and `c_util`), `find_taint`
      (+2 units) — and the standalone `json_convert`; `docs/apps.md` has the per-checker
      table, the differential results and the reasons each of those is deferred. The
      three cross-target trees still feed the blocked cross builds. The `src/` rewrite itself is at zero `over_len` violations
      except the documented comptime table factory and three long tests.
- [x] `src/lang/registry.zig` reads `reference/upstream/src/cobra_lex.c` by relative path; the P2
      move updated that one constant.
- [x] `zig build test-src` no longer prints the spurious `failed command:` line: the
      remaining tests that wrote progress to stderr were silenced (their counts are
      asserted instead), so a green run is silent.
- [x] Ada case-insensitivity is recorded in the descriptor (`case_sensitive = false`) while the
      lexer keeps Cobra's `strcmp`: changing the matching would change output, so the descriptor
      states the language truth and the parity constraint.
- [x] Preprocessor flags measured: only `-ada`/`-python` set `no_cpp`; `-c++`/`-java` do not.
      The descriptors record the language truth and the CLI keeps Cobra's mapping.
- [x] Unknown-ruleset advisory lookup never hides a caveat: `src/lang/advisory.zig`
      treats an unknown ruleset as "applies", so a typo cannot silence a warning.
