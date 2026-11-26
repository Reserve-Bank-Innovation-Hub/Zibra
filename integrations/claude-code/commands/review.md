---
name: review
description: Review a file set with Zibra and report findings by severity, optionally against Tiger Style. Use after code changes or when asked whether files are safe.
---

Review the named files with the Zibra MCP server.

Files: $ARGUMENTS

1. Load the `zibra:review` skill and follow it. If the user asked for Tiger
   Style, load `zibra:tiger-style` instead of, or in addition to, it.
2. Call `review` with an explicit path list: the changed files, the interfaces
   they touch, and their tests. Do not fall back to a whole-tree crawl.
3. Report by Zibra's priority (memory and unsafe operations, assertions, loop
   bounds, then explicitness), grouping by rule and quoting exact locations.
4. Say which files and which mode were reviewed, and that findings are review
   candidates rather than proof of conformance.
