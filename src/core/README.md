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
* `handle` never panics on adapter input: a missing path, an empty expression,
  more than one rule script, a missing file, missing I/O or engine failure are
  all returned as errors (`core.Error`). A front end maps them to its own error
  reporting; it must not retry by shelling out.
* `Response.exit_status` is the engine's status for the request, unchanged.

## Adapter rules

Taken from the restructure plan ("Interfacing layer") and enforced by review:

1. **No adapter imports another adapter.** LSP, MCP, web and CLI each speak
   their own transport and convert to `core.Request` / `core.Response`. They
   share this directory, never each other.
2. **No adapter shells out to the CLI** for functionality the core provides.
   Process spawning lives only in `engine_backend.zig`. The LSP's `--engine
   PATH` stays as an explicit compatibility option, not the default path.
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
* Items are the engine's stdout split into non-empty lines, and diagnostics are
  its stderr lines classified by their `error`/`warning` prefix. Structured
  positions and rule identities arrive with the inlined engine.

## Why `src/core/lang_advisory.zig` is a symlink

`zig test src/core/core_tests.zig` and `zig build-exe src/core/core.zig` both
make `src/core/` the module root, and Zig rejects imports outside a module's
root directory (`error: import of file outside module path`). The advisories
must stay canonical in `src/lang/advisory.zig`, so `lang_advisory.zig` is a
symlink to it: one file, two paths, no copy. Once the shared build compiles
`src/` as one module tree, the core imports the real file and the symlink can
go.

## Tests and gates

```sh
/usr/bin/zig test src/core/core_tests.zig   # 11 tests, no leaks
/usr/bin/zig build-exe src/core/core.zig    # the contract compiles alone
/usr/bin/zig fmt --check src/core src/lang
```

`core_tests.zig` injects a fake backend (`Core.init_with_backend`) that calls
the real `engine_backend.argv`, so the documented table is asserted without an
engine binary; one test uses the real adapter with `std.Io.Threaded` to prove a
missing file is a handled error before any spawn.

## Not yet here

* `src/lang/registry.zig` (language names, extensions, `Language.advisories`)
  is owned by another change. Until it lands, advisories are reported only for
  a language a request names explicitly (`analyze.language`); extension-based
  detection and `Core.languages` come from the registry.
* No front end is wired to the core yet. Each one converts its transport in its
  own directory (P4.6–P4.9 in the plan).
