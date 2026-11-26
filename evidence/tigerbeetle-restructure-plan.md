# Zibra: whole-project restructure, TigerBeetle-shaped

**Status: P0/P1/P2 implemented. The reference move (§5 P5) is complete.**

Baseline: the 0.14 → 0.17.1 migration is complete and proven (`test-replay`
56/56 × four targets with `/usr/bin/zig` alone; 15/15 build steps green).
The pinned C oracle now lives at `reference/upstream/`, the translated units at
`reference/generated/`, and the tree's own rulesets at
`reference/rules/{main,tiger}/`. Installed layouts keep the
`share/zibra/upstream/...` contract.

This plan covers **the entire repository** — build system, tools, tests,
platform glue, web UI, editor integrations, docs, reference sources and assets —
not only the engine.

---

## 1. Inventory (measured today)

| Area | Files | Notes |
|---|---:|---|
| Root `*.zig` | 13 | `build*.zig` ×5, `main.zig`, `constants/config/static_allocator`, `cwe/taint`, `helpers/c_builtins` |
| `tools/` | 39 | 36 tools + foundation files |
| `tests/` | 13 | differential, schedules, launch, traces, fixtures drivers |
| `runtime/` | 32 | Windows adapters + generated regex copies |
| `web/` | 5 | `server.zig`, static assets, `test.js` |
| `memory/`, `engine/` | 3 | foundation pool + two measurement samples |
| `integrations/server` | 41 | LSP/review server |
| `integrations/{vscode,neovim,zed,helix,other}` | 18 | editor adapters |
| `upstream/` | 64 C/H | pinned oracle (test-only) |
| `generated/` | 4 targets × 56 units | translate-c engine (fallback) |
| `evidence/` | many | recorded proofs |
| `tooling/` | vendored | `translate-c` + `aro` |
| Stray | — | `translate-c.tar.gz` (unreferenced), `session` (4 KB file), root `helpers.zig`/`c_builtins.zig` (duplicates) |

Engine size for reference: 86,958 translated lines → target ~25,800 (see §7).

---

## 2. TigerBeetle conventions, with evidence

| Convention | TigerBeetle evidence | Applied to Zibra |
|---|---|---|
| All source under `src/` | `src/{vsr,lsm,state_machine,tigerbeetle}` | every `.zig` product file under `src/` |
| Types in one root file | `src/tigerbeetle.zig` | `src/zibra.zig` |
| Binary entry in a subdir | `src/tigerbeetle/main.zig` | `src/zibra/main.zig` |
| Build helpers as a module | `src/build/*.zig`, `src/build_multiversion.zig` | `src/build/*.zig` replaces root `build_*.zig` |
| Scripts are Zig, not shell | `src/scripts/*.zig` | `tools/` → `src/scripts/`, `scripts/tgrep` → `src/scripts/tgrep.zig` |
| Test helpers in `src/testing/` | `src/testing/` | shared harness code from `tests/` |
| Companion test files | `forest.zig` + `forest_fuzz.zig` | `foo_tests.zig` beside `foo.zig` |
| One concept per file, median 332 lines | 254 modules | no module > ~400 lines |
| Limits + config + allocation lock | `constants.zig`, `config.zig`, `static_allocator.zig` | same, already written |
| Prose rationale in headers | `direction.zig` | every `src/` module |
| Docs in `docs/` | `docs/` | `docs/` for guides, `docs/evidence/` for proofs |
| Zero dependencies apart from Zig | — | `tooling/` becomes an explicit `deps/` carve-out |

---

## 3. Target tree

