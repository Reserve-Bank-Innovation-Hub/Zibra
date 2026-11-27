# Zibra for Cursor

A Cursor integration package that connects Agent to Zibra's analyzer. It is a
package of **configuration and prompts only**: one MCP server declaration, two
project rules, two commands, one subagent and this README. It runs no script,
embeds no Node, Python or shell, and implements no analysis itself. All work
happens in the local `zibra mcp` process declared in `mcp.json`. That is
deliberate (see the "Interfacing layer" section of
`docs/evidence/tigerbeetle-restructure-plan.md`): the package stays self-contained
and ships in lockstep with the binary.

## Requirements

- A `zibra` executable on the `PATH` Cursor sees, implementing the `mcp`
  subcommand (`zibra mcp`, JSON-RPC 2.0 over stdio). This package launches
  that exact command; it does not search for, build or download the binary.
- The binary and the package should be the same version. The prompts describe
  intents; tool names and result shapes come from the server.

If `zibra mcp` is missing, the server fails to start and no `zibra` tools
appear. Check the MCP logs (Output panel → "MCP Logs") and run
`zibra mcp --help` in a terminal to confirm the subcommand exists.

Cursor launches stdio servers with `command`, and the docs require the command
to be "available on your system path or contain its full path". How Cursor's
environment inherits a shell profile's `PATH` is not documented. If Cursor cannot
find `zibra`, put an absolute path in `mcp.json`'s `command` instead of `zibra`,
or install the binary somewhere already on the system path.

## Install

### Project-level (recommended, versioned with the repository)

From the repository root:

```sh
mkdir -p .cursor
cp -R integrations/cursor/.cursor/rules .cursor/
cp -R integrations/cursor/.cursor/commands .cursor/
cp -R integrations/cursor/.cursor/agents .cursor/
cp integrations/cursor/mcp.json .cursor/mcp.json
```

Then restart Cursor or reload the window. `.cursor/mcp.json` is the
project-scoped MCP declaration; `.cursor/rules/*.mdc` are project rules;
`.cursor/commands/*.md` are command files; `.cursor/agents/*.md` are project
subagents.

The whole package can also be symlinked while developing:

```sh
ln -s "$PWD/integrations/cursor/.cursor/rules" .cursor/rules
ln -s "$PWD/integrations/cursor/.cursor/commands" .cursor/commands
ln -s "$PWD/integrations/cursor/.cursor/agents" .cursor/agents
cp integrations/cursor/mcp.json .cursor/mcp.json
```

### Global (every project on this machine)

```sh
mkdir -p ~/.cursor/commands ~/.cursor/agents
cp integrations/cursor/.cursor/commands/*.md ~/.cursor/commands/
cp integrations/cursor/.cursor/agents/*.md ~/.cursor/agents/
```

For the MCP server, add the `zibra` entry from `mcp.json` to
`~/.cursor/mcp.json`. **Merge** it into an existing `mcpServers` object; do not
overwrite a file that already declares other servers:

```json
{
  "mcpServers": {
    "zibra": {
      "command": "zibra",
      "args": ["mcp"]
    }
  }
}
```

Project rules do not have a documented global `.mdc` location for the editor.
To get the always-applied guidance in every project, paste the body of
`.cursor/rules/zibra.mdc` into **Customize → Rules → User Rules**. The
glob-scoped Tiger Style rule has no equivalent in user rules (the documented
user rules are free text without globs), so keep that one project-level.

Hosted Cloud Agents do not read `~/.cursor/mcp.json` or local commands/agents;
they use servers configured at cursor.com/agents. Commit the project-level
files to make the integration available there.

## Files

