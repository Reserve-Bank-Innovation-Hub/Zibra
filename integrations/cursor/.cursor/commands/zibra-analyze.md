---
name: zibra-analyze
description: Analyze code with Zibra — structural pattern queries, symbols, call graphs and diagnostics. Use when asked to analyze, search structurally, or trace calls in a file or directory.
---

# Analyze with Zibra

Analyze the code named in this request with the `zibra` MCP server. The targets
are the files or directories the user named after the command, or the files
attached to this chat. If neither names a target, ask which files to analyze;
do not guess or crawl the whole repository.

1. Call `list_languages` first. Confirm the language is listed and note its
   advisory, then keep the caveat in view while reading results.
2. Read the tool schemas from `tools/list`; do not assume parameter names.
3. Pick the tool for the intent:
   - `query` for a structural pattern ("every call to X", "every loop head");
   - `symbols` for declarations, functions, types and members;
   - `call_graph` for callers and callees;
   - `diagnostics` to tell a failed analysis from an empty one;
   - `analyze` for a plain per-file run with an optional language or ruleset
     override.
4. If a result is empty, say "no match" for the tool that ran. Do not replace
   the empty result with a `grep` presented as Zibra output.
5. Report exact file, line, column and rule identifiers, grouped by rule and
   file, and state which files and which tools produced the answer. Treat
   findings as candidates: read the code before calling one a defect.

This command only reads through MCP. It does not modify files.
