# Cross-language Tiger rule-set differential — 2026-12-04

The C Tiger set has an oracle: the pinned Cobra build. The other language sets
have none, so this runner gives each one a different reference: the C set's
result on an equivalent fixture. The C set has one small C fixture for each
violation in `reference/rules/tiger/tiger_style_c.zibra`. The C set flags that
fixture with a known rule id. Every language whose shipped set expresses the
same rule gets one translation. Each translation must report its own
mapped id on its own marked line.

## 1. What the oracle is, and what it is not

The C report is the reference for the **rule**: it establishes that the fixture
is a Tiger violation, with that id, on that line. It is **not** an
implementation oracle for the other languages. No Rust, Java, Python, Go,
Kotlin, C#, Zig, Haskell or Cython engine has a pinned reference here. No
translated fixture is compiled or run in its own language.

The map from
`Tiger_Unbounded_While` to `Kotlin_Unbounded_While` (or to `Go_Unbounded_For`,
`Zig_Allocation`, `Tiger_Assertions`) is a declared translation. A reader
reviews it in `tests/rulesets/matrix.tsv`.

The runner checks that the id is a rule in the named set file. It also checks that the set reports the id at the
marked line. It cannot prove that the two patterns mean the same thing. It does
not try.

An agreeing matrix therefore says that the shipped sets still recognise these
violations in these shapes. It is not a conformance certificate for any set,
and it is not evidence of full Tiger Style compliance.

## 2. Method

The runner uses one directory for each violation under `tests/rulesets/`:

* The C fixture is `c.c`. It is the only file the C set runs on.
* The language fixture is `<language>.<ext>`. It holds the same violation, and
  it exists only for a language with a matrix row.

The expected line carries the marker `ruleset:match`. The marker is on the
first line of the rule's match. That line is the offending token for a loop,
an allocation or `goto`. It is the function's head for the recursion, length
and assertion rules, which match the whole function. The runner reads the
expected line from the file. A fixture that drifts away from its marker fails
instead of moving the expectation.

The run is:

```
C_BASE=reference/upstream/rules zibra -n [-Java|-Python|...] \
    -f <the language's shipped set> -c 'ps json <expected id>' <fixture>
```

The rule file is used exactly as it ships. `-f` alone prints a rule count and
the rule's ordinal, never a line (the leading number in
`  2: Tiger_Unbounded_While, 1 patterns` is the position in the report), so the
runner appends one `ps json <id>` command. That is the engine's own command
and it prints each match with `"file"` and `"line"`. Each cell passes when the
expected id is reported on the marked line give or take one line.

Data files:

| file | columns |
|---|---|
| `tests/rulesets/languages.tsv` | language, fixture extension, set file, token-map flag (`-` for the C map) |
| `tests/rulesets/matrix.tsv` | violation, language, expected rule id |

A cell with a matrix row is checked. A cell without one is reported as
`SKIP no equivalent rule`. A language with no set file is reported as
`SKIP no rule set`. Neither is a failure, so a set that lands later turns its
cells on by adding fixtures and rows only.

Exit status: `0` every cell agrees, `1` a cell disagrees (the finding is about
the set), `2` a runner error (missing fixture, missing marker, unknown
language, an id the set does not define, or a bound reached). A misspelt
expected id cannot degrade into a silent SKIP.

Bounds and child processes. Every engine call is `timeout -k 5 60`. GNU
`timeout` signals the engine's whole process group, so an interrupted cell
leaves no child behind. Where the shell provides it, `ulimit -t 120` backs
that up.

The run is bounded at 26 violations, 17 languages, 512 matrix rows, 1024
engine runs, and 16 matches for one id in one fixture. More matches is a
failed cell. Each bound stops the loop by exiting. A fixture is at most 77 lines.

### 2.1 The only interface is the set file

Each cell invokes the engine with one shipped `.zibra` file and one query. The
runner has no other way to reach an analysis. A check that lived in Zig code
could not be called from here. A covered cell therefore proves that the rule
is in the rule file. The set file may use a `pe`/`ps` line or a `%{ ... %}` program block.
Both are text the engine reads.

A test enforces the same property. For every matrix row it reads the set file
the language names and requires the expected id to appear in that file. A row
that named an id implemented in Zig would fail.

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
`marked->reported`. `found ids` holds every id the set reported for the
fixture, with its match count.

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

The runner fails when it should. Two injected defects, each reverted before
the run above:

* The marker in `tests/rulesets/recursion/rust.rs` moved one line below the
  function head. The result was `rulesets: 35/36 agree`, exit 1, and
  `rulesets: recursion/rust: FAIL Tiger_Recursion on line 2` on stderr.
* The `Tiger_Recursion` id was respelt in `matrix.tsv`.

The result was exit 2 and
  `rulesets: recursion/rust: 'Tiger_Recursion_With_A_Typo' is not a rule in
  reference/rules/tiger/tiger_style_rust.zibra`.

## 6. Findings

The matrix agrees today, so nothing in it is hidden by a tolerance. Three
things the work measured are worth stating separately, because the matrix
cannot show them without turning a cell red for a known reason.

### 6.1 `Cyton_Unbounded_While` misses the idiomatic `while True:`

`tiger_style_cython.zibra` writes the rule as `while ( [1 true] )`.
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
matrix cell uses `while (1):`, the form the Cython set declares. That
reproduces the set's behavior, it does not endorse it. Adding `True` to the
Cython pattern's alternatives fixes the rule, and the cell's id and line do not
move.

### 6.2 The function-length boundary differs by one line

The C rule is `@6 (.range >= 70)`. Rust and Java use
`.lnr - :k.lnr >= 70`. Python uses `q.lnr - .lnr >= 70`, with `q` the next
`def`, `class` or EOF token.

I measured one layout. The head is on its own line. The opening brace is on
the next line, then filler statements. The closing brace is on its own line,
and a following `def` for Python. Each set starts to report at:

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
`Tiger_Function_Length` at line 1.

The shipped
`tests/rulesets/function_length/` fixtures put the closing brace 73–74 lines
below the head, where all four agree. A fixture on the boundary would fail
the C cell, which is the runner doing its job. The one-line difference is in the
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
  sets, not a runner limit.
* The Go, Kotlin and C# sets carry only their unbounded-loop rule (and their
  own runtime or concurrency rules), so they check one cell each.
