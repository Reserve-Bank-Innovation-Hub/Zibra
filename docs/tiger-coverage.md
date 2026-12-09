# Tiger Style coverage of the shipped rule sets

This records which rules of the starter `RULES.md` appear in the original
TigerBeetle document, and which of them the shipped Zibra rule sets check. The
upstream document was read from
`https://raw.githubusercontent.com/tigerbeetle/tigerbeetle/main/docs/TIGER_STYLE.md`
on 2026-12-03. Line numbers below refer to that copy.

The starter `RULES.md` is not in this repository. Its R1 to R9 are a stricter
derived set. Several rules carry upstream wording, and several do not.

## Where each rule comes from

| Rule | In the upstream document | Status |
|---|---|---|
| R1 control flow | Partly. Line 90 says do not use recursion. `goto`, `setjmp`, `longjmp`, exceptions and the acyclic call graph are absent. | Recursion is upstream. The rest is the starter's addition. |
| R2 loop bounds | Partly. Line 97 requires a fixed upper bound, and line 100 allows an asserted event loop. The header-visible bound and the counter rules are absent. | Bound is upstream. The specifics are the starter's. |
| R3 allocation | Yes. Lines 151 to 152 require static allocation at startup. The `init` naming convention is absent. | Upstream. |
| R4 70 lines | Partly. Lines 162 to 163 set 70 physical lines for each function. `clang-format` and one statement for each line are absent. | Length is upstream. The measurement details are the starter's. |
| R5 assertions | Yes. Lines 104 to 142 set the two-assertions average. Line 120 permits a blatantly true assertion as documentation. | Density is upstream. The tautology exclusion is the starter's. |
| R6 scope | Yes. Line 158 asks for the smallest scope. The `static` file-scope rule is absent. | Scope is upstream. The global rule is the starter's. |
| R7 return values | Partly. Line 109 asks to assert arguments and return values. The use-or-discard rule is absent. | Asserting is upstream. The rest is the starter's. |
| R8 pointers | No. The two pointer lines (381, 383) describe in-place initialization. | The starter's addition. |
| R9 one static ELF | Partly. Line 177 requires all warnings at the strictest setting. Static linking, vendoring and submodules are absent. | Warnings are upstream. The rest is the starter's. |

## What the shipped Tiger sets check

`main/tiger_style.zibra`, the language-neutral set:

| Pattern | Checks |
|---|---|
| `Tiger_Recursion` | A direct call to the function's own name inside its body. |
| `Tiger_Function_Length` | A brace-delimited body spanning 70 or more physical lines. |
| `Tiger_No_Assertions` | A body with no token that starts with `assert`. |
| `Tiger_Single_Assertion` | A body with exactly one such token. |
| `Tiger_Unbounded_While` | `while ( true )` and `while ( 1 )`. |
| `Tiger_Compound_Condition` | An `if` condition that contains `&&` or `||`. |
| `Tiger_Allocation` | A call to `malloc`, `calloc`, `realloc` or `free`. |

`tiger/tiger_style_c.zibra` adds `Tiger_Goto`, `Tiger_Unbounded_For` for
`for ( ; ; )`, and the two preprocessor rules.

`tiger/tiger_style_cpp.zibra` is the C++ variant. It repeats every rule of the C
set except `Tiger_Allocation`, which its `Cpp_Allocation_*` rules replace, and
adds the allocation sites the C tokens cannot see: `new` and `delete`, the
`std::make_shared` and `std::make_unique` factories, `std::vector`,
`std::string`, `std::map`, `std::unordered_map` and `std::list` construction,
container growth (`.push_back`, `.emplace_back`, `.resize`, `.reserve`,
`.append`, `.insert`), and smart-pointer types. `src/lang/cpp.zig` selects it, so
`.cpp`, `.cc`, `.cxx`, `.hpp`, `.hh`, `.hxx`, `.c++`, `.h++`, `.cu` and `.cuh`
run it instead of the C set. The C set still runs on `.c`, `.h`, `.m` and `.mm`.
A declaration may allocate nothing until it is assigned or grows, so the
container and smart-pointer rules report the declaration as the review site.
`std::array` and `std::string_view` allocate nothing and are not reported. The
unqualified `vector<int>` spelling after `using namespace std;` is not matched,
and neither is a container type assembled from a user template.

`main/tiger_zig.zibra` checks direct recursion, function length, assertion
presence and count, the unbounded while forms, allocation calls,
`page_allocator`, `catch unreachable` and `catch { }`.

