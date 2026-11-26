---
name: zibra-languages
description: Pick the language for a Zibra run, map file extensions to languages, and read the per-language advisories (Java GC, Python and Ada without a preprocessor, Rust unsafe, dynamic JavaScript/TypeScript, data-only JSON) before quoting a finding. Use when a file's language is unclear or a finding depends on a language caveat.
---

# Choosing a language and reading its advisory

`list_languages` is authoritative. It returns the supported languages, their
extensions, the Tiger Style ruleset each language selects, and its advisories.
Call it instead of guessing, and report what it said.

## Supported languages

| Language | Extensions | Memory model |
| --- | --- | --- |
| C | every extension not listed below, including `.c` | manual |
| C++ | `.cpp`, `.cc`, `.cxx`, `.c++`, `.hpp`, `.hh`, `.hxx`, `.h++`, `.cu`, `.cuh` | manual |
| Objective-C | `.m` | manual |
| Objective-C++ | `.mm` | manual |
| Zig | `.zig` | manual |
| Ada | `.adb`, `.ads`, `.ada` | manual |
| Odin | `.odin` | manual |
| Rust | `.rs` | ownership |
| Go | `.go` | garbage collected |
| D | `.d`, `.di` | garbage collected |
| Java | `.java` | garbage collected |
| C# | `.cs` | garbage collected |
| Kotlin | `.kt`, `.kts` | garbage collected |
| Swift | `.swift` | garbage collected |
| JavaScript | `.js`, `.mjs`, `.cjs`, `.jsx` | garbage collected |
| TypeScript | `.ts`, `.mts`, `.cts`, `.tsx` | garbage collected |
| Python | `.py`, `.pyi` | garbage collected |

Selection rules:

1. The extension decides. An extension not in this table — `.h` and
   extensionless files included — is treated as **C**, so check
   `list_languages` before analyzing a file whose language you are inferring.
2. Pass the tool's `language` argument only to override extension detection,
   and say that you overrode it.
3. A file in no supported language has no Zibra result. Do not present another
   tool's output as Zibra's.

## Advisories

Advisories are caveats the analyzer reports next to results; it never silently
applies them, and neither should you. Report the finding together with its
caveat rather than suppressing the finding.

| Language | Advisory |
| --- | --- |
| C / C++ | Manual memory, no bounds checking: allocation and lifetime rules apply in full. |
| Java | Garbage collected: allocation-lifetime and free-after-init rules may not apply, so rulesets that encode manual-memory assumptions need care. |
| Python | Dynamically typed, no preprocessor: C preprocessing rules are not applicable. Only its loop rule applies, because Python has no closing brace for the function-length pattern. |
| Rust | Ownership, borrow checking and `unsafe` blocks: raw-pointer and manual-free rules need review; some lifetimes are misread by the token map. |
| Go | Garbage collected, with goroutines: allocation rules and thread rules differ from C's. |
| Ada | No C preprocessor, strong typing: preprocessing and macro rules are not applicable; attribute ticks can confuse the token map. |
| JavaScript / TypeScript | Garbage collected and dynamic: memory and type-strictness rules differ, and dynamic dispatch can hide call edges. |
| JSON | Data-only: every code rule is not applicable; JSON is not an analyzed language. |

Two consequences worth stating explicitly:

- **Implicit conversions and type-strictness are not portable.** "Narrowing
  conversion" in C and in JavaScript mean different things; do not carry a C
  finding into a GC language unchanged.
- **Static allocation is a manual-memory rule.** Only C, C++, Objective-C/C++,
  Zig, Ada and Odin report it; for a garbage-collected language (Java, Go, C#,
  Kotlin, Swift, D, JavaScript, TypeScript, Python), absence of that finding is
  expected, not a clean bill.

## Per-language Tiger Style rulesets

Each language names its own Tiger Style ruleset, so selecting the language
selects the caveat-aware rule set. Do not run `tiger_style_c.zibra` against Java
or Python; use `tiger_style_java.zibra` or `tiger_style_python.zibra`, and see
the `zibra-tiger-style` skill for what the results mean.

## Engine limits

The Cobra-derived engine's token maps have known blind spots: some Rust
lifetimes, Ada attribute ticks, Zig `\\` multiline strings (read as code) and
quoted Zig function names (skipped). Dynamic dispatch, function pointers, macros
and generated code can hide call edges from `call_graph`. When a conclusion
depends on one of these constructs, say so instead of trusting the count.
