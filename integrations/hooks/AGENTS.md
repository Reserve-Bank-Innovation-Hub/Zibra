# Repository rules

## Check code changes with Zibra

Zibra is a static analyzer for C, C++, Objective-C, Java, Python, Rust and Zig.
Install its hook in a new checkout, and keep the hook enabled.

- Install the hook: `zibra_hook.sh --install`
- Check the working tree by hand: `zibra_hook.sh --worktree`
- Check the staged files of a commit: `zibra_hook.sh`
- The rule set comes from the file extension.
- Fix error findings before you commit.
- Treat review findings as candidates. Fix them, or record the reason in the change.

Agents: read this file before you change code. Run the hook after each edit.
Do not disable the hook to make a commit pass.

## The hook

The hook calls the Zibra engine on the files Git reports. It reads the rule
library from the Zibra installation. `ZIBRA_ENGINE` and `C_BASE` override the
binary and the library. A file with no Tiger Style set is skipped, and the
hook exits 0 when it checked nothing.
