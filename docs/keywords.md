# Language versions and keyword lists

Zibra selects one release of a language with one selector string. The release
is the suffix of the name: `java17`, `java@17`, `python2.7`, `go1.21`, `zig0.17`.
The data lives in `src/lang/keyword_versions.zig`. A keyword list repeats across
releases when the language did not change that list. Each release keeps its own
row, so a word added or dropped by a release is visible in that row.

## Status

- **Verified** means the complete list was read from the official reference
  named in the row. The selector works.
- **Recorded** means the release and its reference are listed, but the list was
  not checked. The selector stops the run with a message. It never guesses.

Verified today:

| Language | Releases | Source |
|---|---|---|
| Java | 8, 11, 17, 21, 25 | `https://docs.oracle.com/javase/specs/jls/se<N>/html/jls-3.html` |
| Python | 2.7, 3.10, 3.11, 3.12, 3.13, 3.14 | `https://docs.python.org/<N>/reference/lexical_analysis.html` |
| Go | 1.21, 1.22, 1.23, 1.24, 1.25 | `https://go.dev/ref/spec#Keywords` |
| Zig | 0.13, 0.14, 0.15, 0.17 | `ziglang.org` documentation and `lib/std/zig/tokenizer.zig` at each tag. The 0.17 table comes from the pinned 0.17.1 toolchain. |
| C | 89, 99, 11, 17, 23 | `https://en.cppreference.com/w/c/keyword`, which marks the standard that introduced each word. |
| C++ | 98, 11, 14, 17, 20 | `https://en.cppreference.com/w/cpp/keyword`, which marks the standard that introduced or removed each word. |
| Rust | 2015, 2018, 2021, 2024 | `https://doc.rust-lang.org/reference/keywords.html`, which lists the keywords and reserved words for each edition. |

Recorded, pending verification: Haskell, Kotlin, C#, Cython, Swift, Ada,
JavaScript, TypeScript, D, Odin. For these, the official documentation sites
publish one current keyword list, not one for each release. Verifying an older
release therefore needs its release-tagged source, or its standard where one
exists. Zig 0.16 is recorded: no official tag was reachable when the table was
written.

## Zig releases

The tree targets Zig 0.17. `build.zig` stops on another release with one
message. Zig's keyword list changed in 0.15: `async`, `await` and
`usingnamespace` left the list. `-L zig0.13` and `-L zig0.15` therefore give
different classes for `async`, which is the check the mechanism exists for.

## Procedure for a new or pending release

1. Read the release's keyword list from the official reference.
2. Add the table to `src/lang/keyword_versions.zig` and set `status = .verified`.
3. Record the URL and the access date in this file.
4. Run `zig build test-src`. The history test fails when a verified row has no
   keywords or a recorded row has some.
