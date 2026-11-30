# Editor integrations

Zibra's editor adapters review the languages described by the one language
registry, [`src/lang/registry.zig`](../src/lang/registry. Zig): C, C++, Ada, Java,
Python, Rust, Go, JavaScript, TypeScript, and — for data and notes — JSON and
plain text. The registry is the only language list: names, file extensions, the
default rule script and the for each language advisories all come from it, so a
language added there needs no change in this directory. The generated Cobra
engine and the CLI keep their own broader `-L` language set. Two optional UIs are
available: the editor integrations below, and a localhost web UI built by the
separate `zig build web` step (see [README.md](../README.md)). The web UI ships
apart from the CLI-only install.

Every language is analyzed by the Cobra engine. Editor adapters share analysis,
priority ordering, and batch state. Adding an editor does not require another analyzer. The original Cobra engine
and command-line tools remain available for their broader rule/query features.
The old GUI launcher has been removed. The unchanged vendored GUI is retained
only as provenance for the pinned Cobra distribution.

## Build

Use the repository's pinned Zig compiler:

```sh
zig build editors test-editors --release=safe -j1
node integrations/vscode/protocol.test.js
node integrations/vscode/extension.test.js
node src/lsp/integration.test.js
nvim --headless -u NONE -l integrations/neovim/test.lua
```

Keep `zig-out/bin/zibra-lsp` and `zig-out/bin/zibra` together, and put their directory
on `PATH`. The server finds its engine beside itself, or accepts `--engine` with an
absolute path. No network service, npm library, or Python runtime is needed for
analysis. The VS Code packaging helper needs zip and Python 3. Zed's adapter needs
its Rust extension SDK to compile. Editor adapters use their hosts' required
languages and managed runtimes. They are not allocation-free programs.

## Modes

Human mode is the default. One server session exposes at most ten findings,
ordered by:

1. Memory allocation and unsafe memory operations.
2. Assertions.
3. Loop bounds.
4. Explicit types, sizes, conversions, and options.
5. Other rules, then file, line, and rule identifier for deterministic ties.

The batch stays fixed while it is being repaired: fixing one of ten leaves nine,
not ten. Only when the current batch is cleared does the server select the next
up-to-ten findings. Opening another file queues its findings for later batches. Closing a tab does not count as fixing its findings. Findings use source anchors
that survive line insertions and whitespace changes. Changing an anchor's code
can change its identity. Switching modes or restarting resets the human batch.

Agentic mode publishes all detected findings in the reviewed documents. It does
not autonomously edit code. Agents can consume standard LSP diagnostics or JSON:

```sh
zibra-lsp --review src/one.c src/two.rs --mode agentic
```

CLI reviews select their batch after all supplied files have been analyzed. CLI
runs are independent. Persistent batching is provided by the LSP process. An
analysis failure produces an error, not a successful empty report.

The review set consists of documents opened in this server session, including
unsaved buffers. There is no automatic repository crawl. Each workspace/server
instance has its own budget. The CLI accepts an explicit set of files.

## Editors

| Editor | Integration | Setup |
| --- | --- | --- |
| VS Code, Cursor, compatible clones | [Local extension](vscode/README.md) | Build a VSIX with `sh integrations/vscode/package.sh`, then Install from VSIX. Both binaries are included. |
| Neovim 0.11+ | [Lua plugin](neovim/lua/zibra/init. Lua) | Add `integrations/neovim` to runtimepath, then `require('zibra').setup()`. |
| Zed | [Rust extension](zed/) | Use Install Dev Extension on `integrations/zed`. Merge [settings](zed/settings. Json). Requires the Rust `wasm32-wasip2` target and `zibra-lsp` on PATH. `Cargo.lock` pins `zed_extension_api` 0.7.0. |
| Helix | [languages. Toml](helix/languages. Toml) | Merge into your Helix configuration. Change `config.mode` and restart the language server to switch modes. |
| Vim with coc. Nvim | [coc-settings. Json](other/coc-settings. Json) | Merge the server entry into `:CocConfig`. |
| Sublime Text with LSP | [LSP settings](other/LSP.sublime-settings) | Merge the client into LSP package settings. |
| Emacs with Eglot | [eglot. El](other/eglot. El) | Load the snippet and run `M-x eglot`. Eglot selects one server for the buffer. |

Neovim example (replace the path):

```lua
vim.opt.runtimepath:append('/path/to/zibra/integrations/neovim')
require('zibra').setup({ cmd = { '/path/to/zibra/zig-out/bin/zibra-lsp', '--stdio' } })
```

Commands: `:ZibraHuman`, `:ZibraAgentic`, `:ZibraReview`, `:ZibraStatus`.
The Neovim and VS Code adapters are tested here. The shipped editor packages
still declare file types the registry does not describe yet (`zig`, `odin`, `d`,
`csharp`, `kotlin`, `swift`, Objective-C). Opening one asks for a review the
server answers with `UnsupportedLanguage`, and the file simply has no Zibra
diagnostics. Beyond C and C++, the Helix server names and Zed language names
follow those editors' conventions but have not been run in Helix or Zed.
Keep each language's own server (clangd, ZLS, rust-analyzer, gopls, ...) attached for
completion and semantic language features.
In Zed, change `lsp.zibra.initialization_options.mode` to `agentic` or `human` and
restart the server. No binary downloader is built into these adapters.

## Protocol for another editor

Use standard LSP 3.17 over stdio with Content-Length framing. Initialize with
`initializationOptions: {"mode":"human"}` (or `agentic`). The server advertises
UTF-16 positions and full document synchronization. Send `didOpen`, full-text
`didChange`, optional `didSave`, and `didClose`. Render `publishDiagnostics`.
Do not implement another for each file truncation layer in the client.

