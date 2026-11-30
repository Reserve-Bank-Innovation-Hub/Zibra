# Zibra for OpenAI Codex

An integration package that connects the Codex CLI and the Codex IDE extension
to Zibra's analyzer. It is **configuration and prompts only**: one TOML snippet
registering the MCP server, one set of project instructions, one skill, two
custom prompts and this README. It runs no script, embeds no Node, Python or
shell, and implements no analysis of its own. All work happens in the local
`zibra mcp` process. That is deliberate (see the "Interfacing layer" section of
`docs/evidence/tigerbeetle-restructure-plan.md`): the package stays self-contained
and ships in lockstep with the binary.

## Requirements

- A `zibra` executable on `PATH` (or an absolute path in `command`) that
  implements the `mcp` subcommand: JSON-RPC 2.0 over stdio. This package does
  not build, download or search for the binary.
- Codex CLI or the Codex IDE extension. The CLI, the IDE extension and the
  desktop app share MCP configuration, so one `config.toml` serves all three.
- Binary and package of the same version. The prompts and the skill describe
  intents, not a frozen parameter list. Tool names and result shapes come from
  the installed server.

If the server does not start, `/mcp` will not list `zibra` and no Zibra tools
appear. Check `zibra mcp --help` in a shell, then `codex mcp list` and
`/mcp verbose`.

## Install

### 1. MCP server

Copy the table from `config.toml.example` into `~/.codex/config.toml` (user
scope) or into a trusted project's `.codex/config.toml` (project scope):

```toml
[mcp_servers.zibra]
command = "zibra"
args = ["mcp"]
```

Or let the CLI write it to the user config:

```sh
codex mcp add zibra -- zibra mcp
```

`codex mcp add` writes `~/.codex/config.toml` only. It has no project-scope
option. Verify with `codex mcp list`, or inside a session with `/mcp`.

### 2. Project instructions

Codex reads `AGENTS.md` before doing any work: the global `~/.codex/AGENTS.md`,
then one file for each directory from the project root down to the working
directory, concatenated root-first. It reads at most one file for each directory
(`AGENTS.override.md` before `AGENTS.md`), so do not add this file beside an
existing `AGENTS.md`.

- **Every repository:** append the body of `AGENTS.md` to `~/.codex/AGENTS.md`.
- **One repository:** append it to that repository's `AGENTS.md`, or put it in a
  nested `AGENTS.md` for the directory where Zibra content lives.

Keep the combined instructions under the default 32 KiB
(`project_doc_max_bytes`). The file is written to stay small.

### 3. Skill

Copy the skill directory where Codex discovers skills:

```sh
mkdir -p .agents/skills
cp -R integrations/codex/skills/zibra-tiger-style .agents/skills/
```

`~/.agents/skills/` works the same way for every repository. Note the location:
the documented roots are `.agents/skills` (working directory and its parents up
to the repository root), `~/.agents/skills` and `/etc/codex/skills`.`~/.codex/skills` is not one of them. Codex lists each skill by `name` and
`description` and loads `SKILL.md` only when the skill is chosen. Invoke it
with `/skills` or by name (`$zibra-tiger-style`).

### 4. Custom prompts (optional)

Custom prompts are user-level: copy the files flat into `~/.codex/prompts/`
(Codex scans only top-level Markdown files there, not subdirectories):

```sh
mkdir -p ~/.codex/prompts
cp integrations/codex/prompts/analyze.md integrations/codex/prompts/review.md ~/.codex/prompts/
```

Invoke them as `/prompts:analyze TARGET=src/` and
`/prompts:review FILES="src/a.c src/b.c"`. OpenAI marks custom prompts
deprecated in favor of skills. The skill carries the Tiger Style workflow, and
the prompts stay as the two documented slash entry points.

Restart Codex (or open a new chat) after copying files, so prompts,
instructions and skills load.

## Files

| Path | Purpose |
| --- | --- |
| `config.toml.example` | Copy-pasteable `[mcp_servers.zibra]` table with `command = "zibra"` and `args = ["mcp"]`, plus the documented optional keys in comments and where the file goes. |
| `AGENTS.md` | Project instructions: when to reach for Zibra, the seven MCP tools and which intent each answers, how to read results, and the for each language advisory caveat. |
| `prompts/analyze.md` | `/prompts:analyze`: forwards a target, focus and ruleset selection to `list_languages`, `query`, `symbols`, `call_graph`, `diagnostics` and `analyze`. |
| `prompts/review.md` | `/prompts:review`: forwards an explicit file set to `review`, by priority, with the advisory caveat and the optional Tiger Style ruleset. |
| `skills/zibra-tiger-style/SKILL.md` | Skill: where the Tiger Style rulesets live, how to select the language variant through `review`, and what "review candidate, not proof of conformance" means. |
| `README.md` | This file. |
| `validate.zig` | Schema test for this package. Codex never reads it. Run it from the repository root. |

