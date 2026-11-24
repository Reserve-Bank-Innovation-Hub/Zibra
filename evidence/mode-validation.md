# CLI mode and parser differential checkpoint

The `test-modes` build step executes `tests/differential.zig` with the
`mode-extension` filter. It builds the original pinned Cobra C and translated
Zibra, runs both through the same Zig `execve` launcher, and compares each raw
termination status, stdout and stderr byte for byte. The focused log is
`mode-extension-test.txt`; it passes 7/7 build steps and 1/1 Zig test.

The test makes 26 distinct process comparisons. Fourteen exercise `-pe`,
case folding, grep-style successful and unsuccessful exits, quiet/terse,
unnumbered/scrub output, `-var` replacement and override order, an empty
replacement, and malformed `-var` syntax. Two exercise stdin with a 1,024-byte
stream window and explicit margin, using both command and pattern execution.
Three exercise a pattern spanning two files: no `-global`, `-global` with EOF
tokens disabled, and `-global` with an explicit EOF token in the pattern. Three
exercise a JSON seed file: absent, valid, and missing. Three check transformed
source with `-cpp=clang` and `-I/-D/-U` options. The last verifies recursive
file discovery with a unique fixture name and a concrete result.

The Zig test asserts expected success/error status and concrete output for each
case. The 128-line stdin fixture crosses the configured stream window. Its
pattern case requires Cobra's observed `128 patterns matched` count, while the
command case requires a match from the first window. The file-boundary cases
require zero matches without `-global` and the exact one-match output with it.
The valid seed must expose `Seed, 1 patterns`; the absent and missing seeds have
separate expected outputs. Source, rule, stream, cross-file, seed, header and
recursive inputs are
read again after execution and compared byte for byte with their initial data.

The raw `diff-mode-*.{status,original.stdout,original.stderr,candidate.stdout,candidate.stderr}`
captures retain each observation. These cases extend the tested Linux-musl
behavioral sample. They do not prove all CLI combinations or native
macOS/Windows runtime equivalence.

`full-current-suite-with-modes-final.txt` passes 107/107 build steps and 24/24 Zig
tests after the mode fixture was added (23 application differential tests and
one forced-worker assignment test). Five corresponding mode cases are also
staged in the native Windows differential test. The updated native test package
cross-build passes 164/164 steps in `windows-mode-test-crossbuild.txt`;
`windows-mode-test-artifact.sha256` identifies the test executable and
`mode-source.sha256` identifies the test/build source. Those five cases have
not been executed on Windows here.
