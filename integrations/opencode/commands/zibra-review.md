---
description: Review a file set with Zibra and report findings by severity, optionally against the Tiger Style rulesets. Use after code changes or when asked whether files are safe.
agent: zibra-reviewer
---

Review these files with Zibra: $ARGUMENTS

1. If the file list is empty, ask for it. Never fall back to a whole-tree crawl;
   the reviewed set is part of what the answer claims.
2. Call `list_languages`, then `review` with an explicit path list: the changed
   files, the interfaces they touch, and their tests. Pass `agentic` mode when
   every detected finding is wanted; `human` mode returns a prioritized batch of
   at most ten.
3. If a path fails analysis, that file was not reviewed. Fix or exclude it
   explicitly and say which files were excluded.
4. Report by Zibra's priority — memory allocation and unsafe memory operations,
   assertions, loop bounds, then explicitness — grouping by rule and quoting
   exact locations. Say which files and which mode were reviewed, and that the
   findings are review candidates, not proof of conformance.

If the user asked for Tiger Style, follow the `zibra-tiger-style` skill in
addition to this command.
