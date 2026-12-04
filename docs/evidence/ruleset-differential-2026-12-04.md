# Cross-language Tiger rule-set differential — 2026-12-04

The C Tiger set has an oracle: the pinned Cobra build. The other language sets
have none, so this harness gives each one a different reference: the C set's
result on an equivalent fixture. For every violation in
`reference/rules/tiger/tiger_style_c.zibra` there is one small C fixture that
the C set flags with a known rule id, and one translation for every language
whose shipped set expresses the same rule. Each translation must report its own
mapped id on its own marked line.

## 1. What the oracle is, and what it is not

The C report is the reference for the **rule**: it establishes that the fixture
is a Tiger violation, with that id, on that line. It is **not** an
implementation oracle for the other languages. No Rust, Java, Python, Go,
Kotlin, C#, Zig, Haskell or Cython engine has a pinned reference here, and no
translated fixture is compiled or run in its own language. The map from
`Tiger_Unbounded_While` to `Kotlin_Unbounded_While` (or to `Go_Unbounded_For`,
`Zig_Allocation`, `Tiger_Assertions`) is a declared translation that a reader
reviews in `tests/rulesets/matrix.tsv`. The harness checks that the id is a
rule in the named set file and that the set reports it at the marked line. It
cannot prove that the two patterns mean the same thing, and it does not.

An agreeing matrix therefore says that the shipped sets still recognise these
violations in these shapes. It is not a conformance certificate for any set,
and it is not evidence of full Tiger Style compliance.

## 2. Method

One directory per violation under `tests/rulesets/`:

* `c.c` — the C fixture, and the only file the C set runs on.
* `<language>.<ext>` — the same violation in that language, only for languages
  with a matrix row.

The line the rule is expected to report carries the marker `ruleset:match`. The
marker is on the first line of the rule's match, which is the offending token
for a loop, allocation or `goto`, and the function's head for the recursion,
length and assertion rules (those patterns match the whole function). The
harness reads the expected line from the file, so a fixture that drifts away
from its marker fails instead of moving the expectation.

The run is:

```
C_BASE=reference/upstream/rules zibra -n [-Java|-Python|...] \
    -f <the language's shipped set> -c 'ps json <expected id>' <fixture>
```

The rule file is used exactly as it ships. `-f` alone prints a rule count and
the rule's ordinal, never a line (the leading number in
`  2: Tiger_Unbounded_While, 1 patterns` is the position in the report), so the
harness appends one `ps json <id>` command. That is the engine's own command
and it prints each match with `"file"` and `"line"`. Each cell passes when the
expected id is reported on the marked line give or take one line.

Data files:

| file | columns |
|---|---|
| `tests/rulesets/languages.tsv` | language, fixture extension, set file, token-map flag (`-` for the C map) |
| `tests/rulesets/matrix.tsv` | violation, language, expected rule id |

A cell with a matrix row is checked. A cell without one is reported as
`SKIP no equivalent rule`; a language whose set file is absent is reported as
`SKIP no rule set`. Neither is a failure, so a set that lands later turns its
cells on by adding fixtures and rows only.

Exit status: `0` every cell agrees, `1` a cell disagrees (the finding is about
the set), `2` a harness error (missing fixture, missing marker, unknown
language, an id the set does not define, or a bound reached). A misspelt
expected id cannot degrade into a silent SKIP.

Bounds and child processes. Every engine call is `timeout -k 5 60`, and GNU
`timeout` signals the engine's whole process group, so an interrupted cell
leaves no child behind; `ulimit -t 120` backs that up where the shell provides
it. The run is bounded at 26 violations, 16 languages, 512 matrix rows, 1024
engine runs, and 16 matches for one id in one fixture (more is a failed cell);
each bound stops the loop by exiting. A fixture is at most 77 lines.

## 3. Wiring

`build.zig` has one function, `add_ruleset_matrix`, beside `add_style_gate`: it
adds the step `test-rulesets` and makes `test` depend on it. The step runs
`scripts/test_rulesets.sh` with the freshly built `zig-out/bin/zibra` and
`C_BASE=reference/upstream/rules`, from the repository root.

```
zig build test-rulesets --release=safe -j1
zig build test --release=safe -j1     # includes the step above
```

