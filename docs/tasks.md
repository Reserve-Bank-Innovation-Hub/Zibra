# Task tracker

Living checklist for the Tiger Style refactor and the performance work that
follows it. Update this file when a task changes state; never claim a task done
without a command output recorded in `progress.md` or in the task's own notes.

Legend: `[ ]` not started · `[~]` in progress · `[x]` done and gated · `[!]` blocked

## A. Restructure (plan: `evidence/tigerbeetle-restructure-plan.md`)

- [x] **P0** Delete `translate-c.tar.gz`, `session`, root `helpers.zig` / `c_builtins.zig`
      — gate: `zig build --release=safe`, replay 56/56 × four targets.
- [x] **P4.5** Core contract `src/core/` (`Request`/`Response`/`Core.handle`) + `engine_backend` seam
      — gate: 11 tests, no leaks.
- [x] **P4.9 (partial)** Language layer `src/lang/`: `token_class`, `language`, `registry`,
      descriptors for c, c++, ada, java, python, rust, go, javascript, typescript, json, plain,
      advisories on every descriptor — gate: 20 tests incl. C-table parity (35/99/64/27/22 keywords).
- [x] **Language-agnostic root** `src/zibra.zig` + `build_src.zig` (`zig build test-src`, 53/53),
      replacing the two symlink bridges the agents needed before this root existed.
- [x] **P4.7 (partial)** `src/mcp/` + `src/stdx/jsonrpc.zig`, `zig build src` → `zig-out/bin/zibra-mcp`
- [x] `zibra mcp` subcommand: `main.zig` dispatches on the bare word `mcp` only when no
      file of that name exists, then calls `zibra_engine_main` (renamed from `main` by
      `tools/entry_name.zig`, 1 anchor in the engine unit) — verified live
- [ ] **P4.6** `integrations/server` → `src/lsp/`, `Backend` defaults to in-process core
- [ ] **P4.7** finish MCP: `symbols` and `call_graph` return engine-backed results (today staged errors)
- [x] **P4.9 (adapters)** Web UI parity with the Tk GUI: 17 endpoint tests green
- [ ] **P4.9** Web UI onto the core (today `web/engine.zig` still shells out to the engine)
- [ ] **P1** `src/` layout: `token/ lex/ parse/ pattern/ te/ eval/ analysis/ output/ library/`
- [ ] **P2** `reference/` move (`upstream/`, `generated/`, `rules/`) — path contracts isolated
- [ ] **P3** `deps/` move (`tooling/` → `deps/`)
- [ ] **P4** `src/platform/` move (`runtime/`), `src/testing/` move (`tests/`)
- [ ] **P5** `docs/` move, `docs/evidence/`
- [ ] **P6** engine rewrite waves S1–S8 (blocked on approval of the engine rewrite itself)
- [ ] **P7** final byte-identical parity sweep

## B. Rulesets

- [x] Tiger Style ruleset tree authored and validated against real fixtures
      (`reference/rules/tiger/`, 5 files, C/Java/Python/Rust variants)
- [~] Rename our rulesets `.cobra` → `.zibra` + count-checked resolver repair
      (`tools/ruleset_extension.zig`, 2 guards) — agent `r7-rulesets`
- [ ] Per-language ruleset selection wired into the CLI (`-L <lang>` picks the caveat-aware set)

## C. Interfacing packages (all config + prompts, no executable logic)

- [x] `integrations/claude-code/` — 9 files, schema validator + `claude plugin validate`
- [x] `integrations/codex/` — validator green after merge
- [x] `integrations/antigravity/` — validator green after merge
- [x] `integrations/opencode/` — validator green, V2 schema shape verified with `opencode debug config`
- [x] `integrations/cursor/` — validator green after merge
- [x] MCP reads `src/lang/registry.zig`: names, extensions and advisories come from the descriptors,
      a comptime check fails the build if a language lacks engine metadata, and `cpp`/`py`/`js`/
      `ts`/`tsx` aliases resolve
- [ ] LSP and web still keep their own language tables; move them onto the registry in P4.6/P4.9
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
- [ ] Record the baseline on a quiet host for the three corpora
- [ ] Quiet-host wall-clock parity run (previous attempts were contaminated by agent contention)
- [ ] callgrind profile recorded into `docs/perf/results.md`; `Ir` used as the primary signal
- [ ] Optimise the recorded hot spots, one at a time, each with before/after `Ir` + wall time:
      - [ ] `mem.eqlBytes`
      - [ ] `c_lex`
      - [ ] `mem.find__func_*`
      - [ ] `strstr` / `strcmp`
      - [ ] `memset`
      - [ ] `printf_core`
- [ ] Hot-loop extraction to free functions with primitive arguments (Tiger Style)
- [ ] I/O layer `src/platform/io/`: io_uring fast path + read/write fallback, probed once
      at startup, backend reported under `-verbose`, forced-fallback test
- [ ] Networking `src/platform/net/` + in-house HTTP for the web adapter, loopback by default
- [ ] SIMD: runtime CPU dispatch for the byte scanners (already prototyped in `runtime/cpu.zig`),
      with a scalar fallback tested for equivalence
- [ ] Threading: worker pool, bounded signalling queue, chunked token ranges, wait-group
      completion, `-N` up to 1024 with default 1, measured `-N1` vs `-N4` vs `-N16`
- [ ] No allocation after init proven under a run (static allocator already in place)

## F. Correctness gates that must stay green throughout

- `test` (differential vs pinned Cobra C) · `test-replay` 56/56 × four targets ·
  `test-boundaries` · `test-numeric` · `test-modes` · `test-extensions` · `test-tools` ·
  `test-platform-repairs` · `test-schedules` · `apps` · `distribution` · `editors` ·
  `test-editors` · `web` · `test-web` · `test-src`

## G. Known debts and traps

- [ ] Generated engine still violates `over_len=438` and `low_assert=17,756`; needs the
      per-function rewrite (P6), not a formatter pass.
- [ ] `src/lang/registry.zig` reads `upstream/src/cobra_lex.c` by relative path; the P2 move to
      `reference/upstream/` must update that one constant.
- [ ] `zig build test-src` prints a spurious `failed command:` line from the Zig 0.17 build
      runner (it prints the step tree whenever a run step writes to stderr, success or not).
      The build still exits 0 with `53/53 tests passed`; do not chase it as a failure.
- [ ] Ada is case-insensitive but Cobra matches keywords with `strcmp`; the lexer must keep
      `strcmp` for parity and the descriptor records the language truth. Open item for P1.
- [ ] `-c++` and `-Java` do **not** disable the preprocessor (only `-ada`/`-python` do); the
      descriptors record language truth, the CLI mapping stays as Cobra has it.
- [ ] Unknown-ruleset advisory lookup must never hide a caveat (implemented in
      `src/lang/advisory.zig`; `Language.advisoryFor` alone would filter it away).