Change modes with `workspace/didChangeConfiguration` and
`settings: {"zibra":{"mode":"agentic"}}`, or execute `zibra.setMode` with
`arguments: ["agentic"]`. Execute `zibra.review` to recheck known buffers.
The optional `zibra/status` request and notification return
`{mode,total,visible,complete}`. `complete` indicates whether the current analysis
succeeded. It does not mean human mode exposes every result. Diagnostics carry
`code`, `source`, and `data: {category,priority}`. Notifications with failed
analysis are logged, and previous findings retain their analyzed version.

The optional `zibra/languages` request returns the registry itself — one entry
for each language with `name`, `extensions` and `advisories` — so a client can build
its document selector from the server instead of hard-coding a language list.
A `languageId` the registry does not describe (anything outside the list above,
for example `zig`) is answered in `window/logMessage` as
`{"type":1,"message":"UnsupportedLanguage"}` and is **not** reviewed as C under a
wrong language's rules. Use each editor's own language features for those files
until the registry gains a descriptor.

### Advisories

A language's caveats (`Language.advisories` in the registry) are *reported*,
never acted on: every finding is still produced. The server emits them as
`window/showMessage` with `type: 3` (Info, the lowest severity) once for each document
for each session, immediately after that document's `publishDiagnostics`:

```
{"method":"window/showMessage","params":{"type":3,
 "message":"zibra advisory (java): gc-memory-rules -- Java is garbage collected, ..."}}
```

`publishDiagnostics` keeps its exact shape and count, so clients that index or
count diagnostics are unaffected, and no diagnostic is added or removed. A
custom notification was rejected because clients that only render
`window/showMessage` would never show it. A Hint diagnostic was rejected because
it would change the diagnostic count. `zibra-lsp --review` reports the same
caveats in a new top-level `advisories` array next to the unchanged
`mode`/`total`/`visible`/`complete`/`findings` fields:

```json
{"mode":"agentic","total":4,"visible":4,"complete":true,"findings":[...],
 "advisories":[{"uri":"file:///tmp/Example.java","language":"java",
                "label":"gc-memory-rules","detail":"Java is garbage collected, ..."}]}
```

See [the protocol tests](../src/lsp/integration. Test. Js) for an executable client.
VS Code's [framing/transport module](vscode/protocol. Js) has no editor dependency.

## Rules and bounds

Every language is analyzed by the Cobra engine: the server runs embedded, trusted
for each language rule scripts ([src/lsp/rules](../src/lsp/rules), selected by registry
name in [rules. Zig](../src/lsp/rules. Zig)) in a private temporary directory. Workspace
`.cobra_run` files and shell rules are not executed. There is no language-specific
scanner. Line width, a property of the text, is the one check made outside the engine.
C++ uses the engine's own token map (`-C++`), as do Ada (`-Ada`), Java (`-Java`)
and Python (`-Python`). The other languages use its default C-like map. A
language the registry adds without a row in `rules.zig` gets that default script,
so it is still reviewed.

| Memory model | Languages | Static-allocation rule |
| --- | --- | --- |
| Manual | C, C++, Ada | Reported |
| Ownership | Rust | Exempt |
| Garbage collected | Go, Java, JavaScript, TypeScript, Python | Exempt |
| Data only | JSON, plain text | No code rules |

Checks cover allocation calls (manual memory only), unsafe C string calls, direct
assertions, unbounded loops, architecture-sized integer types, direct recursion,
function length and line width, in the form each language writes them. Python's
indentation blocks have no closing token, so only its loop rule applies.
[The fixtures](../src/lsp/fixtures) give each registry-reviewed language's expected
findings and are checked against the real server. Fixtures for languages the
registry does not describe yet (`zig`, `odin`, `d`, `csharp`, `kotlin`, `swift`,
`objc`) are kept but exercised only by the "outside the registry" protocol test.

Known engine token-map limits, measured while the LSP still had scripts for
languages outside the registry: a Rust lifetime (`'a`) or an Ada attribute tick
(`X'Length`) is read as the start of a character literal up to the next tick on that
line, which can hide a function head on that line. On 200 sampled files each, about
9% of Rust function bodies were missed, and Ada function findings changed by about
10% in both directions. Text in Zig `\\` multiline strings is
read as code, and Zig functions with quoted names (`@"type"`) are not checked. Against
the previous Zig syntax-parser checks on the Zig standard library and this
repository (594 files, 30,929 findings), the engine rules reproduce all but 10 and
add 13. 18 of those 23 come from the two Zig limits above. Engine diagnostics on
stderr, such as its warning for comments longer than 2,048 characters, fail the
analysis rather than being ignored.

The explicitness priority is also the category for future conversion checks.
General conversion safety, indirect recursion, meaningful assertions, ownership,
and termination proofs still require human review. Results are candidates, not a
conformance certificate.

Each server reserves its own processing memory at startup. Limits: 64 reviewed
documents, 1 MiB UTF-8 source and 65,536 lines for each document, 16,384 findings,
8 MiB protocol bodies,
64 JSON nesting levels, and a ten-second backend invocation timeout. Exceeding a
limit reports an error instead of silently truncating agentic results. The server
retains closed documents so their unresolved batch items cannot disappear by
closing a tab. Restart to begin a new session. Each rule reports at most one
candidate for each source line. Unicode positions use UTF-16 code units.

Executed checks and editor-host limitations are recorded in
[the validation report](../docs/evidence/editor-review-2026-11-08/README.md).

Original integration code is Apache-2.0. Bundled engine binaries retain Cobra
and linked-component terms. Packaged extensions include the repository's license
and provenance notices. The translated engine's full Tiger Style rewrite and
native macOS/Windows behavioral validation remain separate unfinished work.