## 4. The matrix

The output of `sh scripts/test_rulesets.sh zig-out/bin/zibra`. `line` is
`marked->reported`; `found ids` is every id the set reported for the fixture,
with its match count.

```
violation                language   expected id                    found ids                                line        verdict
unbounded_while          c          Tiger_Unbounded_While          Tiger_No_Assertions(1),Tiger_Unbounded_While(1) 4->4        OK
unbounded_while          rust       Tiger_Unbounded_While          Tiger_Assertions(1),Tiger_Unbounded_While(1) 3->3        OK
unbounded_while          java       Tiger_Unbounded_While          Tiger_Assertions(1),Tiger_Unbounded_While(1) 3->3        OK
unbounded_while          python     Tiger_Unbounded_While          Tiger_Unbounded_While(1),Tiger_No_Assertions(1) 3->3        OK
unbounded_while          go         Go_Unbounded_For               Go_Unbounded_For(1)                      5->5        OK
unbounded_while          kotlin     Kotlin_Unbounded_While         Kotlin_Unbounded_While(1)                3->3        OK
unbounded_while          csharp     CSharp_Unbounded_While         CSharp_Unbounded_While(1)                3->3        OK
unbounded_while          zig        Zig_Unbounded_While            Zig_Unbounded_While(1)                   4->4        OK
unbounded_while          haskell    -                              -                                        -           SKIP no equivalent rule
unbounded_while          cython     Cyton_Unbounded_While          Cyton_Unbounded_While(1),Cyton_No_Assertions(1) 3->3        OK
unbounded_while          swift      -                              -                                        -           SKIP no rule set
unbounded_while          d          -                              -                                        -           SKIP no rule set
unbounded_while          odin       -                              -                                        -           SKIP no rule set
unbounded_while          javascript -                              -                                        -           SKIP no rule set
unbounded_while          typescript -                              -                                        -           SKIP no rule set
unbounded_while          ada        -                              -                                        -           SKIP no rule set
recursion                c          Tiger_Recursion                Tiger_Recursion(1),Tiger_No_Assertions(1) 2->2        OK
recursion                rust       Tiger_Recursion                Tiger_Assertions(1),Tiger_Recursion(1)   2->2        OK
recursion                java       Tiger_Recursion                Tiger_Assertions(1),Tiger_Recursion(1)   3->3        OK
recursion                python     Tiger_Recursion                Tiger_No_Assertions(1),Tiger_Recursion(1) 2->2        OK
recursion                go         -                              -                                        -           SKIP no equivalent rule
recursion                kotlin     -                              -                                        -           SKIP no equivalent rule
recursion                csharp     -                              -                                        -           SKIP no equivalent rule
recursion                zig        -                              -                                        -           SKIP no equivalent rule
recursion                haskell    -                              -                                        -           SKIP no equivalent rule
recursion                cython     -                              -                                        -           SKIP no equivalent rule
recursion                swift      -                              -                                        -           SKIP no rule set
recursion                d          -                              -                                        -           SKIP no rule set
recursion                odin       -                              -                                        -           SKIP no rule set
recursion                javascript -                              -                                        -           SKIP no rule set
recursion                typescript -                              -                                        -           SKIP no rule set
recursion                ada        -                              -                                        -           SKIP no rule set
no_assertions            c          Tiger_No_Assertions            Tiger_No_Assertions(1)                   2->2        OK
no_assertions            rust       Tiger_Assertions               Tiger_Assertions(1)                      2->2        OK
no_assertions            java       Tiger_Assertions               Tiger_Assertions(1)                      3->3        OK
no_assertions            python     Tiger_No_Assertions            Tiger_No_Assertions(1)                   2->2        OK
no_assertions            go         -                              -                                        -           SKIP no equivalent rule
no_assertions            kotlin     -                              -                                        -           SKIP no equivalent rule
no_assertions            csharp     -                              -                                        -           SKIP no equivalent rule
no_assertions            zig        -                              -                                        -           SKIP no equivalent rule
no_assertions            haskell    -                              -                                        -           SKIP no equivalent rule
no_assertions            cython     Cyton_No_Assertions            Cyton_No_Assertions(1)                   2->2        OK
no_assertions            swift      -                              -                                        -           SKIP no rule set
no_assertions            d          -                              -                                        -           SKIP no rule set
no_assertions            odin       -                              -                                        -           SKIP no rule set
no_assertions            javascript -                              -                                        -           SKIP no rule set
no_assertions            typescript -                              -                                        -           SKIP no rule set
no_assertions            ada        -                              -                                        -           SKIP no rule set
single_assertion         c          Tiger_Single_Assertion         Tiger_Single_Assertion(1)                3->3        OK
single_assertion         rust       Tiger_Single_Assertion         Tiger_Single_Assertion(1)                2->2        OK
single_assertion         java       Tiger_Single_Assertion         Tiger_Single_Assertion(1)                3->3        OK
single_assertion         python     Tiger_Single_Assertion         Tiger_Single_Assertion(1)                2->2        OK
single_assertion         go         -                              -                                        -           SKIP no equivalent rule
single_assertion         kotlin     -                              -                                        -           SKIP no equivalent rule
single_assertion         csharp     -                              -                                        -           SKIP no equivalent rule
single_assertion         zig        -                              -                                        -           SKIP no equivalent rule
single_assertion         haskell    -                              -                                        -           SKIP no equivalent rule
single_assertion         cython     -                              -                                        -           SKIP no equivalent rule
single_assertion         swift      -                              -                                        -           SKIP no rule set
single_assertion         d          -                              -                                        -           SKIP no rule set
single_assertion         odin       -                              -                                        -           SKIP no rule set
single_assertion         javascript -                              -                                        -           SKIP no rule set
single_assertion         typescript -                              -                                        -           SKIP no rule set
single_assertion         ada        -                              -                                        -           SKIP no rule set
function_length          c          Tiger_Function_Length          Tiger_Function_Length(1),Tiger_No_Assertions(1) 2->2        OK
function_length          rust       Tiger_Function_Length          Tiger_Assertions(1),Tiger_Function_Length(1) 2->2        OK
function_length          java       Tiger_Function_Length          Tiger_Assertions(1),Tiger_Function_Length(1) 3->3        OK
function_length          python     Tiger_Function_Length          Tiger_No_Assertions(2),Tiger_Function_Length(1) 2->2        OK
function_length          go         -                              -                                        -           SKIP no equivalent rule
function_length          kotlin     -                              -                                        -           SKIP no equivalent rule
function_length          csharp     -                              -                                        -           SKIP no equivalent rule
function_length          zig        -                              -                                        -           SKIP no equivalent rule
function_length          haskell    -                              -                                        -           SKIP no equivalent rule
function_length          cython     -                              -                                        -           SKIP no equivalent rule
function_length          swift      -                              -                                        -           SKIP no rule set
function_length          d          -                              -                                        -           SKIP no rule set
function_length          odin       -                              -                                        -           SKIP no rule set
function_length          javascript -                              -                                        -           SKIP no rule set
function_length          typescript -                              -                                        -           SKIP no rule set
function_length          ada        -                              -                                        -           SKIP no rule set
allocation               c          Tiger_Allocation               Tiger_No_Assertions(1),Tiger_Allocation(1) 4->4        OK
allocation               rust       -                              -                                        -           SKIP no equivalent rule
allocation               java       -                              -                                        -           SKIP no equivalent rule
allocation               python     -                              -                                        -           SKIP no equivalent rule
allocation               go         -                              -                                        -           SKIP no equivalent rule
allocation               kotlin     -                              -                                        -           SKIP no equivalent rule
allocation               csharp     -                              -                                        -           SKIP no equivalent rule
allocation               zig        Zig_Allocation                 Zig_Allocation(1)                        5->5        OK
allocation               haskell    -                              -                                        -           SKIP no equivalent rule
allocation               cython     Cyton_Allocation               Cyton_Allocation(1),Cyton_No_Assertions(1) 5->5        OK
allocation               swift      -                              -                                        -           SKIP no rule set
allocation               d          -                              -                                        -           SKIP no rule set
allocation               odin       -                              -                                        -           SKIP no rule set
allocation               javascript -                              -                                        -           SKIP no rule set
allocation               typescript -                              -                                        -           SKIP no rule set
allocation               ada        -                              -                                        -           SKIP no rule set
unbounded_for            c          Tiger_Unbounded_For            Tiger_No_Assertions(1),Tiger_Unbounded_For(1) 4->4        OK
unbounded_for            rust       Tiger_Unbounded_Loop           Tiger_Assertions(1),Tiger_Unbounded_Loop(1) 3->3        OK
unbounded_for            java       Tiger_Unbounded_For            Tiger_Assertions(1),Tiger_Unbounded_For(1) 4->4        OK
unbounded_for            python     -                              -                                        -           SKIP no equivalent rule
unbounded_for            go         -                              -                                        -           SKIP no equivalent rule
unbounded_for            kotlin     -                              -                                        -           SKIP no equivalent rule
unbounded_for            csharp     -                              -                                        -           SKIP no equivalent rule
unbounded_for            zig        -                              -                                        -           SKIP no equivalent rule
unbounded_for            haskell    -                              -                                        -           SKIP no equivalent rule
unbounded_for            cython     -                              -                                        -           SKIP no equivalent rule
unbounded_for            swift      -                              -                                        -           SKIP no rule set
unbounded_for            d          -                              -                                        -           SKIP no rule set
unbounded_for            odin       -                              -                                        -           SKIP no rule set
unbounded_for            javascript -                              -                                        -           SKIP no rule set
unbounded_for            typescript -                              -                                        -           SKIP no rule set
unbounded_for            ada        -                              -                                        -           SKIP no rule set
compound_condition       c          Tiger_Compound_Condition       Tiger_No_Assertions(1),Tiger_Compound_Condition(1) 4->4        OK
compound_condition       rust       -                              -                                        -           SKIP no equivalent rule
compound_condition       java       -                              -                                        -           SKIP no equivalent rule
compound_condition       python     -                              -                                        -           SKIP no equivalent rule
compound_condition       go         -                              -                                        -           SKIP no equivalent rule
compound_condition       kotlin     -                              -                                        -           SKIP no equivalent rule
compound_condition       csharp     -                              -                                        -           SKIP no equivalent rule
compound_condition       zig        -                              -                                        -           SKIP no equivalent rule
compound_condition       haskell    -                              -                                        -           SKIP no equivalent rule
compound_condition       cython     -                              -                                        -           SKIP no equivalent rule
compound_condition       swift      -                              -                                        -           SKIP no rule set
compound_condition       d          -                              -                                        -           SKIP no rule set
compound_condition       odin       -                              -                                        -           SKIP no rule set
compound_condition       javascript -                              -                                        -           SKIP no rule set
compound_condition       typescript -                              -                                        -           SKIP no rule set
compound_condition       ada        -                              -                                        -           SKIP no rule set
goto                     c          Tiger_Goto                     Tiger_No_Assertions(1),Tiger_Goto(1)     5->5        OK
goto                     rust       -                              -                                        -           SKIP no equivalent rule
goto                     java       -                              -                                        -           SKIP no equivalent rule
goto                     python     -                              -                                        -           SKIP no equivalent rule
goto                     go         -                              -                                        -           SKIP no equivalent rule
goto                     kotlin     -                              -                                        -           SKIP no equivalent rule
goto                     csharp     -                              -                                        -           SKIP no equivalent rule
goto                     zig        -                              -                                        -           SKIP no equivalent rule
goto                     haskell    -                              -                                        -           SKIP no equivalent rule
goto                     cython     -                              -                                        -           SKIP no equivalent rule
goto                     swift      -                              -                                        -           SKIP no rule set
goto                     d          -                              -                                        -           SKIP no rule set
goto                     odin       -                              -                                        -           SKIP no rule set
goto                     javascript -                              -                                        -           SKIP no rule set
goto                     typescript -                              -                                        -           SKIP no rule set
goto                     ada        -                              -                                        -           SKIP no rule set
preprocessor_macro       c          Tiger_Preprocessor_Macro       Tiger_No_Assertions(1),Tiger_Preprocessor_Macro(1) 2->2        OK
preprocessor_macro       rust       -                              -                                        -           SKIP no equivalent rule
preprocessor_macro       java       -                              -                                        -           SKIP no equivalent rule
preprocessor_macro       python     -                              -                                        -           SKIP no equivalent rule
preprocessor_macro       go         -                              -                                        -           SKIP no equivalent rule
preprocessor_macro       kotlin     -                              -                                        -           SKIP no equivalent rule
preprocessor_macro       csharp     -                              -                                        -           SKIP no equivalent rule
preprocessor_macro       zig        -                              -                                        -           SKIP no equivalent rule
preprocessor_macro       haskell    -                              -                                        -           SKIP no equivalent rule
preprocessor_macro       cython     -                              -                                        -           SKIP no equivalent rule
preprocessor_macro       swift      -                              -                                        -           SKIP no rule set
preprocessor_macro       d          -                              -                                        -           SKIP no rule set
preprocessor_macro       odin       -                              -                                        -           SKIP no rule set
preprocessor_macro       javascript -                              -                                        -           SKIP no rule set
preprocessor_macro       typescript -                              -                                        -           SKIP no rule set
preprocessor_macro       ada        -                              -                                        -           SKIP no rule set
preprocessor_conditional c          Tiger_Preprocessor_Conditional Tiger_No_Assertions(1),Tiger_Preprocessor_Conditional(2) 2->2,7      OK
preprocessor_conditional rust       -                              -                                        -           SKIP no equivalent rule
preprocessor_conditional java       -                              -                                        -           SKIP no equivalent rule
preprocessor_conditional python     -                              -                                        -           SKIP no equivalent rule
preprocessor_conditional go         -                              -                                        -           SKIP no equivalent rule
preprocessor_conditional kotlin     -                              -                                        -           SKIP no equivalent rule
preprocessor_conditional csharp     -                              -                                        -           SKIP no equivalent rule
preprocessor_conditional zig        -                              -                                        -           SKIP no equivalent rule
preprocessor_conditional haskell    -                              -                                        -           SKIP no equivalent rule
preprocessor_conditional cython     -                              -                                        -           SKIP no equivalent rule
preprocessor_conditional swift      -                              -                                        -           SKIP no rule set
preprocessor_conditional d          -                              -                                        -           SKIP no rule set
preprocessor_conditional odin       -                              -                                        -           SKIP no rule set
preprocessor_conditional javascript -                              -                                        -           SKIP no rule set
preprocessor_conditional typescript -                              -                                        -           SKIP no rule set
preprocessor_conditional ada        -                              -                                        -           SKIP no rule set

rulesets: 36/36 agree
rulesets: 11 C oracle fixture(s), 140 skipped cell(s), 36 run(s)
```

