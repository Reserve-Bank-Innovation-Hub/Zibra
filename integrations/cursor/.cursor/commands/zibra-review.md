---
name: zibra-review
description: Review a named file set with Zibra and report findings by priority, optionally against Tiger Style. Use after code changes or when asked whether files are safe.
---

# Review with Zibra

Review an explicit file set with the `zibra` MCP server. The review set is the
files the user named after the command, the files attached to this chat, or the
files changed in this task. If none of those define a set, ask for one; do not
fall back to a whole-tree crawl.

1. Build the list deliberately: the files you changed, the files whose
   interfaces changed (header, type, signature, enum), and the tests that
   exercise them.
2. Call `list_languages` and read the advisory for each language in the set.
3. Call `review` with those paths. If the user asked for Tiger Style, select
   the matching ruleset from `reference/rules/tiger/` (see the
   `zibra-tiger-style` rule). Read the tool schema for the exact `rules` key.
4. If a path fails analysis, it was **not** reviewed. Fix or exclude it
   explicitly and name the excluded files.
5. Report by Zibra's priority — memory and unsafe operations, assertions, loop
   bounds, then explicitness — grouped by rule and file, quoting exact `file`,
   `line`, `column` and rule identifier.
6. State the file set and the mode, for example "reviewed 4 files (agentic
   mode)". Say "Zibra reported no findings for these files" rather than calling
   them clean, and say that findings are review candidates, not proof of
   conformance.

This command only reads through MCP. Apply fixes only if the user asked for
them, and re-run the same review afterwards.