```
build.zig                    single build entry (imports src/build/*)
build.zig.zon                (added: explicit package metadata)

src/
  zibra.zig                  all shared types
  zibra/main.zig             process entry: flags → Config → wire → run
  constants.zig  config.zig  static_allocator.zig  c.zig

  build/                     one file per concern, replacing build_*.zig
    platforms.zig            cross-target plumbing   (was build_platforms.zig)
    distribution.zig         (was build_distribution.zig)
    editors.zig              (was build_editors.zig)
    web.zig                  (was build_web.zig)
    tools.zig                tool/script test wiring
    reference.zig            C oracle + generated fallback wiring

  memory/   pool.zig arena.zig limits.zig
  stdx/     string_map.zig queue.zig bit_set.zig
  token/    token.zig token_pool.zig token_list.zig token_range.zig
  lex/      lex.zig source.zig character.zig number.zig name.zig
            string_literal.zig comment.zig directive.zig
  parse/    expression.zig statement.zig declaration.zig
  pattern/  pattern.zig pattern_pool.zig variable.zig array.zig
            list.zig match.zig
  te/       state.zig transition.zig active.zig regex.zig search.zig
  eval/     value.zig evaluate.zig operator.zig command.zig
  analysis/ links.zig cfg.zig fcg.zig symbol.zig
  output/   print.zig json.zig
  library/  command.zig command_table.zig help.zig script.zig ordering.zig
  workers/  workers.zig worker_mutex.zig worker_queue.zig

  platform/                  was runtime/
    windows/                 adapters (semaphore, terminal, timing, abi glue)
    darwin/                  asm-label and fortified-call repairs
    regex/                   translated TRE glue

  web/                       was web/
    server.zig
    static/                  assets, test.js

  testing/                   was tests/ (shared helpers)
    launcher.zig  compare.zig  schedules.zig  fixtures.zig
    differential.zig         end-to-end parity harness
  scripts/                   was tools/, Zig only
    (<tool>.zig per tool, plus tgrep.zig replacing the shell script)

docs/
  README.md  PLATFORMS.md  PROVENANCE.md  LICENSING.md  TIGER_STYLE.md
  tasks.md  progress.md  AGENTS.md
  evidence/                  every recorded proof, unchanged content
  guides/
    rewrite-plan.md  zig017-migration.md  zibra-restructure-plan.md

reference/                   test-only oracle, never shipped
  upstream/                  pinned C (byte-identical)
  generated/                 translate-c engine (fallback until S8)
  rules/                     analyzer ruleset used by C_BASE

integrations/                unchanged content, clearer layout
  server/  vscode/  neovim/  zed/  helix/  other/

deps/                        vendored, build-time only (was tooling/)
  translate-c/  aro/

assets/                      unchanged (zibra.png, zibra.svg)
```

Deleted: `translate-c.tar.gz` (unreferenced), `session` (stray 4 KB file),
root `helpers.zig` and `c_builtins.zig` (byte-identical duplicates of
`deps/translate-c/lib/*`, imported only by generated copies under
`runtime/windows/`, which carry their own).

---

## 4. Mapping, path by path

| Today | Target | Risk |
|---|---|---|
| `build.zig` | `build.zig` + `src/build/*.zig` | medium — every step name must survive |
| `build_platforms/distribution/editors/web.zig` | `src/build/*.zig` | low |
| `main.zig`, `cwe.zig`, `taint.zig` | `src/zibra/main.zig`, `src/scripts/{cwe,taint}.zig` | low |
| `constants/config/static_allocator.zig`, `memory/pool.zig` | `src/` | low (already landed) |
| `tools/*.zig` (36) | `src/scripts/*.zig` | medium — `build.zig` and tests reference paths |
| `tests/*.zig` | `src/testing/*.zig` + companion `*_tests.zig` | medium |
| `runtime/**` | `src/platform/**` | low |
| `web/**` | `src/web/**` | low |
| `upstream/`, `generated/`, `rules/` | `reference/**` | medium — `C_BASE=upstream/rules`, replay paths |
| `evidence/` | `docs/evidence/` | low — but replay/report writers emit TSV paths |
| `tooling/` | `deps/` | medium — translator path is passed through `build.zig` |
| `*.md` at root | `docs/` (README stays at root) | low |
| `scripts/tgrep` (shell) | `src/scripts/tgrep.zig` | low |

Paths that are **contracts**, not just locations, and must move atomically:
`ZIBRA_TRANSLATE_C`, `C_BASE`, `evidence/translation.tsv` and the four
`evidence/platforms/translation-*.tsv`, `intermediate/` (staging), and the
`generated/` tree layout that `replay.zig` walks.

---

## 5. Phases, each independently releasable

