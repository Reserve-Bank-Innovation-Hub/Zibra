---
description: Review a file set with Zibra and report findings by priority, optionally against Tiger Style
argument-hint: [FILES="<paths>"] [MODE=<agentic|human>] [TIGER=yes]
---

Review code with the Zibra MCP server (the `zibra` server declared in Codex
configuration). Arguments: $ARGUMENTS

Read `FILES=`, `MODE=` and `TIGER=` pairs from those arguments when present.
If no files are given, use the files changed in the working tree (`git diff
--name-only` plus untracked files), and add the interfaces those files change
and the tests that exercise them.

1. Confirm the `zibra` server is connected (`/mcp`), then call
   `list_languages` and read the advisories for the languages in the set.
2. Call `review` with an explicit path list: the changed files, the headers or
   type definitions whose interfaces they change, and their tests. Do not pass
   a whole tree "to be safe"; it buries the findings you caused. Pass `MODE=`
   only if the server's schema accepts a mode (`agentic` returns every finding,
   `human` returns a prioritized batch).
3. If `TIGER=yes`, follow the `zibra-tiger-style` skill and select the Tiger
   Style ruleset matching each language instead of the default rules.
4. If the review reports an analysis failure for a path, that file was not
   reviewed. Fix or exclude it explicitly and name the excluded files.
5. Report in Zibra's priority order: memory allocation and unsafe memory
   operations, then assertions, then loop bounds, then explicitness and the
   rest. Group by rule, then by file; quote file, line, column and rule
   identifier exactly.
6. Report each finding with the language advisory that qualifies it (for
   example Java being garbage collected), and do not silently drop either.
   Findings are review candidates, not proof of conformance; say which files
   and which mode or ruleset were reviewed.
