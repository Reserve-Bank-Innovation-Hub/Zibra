---
description: Analyze code with Zibra's MCP server - locate constructs, run pattern queries, list symbols, build call graphs and read diagnostics
argument-hint: [TARGET=<path or directory>] [FOCUS="<what to look for>"] [RULES="<ruleset names>"]
---

Analyze code with the Zibra MCP server (the `zibra` server declared in Codex
configuration). Arguments: $ARGUMENTS

Read `TARGET=`, `FOCUS=` and `RULES=` pairs from those arguments when present;
anything left over is the target path. If no target is given, ask for one
instead of choosing files yourself.

1. Run `/mcp` (or `/mcp verbose`) to confirm the `zibra` server is connected,
   and call `list_languages` first. Note the advisory for the language at hand
   and name it in the answer when a finding depends on it.
2. Choose the tool for the intent:
   - `query` for a structural search ("every call to X", "every definition of
     this shape"), not a text search;
   - `symbols` for what a file defines, when the exact name is not known yet;
   - `call_graph` for callers/callees, once you have the name;
   - `diagnostics` to separate a failed analysis from an empty one;
   - `analyze` for a straight per-file run with an optional language override
     or ruleset selection (`RULES=`).
3. Use the parameter names the server advertises in `tools/list`. Do not
   invent tool or parameter names, and do not substitute `grep`/`rg` output for
   a Zibra result.
4. Report exact file, line, column and rule identifiers, grouped by rule, with
   counts and the first location per group. Say which files, which tools and
   which ruleset produced the answer. An empty result is "no match" for those
   paths, not proof that the construct is absent from the project.