| Phase | Content | Gate |
|---|---|---|
| **P0** | Delete `translate-c.tar.gz`, `session`, root `helpers.zig`/`c_builtins.zig`; add `.gitignore` entries | build + 15 steps + replay 56/56 |
| **P1** | `tools/` → `src/scripts/`; update every path reference in `build.zig`, `src/build/*`, tests | 15 steps + replay |
| **P2** | `build_*.zig` → `src/build/*.zig`; `build.zig` becomes a thin entry | 15 steps + replay |
| **P3** | `tests/` → `src/testing/` + companion files | 15 steps |
| **P4** | `runtime/` → `src/platform/`, `web/` → `src/web/` | 15 steps + `test-editors` + `test-web` |
| **P5** ✅ | `upstream/`, `generated/`, `rules/` → `reference/`; fix replay + evidence paths | replay 56/56 + differential |
| **P6** | Docs → `docs/`, evidence → `docs/evidence/`; regenerate the TSV path headers | 15 steps + replay |
| **P7** | Engine rewrite S0–S8 (see §7) | differential + replay each stage |

P0–P2 are mechanical and can run in parallel with two agents each. P3–P4 pair
off. P5 must be serial (path contracts). P6 last, because evidence paths change.

---

## 6. Parallelisation

| Wave | Agents | Owns |
|---|---|---|
| 1 | A | P0 deletions + `.gitignore` |
| 1 | B | P1 `src/scripts/` move + path updates |
| 1 | C | P2 `src/build/` split |
| 2 | D | P3 `src/testing/` |
| 2 | E | P4 `src/platform/` |
| 2 | F | P4 `src/web/` |
| 3 | G | P5 `reference/` (serial, path contracts) |
| 3 | H | P6 `docs/` |
| 4 | I…N | engine waves (§7) |

Each agent worktree must be staged with `reference/upstream`, `intermediate`,
`deps/cache` and the translator binary. Three phantom "regressions" already
came from omitting the bison-generated `upstream/src/cobra_prog.c` family.

---

## 7. Engine rewrite (unchanged from the approved-direction draft)

| Stage | Content | Reference lines |
|---|---|---:|
| S0 | `src/c.zig` + `src/zibra.zig` (foundation) | removes 5,631 duplicated |
| S1 | tokens + patterns (`list`, `match`, `pattern`, pools) | 3,169 |
| S2 | arrays and variables | 874 |
| S3 | lexer (`lex/*`) | 1,300 |
| S4 | `te/*` | 4,471 |
| S5 | `eval/*` | 2,251 |
| S6 | `parse/*` replacing Bison | 8,685 (grammar share) |
| S7 | analyses + output | 2,430 |
| S8 | library + workers + final `main.zig`; `generated/` becomes test-only | 4,152 |

Size expectation, from measurement: 0.70× on plain functions, 1.08× on the 23
`goto` functions, plus +7,624 mandated Tiger Style lines ⇒ **~25,800 lines,
0.87× of C, 70 % below today**.

---

## 8. Risks and how they are contained

1. **Path contracts** (`ZIBRA_TRANSLATE_C`, `C_BASE`, evidence TSV, replay
   walk): move in P5 only, with replay as the gate.
2. **Build step names** are a public interface (`test`, `apps`, `web`, …).
   P2 keeps every name identical.
3. **Editor integrations** reference the server binary path; P4 must keep the
   installed layout unchanged.
4. **Rollback**: each phase is a single commit; reverting restores the previous
   tree, and `reference/generated/` keeps a working engine throughout.

## 9. Decisions requested

1. Approve the target tree (§3) including the `src/{platform,web,testing,scripts}`
   and `docs/{evidence,guides}` moves.
2. Approve the deletions in P0.
3. Approve phase order (§5) and waves (§6).

---

# Language-agnostic core (added)

Requirement: the tool must stay general-purpose, must not be C-specific, and
must be easy to extend to other languages while keeping a set of popular
languages available out of the box.

## What Cobra does today, measured

Cobra is **already table-driven per language**, which makes this tractable
rather than a rewrite:

| Evidence | Finding |
|---|---|
| `upstream/src/cobra_lex.c:18` `c_name[]` | one keyword table, each row tagged with a language bitmask |
| tags present | `c_t` 35 keywords, `cpp_t` 64, `ada_t` 64, `java_t` 27, `python_t` 22 (measured from the C table; the C++ **descriptor** is the `c_t | cpp_t` union, 99, because the lexer selects that union) |
| `upstream/src/cobra_prep.c:2211-2415` | `-ada`, `-python`, `-c++` select a language and disable the C preprocessor |
| `upstream/src/cobra_lex.c:209` `directive[]` | preprocessor directive table (`define`, `if`, `include`, …) |
| emitted token classes | `key`, `type`, `storage`, `specifier`, `qualifier`, `modifier`, `ident`, `const_int`, `const_flt`, `str`, `chr`, `cmnt`, `oper`, `cpp`, `if`, `else`, `elif` |

