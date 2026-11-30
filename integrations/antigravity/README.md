# Zibra for Google Antigravity

A Google Antigravity package that connects Antigravity's agent to Zibra's
analyzer. It is a package of **configuration and prompts only**: one workspace
MCP declaration, one plugin (manifest, MCP declaration, rule) and one rule
usable as a workspace or global rule. It runs no script, embeds no Node, Python
or shell, and implements no analysis itself. All work happens in the local
`zibra mcp` process declared in `mcp_config.json`. That is deliberate (see the
"Interfacing layer" section of `docs/evidence/tigerbeetle-restructure-plan.md`): the
package stays self-contained and ships in lockstep with the binary.

## Requirements

- A `zibra` executable on `PATH` that implements the `mcp` subcommand
  (`zibra mcp`, JSON-RPC 2.0 over stdio). The declaration launches that exact
  command. It does not search for, build, or download the binary.
- The binary and this package should be the same version. The rule file
  describes intents, not a frozen parameter list. Tool names and result shapes
  come from the server.

If `zibra mcp` is missing, the server entry still loads but fails to connect and
no Zibra tools appear. Run `zibra mcp --help` in a shell to confirm the
subcommand exists, then see "After installing" below.

## Install

Three ways to use the package. Pick one. All three declare the same server.

### Workspace (the whole repository, nothing global)

Create `.agents/` at the workspace root and copy the two files into their
documented places:

```sh
mkdir -p .agents/rules
cp integrations/antigravity/mcp_config.json .agents/mcp_config.json
cp integrations/antigravity/rules/zibra.md .agents/rules/zibra.md
```

If `.agents/mcp_config.json` already exists, merge the `"zibra"` entry from this
package into its `mcpServers` object instead of overwriting the file. Restart
the MCP server (or `/mcp` in the CLI) after editing.

### Global (every workspace)

The same layout lives under `~/.gemini/config/`:

```sh
mkdir -p ~/.gemini/config/rules
cp integrations/antigravity/mcp_config.json ~/.gemini/config/mcp_config.json
cp integrations/antigravity/rules/zibra.md ~/.gemini/config/rules/zibra.md
```

If you install both scopes, give the two servers different names (for example
rename the key in one file to `zibra-local`) so the running server cannot be
ambiguous between them.

### Plugin (MCP server plus rule as one unit)

`plugin/` is a complete plugin directory. Validate and install it with the
Antigravity CLI, or copy the directory into `.agents/plugins/zibra/` (workspace)
or `~/.gemini/config/plugins/zibra/` (global) by hand:

```sh
agy plugin validate integrations/antigravity/plugin
agy plugin install integrations/antigravity/plugin
agy plugin list
```

While the plugin is enabled, its rule applies automatically and its server is
namespaced as `zibra_zibra` (plugin name `zibra`, server key `zibra`). Antigravity
loads plugin components only from the plugin root, which is why the rule exists
twice in this package.`validate.zig` fails if the two copies diverge.

The plugin has no skills and no lifecycle hooks. Antigravity loads skills from
`skills/<name>/SKILL.md` and would run hook commands from `hooks.json`. This
package ships neither, so every instruction lives in one rule file.

### After installing

- Antigravity App: **Customizations → Installed → MCP Servers**; **Copy Config
  File Path** shows the configuration file the App uses.
- Antigravity IDE: **… → MCP Servers → Manage MCP Servers → View raw config**.
- Antigravity CLI: `/mcp` opens the MCP manager, which shows status and logs.
- MCP tools run in **Ask** mode until allowed. Grant them for each tool or for each server
  with the permission rules `mcp(zibra/<tool>)` or `mcp(zibra/*)`. For the plugin
  the server name is the namespaced `zibra_zibra`.

## Files

