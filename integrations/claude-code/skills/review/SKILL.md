---
name: review
description: Request a Zibra review of a specific file set and interpret the findings by severity, including the Tiger Style ruleset. Use after changing code, before reporting that work is done, or when asked whether a file or directory is safe.
---

# Reviewing a file set with Zibra

Call the `review` tool with an explicit list of paths. Zibra reviews exactly the
files you name — there is no automatic repository crawl — so the review set is
part of the claim you make afterwards.

## Requesting a review

1. Build the list deliberately: the files you changed, plus files whose
   interfaces you changed (header, type, signature, enum), plus the tests that
   exercise them. Do not pass a whole tree "to be safe"; it buries the findings
   you actually caused.
2. Call `review` with those paths. If the tool accepts a mode, `agentic` returns
   every detected finding in the reviewed files, `human` returns a prioritized
   batch of at most ten and keeps that batch fixed until it is resolved.
3. If the review reports an analysis failure for a path, that file was **not**
   reviewed. Fix or exclude it explicitly and say which files were excluded.

## Severity, in priority order

Zibra review findings are ordered by review priority, not by compiler error
level. The order is stable:

1. **Memory allocation and unsafe memory operations** — the highest priority.
   Allocation after initialization, unbounded allocation, and unsafe string or
   buffer operations. On manual-memory languages (C, C++, Objective-C/C++, Zig,
   Ada, Odin) these apply in full.
2. **Assertions** — missing preconditions/postconditions, weak invariants.
3. **Loop bounds** — unbounded loops and iteration without a stated exhaustion
   behavior.
4. **Explicitness and the rest** — architecture-sized integers, implicit
   conversions, empty call options, function length, naming.

Ties break by file, line and rule identifier, so the same input yields the same
order.

Treat priority 1 as "do not sign off until examined". Treat priority 4 as
"review and decide": an explicit widening conversion may be deliberate.

## Severity is not a verdict

A finding is a **candidate**. It says a pattern the rules recognize occurs here.
Before reporting it as a defect:

- Read the surrounding code. Distinguish a real violation from an intended use
  (for example, a fixed-capacity pool allocated at startup will still match an
  allocation rule).
- Check the language advisory returned by `list_languages`. Garbage-collected
  languages (Java, Go, C#, Kotlin, Swift, JavaScript, TypeScript, Python, D)
  are exempt from the static-allocation rule, and rules that assume manual
  lifetimes may not apply. Report the finding and the caveat together; do not
  silently drop it.
- Do not claim a file is clean because the review was empty. Say "Zibra
  reported no findings for these files", name the files, and note the rules
  that were applied.

## Using a review result in an answer

- Group findings by rule, then by file; give counts and the first location of
  each group.
- Quote `code`, `line`, `column` and the rule identifier exactly.
- Order your answer by Zibra's priority, not alphabetically.
- State the file set and the mode, e.g. "reviewed 4 files (agentic mode)".

## Tiger Style

To review against Tiger Style specifically, use the `tiger-style` skill. It
explains where the `reference/rules/tiger/` rulesets live, how to select the one
matching the language, and why its findings are review candidates rather than
proof of conformance. A general `review` is not a Tiger Style conformance check;
say which one you ran.
