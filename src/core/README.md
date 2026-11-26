# `src/core` — the one core every front end calls

This directory is Zibra's single core service. The LSP, the MCP server, the web
UI and the CLI all translate their own transport into `core.Request`, call
`Core.handle`, and render `core.Response`. No front end re-implements analysis,
and no front end shells out to another front end.

```
src/lang/advisory.zig   per-language caveats (canonical file)
src/core/core.zig       contract: Request, Item, Diagnostic, Response, Core
src/core/core_tests.zig contract tests; no engine binary, no I/O
src/core/engine_backend.zig  the only file that spawns a process  TODO(inline)
src/core/README.md      these rules
src/front.zig           module root: `core` + `lang` as one module for front ends
```

## Using the core

```zig
var config: core.Config = .{
    .engine_path = "zibra",              // temporary engine adapter
    .cwd = workspace_root,               // engine runs here
    .environ = environ_map,              // the engine reads C_BASE
    .io = init.io,
};
var instance = try core.Core.init(gpa, &config);
defer instance.deinit();

const response = try instance.handle(.{ .review = .{
    .paths = files,
    .mode = .agentic,
} });
defer response.deinit(gpa);
```

* `Request` strings and `Config` strings are borrowed; they only have to live
  for the duration of the call.
* `Response` owns its items and diagnostics; free it with `Response.deinit` on
  the same allocator passed to `Core.init`. `Response.advisories` is static.
* `Response.items` holds one JSON **record** per item for the two requests the
  engine is asked for `-json` output (`analyze`, `review`) and one line per item
  for the text requests (`query`, `symbols`, `call_graph`, `diagnostics`). A
  record is `{...}` byte for byte, so an adapter can parse it; splitting JSON on
  lines would hand out fragments of an object.
* `handle` never panics on adapter input: a missing path, an empty expression,
  more than one rule script, a missing file, missing I/O or engine failure are
  all returned as errors (`core.Error`). A `-json` output that is not a
  sequence of records is `error.InvalidOutput`. A front end maps these to its
  own error reporting; it must not retry by shelling out.
* `Response.exit_status` is the engine's status for the request, unchanged, and
  `Response.stderr_bytes` is how many bytes it wrote to stderr. `diagnostics`
  holds the non-empty stderr lines only, so an adapter that has always failed
  on *any* stderr output tests `stderr_bytes > 0` instead of counting
  diagnostics: a lone newline is output without being a diagnostic line.

## Adapter rules

Taken from the restructure plan ("Interfacing layer") and enforced by review:

1. **No adapter imports another adapter.** LSP, MCP, web and CLI each speak
   their own transport and convert to `core.Request` / `core.Response`. They
   share this directory, never each other.