| Path | Purpose |
| --- | --- |
| `mcp_config.json` | Workspace-level declaration: one stdio server named `zibra`, `command` `zibra`, `args` `["mcp"]`. Copy to `<workspace>/.agents/mcp_config.json` or `~/.gemini/config/mcp_config.json`. |
| `rules/zibra.md` | The rule: when to reach for Zibra, the seven tools, how to read results, and the for each language advisory caveat. Has a `model_decision` trigger, so it is loaded when the task matches. Copy to `.agents/rules/zibra.md` or `~/.gemini/config/rules/zibra.md`. |
| `plugin/.antigravity-plugin/plugin.json` | Plugin manifest: `$schema`, name `zibra`, version, description, three starter prompts, author, Apache-2.0 license, keywords. |
| `plugin/mcp_config.json` | The plugin's MCP declaration. Same single server as the workspace file. Antigravity loads plugin servers from `<plugin-root>/mcp_config.json`. |
| `plugin/rules/zibra.md` | The same rule, in the plugin's `rules/` directory. Byte-identical to `rules/zibra.md`. Edit both or neither. |
| `README.md` | This file. |
| `validate.zig` | Schema test for this package. Not a plugin component. Run it from the repository root. |

### No executable logic

Nothing here is executed by Antigravity. There are no `bin/` executables, no
`scripts/`, no `hooks.json`, and no shebang files. `validate.zig` is the only
non-JSON/Markdown file. It is a test, not a plugin component, and it lives
outside `plugin/`. The check is written down in `validate.zig` itself
(`checkNoExecutables`), which also rejects files under `scripts/` or `hooks/` and
any `hooks.json`, so the claim cannot silently regress.

## Tools exposed by `zibra mcp`

The MCP protocol requires the client to launch the server as a subprocess and
exchange JSON-RPC on its stdin/stdout, so this package only names the command. Everything else is negotiated (`initialize`, `tools/list`, `tools/call`). The
server exposes:

| Tool | Answers |
| --- | --- |
| `analyze` | Analyze one file (or path) with a language override and a ruleset selection. Returns findings without review batching. |
| `query` | Structural (token-pattern) query over supplied paths — "find this shape", not a text search. |
| `symbols` | Declarations, functions, types and members in a file. |
| `call_graph` | Callers/callees, from an optional root, over the supplied file set. |
| `diagnostics` | Per-file compiler-style diagnostics, to separate a failed analysis from an empty result. |
| `review` | Reviews an explicit file set and returns prioritized findings, optionally against the Tiger Style ruleset. |
| `list_languages` | Supported languages and extensions, each language's default ruleset, and its advisories. |

Served languages: C, C++, Objective-C/C++, Zig, Ada, Odin, Rust, Go, D, Java,
C#, Kotlin, Swift, JavaScript, TypeScript, Python.

Antigravity lazy-loads MCP tools by default. It caches each tool's schema under
its MCP data directory (`~/.gemini/antigravity/mcp/<server>/` in the App and IDE,
`~/.gemini/antigravity-cli/mcp/<server>/` in the CLI) and invokes tools through
its MCP bridge. This package does not force eager loading: set
`"tools": {"<tool>": {"eager": true}}` in the server entry if a specific tool is
called on every turn. The exact input schema of each tool is whatever the
installed server advertises in `tools/list`. The rule tells the agent to read it
rather than assume parameter names.

## Advisories

`list_languages` returns for each language advisories, and the rule requires the
agent to read them before quoting a finding as a defect. The shipped families
(per `docs/evidence/tigerbeetle-restructure-plan.md`, section B):

| Language family | Advisory |
| --- | --- |
| C, C++, Objective-C/C++, Zig, Ada, Odin | Manual memory, no bounds checking. Allocation and lifetime rules apply in full. |
| Java, Go, D, C#, Kotlin, Swift, JavaScript, TypeScript, Python | Garbage collected or reference counted. The static-allocation rule is exempt, and manual-memory rulesets may not describe the language. Java is the example the plan names: allocation-lifetime and free-after-init rules may not apply. |
| Rust | Ownership and borrow checking, `unsafe` blocks. Raw-pointer and manual-free findings need review. |
| Python, Ada | No C preprocessor, so preprocessing and macro rules are not applicable. Python's indentation blocks mean only its loop rule applies. |
| Python, JavaScript, TypeScript | Dynamic typing. Type-strictness findings need the surrounding code. |