| Path | Purpose |
| --- | --- |
| `mcp.json` | Project-scoped declaration of one stdio MCP server named `zibra`: command `zibra`, arguments `["mcp"]`. Copy to `.cursor/mcp.json` (project) or merge into `~/.cursor/mcp.json` (global). |
| `.cursor/rules/zibra.mdc` | Always-applied rule: when to reach for Zibra instead of grepping by hand, the seven tools, how to read results, and the per-language advisory caveat. |
| `.cursor/rules/zibra-tiger-style.mdc` | Glob-scoped to `.c`, `.h`, `.cc`, `.cpp`, `.java`, `.py`, `.rs`, `.go`, `.js`, `.ts` and `.adb`: the `reference/rules/tiger/` rulesets, how to select a variant, and why a finding is a review candidate, not proof of conformance. |
| `.cursor/commands/zibra-analyze.md` | `/zibra-analyze`: names the tool for each analysis intent and the reporting rules. |
| `.cursor/commands/zibra-review.md` | `/zibra-review`: reviews an explicit file set by priority, optionally against Tiger Style. |
| `.cursor/agents/zibra-reviewer.md` | Read-only project subagent that runs a Zibra review and reports it; inherits the parent model and MCP tools. |
| `README.md` | This file. |
| `validate.zig` | Schema test for this package. Not loaded by Cursor; run it from the repository root. |

### No executable logic

Nothing here is executed by Cursor. There are no `bin/` files, no hooks, no
scripts, and no shebang files. `validate.zig` is the only non-JSON/Markdown/MDC
file, it is a test rather than an integration component, and Cursor does not
read it. `validate.zig` enforces this: it walks the package and fails on any
file that is not `.json`, `.md`, `.mdc` or `validate.zig`, on any file starting
with `#!`, and on any file (other than `validate.zig`) carrying an executable
mode bit.

## Tools exposed by `zibra mcp`

The MCP client launches the server and speaks newline-delimited JSON-RPC over
stdin/stdout, so this package only names the command; the rest is negotiated
(`initialize`, `tools/list`, `tools/call`). The server exposes:

| Tool | Answers |
| --- | --- |
| `analyze` | Analyze one file or path, with optional language override and ruleset selection; returns findings without review batching. |
| `query` | Structural (token-pattern) query over supplied paths — "find this shape", not a text search. |
| `symbols` | Declarations, functions, types and members in a file. |
| `call_graph` | Callers and callees, from an optional root, over the supplied files. |
| `diagnostics` | Per-file compiler-style diagnostics, to separate a failed analysis from an empty result. |
| `review` | Review an explicit file set and return prioritized findings, optionally with the Tiger Style ruleset. |
| `list_languages` | Supported languages and extensions, each language's default Tiger Style ruleset, and its advisory. |

Each tool's input schema is whatever the installed server advertises in
`tools/list`; the prompts tell Agent to read that schema rather than assume
parameter names.

## Commands and `$ARGUMENTS`

Official Cursor documentation (2026-11-27) describes commands as Markdown files
under `.cursor/commands/` (and `~/.cursor/commands/`) that are invoked with `/`
in Agent chat. The Cursor 1.6 changelog introduced exactly that path. The
plugin reference documents the command file format as `.md`, `.mdc`, `.markdown`
or `.txt` with optional YAML frontmatter carrying `name` and `description`.

There is **no dedicated commands page** in the official docs index;
`https://cursor.com/docs/agent/chat/commands` returns HTTP 404, and no official
page documents an argument placeholder. Community reports disagree on whether
text typed after a command reaches its prompt as `$ARGUMENTS`, and Cursor's own
docs do not say. This package therefore **does not rely on `$ARGUMENTS`**:
each command tells Agent to use the files named in the request, attached to the
chat, or changed in the task, and to ask when that is ambiguous. If your Cursor
build does substitute `$ARGUMENTS`, the commands still work — the placeholder is
simply not used. Cursor documents `/migrate-to-skills` for converting commands
to skills, which preserves explicit invocation.

## Sources

Facts in this package were checked against these official pages on
2026-11-27:

| URL | Used for |
| --- | --- |
| `https://cursor.com/docs/mcp.md` (fetched as `/docs/context/mcp`) | `mcp.json` with a top-level `mcpServers` object; stdio entries with `command`, `args`, `env`; project `.cursor/mcp.json` and global `~/.cursor/mcp.json`; `${workspaceFolder}` and `${env:NAME}` interpolation; MCP logs. |
| `https://cursor.com/docs/rules.md` (fetched as `/docs/context/rules`) | Project rules are `.cursor/rules/*.mdc`; frontmatter `description`, `globs`, `alwaysApply`; the application table; comma-separated globs; plain `.md` in that folder is ignored. |
| `https://cursor.com/docs/subagents.md` (fetched as `/docs/agent/subagents`) | Project subagents are `.cursor/agents/*.md` with YAML frontmatter (`name`, `description`, `model`, `readonly`, `is_background`); subagents inherit the parent's MCP tools. |
| `https://cursor.com/docs/customize-cursor.md` | Commands are reusable prompts invoked with `/`; `~/.cursor/commands/` and `~/.cursor/agents/` home paths and which surfaces read them; User Rules are global free text. |
| `https://cursor.com/docs/reference/plugins.md` | Command file extensions and optional `name`/`description` frontmatter; rule and agent frontmatter fields. |
| `https://cursor.com/changelog/1-6` | Commands stored as `.cursor/commands/[command].md` and run from the `/` menu. |

## Assumptions and known uncertainty

- **`type` in the stdio entry.** The MCP page's field table says `type`
  (`"stdio"`) is required, but every stdio example on the same page omits it and
  uses only `command`/`args`/`env`. This package follows the examples. If a
  Cursor version rejects the entry, add `"type": "stdio"` to the `zibra` object;
  `validate.zig` accepts it.
- **`env` is omitted.** Zibra needs no environment variables. The shape
  supports `env` if a future build does, and Cursor interpolates
  `${env:NAME}` and `${workspaceFolder}` in `command`, `args` and `env`.
- **Global rules.** The docs do not document `~/.cursor/rules/*.mdc` as an
  editor-wide location (the self-hosted-worker page mentions rules there for
  workers only), so the global instructions are pasted into User Rules.
- **`$ARGUMENTS`.** Not documented by Cursor; not used.
- **Agents.** Subagent files are documented, so `.cursor/agents/zibra-reviewer.md`
  is included. `readonly: true` and `model: inherit` are documented fields; the
  subagent needs no extra permission to call MCP tools because it inherits the
  parent's.
- **Tiger Style variants.** The ruleset tree contains neutral, C/C++, Java,
  Python and Rust variants. Go, JavaScript, TypeScript and Ada files are scoped
  by the Tiger Style rule but have no dedicated variant in that tree; the rule
  says to use the neutral ruleset and the language's default from
  `list_languages` rather than inventing a file name.
- **Language support is not enumerated here as a fixed list.** The language
  registry is the authority; `list_languages` is called first in every prompt.
  The Tiger rule's glob list covers the C, C++, Java, Python, Rust, Go,
  JavaScript, TypeScript and Ada extensions this package targets.
- **PATH inheritance.** Cursor documents that the command must be on the system
  path or given as a full path, but not how its environment is built. Use an
  absolute `command` if `zibra` is not found.

## Validation

Run from the repository root:

```sh
/usr/bin/zig run integrations/cursor/validate.zig
/usr/bin/zig fmt --check integrations/cursor/validate.zig
```

`validate.zig` asserts:

- `mcp.json` parses as JSON with a top-level `mcpServers` object containing
  **exactly one** server, named `zibra`, whose `command` is exactly `zibra`,
  whose `args` array contains `"mcp"`, and which is not a remote (`url`) server.
- Every `.cursor/rules/*.mdc` listed in it starts with a `---` front-matter block
  containing a non-empty `description:` and either `globs:` or `alwaysApply:`.
  In addition, `zibra.mdc` must be `alwaysApply: true`, and the Tiger Style rule
  must have a non-empty `globs:` list.
- `.cursor/commands/zibra-analyze.md` and `.cursor/commands/zibra-review.md`
  exist and are non-empty.
- `.cursor/agents/zibra-reviewer.md` exists, is non-empty, and has front matter
  with `description:`.
- `README.md` exists and is non-empty.
- Every file in the package is `.json`, `.md`, `.mdc` or `validate.zig`; none
  starts with `#!`; none other than `validate.zig` has an executable mode bit.

It exits non-zero and prints each failure. It resolves the package from
`integrations/cursor` (repository root) or from the current directory (run
inside the package), so it can also be pointed at a copy to demonstrate a
mutation.

The prompts here have **not** been run inside a live Cursor session as part of
this package's validation. The checks above are structural: they prove the files
exist, parse and carry the documented front matter, not that a particular Cursor
version applies them the way the docs describe.