So the language dependency is: a keyword→class table, a directive table, and
comment/string/char syntax. Everything downstream (`pattern`, `eval`, `te`,
`analysis`, `output`) already works on token classes, not on C.

## Target design: `src/lang/`

```
src/lang/
  language.zig        Language descriptor (the extension point)
  registry.zig        name and file-extension lookup; -L resolution
  token_class.zig     the canonical class set shared by all languages
  c.zig  cpp.zig  ada.zig  java.zig  python.zig
  rust.zig  go.zig  javascript.zig  typescript.zig  json.zig  plain.zig
```

`Language` descriptor:

```zig
pub const Language = struct {
    name: []const u8,
    extensions: []const []const u8,
    keywords: []const Keyword,        // text + class, no language tag needed
    directives: []const []const u8,   // empty when the language has no preprocessor
    line_comment: ?[]const u8,
    block_comment: ?struct { open: []const u8, close: []const u8 },
    strings: StringSyntax,            // quotes, triple quotes, escapes, interpolation
    chars: ?CharSyntax,
    case_sensitive: bool = true,
    members: Members,                 // do `.`/`->`/`::` chain into a member token?

    const Keyword = struct { text: []const u8, class: TokenClass };
};
```

`lex/` reads only the descriptor. **Adding a language is one file plus one
registry line** — no lexer, pattern or analysis code changes. That is the
extensibility contract, and it is testable: a test asserts that a synthetic
language defined entirely in the test is lexed correctly.

## Parity rules for the language layer

1. The five Cobra languages must reproduce today's classes exactly: the
   `c_t`/`cpp_t`/`ada_t`/`java_t`/`python_t` keyword sets become five
   descriptors with **identical** text→class mappings, verified by a table
   comparison test against the C arrays.
2. `-ada`, `-python`, `-c++` keep their spelling and their side effect of
   disabling the preprocessor; `-L <name>` and extension detection are additive,
   not replacements.
3. The directive table and its numeric return codes (`isdirective()` 1..n) keep
   their meaning so `-prune`, `-eof` and preprocessing behave identically.
4. The token class strings stay the same in output (`key`, `type`, …), because
   `-tok`, JSON and rule scripts match on them.

## Popular languages shipped by default

C, C++, Ada, Java, Python (Cobra parity) plus Rust, Go, JavaScript,
TypeScript, JSON and a `plain` fallback. New languages are opt-in additions and
never change existing behaviour.

---

# Capability parity checklist

Every Cobra capability, where it lives after the restructure, and the test that
guards it. Nothing may be dropped; this table is the definition of "accounted
for".