### No executable logic

Nothing here is executed by Codex. There is no `bin/`, no `hooks/`, no
`scripts/`, and no shebang file. Only Markdown, one `.toml.example` and
`validate.zig` exist.`validate.zig` is a test, not an integration component,
and Codex does not read it. `validate.zig` enforces this itself (allowed file
types, no shebang, no executable mode bits) so the claim cannot silently
regress.

## Tools exposed by `zibra mcp`

The MCP protocol has the client launch the server and exchange JSON-RPC on its
stdin/stdout, so this package only names the command. Everything else is
negotiated (`initialize`, `tools/list`, `tools/call`). `/mcp` shows the names
Codex gives them. The server exposes seven tools:

| Tool | Answers |
| --- | --- |
| `analyze` | Analyze one file (or path) with an optional language override and ruleset selection. Raw findings, no review batching. |
| `query` | Structural (token-pattern) query over supplied paths - "find this shape", not a text search. |
| `symbols` | Declarations, functions, types and members defined in a file. |
| `call_graph` | Callers/callees, from an optional root, over the supplied file set. |
| `diagnostics` | Compiler-style diagnostics with positions, to separate a failed analysis from an empty one. |
| `review` | Review an explicit file set and return prioritized findings, optionally with the Tiger Style ruleset. |
| `list_languages` | Supported languages and extensions, each language's default ruleset, and its advisories. |

The exact input schema is whatever the installed server advertises in
`tools/list`. `AGENTS.md` tells Codex to read those schemas rather than assume
parameter names.

## Verified against the official documentation

Checked on 2026-11-26/27. Where a page moved, the cited URL is the one fetched.

| Claim in this package | Official source |
| --- | --- |
| MCP servers live in `~/.codex/config.toml`, or for each project in `.codex/config.toml` (trusted projects only), as `[mcp_servers.<name>]` with `command` required and `args`, `env`, `cwd` optional. | <https://developers. Openai. Com/codex/extend/mcp> |
| `startup_timeout_sec` (default 10), `tool_timeout_sec` (default 60), `enabled`, `startup_readiness`, `default_tools_approval_mode`, `env_vars`, `supports_parallel_tool_calls` are the documented for each server keys. | <https://learn. Chatgpt. Com/docs/config-file/config-reference> |
| Codex reads the MCP `instructions` field returned during initialization and uses it as server-wide guidance. | <https://developers. Openai. Com/codex/extend/mcp> |
| Codex reads `AGENTS.md` before working: global `~/.codex/AGENTS.md`, then one file for each directory from project root to working directory.`project_doc_max_bytes` defaults to 32 KiB. | <https://learn. Chatgpt. Com/docs/agent-configuration/agents-md> |
| The Codex docs index lists Custom Prompts as "Deprecated. Use skills for reusable prompts". | <https://developers. Openai. Com/codex/llms. Txt> |
| Project `.codex/config.toml` layers load only for trusted projects, closest file wins, and the same walk finds `AGENTS.md`. | <https://learn. Chatgpt. Com/docs/config-file/config-advanced> |
| Skills exist, are a directory with `SKILL.md` that must include `name` and `description`, and are loaded from `.agents/skills` (working directory, parents, repository root), `~/.agents/skills` and `/etc/codex/skills`. | <https://learn. Chatgpt. Com/docs/build-skills> |
| Skills are invoked with `/skills` or `$name`. Codex does progressive disclosure (name and description first, `SKILL.md` on selection). | <https://learn. Chatgpt. Com/docs/build-skills> |
| Custom prompts are deprecated, live in `~/.codex/prompts/*.md` (top level only), use front matter `description` and `argument-hint`, placeholders `$1`-`$9`, `$ARGUMENTS` and `$NAME`, and are invoked as `/prompts:<file>`. | <https://learn. Chatgpt. Com/docs/custom-prompts> |
| `codex mcp` manages entries stored in `~/.codex/config.toml`.`/mcp` lists configured MCP tools and `/skills` lists skills. | <https://learn. Chatgpt. Com/docs/developer-commands?surface=cli> |
| `codex mcp add [OPTIONS] <NAME> (--url <URL> \| -- <COMMAND>...)`, and `add` writes the user file. | <https://github. Com/openai/codex/blob/main/codex-rs/cli/src/mcp_cmd. Rs> (CLI source, not prose docs) |
| Codex has a plugin concept: a plugin can bundle skills (`skills/`) and MCP servers (`mcp.json`), installed through marketplaces. | <https://developers. Openai. Com/plugins/build/plugins> |
| Profiles are for each file layers selected with `--profile`, not `[profiles.<name>]` tables in `config.toml`. | <https://learn. Chatgpt. Com/docs/config-file/config-advanced> |

