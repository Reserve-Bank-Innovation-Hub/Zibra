---
name: analyze
description: Analyze code with Zibra (locate constructs, run pattern queries, list symbols, build call graphs, read diagnostics). Use when the user asks to analyze, search structurally, or trace calls in a file or directory.
---

Analyze the code the user names with the Zibra MCP server.

Target: $ARGUMENTS

1. Load the `zibra:analyze` skill and follow it.
2. Call `list_languages` first and note any advisory for the language at hand.
3. Choose the tool for the intent: `query` for structural searches, `symbols`
   for declarations, `call_graph` for callers/callees, `diagnostics` to tell a
   failed analysis from an empty one, `analyze` for a plain per-file run.
4. Report exact file, line, column and rule identifiers, grouped by rule, and
   state which files and which tools produced the answer.