## 5. Result

`zig build test-rulesets --release=safe -j1` exits **0** with
`rulesets: 36/36 agree`: 11 C oracle fixtures and 25 translations. 140 cells
are skipped: 74 because the language's set does not express that rule, and 66
because the set file has not landed yet.

The harness fails when it should. Two injected defects, each reverted before
the run above:

* the marker in `tests/rulesets/recursion/rust.rs` moved one line below the
  function head — `rulesets: 35/36 agree`, exit 1, and
  `rulesets: recursion/rust: FAIL Tiger_Recursion on line 2` on stderr;
* `Tiger_Recursion` respelt in `matrix.tsv` — exit 2,
  `rulesets: recursion/rust: 'Tiger_Recursion_With_A_Typo' is not a rule in
  reference/rules/tiger/tiger_style_rust.zibra`.

## 6. Findings

The matrix agrees today, so nothing in it is hidden by a tolerance. Three
things the work measured are worth stating separately, because the matrix
cannot show them without turning a cell red for a known reason.

### 6.1 `Cyton_Unbounded_While` misses the idiomatic `while True:`

`tiger_style_cython.zibra` writes the rule as `while ( [1 true] )`;
`tiger_style_python.zibra` writes `while [True true 1] :`. Cython is Python
with C extensions, so the spelling a Cython program uses is `while True:`, and
the Cython set does not report it:

```
$ sed 's/while (1):/while True:/' tests/rulesets/unbounded_while/cython.pyx > /tmp/cy.pyx
$ C_BASE=reference/upstream/rules zig-out/bin/zibra -n -Python \
      -f reference/rules/tiger/tiger_style_cython.zibra \
      -c 'ps json Cyton_Unbounded_While' /tmp/cy.pyx
1 token marked (1 pattern)
  1: Cyton_No_Assertions, 1 patterns :: Assert preconditions and postconditions, average two per function
```

The Python set, run on the same file, reports the violation at line 3. The
matrix cell uses `while (1):`, the form the Cython set declares; that
reproduces the set's behaviour, it does not endorse it. Adding `True` to the
Cython pattern's alternatives fixes the rule, and the cell's id and line do not
move.

### 6.2 The function-length boundary differs by one line

The C rule is `@6 (.range >= 70)`; Rust and Java use `.lnr - :k.lnr >= 70`;
Python uses `q.lnr - .lnr >= 70` with `q` the next `def`, `class` or EOF token.
Measured with one layout — head on its own line, opening brace on the next
line, filler statements, closing brace on its own line, and a following `def`
for Python — each set starts to report at:

| closing brace − head line | C | Rust | Java | Python (next def − def) |
|---:|---|---|---|---|
| 69 | not reported | not reported | not reported | not reported |
| 70 | **not reported** | reported | reported | reported |
| 71 | reported | reported | reported | reported |