* The Zig set deliberately leaves out recursion, length and assertions (its
  own header records the measured noise). It checks the unbounded-loop and
  allocation cells.
* Rust, Java and Python check the four function-shaped rules. Only C, Zig and
  Cython express the allocation rule. Only C expresses `goto`, the compound
  condition, and the two preprocessor rules. The Go translation of
  `while (1)` is `for {`. The Rust translation of `for ( ; ; )` is `loop {`.
  Go's one unconditional-loop rule and Rust's `loop` rule are therefore each
  exercised once, under the C fixture closest to it.

## 7. Files

| path | role |
|---|---|
| `tests/rulesets/languages.tsv` | the 17 languages, their sets and flags |
| `tests/rulesets/matrix.tsv` | the 36 checked cells and their rule ids |
| `tests/rulesets/<violation>/` | 11 C fixtures and 25 translations |
| `scripts/test_rulesets.sh` | the bounded matrix runner |
| `build.zig` | `add_ruleset_matrix`, step `test-rulesets`, dependency of `test` |

No file under `reference/` changed, `src/lang/keyword_versions.zig` is
untouched, and no set file was edited: the two findings above are recorded, not
silently fixed.

## 8. Extension: Swift, D, Odin, JavaScript, TypeScript and Ada

Sections 4–6 record the first run, when those six sets had no cells. The sets
landed in `5152a889`. This extension adds their fixtures and matrix rows. It
changes no rule set, no file under `reference/`, no P10 file and not
`src/lang/keyword_versions.zig`.

The method is unchanged. Each fixture holds the same C violation with the
`ruleset:match` marker on the construct the language's own rule reports. Each
row names a rule id that the shipped set defines. The non-obvious
translations are declared rows, not synonyms:

* The C `while (1)` fixture maps to `Odin_Unbounded_For_Condition` for Odin's
  `for true {`, because Odin has no `while`.
* The C empty `for ( ; ; )` header maps to `Swift_Unbounded_Repeat_While`
  for Swift's `repeat { … } while true`. It maps to `Tiger_Unbounded_Loop`
  for Ada's bare `loop`. It maps to the language's own unconditional `for`
  where one exists.
* The C `malloc` fixture maps to `Swift_Allocation` for `Array(…)` and to
  `D_Allocation` for `malloc`. It maps to `Odin_Allocation` for `make` and to
  `Tiger_Allocation` for JavaScript/TypeScript `new`. It maps to
  `Tiger_Allocation` for Ada `new`.

The new checked cells, from `sh scripts/test_rulesets.sh zig-out/bin/zibra`
(`line` is `marked->reported`):

```
violation                language   expected id                    found ids                                line        verdict
unbounded_while          swift      Swift_Unbounded_While          Swift_Assertions(1),Swift_Unbounded_While(1) 4->4        OK
unbounded_while          d          D_Unbounded_While              D_Assertions(1),D_Unbounded_While(1)     4->4        OK
unbounded_while          odin       Odin_Unbounded_For_Condition   Odin_Assertions(1),Odin_Unbounded_For_Condition(1) 4->4        OK
unbounded_while          javascript Tiger_Unbounded_While          Tiger_No_Assertions(1),Tiger_Unbounded_While(1) 3->3        OK
unbounded_while          typescript Tiger_Unbounded_While          Tiger_No_Assertions(1),Tiger_Unbounded_While(1) 3->3        OK
unbounded_while          ada        Tiger_Unbounded_While          Tiger_No_Assertions(1),Tiger_Unbounded_While(1) 5->5        OK
recursion                swift      Swift_Recursion                Swift_Assertions(1),Swift_Recursion(1)   2->2        OK
recursion                d          D_Recursion                    D_Assertions(1),D_Recursion(1)           2->2        OK
recursion                odin       Odin_Recursion                 Odin_Assertions(1),Odin_Recursion(1)     2->2        OK
recursion                javascript Tiger_Recursion                Tiger_Recursion(1),Tiger_No_Assertions(1) 2->2        OK
recursion                typescript Tiger_Recursion                Tiger_Recursion(1),Tiger_No_Assertions(1) 2->2        OK
recursion                ada        Tiger_Recursion                Tiger_Recursion(1),Tiger_No_Assertions(1) 2->2        OK
no_assertions            swift      Swift_Assertions               Swift_Assertions(1)                      2->2        OK
no_assertions            d          D_Assertions                   D_Assertions(1)                          2->2        OK
no_assertions            odin       Odin_Assertions                Odin_Assertions(1)                       2->2        OK
no_assertions            javascript Tiger_No_Assertions            Tiger_No_Assertions(1)                   2->2        OK
no_assertions            typescript Tiger_No_Assertions            Tiger_No_Assertions(1)                   2->2        OK
no_assertions            ada        Tiger_No_Assertions            Tiger_No_Assertions(1)                   2->2        OK
single_assertion         swift      Swift_Single_Assertion         Swift_Single_Assertion(1)                2->2        OK
single_assertion         d          D_Single_Assertion             D_Single_Assertion(1)                    2->2        OK
single_assertion         odin       Odin_Single_Assertion          Odin_Single_Assertion(1)                 2->2        OK
single_assertion         javascript Tiger_Single_Assertion         Tiger_Single_Assertion(1)                2->2        OK
single_assertion         typescript Tiger_Single_Assertion         Tiger_Single_Assertion(1)                2->2        OK
single_assertion         ada        Tiger_Single_Assertion         Tiger_Single_Assertion(1)                2->2        OK
function_length          swift      Swift_Function_Length          Swift_Assertions(1),Swift_Function_Length(1) 2->2        OK
function_length          d          D_Function_Length              D_Assertions(1),D_Function_Length(1)     2->2        OK
function_length          odin       Odin_Function_Length           Odin_Assertions(1),Odin_Function_Length(1) 2->2        OK
function_length          javascript Tiger_Function_Length          Tiger_Function_Length(1),Tiger_No_Assertions(1) 2->2        OK
function_length          typescript Tiger_Function_Length          Tiger_Function_Length(1),Tiger_No_Assertions(1) 2->2        OK
function_length          ada        Tiger_Function_Length          Tiger_Function_Length(1),Tiger_No_Assertions(1) 2->2        OK
allocation               swift      Swift_Allocation               Swift_Assertions(1),Swift_Allocation(1)  3->3        OK
allocation               d          D_Allocation                   D_Assertions(1),D_Allocation(1)          4->4        OK
allocation               odin       Odin_Allocation                Odin_Assertions(1),Odin_Allocation(1)    3->3        OK
allocation               javascript Tiger_Allocation               Tiger_No_Assertions(1),Tiger_Allocation(1) 3->3        OK
allocation               typescript Tiger_Allocation               Tiger_No_Assertions(1),Tiger_Allocation(1) 3->3        OK
allocation               ada        Tiger_Allocation               Tiger_No_Assertions(1),Tiger_Allocation(1) 5->5        OK
unbounded_for            swift      Swift_Unbounded_Repeat_While   Swift_Assertions(1),Swift_Unbounded_Repeat_While(1) 3->3        OK
unbounded_for            d          D_Unbounded_For                D_Assertions(1),D_Unbounded_For(1)       4->4        OK
unbounded_for            odin       Odin_Unbounded_For             Odin_Assertions(1),Odin_Unbounded_For(1) 3->3        OK
unbounded_for            javascript Tiger_Unbounded_For            Tiger_No_Assertions(1),Tiger_Unbounded_For(1) 3->3        OK
unbounded_for            typescript Tiger_Unbounded_For            Tiger_No_Assertions(1),Tiger_Unbounded_For(1) 3->3        OK
unbounded_for            ada        Tiger_Unbounded_Loop           Tiger_No_Assertions(1),Tiger_Unbounded_Loop(1) 4->4        OK
goto                     ada        Tiger_Goto                     Tiger_No_Assertions(1),Tiger_Goto(1)     5->5        OK
```