2. **No adapter shells out to the CLI** for functionality the core provides.
   Process spawning lives only in `engine_backend.zig`. The LSP's `--engine
   PATH` stays as an explicit compatibility option, not the default path: it
   reaches the same spawn seam through `Config.engine_path`.
3. **No external runtime dependencies.** Transports are implemented in Zig;
   the Claude Code plugin ships configuration and prompts only.
4. **One language registry.** Every adapter asks `src/lang/registry.zig` which
   languages and extensions are supported, so LSP `documentSelector`, MCP tool
   schemas and web filters cannot disagree.
5. **Advisories are reported, never silently acted on.** `Response.advisories`
   and `Core.advisories` surface `src/lang/advisory.zig` verbatim. A front end
   displays them next to results; it never suppresses a finding, rewrites a
   rule or downgrades a diagnostic because a caveat applies.

The core owns the language registry, the analysis passes, pattern matching,
rule evaluation and the diagnostic model. It owns **no socket, no stdin, no
stdout and no file watcher**. Everything that touches the world does so through
the plugged-in `core.Backend`.

## The temporary engine adapter (`TODO(inline)`)

`engine_backend.zig` runs the built engine binary once per request. It is the
only place that spawns a process, so replacing it with the rewritten engine is
a local change. It exposes `argv` as a pure function so tests assert the
invocation without a binary:

| Request       | argv after `<engine>`                          |
|---------------|------------------------------------------------|
| `analyze`     | `-N1 -json -f <rule> [<language flag>] <path>` |
| `query`       | `-json -pe <expression> <path>...`             |
| `symbols`     | `-N1 -c symbols <path>`                        |
| `call_graph`  | `-N1 -c fcg <root or .>`                       |
| `diagnostics` | `-N1 -tok <path>`                              |
| `review`      | `-N1 -json -f <review script> <path>...`       |

Language flags are the engine's own spellings: `-Ada`, `-C++`, `-Java`,
`-Python`; every other language keeps the engine's default table. Every input
path is checked before spawning, so a missing file is `error.FileNotFound`
rather than an engine message.

Known limits of this temporary adapter:

* `analyze` accepts exactly one rule script, because Cobra's `-f` keeps only
  the last one in a command line; a second rule is `error.MultipleRules`, never
  a silent replacement. Compose rule text before the call if several rules are
  needed.
* `review.mode` does not change the invocation yet. Both modes produce the same
  items and advisories; presentation differences arrive with the inlined
  engine.
* `call_graph.root` is treated as a path to analyze, defaulting to `.`; the
  plan does not say whether it names a function or a source tree.
* Items are the engine's stdout split into records for `analyze` and `review`
  and into non-empty lines for the other requests, and diagnostics are its
  stderr lines classified by their `error`/`warning` prefix. Structured
  positions and rule identities arrive with the inlined engine.

## Who calls it today

| Front end | Request | Where the conversion lives |
|---|---|---|
| Language server | `analyze` per document, one language rule script | `src/lsp/backend.zig` |
| Web UI | the same `Backend.review` as the language server | `src/lsp/backend.zig`, imported as `backend` |
| MCP server | its own `src/mcp/engine.zig` (not the core yet) | `src/mcp/` |
| CLI | the engine's own command line (not the core yet) | `main.zig` |

The language server is the first adapter on the core. It writes the document
text and the language's rule script into its private directory, then asks for
`analyze` with that script and the registry language; the core adds the
engine's token-map flag and returns one JSON record per finding. `--engine
PATH` only changes `Config.engine_path`. Two mappings are deliberate:

* the engine's exit status arrives in `Response.exit_status` and non-empty
  stderr as `Response.diagnostics`; the LSP reports them as `AnalyzerFailed`
  and `AnalyzerDiagnostic`, as before;
* `error.InvalidOutput` is reported as `InvalidAnalyzerOutput`,
  `error.EngineOutputTooLong` as `StreamTooLong` and `error.ItemLimitExceeded`
  as `FindingCapacityExceeded`, so every message a client can see is the one it
  saw when the LSP parsed the stream itself. The LSP sets `Config.item_max` to
  its output byte ceiling (no record is shorter than one byte), so the store,
  not the core, is what refuses a finding.

## Tests and gates

```sh
/usr/bin/zig build test-src --release=safe -j1   # 76 tests, no leaks
/usr/bin/zig test src/zibra.zig                  # the same tree, directly
/usr/bin/zig build test-editors --release=safe -j1
/usr/bin/zig fmt --check src/core src/lang src/lsp src/front.zig src/build
```

`core_tests.zig` injects a fake backend (`Core.init_with_backend`) that calls
the real `engine_backend.argv`, so the documented table is asserted without an
engine binary; one test uses the real adapter with `std.Io.Threaded` to prove a
missing file is a handled error before any spawn.

## Not yet here

* `Core.handle` returns the engine's records; parsing a record into a position
  and a rule identity is still the adapter's job (`src/lsp/model.zig` does it
  for the editor). The inlined engine fills `Item` with those fields.
* The MCP server (`src/mcp/engine.zig`) and the CLI still compose their own
  engine invocations; both are separate changes (P4.7, P4.5 in the plan).