## Not verified - treat as assumptions

- **`command` is resolved through `PATH`.** The docs say `command` is "the
  command that starts the server" and never spell out process lookup. The
  package recommends `PATH` or an absolute path. If Codex does not find
  `zibra`, use the absolute path.
- **`AGENTS.md` is injected as raw text.** The docs say files are concatenated.  this package therefore ships `AGENTS.md` with no front matter, so nothing
  non-instructional has to be stripped.
- **Prompts are user-level only.** The docs say custom prompts "live in your
  local Codex home directory ... not shared through your repository", so no
  project-scoped prompt directory is assumed.
- **`name:` in prompt front matter.** Not part of the documented prompt format
  (the file name is the command). The package omits it and `validate.zig`
  rejects it.
- **Codex keeps the deprecated prompt format.** It is documented as deprecated
  but still described, including `/prompts:<name>`. If a future Codex removes
  it, the skill and `AGENTS.md` carry the same guidance.
- **The installed `zibra mcp` tool set.** The seven tool names come from
  `docs/evidence/tigerbeetle-restructure-plan.md` and the Claude Code package. The
  language registry (`src/lang/registry.zig`) is not present in this worktree,
  so this package deliberately does not enumerate languages: `AGENTS.md` defers
  to `list_languages`, and the advisory examples (Java, Python, Rust, C/C++) are
  the ones in the plan and in `src/lsp/model.zig`.
- **Exact wording or behavior of the desktop app's MCP picker.** Not used. The
  package edits `config.toml`, which all local surfaces share.

## Why this is not a Codex plugin

Codex plugins exist: a portable `plugin.json` can bundle a `skills/` directory
and an `mcp.json`, and marketplaces distribute them. This package does not ship
one: a plugin bundling a local stdio server follows the desktop-only submission
path rather than the public directory's remote-HTTPS requirement, and the
config-plus-`AGENTS.md`-plus-skill surfaces already cover the CLI and IDE
extension with no extra manifest to keep in sync with a moving schema. Adding a
plugin later means adding `plugin.json` and `mcp.json` around these same
skills, not rewriting them.

## Validation

From the repository root:

```sh
/usr/bin/zig fmt --check integrations/codex/validate.zig
/usr/bin/zig run integrations/codex/validate.zig
```

`validate.zig` asserts:

- `config.toml.example` contains exactly one `[mcp_servers.zibra]` table, whose
  `command` is exactly `"zibra"` and whose `args` array contains `"mcp"`. It
  declares no `url` (stdio only), only documented keys, and its comments name
  both `~/.codex/config.toml` and `.codex/config.toml`. It parses the TOML with
  a small hand-written section/key/value scan that understands quoted strings,
  arrays and comments - no TOML library.
- Every `.md` file under the package is non-empty, and the ones whose format
  requires front matter have it: `skills/*/SKILL.md` must have `---` front
  matter with non-empty `name:` (equal to the directory name) and
  `description:`.`prompts/*.md` must have `description:` and `argument-hint:`
  and must not carry `name:`.`README.md` and `AGENTS.md` must be plain
  Markdown with a `#` heading and no front matter. Every other `.md` is
  rejected as unclassified.
- `AGENTS.md` names all seven tools and `list_languages`, so the instructions
  cannot drift from the tool table without failing the test.
- Every file is Markdown, the one `.toml.example`, or `validate.zig`. None has
  a shebang, and none has an executable mode bit (except `validate.zig` itself,
  which needs none).

It exits non-zero and prints every failure. It resolves the package from
`integrations/codex` (repository root) or from the current directory (run
inside the package).

The test is meant to fail on bad input: a copy in `/tmp/opencode` with the
command changed, `args` removed, or a prompt deleted exits non-zero with the
matching `FAIL:` line.

## License

Original Zibra contributions are Apache-2.0, as described in `LICENSING.md`.
The documents here paraphrase OpenAI's documentation for install instructions.OpenAI's text is not redistributed.