The full run is now:

```
rulesets: 79/79 agree
rulesets: 11 C oracle fixture(s), 97 skipped cell(s), 79 run(s)
```

`zig build test-rulesets --release=safe -j1` exits **0**. `zig build test-src
--release=safe -j1` and `zig build style-gate --release=safe -j1` also exit
**0**. There is no new disagreement: the 43 added cells all report their mapped
id on the marked line. The remaining SKIP cells are rules the six sets do not
express (`compound_condition`, the two preprocessor rules for all six) or
language-specific rules with no C counterpart (`Swift_Unsafe_Allocation`,
`Swift_Force_Try`, `D_Allocation_New`, `D_GC_Control`, `D_Unsafe_Cast`,
`Odin_No_Bounds_Check`, `Tiger_Eval`, `Tiger_Loose_Equality`,
`Tiger_Any`, `Tiger_As_Any`, `Tiger_Unchecked`). They are skipped, not
failures.

Updated coverage over all 16 languages:

| language | checked | SKIP: no such rule |
|---|---:|---:|
| c | 11 | 0 |
| rust | 6 | 5 |
| java | 6 | 5 |
| python | 5 | 6 |
| go | 1 | 10 |
| kotlin | 1 | 10 |
| csharp | 1 | 10 |
| zig | 2 | 9 |
| haskell | 0 | 11 |
| cython | 3 | 8 |
| swift | 7 | 4 |
| d | 7 | 4 |
| odin | 7 | 4 |
| javascript | 7 | 4 |
| typescript | 7 | 4 |
| ada | 8 | 3 |

## 9. Follow-up: findings 6.1 and 6.2 closed (2026-12-04)

Both findings are fixed in the shipped sets. The matrix still has 36 checked
cells: 11 C oracle fixtures and 25 translations, 140 skipped cells and 36
engine runs, and it still reports `rulesets: 36/36 agree`.

### 9.1 `Cyton_Unbounded_While` accepts the Python spelling

`reference/rules/tiger/tiger_style_cython.zibra` now carries two patterns under
the one id:

```
pe Cyton_Unbounded_While: while ( [1 true True] )
pe Cyton_Unbounded_While: while [True true 1] :
```

The first covers `while (1):`, `while (true):` and `while (True):`. The second
covers `while True:`, `while true:` and `while 1:`. The header records the two
heads and says that a non-constant condition is not reported. The shipped
fixture `tests/rulesets/unbounded_while/cython.pyx` now uses `while True:`, so
the matrix cell exercises the idiomatic Cython spelling instead of the C form.

Each spelling was run with the shipped set and query:

```
$ C_BASE=reference/upstream/rules zig-out/bin/zibra -n -Python \
      -f reference/rules/tiger/tiger_style_cython.zibra \
      -c 'ps json Cyton_Unbounded_While' <fixture>
```

| fixture line 3 | result |
|---|---|
| `while True:` | reported line 3 |
| `while true:` | reported line 3 |
| `while 1:` | reported line 3 |
| `while (True):` | reported line 3 |
| `while (true):` | reported line 3 |
| `while (1):` | reported line 3 |
| `while not done:` | not reported |

### 9.2 The C function-length boundary matches the other sets

`reference/rules/tiger/tiger_style_c.zibra` now uses

```
pe Tiger_Function_Length: k:@ident ( .* ) { .* } <1> @1 (.lnr - :k.lnr >= 70)
```

the same head-relative boundary as Rust, Java and Python, instead of
`@6 (.range >= 70)`. The investigation found that `.range` is the closing
brace line minus the opening brace line. It is not an inclusive head-to-brace
span. With the brace on the line after the head, a 70-line function has
`.range == 69`. Lowering the threshold to 69 would be correct for that layout
but would fire one line early when `{` shares the head line. Comparing the
closing brace line with the head line removes the layout dependence.

The four `tests/rulesets/function_length/` fixtures now put the closing brace
70 lines below the head, down from 73 to 74. The matrix therefore checks the
boundary, not a span where every set already agreed. The `function_length` rows
remain OK: C `2->2`, Rust `2->2`, Java `3->3`, Python `2->2`.

The manual boundary fixtures (head on line 1, or line 2 for Java, and a
following `def` for Python) give:

| fixture | 69 lines | 70 lines |
|---|---|---|
| C | not reported | `Tiger_Function_Length` on line 1 |
| Rust | not reported | `Tiger_Function_Length` on line 1 |
| Java | not reported | `Tiger_Function_Length` on line 2 |
| Python | not reported | `Tiger_Function_Length` on line 1 |

### 9.3 Gates

All commands ran from the worktree with `C_BASE=reference/upstream/rules`.

| command | exit |
|---|---:|
| `zig build --release=safe -j1` | 0 |
| `zig build test-src --release=safe -j1` | 0 |
| `zig build style-gate --release=safe -j1` | 0 |
| `zig build test-rulesets --release=safe -j1` | 0 |