| # | Capability | New home | Guarding test |
|---|---|---|---|
| 1 | Lexing, language keyword classification | `src/lex/`, `src/lang/` | `test-boundaries`, `test-extensions`, token parity |
| 2 | Preprocessor directives, `-cpp=`, `-I`, `-D`, `-U`, `-prune`, `-eof` | `src/lex/directive.zig`, `src/library/` | `test-boundaries`, `test-modes` |
| 3 | Marking and patterns (`m`, `p`, `mark`, ranges, sets, bounds) | `src/pattern/`, `src/eval/` | `test-boundaries`, `test-numeric` |
| 4 | Token expressions `-e`, patterns `-pe`, `-F`, `-c`, scripts `-f` | `src/parse/`, `src/library/` | `test-modes`, `test-extensions` |
| 5 | Regular expressions (`/re/`, TRE) | `src/te/` | `test-numeric`, `test-platform-repairs` |
| 6 | Output: text, `-json`, `-json+`, SARIF, JUnit, `%` formatting | `src/output/` | `test-modes`, auxiliary `json_convert` |
| 7 | Analyses: links, CFG, call graph, symbols, declarations, functions, `find_stats` | `src/analysis/` | auxiliary apps suite |
| 8 | Rule scripts: `cert_c`, `cwe`, `misra`, `jpl`, `pedantic`, `html`, `java`, `C++`, `composition`, `main` | `reference/rules/` | rule-driven differentials |
| 9 | Auxiliary checkers: `cwe_119..cwe_805`, `cwe`, `taint*`, `duplicates`, `scope_check`, `misra2004`, `abstract`, `binop`, `deref`, `flatten`, `float`, `ident_*`, `ifelseif`, `igrep`, `lf`, `nomacros`, `nr_cases`, `rule23_rule31`, `stmnt_per_line`, `switch_default`, `fct_param_counts` | `src/scripts/` + `src/analysis/` | `test` (auxiliary apps), Windows differential |
| 10 | Threading `-N`, multi-core workers, per-core state | `src/workers/` | `test-schedules`, `test` |
| 11 | Solo mode `-solo`, reproducible single-worker tracing | `src/workers/`, `src/scripts/` | trace tests |
| 12 | Streaming `-stream`, `-stream_margin`, stdin sources | `src/library/` | `test-modes` |
| 13 | Interactive command layer, sessions, `-terse`, `-u`, `-scrub`, `-var`, `-tgrep`, `-quiet` | `src/library/` | `test-modes` |
| 14 | Seeding `-seed` import/export | `src/output/json.zig`, `src/library/` | `test-modes` |
| 15 | Recursive discovery `-recursive`, file lists `-F` | `src/library/` | `test-modes` |
| 16 | Memory ceiling `-MaxMem`, allocation accounting | `src/memory/`, `src/static_allocator.zig` | differential + heap report |
| 17 | Exit statuses and diagnostics byte-exact | everywhere | `test`, `test-boundaries` |
| 18 | Editor/LSP integrations, review server | `integrations/` | `test-editors` |
| 19 | Web UI | `src/web/` | `test-web` |

The differential suite against `reference/upstream/` remains the authority for
every row: if a capability is lost, parity breaks before any checklist can hide
it.

---

# Interfacing layer: one core, self-contained adapters (added)

Requirement: LSP, Claude Code plugin and MCP server must all remain, each must
be self-contained, and all must drive **one** core rather than re-implementing
or shelling out to each other.

## What exists today (measured)

| Component | State | Location |
|---|---|---|
| `zibra-lsp` | JSON-RPC over stdio, review mode, `--mode human\|agentic`, `--engine PATH` | `integrations/server/` (1,421 lines: `main`, `model`, `protocol`, `rules`, `backend`, `tests`) |
| Web UI | HTTP server + bundled static assets | `web/server.zig` |
| CLI | the engine binary | `main.zig` |
| MCP server | **absent** | — |
| Claude Code plugin | **absent** | — |

The LSP's `Backend` currently *spawns the engine binary* (`--engine PATH`). That
is the coupling this section removes: the adapters will call the core
in-process, and spawning remains only as an explicit compatibility option.

## Target architecture

```
                    ┌───────────────────────────────────────────┐
                    │  src/core/   — the one core               │
                    │  analyze · query · symbols · call graph   │
                    │  diagnostics · review · language registry │
                    └───────────────────────────────────────────┘
                        ▲          ▲           ▲            ▲
        ┌───────────────┘          │           │            └───────────────┐
        │                          │           │                            │
  src/lsp/                   src/mcp/     src/web/                src/zibra/main.zig
  JSON-RPC/stdio             JSON-RPC/stdio  HTTP+bundled assets   CLI
        ▲                          ▲                                   
        │                          │                                   
  editor clients             Claude Code plugin  ──► .mcp.json → `zibra mcp`
  (vscode, neovim,           (manifest + skills + commands; config only)
   zed, helix)
```

Rules that make each front self-contained:

1. **No adapter imports another adapter.** Each speaks its own transport and
   converts to `core.Request` / `core.Response`.
2. **No adapter shells out to the CLI** for functionality the core provides.
   `Backend` keeps `--engine PATH` as an *optional* spawn path for testing the
   shipped binary, not as the default.
3. **No external runtime dependencies.** JSON-RPC framing is implemented in Zig
   (`src/stdx/jsonrpc.zig`), the web UI serves embedded assets, and the Claude
   plugin ships configuration and prompts only — no Node, Python or shell
   requirement.
4. **One language registry.** Every adapter asks `src/lang/registry.zig` which
   languages and extensions are supported, so LSP `documentSelector`, MCP tool
   schemas and web filters can never disagree.