So a function whose closing brace is 70 lines below its head is a Tiger
violation for Rust, Java and Python and not for C. Reproduced with 66 filler
statements (`span70.c` is `int long_body(int value)` on line 1, `{` on line 2,
66 × `    total += 1;`, `    return total;`, `}` on line 71):

```
$ C_BASE=reference/upstream/rules zig-out/bin/zibra -n \
      -f reference/rules/tiger/tiger_style_c.zibra \
      -c 'ps json Tiger_Function_Length' /tmp/span70.c
  1: Tiger_No_Assertions, 1 patterns :: ...
```

and `span70.rs` with the same layout (`fn long_body(value: i32) -> i32`, `{`,
the same 66 statements, `total`, `}`) reports
`Tiger_Function_Length` at line 1. The shipped
`tests/rulesets/function_length/` fixtures put the closing brace 73–74 lines
below the head, where all four agree; a fixture on the boundary would fail the
C cell, which is the harness doing its job. The one-line difference is in the
shipped patterns.

### 6.3 What each set covers

| language | checked | SKIP: no such rule | SKIP: no set yet |
|---|---:|---:|---:|
| c | 11 | 0 | 0 |
| rust | 6 | 5 | 0 |
| java | 6 | 5 | 0 |
| python | 5 | 6 | 0 |
| zig | 2 | 9 | 0 |
| cython | 3 | 8 | 0 |
| go | 1 | 10 | 0 |
| kotlin | 1 | 10 | 0 |
| csharp | 1 | 10 | 0 |
| haskell | 0 | 11 | 0 |
| swift, d, odin, javascript, typescript, ada | 0 | 0 | 11 each |