`test-src` prints the expected parser diagnostic
`error: the number of \( (1) and \) (0) meta-symbols don't match` from a test
that checks that message. The build exit status is still 0.

### 9.4 What is still imprecise

The C length rule still matches any `name ( ... ) { ... }` token shape. A
long block that is not a function can therefore be reported. The C set has no
negative exclusion for control-flow heads.

Its boundary is now the same
head-relative measurement as the other three sets.

The Cython loop patterns
match only the constant spellings above. The token pattern ignores whitespace
before the colon, so `while True :` is reported. `while TRUE:` is not.

As in the rest of the matrix, no translation is compiled or run in its own
language.

Section 8 is the later tree: its 79 checked cells still agree after this fix.

## 10. Follow-up: Zig recursion, length and assertions (2026-12-04)

`reference/rules/main/tiger_zig.zibra` now carries the four rules that an
earlier revision left out. That revision dropped them because the C-shaped head
matched non-functions. The new head is anchored on the literal `fn`, the same
shape the Rust set uses. The return type is kept out of the parameter match by
the negative range:

```
pe Zig_Recursion: fn x:@ident ^[( \; { }]* ( .* ) ^[\; { } = fn if for while switch orelse catch else]* { .* :x ( .* ) .* }
pe Zig_Function_Length: k:@ident . ^[( \; { }]* ( .* ) ^[\; { } = fn if for while switch orelse catch else]* { .* } <1> @1 (:k.txt == "fn" && .lnr - :k.lnr >= 70)
pe Zig_No_Assertions: k:@ident . ^[( \; { }]* ( .* ) ^[\; { } = fn if for while switch orelse catch else]* { ^/assert* } <1> @1 (:k.txt == "fn")
pe Zig_Single_Assertion: k:@ident . ^[( \; { }]* ( .* ) ^[\; { } = fn if for while switch orelse catch else]* { ^/assert* /assert ^/assert* } <1> @1 (:k.txt == "fn")
```

The head accepts `fn name ( parameters ) return-type { body }`. The negative
range rejects `;`, braces, `=` and the keywords that open another braced block
(`fn if for while switch orelse catch else`), so a return type cannot run into
the next declaration. `k:@ident` binds the literal `fn` and `:k.txt == "fn"`
rejects any other head. `Zig_Recursion` uses the literal `fn` directly.
Assertions are the tokens that start with `assert`, which includes
`std.debug.assert`.

### 10.1 Candidate counts

The old C-shaped head counts are not a function review list. The two patterns
were measured on this tree with the old forms
`x:@ident ( .* ) { .* :x ( .* ) .* }` and `@ident ( .* ) { ^assert* }`:

| rule | old C-shaped head | new `fn`-anchored head |
|---|---:|---:|
| recursion | 4 | 114 |
| function length | 0 | 13 |
| no assertions | 33 | 715 |
| single assertion | 2 | 888 |

The historical counts recorded when the rules were dropped were 1,715
recursion candidates and 4,578 assert-free candidates. That run used the C head
`@ident ( .* ) { .* }`, which can start at any identifier and consume later
braces. The old-shape run above reproduces the failure at a smaller scale. Its
four recursion matches begin on continuation lines or inside string fixtures,
not on function heads:

```
tools/coverage.zig:209        ) !std.StringHashMap(bool) {
tools/macho_audit.zig:124     ) !std.StringHashMap(void) {
tools/pe_audit.zig:208        fn parse_exports(allocator: std.mem.Allocator, input: []const u8) !std.StringHashMap(void) {
tools/prepare.zig:71          ) !std.StringHashMap(void) {
```

The old no-assertion matches include embedded C inside a Zig string literal:

```
src/testing/differential.zig:332   \\void release(void *p) { free(p); }
src/testing/differential.zig:333   \\int compute(int value) {
```

The new run reports 1,730 matches in total: 114 + 13 + 715 + 888. Every one of
the 1,730 begins on a line that contains `fn`. The check read the source line
named by each `ps json` match.

The 715 and 888 assertion counts are a large review list, but they are
functions. This tree has many small helpers with no assertion or one assertion.
The baseline records them, so a new function without an assertion is a
regression.

### 10.2 Fixtures and matrix cells

Four Zig fixtures were added, one for each new rule, under the existing
violation directories:

| fixture | marked line |
|---|---|
| `tests/rulesets/recursion/zig.zig` | `fn factorial(n: u32) u32 {` |
| `tests/rulesets/function_length/zig.zig` | `fn long_body(value: i32) i32 {` (closing brace 70 lines below) |
| `tests/rulesets/no_assertions/zig.zig` | `fn double_value(value: i32) i32 {` |
| `tests/rulesets/single_assertion/zig.zig` | `fn halve(value: i32) i32 {` |

The four matrix rows are `recursion/zig -> Zig_Recursion`,
`function_length/zig -> Zig_Function_Length`,
`no_assertions/zig -> Zig_No_Assertions` and
`single_assertion/zig -> Zig_Single_Assertion`. The run:

```
violation                language   expected id                    found ids                                line        verdict
recursion                zig        Zig_Recursion                  Zig_Recursion(1),Zig_No_Assertions(1)    2->2        OK
no_assertions            zig        Zig_No_Assertions              Zig_No_Assertions(1)                     2->2        OK
single_assertion         zig        Zig_Single_Assertion           Zig_Single_Assertion(1)                  2->2        OK
function_length          zig        Zig_Function_Length            Zig_Function_Length(1),Zig_No_Assertions(1) 2->2        OK
```

The full run is now:

```
rulesets: 83/83 agree
rulesets: 11 C oracle fixture(s), 93 skipped cell(s), 83 run(s)
```

A clean fixture with two assertions, no recursion and five lines reports none
of the four rules. Each query prints no `"line"` record:

```
$ C_BASE=reference/upstream/rules zig-out/bin/zibra -n \
      -f reference/rules/main/tiger_zig.zibra \
      -c 'ps json Zig_Recursion' /tmp/opencode/zig_clean_fixture.zig
$ ... (the same for Zig_Function_Length, Zig_No_Assertions, Zig_Single_Assertion)
```

### 10.3 Baseline

`reference/rules/main/tiger_zig.baseline` grew from 6 rules and 502 matches to
10 rules and 2,232 matches. The six old rows did not change. The four new rows
are the counts in the table above:

| rule | old baseline | new baseline |
|---|---:|---:|
| `Zig_Allocation` | 334 | 334 |
| `Zig_Catch_Empty` | 15 | 15 |
| `Zig_Catch_Unreachable` | 18 | 18 |
| `Zig_Function_Length` | absent | 13 |
| `Zig_No_Assertions` | absent | 715 |
| `Zig_Page_Allocator` | 11 | 11 |
| `Zig_Recursion` | absent | 114 |
| `Zig_Single_Assertion` | absent | 888 |
| `Zig_Unbounded_While` | 123 | 123 |
| `Zig_Unbounded_While_One` | 1 | 1 |

The baseline was regenerated with
`scripts/tiger_style.sh zig-out/bin/zibra reference/rules/main/tiger_zig.baseline --write src tools web integrations`.

### 10.4 Gates

All commands ran from the worktree with `C_BASE=reference/upstream/rules`.

## 11. Go, Kotlin and C# function rules (2026-12-04)

This section closes the gap recorded in §8: the Go, Kotlin and C# sets carried
only their unbounded-loop rule among the language-neutral checks. Each set now
defines the function-shaped rules its syntax and idiom can express, using the
anchored head form of `tiger_style_rust.zibra`.

| language | new ids | head |
|---|---|---|
| Go | `Go_Recursion`, `Go_Function_Length` | `func name [type parameters] ( parameters ) results { body }` |
| Kotlin | `Kotlin_Recursion`, `Kotlin_Function_Length`, `Kotlin_Assertions`, `Kotlin_Single_Assertion` | `fun name ( parameters ) [: type] { body }` |
| C# | `CSharp_Recursion`, `CSharp_Function_Length`, `CSharp_Assertions`, `CSharp_Single_Assertion` | `name ( parameters ) { body }`, with the token before the name bounded by `^[new record class struct interface enum]` |

The Kotlin assertion rules count the calls `require(`, `check(`,
`assert(` and `requireNotNull(`. The C# assertion rules count the `Assert` token
in `Debug.Assert(`, `Trace.Assert(` and `Contract.Assert(`. The absence
patterns treat any of those tokens in the body as an assertion.

A variable with one of the names hides a missing assertion. The single patterns
require the following `(`.

The three length rules compare the closing brace line with the head line. They
report at 70 or more physical lines below it, the same boundary as C, Rust, Java
and Python.

C# has no function keyword, so the head is a shape. The negative range before
the name rejects `new`. A `new Thing(...) { ... }` form is an object or
collection initializer, not a method.

The same range rejects the type keywords before a primary constructor. Without
the `new` exclusion, the assertion rule reported the two initializer heads in
the probe below as functions. With it, only the two real methods are reported.

Generic methods (`Name<T>(...)`) have `<` between the name and `(`, so they are
not matched.

### 11.1 The rule left out

`Go_No_Assertions` and `Go_Single_Assertion` do not ship. Go has no assertion
statement and no standard assertion macro. `testing.T` reports a failure with
`Error`, `Errorf`, `Fatal`, `Fatalf`, `Fail` and `FailNow`.

Those are test results, not preconditions or postconditions, and they have no
`assert` token to count. A search of the repository's Go fixtures finds no
`assert` or `Assert` token outside the `expect: assertions` comment. It also
finds no `t.Error`/`t.Fatal` call.

A per-function rule keyed on those method names would measure test reporting,
not Tiger Style assertions. The set says so in its header and leaves the rule
out.

A generic Go method with a receiver (`func (r T) name(...)`) also has no
`func name` head and is not measured. Kotlin extension functions bind the
receiver as the name.

Their length and assertions are measured, but a call to their own name is not
reported as recursion. These are recorded limits, not silent omissions.

### 11.2 Fixtures and matrix

The new violating fixtures each carry `ruleset:match` on the line the rule must
report:

| violation | fixture | line |
|---|---|---:|
| `recursion` | `tests/rulesets/recursion/go.go` | 4 |
| `recursion` | `tests/rulesets/recursion/kotlin.kt` | 2 |
| `recursion` | `tests/rulesets/recursion/csharp.cs` | 2 |
| `function_length` | `tests/rulesets/function_length/go.go` | 4 |
| `function_length` | `tests/rulesets/function_length/kotlin.kt` | 2 |
| `function_length` | `tests/rulesets/function_length/csharp.cs` | 2 |
| `no_assertions` | `tests/rulesets/no_assertions/kotlin.kt` | 2 |
| `no_assertions` | `tests/rulesets/no_assertions/csharp.cs` | 2 |
| `single_assertion` | `tests/rulesets/single_assertion/kotlin.kt` | 2 |
| `single_assertion` | `tests/rulesets/single_assertion/csharp.cs` | 4 |

The count before this change was 79 checked cells: 11 C oracle fixtures and 68
translations, 97 skipped cells and 79 runs. The three sets contributed one loop
cell each and no function-shaped cell. After adding the ten rows above, the run
reports `rulesets: 89/89 agree`: 11 C oracle fixtures and 78 translations, 87
skipped cells and 89 runs.
`src/rulesets_test.zig` gains the guard that every matrix id appears in the set
file the row names. It expects 89 checked rows and zero skipped rows.

Each new violating fixture reports its id on the marked line. These clean probes
report nothing for the new ids:

| language | clean probe | result |
|---|---|---|
| Go | a short non-recursive `doubleValue` | none |
| Kotlin | a short non-recursive `halve` with `require` and `check` | none |
| C# | a short non-recursive `Halve` with `Debug.Assert` and `Trace.Assert` | none |

### 11.3 Counts on the repository's own fixtures

Before this change the three sets defined no recursion, length or assertion id,
so each candidate count was zero. After the change, the pre-existing fixtures
give these per-rule counts:

| id | matches | lines |
|---|---:|---|
| `Go_Recursion` | 1 | `src/lsp/fixtures/go.go:6` |
| `Go_Function_Length` | 0 | - |
| `Kotlin_Recursion` | 1 | `src/lsp/fixtures/kotlin.kt:3` |
| `Kotlin_Function_Length` | 0 | - |
| `Kotlin_Assertions` | 3 | `src/lsp/fixtures/kotlin.kt:3,6`, `tests/rulesets/unbounded_while/kotlin.kt:2` |
| `Kotlin_Single_Assertion` | 0 | - |
| `CSharp_Recursion` | 1 | `src/lsp/fixtures/csharp.cs:4` |
| `CSharp_Function_Length` | 0 | - |
| `CSharp_Assertions` | 3 | `src/lsp/fixtures/csharp.cs:4,7`, `tests/rulesets/unbounded_while/csharp.cs:2` |
| `CSharp_Single_Assertion` | 0 | - |