## The core API (`src/core/core.zig`)

Transport-free, allocation-explicit, no I/O of its own:

```zig
pub const Request = union(enum) {
    analyze: struct { path: []const u8, language: ?[]const u8, rules: []const []const u8 },
    query: struct { expression: []const u8, paths: []const []const u8 },
    symbols: struct { path: []const u8 },
    call_graph: struct { root: ?[]const u8 },
    diagnostics: struct { path: []const u8 },
    review: struct { paths: []const []const u8, mode: Mode },
};

pub const Response = struct {
    items: []const Item,
    diagnostics: []const Diagnostic,
    exit_status: u8,
};

pub const Core = struct {
    pub fn init(gpa: std.mem.Allocator, config: *const Config) !Core;
    pub fn handle(core: *Core, request: Request) !Response;  // the single entry
    pub fn languages(core: *const Core) []const Language;    // for adapter metadata
    pub fn deinit(core: *Core) void;
};
```

The core owns: language registry, analysis passes (`analysis/*`), pattern
matching (`pattern/`, `te/`), rule evaluation (`reference/rules`), and the
diagnostic model. It owns **no** socket, no stdin, no file watching.

## Adapter contracts

**LSP (`src/lsp/`)** — moved from `integrations/server`, unchanged capability:
`initialize`, `textDocument/*`, diagnostics push, `workspace/executeCommand`
for review, `--stdio`, `--mode human|agentic`. `documentSelector` is generated
from the language registry.

**MCP (`src/mcp/`)** — new, JSON-RPC 2.0 over stdio, `serverInfo.name =
"zibra"`:

| MCP method | Maps to |
|---|---|
| `initialize`, `ping` | handshake / liveness |
| `tools/list` | one tool per core request plus `list_languages` |
| `tools/call` → `analyze`, `query`, `symbols`, `call_graph`, `diagnostics`, `review` | `Core.handle` |
| `resources/list`, `resources/read` | per-file analysis snapshots |

Tool schemas are generated from the same registry, so a new language appears in
MCP without touching the adapter.

**Claude Code plugin (`integrations/claude-code/`)** — a self-contained package:

```
.claude-plugin/plugin.json     name, version, description
.mcp.json                      { "mcpServers": { "zibra": { "command": "zibra", "args": ["mcp"] } } }
skills/analyze/SKILL.md        when to run a pattern query, how to read results
skills/review/SKILL.md         how to request a review and interpret findings
commands/                    short user-invocable entry points
```

It contains **no executable logic of its own** — it is configuration plus
prompts, and all work happens in `zibra mcp`. That is what keeps it
self-contained and versioned with the binary.

**Web (`src/web/`)** — HTTP adapter; endpoints map 1:1 onto core requests; static
assets are embedded in the binary so deployment is a single file.

**CLI (`src/zibra/main.zig`)** — parses flags into `Config`, then calls
`Core.handle` for every mode. All Cobra flags keep working; the CLI becomes an
adapter like the rest rather than a separate code path.

## Parity additions to the capability checklist

| # | Capability | New home | Guarding test |
|---|---|---|---|
| 20 | LSP: diagnostics, hover/definition where present, review command, human/agentic modes | `src/lsp/` | `test-editors`, `integrations/server/tests.zig` |
| 21 | MCP: tools and resources over stdio | `src/mcp/` | new `test-mcp` step driving a JSON-RPC transcript |
| 22 | Claude Code plugin: manifest, MCP wiring, skills | `integrations/claude-code/` | schema test validating `.mcp.json` and `plugin.json` |
| 23 | Web UI | `src/web/` | `test-web` |
| 24 | One shared language registry across all fronts | `src/lang/registry.zig` | test asserting LSP/MCP/web enumerations match |

## Phases added to §5

| Phase | Content | Gate |
|---|---|---|
| **P4.5** | `src/core/core.zig` + `Request`/`Response`; CLI refactored to call it | 15 steps + replay |
| **P4.6** | `integrations/server` → `src/lsp/`, `Backend` defaults to in-process core | `test-editors`, differential |
| **P4.7** | `src/mcp/` + `stdx/jsonrpc.zig`; `test-mcp` transcript suite | new `test-mcp` |
| **P4.8** | `integrations/claude-code/` package; schema validation | plugin schema test |
| **P4.9** | `src/web/` refactored onto the core | `test-web` |