* Haskell ships a set, but it expresses none of the 11 C rules: it is about
  partial functions (`head`, `tail`), `fromJust`, `unsafePerformIO`, `error`
  and `!!`. Every Haskell cell is SKIP. That is a coverage gap between the
  sets, not a harness limit.
* The Go, Kotlin and C# sets carry only their unbounded-loop rule (and their
  own runtime or concurrency rules), so they check one cell each.
* The Zig set deliberately leaves out recursion, length and assertions (its
  own header records the measured noise); it checks the unbounded-loop and
  allocation cells.
* Rust, Java and Python check the four function-shaped rules; only C, Zig and
  Cython express the allocation rule, and only C expresses `goto`, the
  compound condition and the two preprocessor rules. The Go translation of
  `while (1)` is `for {` and the Rust translation of `for ( ; ; )` is
  `loop {`, so Go's one unconditional-loop rule and Rust's `loop` rule are
  each exercised once, under the C fixture closest to it.

## 7. Files

| path | role |
|---|---|
| `tests/rulesets/languages.tsv` | the 16 languages, their sets and flags |
| `tests/rulesets/matrix.tsv` | the 36 checked cells and their rule ids |
| `tests/rulesets/<violation>/` | 11 C fixtures and 25 translations |
| `scripts/test_rulesets.sh` | the bounded matrix runner |
| `build.zig` | `add_ruleset_matrix`, step `test-rulesets`, dependency of `test` |

No file under `reference/` changed, `src/lang/keyword_versions.zig` is
untouched, and no set file was edited: the two findings above are recorded, not
silently fixed.