A C# probe with five non-function block heads (`foreach`, `lock`, `using`,
`catch`, `fixed`) and three `new` initializers reported only its two real
methods. The assertion rule reported two heads. The recursion and length rules
reported none. The same probe without the `new` exclusion reported the two
`new` initializer heads as methods, which is why the exclusion stays.

### 11.4 Gates

All commands ran from the worktree with `C_BASE=reference/upstream/rules`:

| command | exit |
|---|---:|
| `zig build --release=safe -j1` | 0 |
| `zig build test-src --release=safe -j1` | 0 |
| `zig build test-rulesets --release=safe -j1` | 0 |
| `zig build style-gate --release=safe -j1` | 0 |

`test-src` still prints the expected parser diagnostic
`error: the number of \( (1) and \) (0) meta-symbols don't match` from a test
that checks that message. The build exit status is 0. `style-gate` prints every
new rule at its baseline count, for example `Zig_Recursion 114/114`.

`nozlop/zig-out/bin/nozlop --config docs/nozlop.conf` on the two documents
changed here exits 0.

### 10.5 What is still imprecise

The `fn` head is a token shape, not a parser. A function whose parameter list
or return type contains a brace is not matched, so none of the four rules
measures it. Zig's `test "name" { ... }` blocks are not functions and are not
counted, so assertions inside a test are not considered.

A call to a different function with the same name in the same scope is
indistinguishable from a recursive call. The length rule uses the brace that
closes the body and the `fn` line, the same boundary as C, Rust and Java. A
body with the opening brace on the head line and the closing brace 70 lines
below is reported.

Assertion presence is a token prefix. `std.testing.expect` is not counted, and
a local helper named `assert` is. As everywhere in this matrix, no Zig fixture
is compiled or run.

`test-src` prints the expected parser diagnostic
`error: the number of \( (1) and \) (0) meta-symbols don't match` from the test
that checks that message. The exit status is still 0.

No translation is compiled or run in its own language. These rules are review
candidates, not a conformance certificate.

## 12. A dedicated C++ set with allocation coverage (2026-12-09)

`src/lang/cpp.zig` selected `tiger_style_c`, and the C allocation rule is
`[malloc calloc realloc free] (`. C++ allocates with `new`, `delete`, the
standard smart-pointer factories and types, and standard container construction
and growth. None of those tokens is in the C rule, and `new` cannot appear in
the C rule without also matching the ordinary C identifier `new`. The C++
extensions now select a set of their own, `tiger_style_cpp`, whose main
addition is allocation coverage.

### 12.1 Ids

`reference/rules/tiger/tiger_style_cpp.zibra` carries every C-set rule, the C
`Tiger_Allocation` replaced by `Cpp_Allocation_Call`, and seven C++ allocation
rules. The neutral and C-family ids are unchanged, so the C report stays the
oracle for them.

| id | pattern | reports |
|---|---|---|
| `Tiger_Recursion` | `x:@ident ( .* ) { .* :x ( .* ) .* }` | a direct call to the function's own name |
| `Tiger_Function_Length` | `k:@ident ( .* ) { .* } <1> @1 (.lnr - :k.lnr >= 70)` | a body 70 or more lines below its head |
| `Tiger_No_Assertions` | `@ident ( .* ) { ^assert* }` | a function body with no `assert` token |
| `Tiger_Single_Assertion` | `@ident ( .* ) { ^assert* assert ^assert* }` | a body with exactly one `assert` token |
| `Tiger_Unbounded_While` | `while ( [1 true] )` | an unconditional `while` |
| `Tiger_Unbounded_For` | `for ( \; \; )` | an empty `for` header |
| `Tiger_Compound_Condition` | `if ( .* [&& \|\|] .* )` | a compound `if` condition |
| `Tiger_Goto` | `goto` | a `goto` |
| `Tiger_Preprocessor_Macro` | `[\#define \#undef]` | a macro definition |
| `Tiger_Preprocessor_Conditional` | `[\#if \#ifdef \#ifndef \#elif \#else \#endif]` | a conditional block |
| `Cpp_Allocation_New` | `new` | `new T`, `new T[n]`, placement `new (p) T`, `operator new` |
| `Cpp_Allocation_Delete` | `^= delete` | `delete`, `delete[]`, not `= delete` |
| `Cpp_Allocation_Call` | `[malloc calloc realloc free] (` | the C family in C++ |
| `Cpp_Make_Shared` | `make_shared [< (]` | `std::make_shared<T>(...)` and `make_shared(...)` |
| `Cpp_Make_Unique` | `make_unique [< (]` | `std::make_unique<T>(...)` and `make_unique(...)` |
| `Cpp_Container_Construction` | `std s:@oper [vector string map unordered_map list] @0 (:s.txt == "::")` | `std::vector`, `std::string`, `std::map`, `std::unordered_map`, `std::list` |
| `Cpp_Container_Growth` | `\. [push_back emplace_back resize reserve append insert] (` | a growth call on any receiver |
| `Cpp_Smart_Pointer` | `[shared_ptr unique_ptr weak_ptr] <` | `std::shared_ptr<T>`, `std::unique_ptr<T>`, `std::weak_ptr<T>` |

The separator is a bound `@oper` constrained to `::`: a literal `::` in a
pattern is read as two name bindings, the same reason the Odin head binds its
separator. `@0` reports the match from the `std` token, so the reported line is
the declaration line.

### 12.2 What measurement changed

Three suggested forms did not survive the probe. No id was dropped.

| suggested | shipped | reason |
|---|---|---|
| `Cpp_Make_Shared` / `Cpp_Make_Unique`: `[make_shared make_unique] (` | `make_shared [< (]`, `make_unique [< (]` | the standard call is `std::make_shared<T>(...)`, where `<` sits between the name and `(`; the `(`-only form matched none |
| `Cpp_Container_Construction`: `... <` | `std:: ...` without `<` | `std::string` has no template argument list, so the `<` form missed `std::string label` |
| `Cpp_Allocation_Delete`: `delete` | `^= delete` | `void f() = delete;` is a deleted function, not a free; the negative predecessor removes it |