An advisory is reported, never silently applied: the finding still appears, and
the answer must carry the caveat. Findings are review candidates, not proof of
conformance.

## Validation

```sh
/usr/bin/zig fmt --check integrations/antigravity/validate.zig
/usr/bin/zig run integrations/antigravity/validate.zig
```

`validate.zig` asserts:

- Every JSON file (`mcp_config.json`, `plugin/mcp_config.json`,
  `plugin/.antigravity-plugin/plugin.json`) parses and is a JSON object.
- Each `mcp_config.json` declares exactly one server, named `zibra`, whose
  `command` is `zibra`, whose `args` contain `mcp`, and which declares no
  `serverUrl`/`url`/`httpUrl` (stdio only).
- The plugin manifest has `$schema` equal to the published v1 URL, `name`
  `zibra` in lowercase kebab-case, non-empty `displayName`, `description`,
  `version` and `license`, an author name, one to three non-empty
  `suggestedPrompts`, and no key outside the schema (which forbids additional
  properties).
- Both rule copies are non-empty, start with YAML front matter, declare one of
  the four documented `trigger` values, carry a `description`, and are
  byte-identical.
- Every file in the package is JSON or Markdown (plus `validate.zig`), none starts
  with `#!`, and none sits under `scripts/`, `hooks/` or is named `hooks.json`.

The test resolves the package from `integrations/antigravity` (repository root)
or from the current directory (run inside the package), and exits non-zero
printing each failure.

Not run here: `agy plugin validate`, because the Antigravity CLI is not
installed in this environment. Its "Note" about a missing `logo` is expected,
since this package ships no image file.

## Official sources

Checked 2026-11-26/27. These are the facts this package encodes, by URL.

| URL | Facts taken from it |
| --- | --- |
| <https://antigravity. Google/docs/mcp/> | `mcp_config.json` root object is `{"mcpServers": {<name>: ...}}`. A local server uses `command` + `args`. Alternate remote transport is `serverUrl` (`url` also accepted). Optional `env`, `cwd`, `disabled`, `enabledTools`, `disabledTools`, `tools.<name>.eager`, `timeoutSeconds`. A plugin's config is `<plugin-root>/mcp_config.json`. Tools are lazily loaded by default, schemas cached for each server, eager tools registered as `mcp_<serverName>_<toolName>`. Unconfigured MCP tools run in Ask mode with `mcp(server/tool)` policies. |
| <https://antigravity. Google/docs/mcp/> (CLI tab, as returned by the site search) and <https://antigravity. Google/docs/cli/gcli-migration/> | Global config `~/.gemini/config/mcp_config.json`, workspace config `.agents/mcp_config.json`. Legacy Gemini config used `~/.gemini/settings.json`. |
| <https://antigravity. Google/docs/plugins/> | A plugin bundles skills, MCP servers, custom agents, rules and hooks. Manual install into `.agents/plugins/` (workspace) or `~/.gemini/config/plugins/` (global). Manifest is `plugin.json` or `.antigravity-plugin/plugin.json`. Bundled MCP servers are namespaced `<plugin-name>_<server-name>`. Installed plugins live read-only at `~/.gemini/config/plugins/<plugin-name>`. |
| <https://antigravity. Google/docs/build-plugins/> | Full v1 manifest schema: required `name` (`^[a-z0-9]+(-[a-z0-9]+)*$`), `additionalProperties: false`, `$schema` URL, `suggestedPrompts` at most 3, optional `author`/`license`/`keywords`/`logo`. Directory layout with `mcp_config.json`, `rules/AGENTS.md` or `rules/<rule-name>.md`, `skills/<name>/SKILL.md`, `hooks.json`. Rule front matter `trigger`/`description`/`globs` with comma-separated globs.`agy plugin validate`, `agy plugin install`, `agy plugin list`.`${PLUGIN_ROOT}`/`${PLUGIN_DATA}`. |
| <https://antigravity. Google/docs/customization-discovery/> | Workspace scope is `.agents/` plus `AGENTS.md`/`GEMINI.md`. Personal scope is `~/.gemini/config/`. Both use the same layout, with MCP servers at `mcp_config.json` and rules at `rules/*.md`. Scan is one level deep. Each plugin has `plugin.json` in its folder or its `.antigravity-plugin/` (or `.gemini-plugin/`) subfolder. |
| <https://antigravity. Google/docs/rules/> | Workspace rules: `AGENTS.md`, `GEMINI.md`, `.agents/rules/*.md`. Global: `~/.gemini/config/rules/*.md` and the global `AGENTS.md`/`GEMINI.md` files. Every `rules/*.md` needs front matter with `trigger` (`always_on`, `model_decision`, `glob`, `manual`), `description` required for `model_decision`, `globs` required for `glob`. A rule without valid front matter is discarded. 24,000-byte for each file limit and a 20,000-token aggregate budget.`model_decision` injects only path and description up front. |

