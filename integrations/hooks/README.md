# Zibra hooks

Run Zibra on every code change. The hook checks the changed files of the
supported languages with the rule set for each file extension.

## Install

```sh
zibra_hook.sh --install            # the current checkout
zibra_hook.sh --install /path/repo # another checkout
```

The installer copies `zibra_hook.sh` into `.git/hooks` and adds one marked
block to `.git/hooks/pre-commit`. A second install replaces the block and
leaves the rest of the hook intact.

## Use

```sh
zibra_hook.sh              # staged files, the pre-commit case
zibra_hook.sh --worktree   # unstaged and untracked files
zibra_hook.sh --all        # every tracked file
zibra_hook.sh FILE...      # the named files
```

The exit status is 1 when a finding is reported, and 2 when the setup is
wrong. Review findings block by default. Pass `--errors-only` to block only on
error severity.

## Agents

Give your agent the `AGENTS.md` in this directory, or copy it into the root of
your repository. It tells the agent to read the rules, install the hook and run
it after each edit. An agent hook can call the same script with a JSON payload
on standard input:

```json
{
  "hooks": {
    "PostToolUse": [
      {
        "matcher": "Edit|Write|MultiEdit",
        "hooks": [
          { "type": "command", "command": "zibra_hook.sh --hook-stdin" }
        ]
      }
    ]
  }
}
```

`--hook-stdin` reads every `"file_path"` in the payload and checks those
files. It exits 0 when the payload names no file.

## Languages

The hook covers the languages with a Tiger Style rule set:

| Language | Extensions | Rule set |
|---|---|---|
| C, Objective-C | `.c`, `.h`, `.m`, `.mm` | `tiger/tiger_style_c.zibra` |
| C++, CUDA | `.cpp`, `.cc`, `.cxx`, `.hpp`, `.hh`, `.hxx`, `.c++`, `.h++`, `.cu`, `.cuh` | `tiger/tiger_style_cpp.zibra` |
| Java | `.java` | `tiger/tiger_style_java.zibra` |
| Python | `.py`, `.pyi`, `.pyw` | `tiger/tiger_style_python.zibra` |
| Rust | `.rs` | `tiger/tiger_style_rust.zibra` |
| Go | `.go` | `tiger/tiger_style_go.zibra` |
| Swift | `.swift` | `tiger/tiger_style_swift.zibra` |
| D | `.d`, `.di` | `tiger/tiger_style_d.zibra` |
| Odin | `.odin` | `tiger/tiger_style_odin.zibra` |
| Kotlin | `.kt`, `.kts` | `tiger/tiger_style_kotlin.zibra` |
| C# | `.cs` | `tiger/tiger_style_csharp.zibra` |
| Haskell | `.hs`, `.lhs` | `tiger/tiger_style_haskell.zibra` |
| Cython | `.pyx`, `.pxd`, `.pxi` | `tiger/tiger_style_cython.zibra` |
| JavaScript | `.js`, `.mjs`, `.cjs`, `.jsx` | `tiger/tiger_style_javascript.zibra` |
| TypeScript | `.ts`, `.mts`, `.cts`, `.tsx` | `tiger/tiger_style_typescript.zibra` |
| Ada | `.ada`, `.ads`, `.adb` | `tiger/tiger_style_ada.zibra` |
| Zig | `.zig` | `main/tiger_zig.zibra` |

Other languages are skipped. Use `zibra -f` with your own rule file for them.
