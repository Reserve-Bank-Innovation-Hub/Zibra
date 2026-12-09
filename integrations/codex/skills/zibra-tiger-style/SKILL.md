---
name: zibra-tiger-style
description: Run the Tiger Style rulesets through the Zibra MCP server against changed files and report the findings as review candidates. Use when the user asks for Tiger Style compliance, conformance or review, or when changing Zibra implementation code, which TIGER_STYLE.md requires.
---

# Tiger Style review with Zibra

`TIGER_STYLE.md` at the repository root is the authority for the ruleset
itself; the upstream TigerBeetle specification it links to outranks both. This
skill covers only how to run the Zibra rulesets through the `zibra` MCP server
and how to report what they say.

## Where the rulesets are

The dedicated Tiger Style tree is language-split so that a ruleset does not
enforce a caveat that does not apply:

```
reference/rules/tiger/
  tiger_style.zibra          language-neutral patterns
  tiger_style_c.zibra        C specifics: allocation, preprocessor
  tiger_style_cpp.zibra      C++ specifics: new/delete, smart pointers, containers
  tiger_style_java.zibra     GC-aware variant
  tiger_style_python.zibra   no-preprocessor variant
  tiger_style_rust.zibra     ownership/unsafe variant
```

This tree keeps the single C/C++ script at
`reference/rules/main/tiger_style.zibra` beside the variants. Check which layout
you are in before running:

```sh
ls reference/rules/tiger/ 2>/dev/null || ls reference/rules/main/
```

Say which path you used. Installed distributions place the rule library under
the prefix's `share/zibra/`; use the path that exists.

Select the variant that matches the language of the files, plus the neutral
`tiger_style.zibra`. A language descriptor names its own Tiger Style ruleset, so
prefer asking Zibra to resolve it over hard-coding a filename.

## Running it

Preferred: through the Zibra MCP server, so the results have the same shape as
any other review.

1. Confirm the server is connected (`/mcp`, or `/mcp verbose`) and call
   `list_languages`. Read the advisory: a garbage-collected language such as
   Java needs the GC-aware variant, not the manual-memory one; Python has no
   preprocessor, so C preprocessing rules do not apply; Rust needs the
   ownership/unsafe variant.
2. Call `review` with the changed files, the interfaces they touch and their
   tests, with the Tiger Style ruleset selected through the tool's `rules`
   argument, using the key names the server advertises in `tools/list`.
   `analyze` is the per-file alternative when you want raw findings for one
   path.
3. Report per the review rules in `AGENTS.md`: grouped by rule, exact
   file/line/column and rule identifier, ordered by Zibra's priority (memory and
   unsafe operations, assertions, loop bounds, then explicitness).

Equivalent CLI form, for reproducing a result without the MCP server (confirm
the flags with `zibra --help`; `-n` disables preprocessing for pattern scripts,
matching how the ruleset was written):

```sh
zibra -n -f reference/rules/main/tiger_style.zibra file.c
```

If the rule library needs a base path, set `C_BASE` as the distribution README
describes. Run the same invocation on the same inputs when you want to compare
against someone else's result.

## "Review candidate, not proof of conformance"

Each pattern recognizes a *shape* in the token stream and names the concern it
suggests. That is all it does. Therefore:

- **A finding is a candidate.** It marks code where a human must look — for
  example "this function body exceeds 70 lines", "this loop has no visible
  bound", "there is an allocation here". It does not establish that the code
  violates Tiger Style, and it cannot see intent.
- **No finding is not conformance.** Large parts of Tiger Style are not
  patternable: whether an assertion is *meaningful*, whether work per iteration
  is *bounded in practice*, whether an error path is *handled*, whether a helper
  is small for the right reason, whether memory and CPU costs were planned. A
  clean run says only "these patterns did not match".
- **Never write "fully Tiger Style compliant"** or "conforms to Tiger Style" on
  the strength of a ruleset run, a sample of files, or formatting checks. Write
  "Zibra's Tiger Style rules found N candidates in these files".
- **Know the analyzer's limits.** The engine's token maps misread some Rust
  lifetimes, and Python has no closing brace, so only its loop rule applies.
  Mention a limit when your conclusion depends on the affected construct
  instead of silently trusting the count.
- **Report what you scanned.** Name the ruleset file, the variant used, the
  exact file list, and whether any file failed analysis. An analysis failure is
  an unexamined file, not a pass.

Fixing candidates is separate work. Make the smallest change that resolves the
concern without changing observable behavior, and re-run the same ruleset on the
same files to show the candidate is gone.