Third-party, not authoritative: a Google AI Developers Forum answer and a blog
post describe the legacy global path `~/.gemini/antigravity/mcp_config.json` and
say the current path is `~/.gemini/config/mcp_config.json`. This package uses
the documented current path. If an older build only reads the legacy file, use
the App's **Copy Config File Path** as the truth.

## Inferences and open questions

Everything not stated by the URLs above is listed here rather than guessed
silently:

1. **Folder name vs manifest name.** The plugin folder is `plugin/` while the
   manifest `name` is `zibra`. The docs say `name` defaults to the folder name
   when absent and is required by `agy plugin validate --strict`. They do not say
   a present `name` must match its folder. `agy plugin install` was not available
   to test this.
2. **Tool names with a plugin server.** The docs state plugin servers are
   namespaced `<plugin-name>_<server-name>` and that eager tools are registered
   as `mcp_<serverName>_<toolName>`. That the two combine into
   `mcp_zibra_zibra_<tool>` is inferred, not shown in the docs.
3. **Workspace config in the App.** The CLI and IDE docs name
   `.agents/mcp_config.json` explicitly. The customization-discovery table puts
   `mcp_config.json` in the `.agents/` layout that all surfaces read. Reading a
   workspace config in the App is therefore expected but not shown in the App's
   own section.
4. **Rule duplication.** A plugin loads rules only from `<plugin-root>/rules/`,
   and a workspace or global rule must sit in `.agents/rules/` or
   `~/.gemini/config/rules/`. One file cannot be in both places without a copy,
   so the package ships two identical copies and `validate.zig` enforces equality.
5. **Trigger choice.** `model_decision` is a judgment: the rule is long enough
   that injecting it into every turn would spend the 20,000-token rules budget,
   and its `description` is written for the model's trigger decision. Change both
   copies together if you prefer `always_on`.
6. **No `logo`.** The Marketplace requires a square logo, but this package ships
   no images (JSON and Markdown only), so local installs show the generic icon
   and a Note from `agy plugin validate`.
7. **No `homepage`/`repository`.** The repository has no public URL in this tree.   inventing one would be worse than omitting the optional fields.
8. **Language registry.** `src/lang/registry.zig`, which the restructure plan
   names as the single source for languages and advisories, does not exist in
   this tree yet. The language list here comes from `integrations/README.md` and
   the for each language fixture set. The advisory families come from section B of
   `docs/evidence/tigerbeetle-restructure-plan.md`. If the registry lands with
   different names or advisories, update `rules/zibra.md` (both copies) and this
   section.