The container rule matches the type name rather than the `<`, so
`std::vector<std::string>` reports both names. That is two review sites in one
declaration, not a duplicate.

### 12.3 Fixtures and counts

`tests/rulesets/allocation/cpp.cpp` and `cpp.cc` are the two C++ allocation
fixtures. Every marked line is the line the rule reports. `cpp.cpp` is the
fixture the matrix cell runs; the harness names a fixture `<language>.<ext>`, so
the matrix language row is `cpp` (the registry alias for `c++`) and the fixture
is `cpp.cpp`. `cpp.cc` exercises the same rules through different constructs and
is measured here.

| id | `allocation/cpp.cpp` | `allocation/cpp.cc` |
|---|---:|---:|
| `Cpp_Allocation_New` | 1 (line 14) | 1 (line 21) |
| `Cpp_Allocation_Delete` | 1 (line 25) | 1 (line 21) |
| `Cpp_Allocation_Call` | 2 (lines 27, 28) | 0 |
| `Cpp_Make_Shared` | 1 (line 23) | 0 |
| `Cpp_Make_Unique` | 0 | 1 (line 15) |
| `Cpp_Container_Construction` | 1 (line 21) | 3 (line 16 twice, line 19) |
| `Cpp_Container_Growth` | 1 (line 22) | 2 (lines 17, 20) |
| `Cpp_Smart_Pointer` | 0 | 1 (line 18) |

`src/lsp/fixtures/cpp.cpp` now reports `Tiger_Recursion` 1,
`Tiger_No_Assertions` 2, `Cpp_Allocation_New` 1 and `Cpp_Allocation_Delete` 1.
The C set reported two of the four: no allocation id, because its rule is the
`malloc` family.

A 42-line probe with `new`, `new[]`, placement `new`, `delete`, `delete[]`, the
C calls, both factories, all five container names, six growth methods and three
smart-pointer types reports 3, 3, 2, 1, 1, 7, 8 and 3 matches for the eight
allocation ids in table order. A second, 64-line negative probe holds
`= delete` twice, identifiers `new_count`, `new_value`, `deleted` and
`deleted_count`, `std::array`, `std::string_view`, and `std::set::insert`. The
rules report `new` 4, `delete` 4, both factories 1 each, the container 4, growth
7 and the smart pointer 4. Every one of those matches is a `new`/`delete`
expression, a factory call, a standard container type or a growth call; no match
is an identifier, a deleted function or a fixed-size type. That is what rules
out a rule dominated by non-allocation matches.

### 12.4 Matrix

Eleven cells were added for the C++ set: one for each violation the set
expresses. The `allocation` cell expects `Cpp_Allocation_New`; the other ten
expect the ids the set shares with the C set. Every new fixture is
`tests/rulesets/<violation>/cpp.cpp`.

| violation | expected id | fixture line |
|---|---|---:|
| `allocation` | `Cpp_Allocation_New` | 14 |
| `compound_condition` | `Tiger_Compound_Condition` | 4 |
| `function_length` | `Tiger_Function_Length` | 2 |
| `goto` | `Tiger_Goto` | 5 |
| `no_assertions` | `Tiger_No_Assertions` | 2 |
| `preprocessor_conditional` | `Tiger_Preprocessor_Conditional` | 2 |
| `preprocessor_macro` | `Tiger_Preprocessor_Macro` | 2 |
| `recursion` | `Tiger_Recursion` | 2 |
| `single_assertion` | `Tiger_Single_Assertion` | 3 |
| `unbounded_for` | `Tiger_Unbounded_For` | 4 |
| `unbounded_while` | `Tiger_Unbounded_While` | 4 |

All eleven report their id on the marked line. The full run is
`rulesets: 104/104 agree`: 11 C oracle fixtures, 83 skipped cells and 104 runs,
up from 93/93 with 11 C oracle fixtures, 83 skipped cells and 93 runs. The
`cpp` language row raises the harness language count from 16 to 17, so
`scripts/test_rulesets.sh` stops at 17 languages instead of 16.
`src/rulesets_test.zig` now requires 104 checked matrix ids and no skipped id,
and its shipped list includes `tiger/tiger_style_cpp.zibra`.

### 12.5 Wiring

* `src/lang/language.zig`: `ruleset.tiger_style_cpp`, in `all`.
* `src/lang/cpp.zig`: `tiger_style_ruleset = tiger_style_cpp`, and the
  `manual-memory` advisory lists both C sets in `affects`.
* `src/driver/rulesets.zig`: the `c++` row names `tiger/tiger_style_cpp.zibra`;
  `.cpp`, `.cc`, `.cxx`, `.hpp`, `.hh`, `.hxx`, `.c++`, `.h++`, `.cu` and
  `.cuh` resolve to it. Objective-C keeps the C set.
* `scripts/zibra_hook.sh`: the C++ extensions select the new set, and the rule
  loop runs it.
* `src/mcp/engine.zig`: `cpp_rules` replaces `c_rules` for `c++`, with one
  distinct JSON name per allocation kind. The engine renames a repeated `pe`
  name, so the names are distinct rather than one `allocation` name.

### 12.6 Limits

The declaration rules report the review site, not a proof of allocation. A
`std::vector<int> values;` or `std::shared_ptr<T> held;` may allocate nothing
until it grows or is assigned, and a container or pointer in a parameter or
return type allocates nothing at all. `std::array` and `std::string_view`
allocate nothing and are not reported. The rule requires the `std::` qualifier;
an unqualified `vector<int>` after `using namespace std;` and a user template
named `vector` are not reported. A growth method is matched on any receiver, so
a user method named `insert` or `append` counts. Placement `new` and a replaced
`operator new` are reported as `new`. `malloc` and `free` may be user functions,
and a mismatched pair is a review question the token pattern cannot settle.
Whether a site runs only during initialization, and whether every path releases
it, needs data-flow analysis. Constructors and destructors name a type, so they
are not `@ident` heads and are not measured by the function rules; an
out-of-line `Type::method` is measured on the method name.

### 12.7 Gates

All commands ran in the worktree from `9957bab5`, with
`C_BASE=reference/upstream/rules` where the harness needs it.

| command | exit |
|---|---:|
| `zig build --release=safe -j1` | 0 |
| `zig build test-src --release=safe -j1` | 0 |
| `zig build test-rulesets --release=safe -j1` | 0 |
| `zig build style-gate --release=safe -j1` | 0 |

