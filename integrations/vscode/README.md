# Zibra for VS Code and compatible editors

C, C++, and Zig reviews appear in Problems and the editor gutter. The extension
runs locally, has no npm dependencies, and sends source only to its local review
server. The packaged VSIX contains both `zibra-lsp` and the Zibra engine.

Build and package from the repository root:

```sh
zig build editors test-editors --release=safe -j1
sh integrations/vscode/package.sh
code --install-extension zig-out/zibra-0.1.0.vsix
# Or: cursor --install-extension zig-out/zibra-0.1.0.vsix
```

The offline packager requires POSIX shell, zip, and Python 3 for temporary-file
cleanup. It packages the current host's binaries; do not install that archive on
a different operating system or architecture. In an SSH/container session, the
extension and binaries run on the remote host. Local installation does not
publish anything to a marketplace. For extension development, set
`zibra.serverPath` to the absolute path of your built `zibra-lsp`.

Commands: **Zibra: Human Mode**, **Zibra: Agentic Mode**, **Zibra: Review Open
Documents**, and **Zibra: Restart Review Server**. `zibra.mode` defaults to human.
The status bar shows visible/total findings. Source buffers are reviewed after a
200 ms editing debounce, including unsaved changes. Errors appear in Zibra's
output channel and a notification. The extension requires a trusted workspace.

Human mode holds a batch of at most ten findings across documents reviewed by
this server. Fixing one of ten leaves nine visible. It selects a new batch only
when the current batch is cleared. Agentic mode exposes every detected finding.
Switching modes or restarting begins a new human batch. Priorities are memory,
assertions, loop bounds, explicitness, and other checks.

Reviews cover opened C/C++/Zig documents, not the entire repository automatically.
Closing a document keeps its outstanding findings. Checks are review candidates,
not proof of correctness or complete Tiger Style conformance. See the repository's
`integrations/README.md` for supported rules, capacities, and additional editors.
