# Zibra for OpenCode

An [OpenCode](https://opencode. Ai) package that connects the coding agent to
Zibra's analyzer. It is **configuration and prompts only**: one JSONC config, one
subagent, two commands and two skills. It runs no script, embeds no Node, Python
or shell, ships no plugin, and implements no analysis itself. All work happens in
the local `zibra mcp` process declared in `opencode.jsonc`. That is deliberate
(see the "Interfacing layer" section of
`docs/evidence/tigerbeetle-restructure-plan.md`): like the Claude Code package, it
stays self-contained and ships in lockstep with the binary.

## Requirements

- A `zibra` executable on `PATH` that implements the `mcp` subcommand
  (`zibra mcp`, JSON-RPC 2.0 over stdio). The package launches that exact
  command. It does not search for, build, or download the binary.
- The binary and this package at the same version. The prompts describe intents,
  not a frozen parameter list, but tool names and result shapes come from the
  server.

The MCP adapter (`src/mcp/`) is the P4.7 deliverable in
`docs/evidence/tigerbeetle-restructure-plan.md`. Until the installed binary has it,
`zibra mcp` fails to start and none of the tools appear. Confirm the subcommand
in a shell first:

```sh
zibra mcp --help
```

## Install

The package is a source tree. OpenCode does not read it in place. Its `agents/`,
`commands/` and `skills/` directories have to sit inside an OpenCode discovery
directory, and its `mcp` block inside an OpenCode config file. Nothing is
modified in this directory to install it.

### Project (for each repository)

From the repository root:

```sh
mkdir -p .opencode
cp -r integrations/opencode/agents integrations/opencode/commands integrations/opencode/skills .opencode/
cp integrations/opencode/opencode.jsonc opencode.jsonc
```

If the project already has `opencode.jsonc`, merge its `mcp` block instead of
replacing the file. Both `./opencode.jsonc` and `./.opencode/opencode.jsonc` are
discovered. When both exist, the `.opencode` copy wins. Agent, command and skill
files are discovered under `.opencode/` from the current directory up to the
project root.

### Global (every project)

```sh
mkdir -p ~/.config/opencode
cp -r integrations/opencode/agents integrations/opencode/commands integrations/opencode/skills ~/.config/opencode/
```

Then merge the `mcp` block into `~/.config/opencode/opencode.jsonc`, or let the
CLI write the equivalent block:

```sh
opencode mcp add zibra --global -- zibra mcp
```

### Check the install

```sh
opencode debug config --standalone   # the resolved config, with the mcp block
opencode mcp list                    # documented CLI status view of the same servers
```

Inside a session, `/mcps` lists the server and its connection state. The tools
are named `zibra_<tool>` (`zibra_review`, `zibra_list_languages`, …). With Code
Mode on, which is the default, they are also reachable as
`tools.zibra.review(...)` in an `execute` block. If the server is not connected,
check `/mcps`, then `zibra mcp --help`, then that the `command` array's first
element resolves on the PATH OpenCode sees.

Then, in a session:

```text
/zibra-review src/one.c src/two.zig
/zibra-analyze src/one.c
```

or ask for the `zibra-reviewer` subagent by name.

## Files

| Path | Purpose |
| --- | --- |
| `opencode.jsonc` | Project/user config declaring one local MCP server, `zibra`, as the command `["zibra", "mcp"]` under `mcp.servers`. Comments say where to copy it. |
| `agents/zibra-reviewer.md` | Subagent (`mode: subagent`, edit-denied) that runs Zibra and reports findings as review candidates. Its body names the seven tools. |
| `commands/zibra-analyze.md` | `/zibra-analyze <target>`. Forwards to `query`, `symbols`, `call_graph`, `diagnostics` or `analyze` by `$ARGUMENTS`. |
| `commands/zibra-review.md` | `/zibra-review <files>`. Forwards to `review` by `$ARGUMENTS`, with Tiger Style on request. |
| `skills/zibra-tiger-style/SKILL.md` | How to run the `reference/rules/tiger/` rulesets (and the C/C++ `reference/rules/main/tiger_style.zibra`), and what "review candidate, not proof of conformance" means. |
| `skills/zibra-languages/SKILL.md` | How to choose a language and extension, and how for each language advisories change interpretation. |
| `README.md` | This file. |
| `validate.zig` | Schema test for this package. Not read by OpenCode. Run it from the repository root. |

Both commands set `agent: zibra-reviewer`. Because that agent is
`mode: subagent`, OpenCode runs each command in a background child session and
reports its result back to the parent.

Skill IDs are the directory names, `zibra-tiger-style` and `zibra-languages`.
They differ from the Claude Code package's `tiger-style` on purpose: OpenCode
also reads `~/.claude/skills` and `.claude/skills`, so two packages can be
installed side by side without one silently replacing the other.

### No executable logic, and no plugin

OpenCode plugins (`.opencode/plugins/*.ts` or `*.js`, and `plugins/` directories
listed in `opencode.jsonc`) are executable JavaScript. A Zibra plugin would have
to re-implement or wrap analysis in TypeScript, add a JavaScript runtime
requirement, and duplicate what the MCP server already does — so this package
ships none. Everything it offers is reachable through configuration plus prompts
that call `zibra mcp`.

The same rule covers scripts: there is no `bin/`, no `scripts/`, no shebang
file. `validate.zig` is the only non-JSONC/Markdown file, it is a test rather
than a package component, and OpenCode does not read it. `validate.zig` enforces
the claim: it walks the package and fails on any file that is not `.jsonc`,
`.md` or `validate.zig`, on any `plugins/` directory, on `*.ts`, `*.js`, `*.sh`
and on any shebang.

## Tools exposed by `zibra mcp`

The MCP protocol has the client launch the server as a subprocess and exchange
JSON-RPC on its stdin/stdout, so this package only has to name the command. Everything else is negotiated (`initialize`, `tools/list`, `tools/call`). The
server exposes seven tools:

| Tool | Answers |
| --- | --- |
| `analyze` | Analyze one file (or path) with a language override and a ruleset selection. Returns findings without review batching. |
| `query` | Structural (token-pattern) query over supplied paths — "find this shape", not a text search. |
| `symbols` | Declarations, functions, types and members in a file. |
| `call_graph` | Callers/callees, from an optional root, over the supplied file set. |
| `diagnostics` | Per-file compiler-style diagnostics, to separate a failed analysis from an empty result. |
| `review` | Reviews an explicit file set and returns prioritized findings, optionally selecting a Tiger Style ruleset. |
| `list_languages` | Supported languages and extensions, each language's default Tiger Style ruleset, and its advisories (for example, Java being garbage collected, so manual-memory rulesets need care). |

The exact input schema of each tool is whatever the installed server advertises
in `tools/list`. The prompts tell the agent to read that schema rather than
assume parameter names.

## Validation

The config must parse as JSONC, the required files must exist with their front
matter, and the package must hold no executable:

```sh
/usr/bin/zig run integrations/opencode/validate.zig
/usr/bin/zig fmt --check integrations/opencode/validate.zig
```

`validate.zig` strips `//` and `/* */` comments (outside strings) from
`opencode.jsonc`, parses it with `std.json`, and asserts:

- `$schema` is `https://opencode.ai/config.json`.
- `mcp` holds only `servers` (and optionally `timeout`), and `mcp.servers` holds
  exactly one entry, named `zibra`.
- `zibra` is `type: "local"`, its `command` is a string array whose first element
  is `zibra` and which contains `mcp`, and no other field is present outside the
  documented set (`type`, `command`, `cwd`, `environment`, `disabled`,
  `codemode`, `timeout`, `protocol`, `pool`).
- The server is enabled: `disabled` is absent or `false`, and the deprecated
  `enabled` key is absent (see "Schema assumptions").
- `agents/zibra-reviewer.md` exists and has non-empty `description` and
  `mode: subagent` front matter, does not use the V2-deprecated `tools` or
  `permission` keys, and its body names all seven tools.
- `commands/zibra-analyze.md` and `commands/zibra-review.md` exist, have
  non-empty `description` and `agent` front matter, name no `template` in front
  matter (the body is the template), and use `$ARGUMENTS`.
- `skills/*/SKILL.md` exist with non-empty `name` and `description` front
  matter whose `name` equals the directory name.
- Every file is `.jsonc`, `.md` or `validate.zig`, none starts with `#!`, and
  there is no `plugins/` directory or `.ts`/`.js`/`.sh` file.

It exits non-zero and prints each failure. It resolves the package from
`integrations/opencode` (repository root) or from the current directory (run
inside the package).

`validate.zig` checks this package's own invariants. It is not an OpenCode
schema validator. The config shape it enforces is confirmed against OpenCode
itself: `opencode debug config` resolves the `opencode.jsonc` in this package to
the `mcp.servers.zibra` entry, and `opencode mcp add zibra -- zibra mcp` writes
the same block.

## Schema assumptions

Checked on 2026-11-27 against the OpenCode documentation and OpenCode v2.4.1.
Where a field's necessity was unclear, the package stays minimal:

- **`mcp.servers.<name>`.** V2 reads server names under `mcp.servers`, not
  directly under `mcp`. The flat `mcp.<name>` form is deprecated and is migrated
  on load. This package uses the V2 shape.
- **`type: "local"` and `command` are required**.`command` is the executable
  followed by its arguments, not a shell string. `environment` is an optional
  object of strings. It is not needed for Zibra and is not set.
- **No `enabled` field.** In the V2 shape a server connects unless `disabled` is
  true. `enabled` exists only on the deprecated flat form, and inside
  `mcp.servers` the schema rejects it while the loader silently drops it — a
  config that looks switched on but carries no such switch. The validator
  therefore requires the absence of `disabled`/`enabled` rather than a literal
  `enabled: true`. If you must support an OpenCode release that only reads the
  flat form, use the deprecated shape and expect the deprecation.`validate.zig`
  checks the V2 shape this package ships:

  ```jsonc
  {
    "mcp": {
      "zibra": { "type": "local", "command": ["zibra", "mcp"], "enabled": true }
    }
  }
  ```
- **Agent front matter** uses the V2 fields: `description`, `mode`, and
  `permissions`. The V1 keys `tools` and `permission` are deprecated in V2 and
  are not used.
- **Command front matter** uses `description` and `agent`. The body is the
  template, so `template` stays out of front matter, and `$ARGUMENTS` carries the
  whole argument string.
- **Skill front matter** carries `name` and `description`. The skill ID is the
  directory name, not `name`.
- **Discovery**: `.opencode/agents`, `.opencode/commands` and `.opencode/skills`
  from the current directory up to the project root, plus the same directories
  under `~/.config/opencode/`. The legacy singular `command/` directory is also
  read.

If the installed OpenCode reports a problem not covered here, prefer its message
over these notes and change the file it names.

## Official references

- Config file, formats and locations: <https://opencode. Ai/docs/config/>
- MCP servers, local shape and fields: <https://opencode. Ai/docs/mcp-servers/>
- Agents and their front matter: <https://opencode. Ai/docs/agents/>
- Commands and `$ARGUMENTS`: <https://opencode. Ai/docs/commands/>
- Skills and discovery paths: <https://opencode. Ai/docs/skills/>
- Plugins (why this package ships none): <https://opencode. Ai/docs/plugins/>
- Config JSON schema: <https://opencode. Ai/config. Json>
