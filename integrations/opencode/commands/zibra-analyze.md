---
description: Analyze code with Zibra — structural queries, symbols, call graphs and diagnostics. Use when asked to find a construct, list declarations, trace callers or callees, or check whether a file analyzes cleanly.
agent: zibra-reviewer
---

Analyze this target with Zibra: $ARGUMENTS

1. If the target is empty, ask which file or directory to analyze. Do not
   analyze the whole tree as a substitute.
2. Call `list_languages` first and note any advisory for the language at hand.
3. Choose the tool by intent: `query` for structural searches (`symbols` first if
   you do not know the exact function name), `call_graph` for callers and
   callees, `diagnostics` to tell a failed analysis from an empty one, `analyze`
   for a plain per-file run with rule findings.
4. Report exact file, line, column and rule identifiers, grouped by rule, and
   state which files and which tools produced the answer. Say "no match" when
   that is what the tool returned. Treat results as review candidates, not as
   proof of a defect.
