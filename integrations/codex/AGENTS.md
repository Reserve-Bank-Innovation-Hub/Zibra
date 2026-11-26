# Zibra code analysis

This project uses Zibra, a multi-language analyzer, through the `zibra` MCP
server. The server is declared in `~/.codex/config.toml` or in a trusted
project's `.codex/config.toml` as `[mcp_servers.zibra]` with
`command = "zibra"` and `args = ["mcp"]`. Everything below is guidance for using
that local process; it contains no analysis logic of its own.

Confirm the server before you rely on it. Run `/mcp` (or `/mcp verbose`) to see
whether `zibra` is connected and which tools it exposes. Call the tool names
`/mcp` shows for this server, and read each tool's input schema from the server
rather than assuming parameter names. If Zibra is absent or a call fails
because the server did not start, say so and stop. Do not fall back to `grep`/`rg` and present the output
as a Zibra result, and do not guess what Zibra would have answered.

## When to reach for Zibra

- A structural question: every call to a function, every definition of a shape,
  declaration and definition pairs. This is token structure, not a text search,
  so it survives reformatting, comments and macro spelling that text search
  gets wrong.
- Unfamiliar code: list what a file defines before reasoning about it, then
  trace calls from a known name.
- Before reporting work as done: review the files you changed, the interfaces
  they touch, and the tests that exercise them.
- A file that "does not compile": ask for diagnostics to separate "this file
  does not analyze" from "this file analyzed and had no findings".
- The user asks for Tiger Style, or you changed Zibra implementation code:
  follow the `zibra-tiger-style` skill (`$zibra-tiger-style`, or `/skills`).

## Tools

Start with `list_languages`. It returns the supported languages and
extensions, the ruleset each language selects by default, and the advisories
attached to the language. Prefer it over guessing support from a file suffix.

| Tool | Answers |
| --- | --- |
| `list_languages` | Supported languages and extensions, per-language default ruleset, advisories. |
| `analyze` | Analyze one file (or path), with an optional language override and ruleset selection; raw findings, no review batching. |
| `query` | A structural token-pattern query over supplied paths: "find this shape". |
| `symbols` | Declarations, functions, types and members defined in a file. |
| `call_graph` | Callers and callees over the supplied file set, optionally from a root. |
| `diagnostics` | Compiler-style diagnostics with positions, for one file. |
| `review` | Review an explicit file set and return prioritized findings, optionally with the Tiger Style ruleset. |

These seven tools are the whole server surface. Do not invent tools, and do
not call a different server's tool for a Zibra question.

## Reading results

- Quote the file, line, column and rule identifier exactly as returned. Do not
  re-derive line numbers or rename rules.
- Keep the result set. Group findings by rule, then by file; give counts and the
  first location of each group instead of collapsing many findings into
  "various issues".
- `review` orders findings by priority: memory allocation and unsafe memory
  operations first, then assertions, then loop bounds, then explicitness and
  the rest. Report in that order, not alphabetically.
- An empty result is an answer: say "no match" or "no findings for these
  files", name the files, and note the rules and language used. An empty review
  is not proof that the code is clean.
- A failed analysis is not an empty one. If a call errors (bad pattern, unknown
  language, path outside the workspace, unsupported file type), report the error
  text and change one thing at a time.
- Never claim coverage you did not request: Zibra analyzes exactly the paths you
  pass, and only languages `list_languages` reports.

## Per-language advisories

`list_languages` returns an advisory for languages with a caveat. Advisories are
reported, never silently applied: a finding still comes back, and the advisory
says how far it can be trusted. Report the finding together with the caveat
instead of dropping either.

- **Java** is garbage collected. Allocation-lifetime and free-after-init rules
  may not apply; say so before calling an allocation finding a defect.
- **Python** is dynamically typed and has no C preprocessor. C preprocessing
  and macro rules are not applicable; the loop rules are the ones that carry
  weight.
- **Rust** is ownership- and borrow-checked, and `unsafe` blocks are explicit.
  Raw-pointer and manual-free rules need review against what the `unsafe` block
  actually promises.
- **C and C++** manage memory manually with no bounds checking, so allocation,
  lifetime and buffer rules apply in full.
- Treat any other advisory the same way: quote it next to the finding it
  qualifies.

## Tiger Style

Tiger Style findings are review candidates, not proof of conformance. A pattern
recognizes a shape and names a concern; it cannot see intent, and large parts of
Tiger Style are not patternable (whether an assertion is meaningful, whether
work per iteration is bounded in practice, whether an error path is handled).
Write "Zibra's Tiger Style rules found N candidates in these files", never
"fully Tiger Style compliant" or "conforms to Tiger Style". The
`zibra-tiger-style` skill covers where the rulesets live and how to select the
one matching the language.

## In an answer

State which files you passed, which tools produced the result, and which mode or
ruleset was used. If you relied on a caveat, say which one. If you did not run
Zibra, do not imply that you did.