`tiger/tiger_style_swift.zibra`, `tiger/tiger_style_d.zibra` and
`tiger/tiger_style_odin.zibra` repeat recursion, function length, assertion
presence and unbounded-loop checks with each language's own function head
(`func`, `name ( ... )`, `name :: proc`). Their allocation rules are the
language's own: `Array(` and `String(` construction and `.allocate(` for Swift,
`new`, `malloc`, `free` and the `GC` controls for D, and `make`, `new` and
`delete` for Odin. Each adds one language-specific review rule: Swift force
`try!`/`as!`, a D `cast`, and Odin `#no_bounds_check`.
`tiger/tiger_style_javascript.zibra` and `tiger/tiger_style_typescript.zibra`
repeat the control-flow, length, assertion, loop and allocation rules for a
`name ( parameters ) { body }` head and add `Tiger_Eval` and
`Tiger_Loose_Equality`. The TypeScript set also reports `: any` and `as any`.
Neither has a free rule: both languages are garbage collected.

`tiger/tiger_style_ada.zibra` checks `[procedure function] ... end name ;` bodies,
counts `pragma Assert`, reports a bare `loop` and `while True loop`,
`Tiger_Goto`, `Tiger_Unchecked` for an unchecked instantiation, and allocation
through `new` (not `is new`) or a C allocation call.

The C, Rust, Java, Python and Zig sets now share the R4 boundary. A function
whose body reaches 70 physical lines below its head is a violation.

C, Rust, Java and Zig compare the closing brace line with the head line. Rust,
Java and Zig use `.lnr - :k.lnr >= 70`. C uses
`k:@ident ... <1> @1 (.lnr - :k.lnr >= 70)`. Python compares the next `def`,
`class` or EOF line with the `def` line (`q.lnr - .lnr >= 70`). The C rule does
not use `.range`, which is the closing brace line minus the opening brace line.
That measurement would move the boundary when `{` shares the head line.

The C, Rust, Java and Python sets share the R4 boundary. A function whose body
reaches 70 physical lines below its head is a violation. C, Rust and Java
compare the closing brace line with the head line.

The C form is `k:@ident ... <1> @1 (.lnr - :k.lnr >= 70)`. Rust and Java use
`.lnr - :k.lnr >= 70`. Python compares the next `def`, `class` or EOF line with
the `def` line (`q.lnr - .lnr >= 70`).

The C rule does not use `.range`, which is the closing brace line minus the
opening brace line. That measurement would move the boundary when `{` shares
the head line.

The Go, Kotlin and C# sets now repeat the function-shaped rules their syntax can
express, with the same head-relative length boundary:

* Go checks `Go_Recursion` and `Go_Function_Length` on a `func name [type
  parameters] ( parameters ) results { body }` head. An anonymous function
  literal and a method with a receiver (`func (r T) name`) have no `func name`
  head and are not matched. Go has no assertion statement and no standard
  assertion macro. The `testing` package's `Error` and `Fatal` methods report
  test results, not preconditions or postconditions. This set therefore
  carries no assertion rule.
* Kotlin checks `Kotlin_Recursion`, `Kotlin_Function_Length`,
  `Kotlin_Assertions` and `Kotlin_Single_Assertion` on a `fun name (...) {
  body }` head. The assertion rules count `require(`, `check(`, `assert(` and
  `requireNotNull(`. An extension function binds its receiver as the name, and
  a generic declaration (`fun <T> name`) is not matched.
* C# checks `CSharp_Recursion`, `CSharp_Function_Length`, `CSharp_Assertions`
  and `CSharp_Single_Assertion` on a `name ( parameters ) { body }` head. C#
  has no function keyword, so the pattern bounds the token before the name with
  a negative range. That range rejects `new`, because an object or collection
  initializer is not a method. It also rejects the type keywords before a
  primary constructor. The assertion rules count the `Assert` token in
  `Debug.Assert(`, `Trace.Assert(` and `Contract.Assert(`. A generic method
  (`Name<T>(...)`) is not matched.

## What no Tiger set checks

- R1: `goto` outside C, C++ and Ada, `setjmp`, `longjmp`, exceptions as
  control flow, indirect and mutual recursion, and the acyclic call graph.
- R2: a bound that is visible in the header, the counter rules, do-while
  loops, `while let`, iterator bounds, and a counter modified in the body.
