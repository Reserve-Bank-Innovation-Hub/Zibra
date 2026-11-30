# Zibra for Claude Code

A Claude Code plugin that connects Claude to Zibra's analyzer. It is a package of
**configuration and prompts only**: a manifest, one MCP server declaration, three
skills and two commands. It runs no script, embeds no Node, Python or shell, and
does not implement any analysis itself. All work happens in the local `zibra mcp`
process declared in `.mcp.json`. That is deliberate (see the "Interfacing layer"
section of `docs/evidence/tigerbeetle-restructure-plan.md`): the plugin stays
self-contained and ships in lockstep with the binary.

## Requirements

- A `zibra` executable on `PATH` that implements the `mcp` subcommand
  (`zibra mcp`, JSON-RPC 2.0 over stdio). The plugin launches that exact command.  it does not search for, build, or download the binary.
- The binary and the plugin should be the same version. Skills describe intents,
  not a frozen parameter list, but result shapes and tool names come from the
  server.

If `zibra mcp` is missing, the plugin loads but its server fails to start and no
`mcp__plugin_zibra_zibra__*` tools appear. Check with `/mcp`, and run
`zibra mcp --help` in a shell to confirm the subcommand exists.

## Install

From the repository, without installing anything globally:

```sh
zig build            # produces zig-out/bin/zibra
export PATH="$PWD/zig-out/bin:$PATH"
claude --plugin-dir integrations/claude-code
```

Inside the session, `/mcp` should list `plugin:zibra:zibra`, and
`/plugin` should show the `zibra` plugin with its skills and commands.

Through a marketplace (only if the repository publishes a
`.claude-plugin/marketplace.json` entry for this directory. That entry is outside
this package):

```text
/plugin marketplace add <owner/repo>
/plugin install zibra@<marketplace>
```

After changing any file here, run `/reload-plugins` in a running session or start
a new one.

## Files

| Path | Purpose |
| --- | --- |
| `.claude-plugin/plugin.json` | Plugin manifest: name `zibra`, display name, version, description, author, license, keywords. |
| `.mcp.json` | Declares one stdio MCP server, named `zibra`, as `zibra` with arguments `["mcp"]`. Claude Code starts it, lists it in `/mcp` as `plugin:zibra:zibra`, and names its tools `mcp__plugin_zibra_zibra__<tool>`. |
| `skills/analyze/SKILL.md` | When to reach for Zibra, which tool answers which intent, how to read results, and how for each language advisories change interpretation. |
| `skills/review/SKILL.md` | How to request a review of an explicit file set and how to read findings by severity/priority, including caveats. |
| `skills/tiger-style/SKILL.md` | How to run the `reference/rules/tiger/` rulesets (and the C/C++ `reference/rules/main/tiger_style.zibra`), and what "review candidate, not proof of conformance" means. |
| `commands/analyze.md` | User entry point `/zibra:analyze <target>`. Forwards to the `analyze` skill and tools. |
| `commands/review.md` | User entry point `/zibra:review <files>`. Forwards to the `review` skill. |
| `README.md` | This file. |
| `validate.zig` | Schema test for this package. Not loaded by Claude Code. Run it from the repository root. |

### No executable logic

Nothing here is executed by the plugin. There are no `bin/` executables, no
`hooks/`, no `scripts/`, and no shebang files. `validate.zig` is the only
non-JSON/Markdown file, it is a test rather than a plugin component, and Claude
Code does not read it. The check is written down in `validate.zig` itself
(`checkNoExecutables`) so it cannot silently regress.

## Tools exposed by `zibra mcp`

The MCP protocol requires the client to launch the server as a subprocess and
exchange newline-delimited JSON-RPC on its stdin/stdout, so this package only has
to name the command. Everything else is negotiated (`initialize`, `tools/list`,
`tools/call`). The server exposes these tools:

| Tool | Answers |
| --- | --- |
| `analyze` | Analyze one file (or path) with a language override and a ruleset selection. Returns findings without review batching. |
| `query` | Structural (token-pattern) query over supplied paths — "find this shape", not a text search. |
| `symbols` | Declarations, functions, types and members in a file. |
| `call_graph` | Callers/callees, from an optional root, over the supplied file set. |
| `diagnostics` | Per-file compiler-style diagnostics, to separate a failed analysis from an empty result. |
| `review` | Reviews an explicit file set and returns prioritized findings, optionally selecting the Tiger Style ruleset. |
| `list_languages` | Supported languages and extensions, each language's default Tiger Style ruleset, and its advisories (for example, Java being garbage collected, so manual-memory rulesets must be treated with care). |

The exact input schema of each tool is whatever the installed server advertises
in `tools/list`. The skills tell Claude to read that schema rather than assume
parameter names.

## Validation

Both JSON files must parse, and the required files must be present with front
matter:

```sh
python3 -m json.tool integrations/claude-code/.claude-plugin/plugin.json
python3 -m json.tool integrations/claude-code/.mcp.json
/usr/bin/zig run integrations/claude-code/validate.zig
file integrations/claude-code/.claude-plugin/plugin.json integrations/claude-code/.mcp.json \
  integrations/claude-code/skills/*/SKILL.md integrations/claude-code/commands/*.md \
  integrations/claude-code/README.md integrations/claude-code/validate.zig
```

The authoritative check is Claude Code's own validator:

```sh
claude plugin validate integrations/claude-code
```

At Claude Code 2.1.331 this reports `Validation passed`, lists the one stdio
server and the three skills and two commands, and raises one directory-listing
warning: there is no icon. An icon is a listing field that Claude Code ignores at
load time, and this package ships no image. Add
`.claude-plugin/icon.png` (square PNG, 512–2048 px) to silence it. The validator
also advises adding a marketplace install line, which needs a marketplace entry
this package does not include.

`validate.zig` asserts:

- `plugin.json` parses, is an object, and its `name` is exactly `zibra`.  `description` and `version` are non-empty strings.
- `.mcp.json` parses, declares exactly one server, whose `command` is `zibra`,
  whose `args` contain `mcp`, and which is not a remote (`url`) server.
- Every `skills/*/SKILL.md` and `commands/*.md` listed in it exists and starts with
  a `---` front-matter block containing non-empty `name:` and `description:`.
- Every file in the package is JSON or Markdown (plus `validate.zig`) and none
  starts with `#!`.

It exits non-zero and prints each failure. It resolves the package from
`integrations/claude-code` (repository root) or from the current directory (run
inside the package).

## Schema assumptions

Checked against the Claude Code plugin documentation as of 2026-11-26. Where a
field's necessity was unclear, the package stays minimal:

- **Manifest is optional** in current Claude Code. It is present so the plugin has
  a stable `name`, version and description. `name` is the only required key.
- **`displayName`, `author`, `license`, `keywords`** are accepted optional fields.
  `displayName` is cosmetic.`author`/`license`/`keywords` avoid validator
  warnings and record provenance (Apache-2.0, per `LICENSING.md`).
- **No `$schema`**: the manifest schema URL was not verified, and Claude Code
  ignores the field. Omission keeps the file minimal.
- **No `engines`**: older Claude Code versions reject the manifest when this key is
  present, so it is omitted rather than guessed.
- **No `commands`, `skills` or `mcpServers` keys** in the manifest: `skills/`,
  `commands/` and `.mcp.json` are the standard default locations, and the manifest
  keys would replace (commands) or supplement them. Keeping them out means the
  defaults are used and no path syntax has to be validated.
- **`.mcp.json` placement and shape**: at the plugin root, with the
  `{"mcpServers": {<name>: {...}}}` wrapper — the same shape as a project
  `.mcp.json`. `command` and `args` are the stdio contract. No `type`/`transport`
  key is needed for stdio.
- **`name:` in skill and command front matter** is optional upstream (the directory
  or file name supplies it). It is set explicitly here so the command names are
  independent of the directory name, and `validate.zig` requires it.
- **Commands vs skills**: commands are the older format but remain the documented
  way to give a user a short `/zibra:<name>` entry point. Each command's body is a
  thin forwarder to the matching skill. The `analyze` and `review` skill and
  command deliberately share a name (the same components are reachable both ways).  `claude plugin validate` accepts that and reports both entry points.

If `claude plugin validate` reports something not covered here, prefer its
message over these notes and adjust the file it names.
