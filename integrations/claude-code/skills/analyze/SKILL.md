---
name: analyze
description: Use Zibra's analysis tools to locate code, run pattern queries, list symbols, build call graphs and read diagnostics. Use when exploring an unfamiliar codebase, finding every use of a construct, tracing callers or callees, or checking whether a file parses/analyzes cleanly.
---

# Analyzing code with Zibra

Zibra is a multi-language analyzer (Cobra-derived engine) exposed to Claude Code
as the MCP server `zibra`, declared in this plugin's `.mcp.json` and started as
`zibra mcp` over stdio. Every answer comes from that one server: this plugin
holds configuration and prompts only, so the installed `zibra` binary must be the
same version you want results from.

## Before the first analysis: `list_languages`

Call `list_languages` first in a session. It returns the supported languages,
their file extensions, the ruleset each language selects by default, and any
**advisories** attached to the language.

Advisories are caveats the analyzer reports but never silently applies. For
example, Java is garbage collected, so allocation-lifetime and
free-after-init rules may not apply, and rulesets that encode manual-memory
assumptions should be treated with care for Java. Read the advisory before you
quote a finding as a defect, and say so in your answer when a finding depends on
a caveat. Do not switch languages or suppress results because of an advisory;
report the finding together with the caveat.

## Which tool for which intent

| Intent | Tool | Notes |
|---|---|---|
| Which languages and extensions are covered, any advisories | `list_languages` | Do this first; never guess support. |
| Parse/analyze a file and get its rule findings without a review batch | `analyze` | Pass the path; pass a language only to override extension detection; pass `rules` to select rulesets. |
| Find code by structural pattern (not regex over text) | `query` | Pass a Cobra pattern expression and the paths to search. |
| List declarations, functions, types, members | `symbols` | Per file (or a directory tree, if the server's schema allows it). |
| Who calls whom, from a root file or symbol | `call_graph` | Omit the root for the whole supplied file set when supported. |
| Compiler-style diagnostics for one file (errors, warnings with positions) | `diagnostics` | Use to separate "file does not analyze" from "rules found nothing". |
| Review a file set and grade the findings | `review` | See the `review` skill; severity and batching differ from raw `analyze`. |

The server publishes the authoritative input schema for each tool. Read it from
`tools/list` output (or let the first call's validation error tell you) instead
of assuming parameter names; the intents above are stable, the exact keys are
whatever the installed server advertises.

## Pattern queries

`query` matches token structure, not text, so it keeps working through
reformatting, comments and macro spelling that a text search gets wrong.

- Start from the well-known shape of the construct: a function definition,
  a call, a declarator, a loop head, a declaration.
- Ask for the narrowest pattern that answers the question, then widen once if
  the result is empty. An empty result is a real answer — say "no match" rather
  than falling back to `grep` and presenting that as a Zibra result.
- Query results are candidates: the pattern says "this shape occurs here", not
  "this is a bug". Read the surrounding code before reporting.

Example intents you can express with `query`:

- every call to a function name across a tree;
- every function definition longer than the project's limit (the Tiger Style
  rulesets already do this — prefer them for that question);
- every use of a macro, type or enum value;
- declaration/definition pairs for a symbol.

## Symbols and call graphs

`symbols` answers "what is defined here"; `call_graph` answers "what reaches this
code". Use `symbols` before `call_graph` when you do not yet know the exact
function name — feed the returned name back into the graph query. Treat a
missing edge as "not found by the analyzer", not as proof that no call exists:
dynamic dispatch, function pointers, macros and generated code can hide calls.
State the limit when you rely on a graph for a safety claim.

## Reading results

- Findings carry a file, a line/column range, a rule identifier and a category.
  Report those verbatim; do not re-derive line numbers.
- Keep the result set you were given. Do not summarize 200 findings into
  "various issues" — group by rule and file, and show the first few of each
  group with counts.
- If a tool call fails (bad pattern, unknown language, file outside the
  workspace, unsupported file type), report the error text and adjust one thing
  at a time. A failed analysis is not an empty result.
- Never present Zibra output for a language not listed by `list_languages`, and
  never claim a review covered files you did not pass to the tool.