`test-src` prints the expected parser diagnostic
`error: the number of \( (1) and \) (0) meta-symbols don't match`; the exit
status is 0. `style-gate` reports every Zig rule at its baseline count.

No nozlop binary is present in this checkout (`nozlop/` holds only the
documentation, and no executable is on `PATH`), so
`nozlop --config docs/nozlop.conf` was not run. No claim is made about that
gate.

## 13. Manual allocator coverage (2026-12-09)

### 13.1 Scope

A per-site allocation rule is kept only for a language where the author chooses
the allocation lifetime. Those languages are Rust, Zig, Odin, Ada and Cython.
Java, Kotlin, C#, JavaScript, TypeScript, Python, Swift, Haskell and Go are
garbage collected or reference counted. D is garbage collected by default. The
runtime owns each object in those languages. A per-site rule would report
allocation the author does not control, so the finding has no action. Those
sets keep the allocation coverage they shipped with. This change adds no
pattern, fixture or matrix cell for them. The C and C++ sets belong to a
separate change.

### 13.2 Rules and counts

`repo` counts the tracked source files of the language outside
`tests/rulesets/`. For Zig it is the style-gate corpus, which excludes
generated trees. `sample` is a small realistic file per language. `fixture` is
the matrix fixture.

| Set | Id | Forms added or reviewed | repo | sample | fixture |
|---|---|---|---:|---:|---:|
| Rust | `Tiger_Allocation` | `Box::new(`, `Vec::new(`, `String::new(`, `Vec::from(`, `String::from(`, `with_capacity(`, `to_string(`, `to_owned(`, `to_vec(`, `vec!` | 3 | 8 | 5 |
| Zig | `Zig_Allocation` | `dupeSentinel(`, `allocPrintSentinel(`, `allocSentinel(`, `allocWithOptions(`, `alignedAlloc(` | 371 | 3 | 5 |
| Odin | `Odin_Allocation` | `new_clone(`, `make_slice(`, `make_map(` | 2 | 5 | 5 |
| Ada | `Tiger_Allocation`, `Tiger_Allocation_Call` | `New_String(` (`new` and the C calls were covered) | 1, 0 | 1, 2 | 1, 1 |
| Cython | `Cyton_Allocation` | `PyMem_Realloc(`, `PyMem_Calloc(`, `PyObject_Malloc(`, `PyObject_Realloc(`, `PyObject_Calloc(`, `PyObject_Free(`, `PyObject_New(`, `PyObject_NewVar(` | 0 | 8 | 4 |

The Zig count is the style-gate baseline. It moves from 334 to 371. Every
added Zig match is a call to one of the new entry points, measured one token at
a time: `dupeSentinel(` 32, `allocSentinel(` 2, `alignedAlloc(` 2,
`allocPrintSentinel(` 1, `allocWithOptions(` 0 on this tree. The fixture
contains one of each form.

The Rust repository matches are `vec!` in `integrations/zed/src/lib.rs`, and
`Box::new` and `Vec::with_capacity` in `src/lsp/fixtures/rust.rs`. The Odin
matches are `make` and `delete` in `src/lsp/fixtures/odin.odin`. The Ada match
is `new Buffer` in `src/lsp/fixtures/ada.adb`.

### 13.3 Forms left out

| Language | Form | Reason |
|---|---|---|
| Rust | `Rc::new`, `Arc::new` | They allocate, but shared ownership is reference counted, outside this manual-allocator rule. |
| Rust | `Vec::new`, `String::new` as allocation sites | They create an empty value and do not allocate. The form stays in the rule because `new` is the constructor the pattern names, and the limit is recorded in the set file. |
| Zig | `Allocator` | On this tree the matches are type annotations and declarations, not allocation sites. |
| Zig | `std.heap` | On this tree the matches are imports and type names, not allocation sites. |
| Zig | `allocator.alloc(` | `alloc(` already matches it. A second pattern would double the count. |
| Zig | `resize(` | It resizes in place and returns false instead of allocating. Its matches were allocator interface definitions. |
| Zig | `remap(` | It may relocate, but its only matches were allocator interface definitions, not call sites. |
| Odin | `append(` | A growth site, not an allocator entry point. The token shape does not distinguish a dynamic array from a fixed slice. |
| Odin | `mem.alloc(` | Not an Odin library entry point. An allocator is reached through `context` or a named `mem.Allocator` value. |
| Odin | `context.allocator` | It names the allocator handle. It does not allocate. |
| Ada | `Unchecked_Deallocation` | It frees memory. It is not an allocation. `Tiger_Unchecked` already reports the instantiation. |
| Ada | Container `Append` | Ada names are case insensitive. A text pattern would also report an unrelated procedure called `Append`. |
| Cython | `alloca(` | It extends the stack, not the heap. |

A second `pe Tiger_Allocation:` line does not extend the Rust rule. The engine
renames a repeated id to `_Tiger_Allocation`, as the Cython set shows for
`Cyton_Unbounded_While`. The multi-token Rust forms are therefore added to the
same rule from the program block in the set file. That block is text in the
shipped `.zibra` file, and the guard test reads it there.

### 13.4 Matrix and fixtures

One cell is added: `allocation rust Tiger_Allocation`, with
`tests/rulesets/allocation/rust.rs` and `ruleset:match` on the `vec!` line.
The Zig, Odin, Ada and Cython fixtures keep their ids. The Zig, Odin and
Cython marked line now names a new form (`allocSentinel`, `new_clone` and
`PyObject_New`). The Ada marker stays on `new`, and a `New_String` line is
added beside it. The excluded languages have no new cell, and their fixtures
are unchanged.

The guard test counts one defined id for each matrix row. It now expects 105
rows: 104 before this change, one of them the C++ row from section 12, plus the
Rust allocation row. The matrix run reports `105/105 agree`, 11 C oracle
fixtures, 82 skipped cells and 105 runs.

Gates: `zig build`, `zig build test-src`, `zig build test-rulesets` and
`zig build style-gate` with `--release=safe -j1` each exit 0. The style-gate
baseline changes only `Zig_Allocation`, from 334 to 371.

The `nozlop` check did not run. The binary was absent from
`/tmp/opencode/nozlop/zig-out/bin/nozlop` and from
`/home/a/research/zibra/nozlop/zig-out/bin/nozlop`, and the name was absent
from `PATH`; the checkout at `/home/a/research/nozlop` holds documentation only.
No run records an exit 0 here, and none is claimed.
