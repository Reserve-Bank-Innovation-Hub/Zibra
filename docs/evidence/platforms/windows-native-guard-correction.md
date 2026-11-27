# Windows native assertion correction after checkpoint review

The accepted initial Windows archive and manifests remain unchanged. A subsequent
pre-execution review found one incorrect positive-output expectation in the native
test harness: `stmnt_per_line` prints a histogram, not source text. The assertion
expected `int compute` and would falsely fail for both correct implementations.

The unchanged original C utility was compiled for Linux with the pinned Zig C
compiler, C99, O2, UNDEBUG and static musl, then run on `docs/evidence/aux-positive.c`.
That file contains the same semicolon fixture as native `prepare()`. It exited 0,
with empty stderr and these histogram counts:

```
0: 2 lines (first on line 2)
1: 4 lines (first on line 1)
2: 1 line  (first on line 5)
3: 1 line  (first on line 4)
```

The native positive guard now requires the actual `1\t4\t<fixture>:1` row. Raw
original/candidate exit status, stdout and stderr comparisons are unchanged. This
is an expected-output correction proven by the independent original C program,
not output normalization or a relaxation of a production discrepancy. The exact
one-line diff and raw evidence are `windows-native-guard.patch` and
`windows-statements-preflight.stdout`/`.stderr`.

The corrected native test package cross-build passed all 164 steps, recorded in
`windows-native-guard-build.txt`. The corrected test EXE hash is
`f34407556f7082cd1088297f14494f865d5a6aa369f3097813f7320f9d80d2d1`.
All 54 production/reference EXEs and six other native test EXEs are unchanged.
The former accepted test EXE is retained as `windows-checkpoint-v1-differential.exe`
with SHA256 `53c80112a3f7b01fbc14e117e3a5950cabae8299ff8e58a402e1cb7a00e06e48`.

`windows-source-v2.sha256`, `windows-artifacts-v2.sha256` and
`windows-checkpoint-source-v2.tar.gz` describe the corrected checkpoint. The source
archive includes the historical validation record and this explicit correction.
Native Windows execution remains unverified; the Wine startup restriction and
all other validation scope recorded in `windows-validation.md` are unchanged.
