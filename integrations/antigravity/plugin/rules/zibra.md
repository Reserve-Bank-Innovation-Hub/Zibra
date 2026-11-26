---
trigger: model_decision
description: "Use when analyzing, searching structurally, tracing callers or callees, or reviewing code in a Zibra-supported language (C, C++, Objective-C/C++, Zig, Ada, Odin, Rust, Go, D, Java, C#, Kotlin, Swift, JavaScript, TypeScript, Python): which Zibra MCP tool to call, how to read its findings, and which per-language advisory applies."
---

# Zibra

Zibra is a local multi-language analyzer reachable through the MCP server named
`zibra`, which runs `zibra mcp` over stdio. Antigravity owns the process; the
configuration only names the command. Every result comes from that server, so
its version is the version of the analysis.

## When to reach for Zibra

- The user asks to **analyze**, **inspect**, or **explain** code in a supported
  language and wants rule findings rather than a reading of the file.
- The user asks to **find** a construct ("every call to `open`", "every function
  over 70 lines", "every place this macro is used") — `query` matches token
  structure, so it survives reformatting that defeats text search.
- The user asks **who calls this** or **what does this call** — `call_graph`.
- The user asks what is **defined** in a file or module — `symbols`.
- A file is reported as not analyzing, or a review came back empty and you need
  to know whether that means "no findings" or "analysis failed" — `diagnostics`.
- The user asks for a **review** or whether changed code is safe — `review`.
- The user asks about **Tiger Style** — `review` with the Tiger Style ruleset
  selected, reported as review candidates, never as proof of conformance.

Do not use Zibra for languages outside the list `list_languages` returns, and do
not present `grep`, a compiler, or a reading of the code as a Zibra result.

## Before the first analysis: `list_languages`

Call `list_languages` once per session. It returns the supported languages,
their extensions, the ruleset each language selects by default, and any
**advisories** attached to the language.

Advisories are caveats that are reported, never silently applied. Read the
advisory for the language at hand before you quote a finding as a defect:

| Advisory family | Consequence |
| --- | --- |
| Manual memory (C, C++, Objective-C/C++, Zig, Ada, Odin) | Allocation, lifetime and free-after-init rules apply in full. |
| Garbage collected or reference counted (Java, Go, D, C#, Kotlin, Swift, JavaScript, TypeScript, Python) | The static-allocation rule is exempt, and manual-memory rulesets may not describe the language. Java is the canonical example: do not run a manual-memory Tiger Style variant against it. |
| Ownership and `unsafe` (Rust) | Borrow checking and `unsafe` blocks change what a raw-pointer or manual-free finding means; review it rather than reporting it as a defect. |
| No C preprocessor (Python, Ada) | Preprocessor and macro rules are not applicable. Python has indentation blocks instead of a closing brace, so only its loop rule applies. |
| Dynamic typing (Python, JavaScript, TypeScript) | Type-strictness rules differ; a type finding needs the surrounding code. |

Report the finding together with the caveat. Do not suppress a finding because
an advisory exists, and do not use an advisory to excuse one.

## The seven tools

| Intent | Tool | Notes |
| --- | --- | --- |
| Which languages, extensions, default rulesets, advisories | `list_languages` | First call of a session. |
| Rule findings for one file or path, outside review batching | `analyze` | Pass a language only to override extension detection; pass rulesets to change the rules applied. |
| Find code by structural pattern | `query` | A pattern expression over supplied paths, not a regular expression over text. |
| Declarations, functions, types, members | `symbols` | Use before `call_graph` when the exact symbol name is unknown. |
| Callers and callees | `call_graph` | Optional root; otherwise the supplied file set. |
| Compiler-style diagnostics for one file | `diagnostics` | Separates "does not analyze" from "no findings". |
| Prioritized findings over an explicit file set | `review` | No automatic repository crawl; the files you pass are the review set. |

Antigravity lazy-loads MCP tools by default: the tool schemas sit under its MCP
cache directory and are invoked through its MCP tool bridge. Read the schema the
server advertises (`tools/list`, or the schema file Antigravity cached) before
the first call of a session; tool names and intents are stable, parameter keys
are whatever the installed server publishes.

## How to read results

- Findings carry a file, a line/column range, a rule identifier and a category.
  Quote them exactly; do not re-derive positions.
- Group by rule, then by file, with counts and the first location of each group.
  Never compress many findings into "various issues".
- Review priority is ordered: memory and unsafe memory operations, then
  assertions, then loop bounds, then explicitness and the rest. Ties break by
  file, line and rule identifier, so the same input yields the same order.
- A finding is a **candidate**: the rules recognized a shape. Read the
  surrounding code before calling it a defect — a startup-time fixed-capacity
  pool still matches an allocation rule.
- An empty result is an answer: say "Zibra reported no findings for these
  files", name the files and the ruleset. Do not claim the files are clean.
- A failed call (bad pattern, unknown language, file outside the workspace,
  unsupported extension) is **not** an empty result. Report the error text and
  change one thing at a time.
- Name the tools, ruleset and exact file list behind any conclusion. Never claim
  a review covered files you did not pass.

Call graphs are static: dynamic dispatch, function pointers, macros and
generated code can hide edges, so a missing edge means "not found by the
analyzer", not "not called".

## Known engine limits

Rust lifetimes and Ada attribute ticks can hide a function head on that line;
Zig `\\` multiline strings are read as code and quoted Zig function names are not
checked; Python has no closing token, so only its loop rule applies. Mention the
limit when a conclusion depends on the affected construct.