Waves: P4.5 is mine (it is the contract). P4.6, P4.7, P4.8 and P4.9 are four
independent agents once the core exists.

---

# Approved additions

## A. P0 deletions — done

Removed after verifying no references outside the plan itself:

| File | Reason |
|---|---|
| `translate-c.tar.gz` | extracted already into `deps/translate-c`; nothing reads the blob |
| `session` | 53-byte scratch file (`codex resume …`), not a source |
| `helpers.zig`, `c_builtins.zig` (root) | byte-identical duplicates of `deps/translate-c/lib/*`; only regenerated copies under `runtime/windows/{generated,host-generated}` import their own |

`.gitignore` gained `session`. Verified: `zig build --release=safe` exit 0 and
replay `56/56` on all four targets after the deletion.

## B. Per-language advisories (general capability)

`Language` gains an `advisories` list, so a language's quirks travel with its
definition and are surfaced by every front end:

```zig
pub const Advisory = struct {
    /// Short label shown in LSP diagnostics, MCP tool results and the web UI.
    label: []const u8,
    /// Why the caveat exists, in one sentence.
    detail: []const u8,
    /// Rulesets this caveat modifies; empty means all of them.
    affects: []const []const u8 = &.{},
};

// Example, Java:
.{ .label = "gc-memory-rules",
   .detail = "Java is garbage collected, so allocation-lifetime and " ++
             "free-after-init rules may not apply; use the available rulesets carefully.",
   .affects = &.{ "tiger_style", "cwe" } },
```

Shipped advisories:

| Language | Advisory |
|---|---|
| C / C++ | manual memory, no bounds checking — allocation and lifetime rules apply in full |
| Java | garbage collected; allocation-lifetime rules may not apply |
| Python | dynamically typed, no preprocessor; C preprocessing rules are not applicable |
| Rust | ownership/borrow-checking and `unsafe` blocks; raw-pointer and manual-free rules need review |
| Go | garbage collected, goroutines; allocation rules and thread rules differ |
| Ada | no C preprocessor, strong typing; preprocessing and macro rules are not applicable |
| JavaScript / TypeScript | garbage collected, dynamic; memory and type-strictness rules differ |
| JSON | data-only; all code rules are not applicable |

Advisories are reported, never silently acted on: the CLI, LSP, MCP and web UI
display them next to results, and a run that relies on a caveat still produces
its findings.

## C. Tiger Style ruleset

A dedicated ruleset tree, separate from the existing C-focused
`rules/main/tiger_style.cobra`:

```
reference/rules/tiger/
  tiger_style.cobra            general, language-neutral patterns
  tiger_style_c.cobra          C/C++ specifics (allocation, preprocessor)
  tiger_style_java.cobra       GC-aware variant
  tiger_style_python.cobra     no-preprocessor variant
  tiger_style_rust.cobra       ownership/unsafe variant
```

Each language descriptor names its Tiger Style ruleset, so selecting a language
selects the caveat-aware rule set as well.

## D. Web UI parity with the Cobra GUI

Measured from `upstream/gui/icobra.tcl` (5,684 lines) and
`upstream/gui/window.tcl` (66 lines). Parity target:

| GUI feature | Web equivalent |
|---|---|
| `window.tcl` viewer: numbered source, highlighted line, jump to `linenr` | source pane with line numbers, current-line highlight, jump-to-line |
| File menu: open, **add new source file** | file list + upload/paste |
| Save results / save new patterns / save history | export results, pattern-set export, history export |
| View menu: **Tokens**, **Context**, **Marked**, **JSON** | four result views over the same analysis |
| Display line numbers, invert B/W | view options (line numbers, light/dark) |
| Find.. / View.. | query box and result navigation |
| Predefined **checks**: Function Def, Function Calls, Typedef, Macro Def, Struct/Union Def, Var Decl | one-click semantic query buttons |
| Pattern Sets: define, apply operations on sets, read from file | pattern-set editor with union/difference/intersection (the `+ - &` operators) |
| Options: Show Predefined Checks | toggle for the predefined query set |
| Manual / Tutorial links | docs links |
| Commands issued: `ps`, `dp`, `pe`, `light`, `changeformat`, `set`, `reverse` | same capabilities expressed as web API calls, not TUI strings |