- R3: whether the allocation is inside an initialization routine, VLAs and
  `alloca`, and whether every path releases a `new` or `delete`. It also covers
  ownership of an Ada allocator or of a JavaScript or TypeScript object after
  `new`, and an allocation reached through a macro, which preprocessing hides.
- R4: the clang-formatted measurement, one statement for each line, and bodies
  with no recognized head. Examples are a JavaScript arrow function, an Ada
  specification, a Go method with a receiver, and a Kotlin extension, generic
  declaration or C# generic method.
- R5: the assertion average, tautological assertions, side-effect-free
  assertions, the recovery action, and assertion wrappers with another name.
- R6: the smallest scope rule in every form.
- R7: the use-or-discard rule for return values and parameter validation
  before first use.
- R8: pointer depth, pointer hiding, function pointers, closures, lambdas and
  virtual dispatch.
- R9: the ELF, static linking, vendoring, submodules and compiler warnings.

The Zig set uses an `fn`-anchored head, `fn name ( parameters ) return-type {
body }`, to express recursion, function length and assertion presence and
count. The negative range between `(` and `{` rejects `;`, braces, `=` and the
keywords that open another braced block. A return type therefore cannot run
into the next declaration. Measured on this tree, the four rules report 114
recursion candidates and 13 functions at or over 70 lines. The assertion rules
report 715 functions with no assertion and 888 with one. Every match begins on
a line that holds `fn`.

A head with a brace in its parameter list or return type, such as an anonymous
struct, is not matched. See
`docs/evidence/ruleset-differential-2026-12-04.md` §10.

An empty report is not a conformance certificate.

## The starter rules and NASA's Power of 10

The starter rules also match the ten rules of Holzmann's Power of 10 (IEEE
Computer, June 2006). Read from
`https://en.wikipedia.org/wiki/The_Power_of_10:_Rules_for_Developing_Safety-Critical_Code`
on 2026-12-03. The mapping is close, and it is not exact.

| Starter | Power of 10 | Difference |
|---|---|---|
| R1 | 1 | Exact on `goto`, `setjmp`, `longjmp` and direct or indirect recursion. The acyclic call graph is an implication, not a rule. |
| R2 | 2 | The starter allows an infinite event loop. Power of 10 has no such exception. The header-visible bound and the counter rules are the starter's. |
| R3 | 3 | Exact. The `init` naming convention is the starter's. |
| R4 | 4 | Power of 10 says one printed page, about 60 lines, one statement and one declaration for each line. The starter and TigerBeetle say 70 physical lines. |
| R5 | 5 | Exact on the two-assertion average and the recovery action. Power of 10 also forbids an assertion that a tool can prove can never fail, which is the starter's tautology rule. |
| R6 | 6 | Exact. The file-scope `static` rule is the starter's. |
| R7 | 7 | Exact on return values and parameter validation. The explicit discard forms are the starter's. |
| R8 | 9 | Exact on one level of dereference and on function pointers. Power of 10 also forbids hiding a dereference in a macro or a typedef. Closures, lambdas and virtual dispatch are not in Power of 10. |
| R9 | 10 | Exact on warnings at the most pedantic setting with zero warnings. The one static ELF, the vendored dependencies and the submodules are not in Power of 10. |
| none | 8 | Power of 10 limits preprocessing to header files and short macros. The starter table does not list this rule. |

The C Tiger set has two preprocessor patterns. Zibra therefore covers part of
Power of 10 rule 8, which the starter table does not list.

## The Power of 10 rule set

`reference/rules/p10/p10.zibra` is the shipped set for the ten rules. It is a
review set, not a proof.

It reports `goto`, `setjmp` and `longjmp`, and direct recursion. It reports
`while ( true )`, `for ( ; ; )`, and `for` loops with no comparison or an empty
step.
It reports allocation calls and function bodies of 60 or more lines. It reports
missing, single and tautological assertions. It reports single letter file-scope identifiers,
a dropped return value when the call opens a block, and unchecked pointer
parameters. It reports preprocessor
conditionals, `#pragma`, macros, `##`, dereference chains, `->` chains,
typedef-hidden pointers and function pointers.

Cobra's own P10 set went further in two places. It measured assertions as 2
percent of statements, not a count for each function. It also invoked
`scope_check` for rule 6, where this set has the single letter global pattern
only.

No pattern is claimed for indirect recursion and the call graph. The same
holds for loop bound proofs, one statement for each line, scope, return-value
checks, parameter validation, variable argument lists and compiler warnings.
