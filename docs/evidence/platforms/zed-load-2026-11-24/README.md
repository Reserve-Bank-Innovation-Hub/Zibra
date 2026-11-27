# Zed extension load test (Zed 1.29.3, Linux)

A Zed >= 0.38+ extension is a WASM `wasm32-wasip2` component plus an
`extension.toml`. This records a live load test against the Zed installed on
this host at `/usr/lib/zed/zed-editor` (v1.29.3, Wayland).

## What was verified

- The Rust extension compiles to `wasm32-wasip2`:
  `cargo build --release --target wasm32-wasip2` produces
  `target/wasm32-wasip2/release/zibra_zed.wasm` (build passes).
- Installing the built `extension.wasm` + `extension.toml` under Zed's
  `extensions/installed/zibra/` registers the extension: Zed's extension index
  records the full zibra language-server metadata, and Zed's extension host
  reports **19 loaded** (was 18) with **no WASM load errors**.
- With `zibra-lsp` on `PATH` and C/Zig configured to use the `zibra` server
  (and `clangd`/`zls` disabled), Zed logs:
  - `project::lsp_store` waiting for the worktree to be trusted,
  - then `starting language server zibra`, binary `zibra-lsp`, args `--stdio`,
  - then `Language server ... sent unhandled notification zibra/status`.
  Zed therefore **spawned the zibra LSP and processed its custom notifications**.
- `zibra-lsp --review` analyzes a Zig file and returns findings, confirming the
  engine path the extension drives.

## Limits

- The test was driven from a CLI-launched headless-GUI session against the live
  Wayland display; we confirmed extension load + LSP spawn + notifications in
  the Zed log. Rendering of `publishDiagnostics` in an interactive buffer was
  not visually inspected (GUI automation only captured the log).
- Selecting zibra over a language's built-in/`zig`-extension server required a
  user-level settings override; the project `.zed/settings.json` alone did not
  override the built-in clangd/zls selection in every launch.
- The extension remains installed under `~/.local/share/zed/extensions/installed/zibra/`
  so the user can try it; temporary test settings were removed.