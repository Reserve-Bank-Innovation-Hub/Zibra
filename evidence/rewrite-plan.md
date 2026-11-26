# Interpreter rewrite plan

Goal: replace the translated engine with hand-written Zig that follows Tiger
Style, keeps byte-exact Cobra behavior, and is materially smaller.

## Where the 86,958 lines go

Measured with `tools/tiger_style_scan.zig` and `grep` over
`generated/src/cobra_*.zig`.

### 1. Translation artifacts — 12,052 lines (13.9 %)

| Pattern | Lines |
|---|---:|
| `continue :__zibra_machine` | 4,397 |
| `__zibra_pc = N;` | 3,919 |
| `_ = &x;` argument/`&` noise | 2,476 |
| `var x = arg_x;` parameter copies | 945 |
| hoisted `__zibra_v*` temporaries | 286 |

Every one of these disappears in a hand rewrite: no goto lowering, no PC
switch, no copy-to-local idiom.

### 2. Duplicated C interface prelude — 4,188 lines (4.8 %)

Each unit repeats the same libc/typedef block. Sum of the lines before the
first function per unit: 4,188 (`cobra_heap` 437 and `cobra_prep` 512 are the
largest).

`cobra_stub.zig` is the extreme: **24 C lines become 1,443 Zig lines**, all of
which are declarations —

```
384 extern fn decls
 60 extern var decls
 38 extern structs
  7 @compileError stubs
  4 real function bodies
```

That file disappears entirely; its four real bodies belong to their owners.

### 3. Per-unit expansion ratio

| Unit | C lines | Zig lines | Ratio |
|---|---:|---:|---:|
| cobra_stub | 24 | 1,443 | 60.1× |
| cobra_sym | 119 | 1,871 | 15.7× |
| cobra_match | 174 | 1,892 | 10.9× |
| cobra_list | 226 | 1,895 | 8.4× |
| cobra_cfg | 283 | 2,017 | 7.1× |
| cobra_json | 783 | 3,169 | 4.0× |
| cobra_lex | 1,300 | 4,643 | 3.6× |
| cobra_prog | 8,685 | 26,385 | 3.0× |
| cobra_te | 4,471 | 8,804 | 2.0× |
| all 17 units | 29,662 | 86,958 | 2.9× |

The 2.9× ratio is the size to attack. Only 4 function names are duplicated
across units (22 instances), so the inflation is *per-statement*, not
per-function duplication.

## Target: about 35,000–40,000 lines (a 55–60 % reduction)

Budget:

| Component | Estimate |
|---|---:|
| hand-written logic at ~1.1–1.3× the C source | 33,000–38,000 |
| shared `engine/c.zig` interface, written once | ~1,000 |
| **total** | **~35,000–39,000** |

## Architecture

Unix composition: one module per concern, narrow interfaces, one thing per
file. Tiger Style governs internals.

```
engine/
  c.zig        libc + C type declarations, written once (absorbes cobra_stub)
  state.zig    the only owner of mutable program state (pre[], thrl[], Ncore, tokrange)
  heap.zig     allocation and accounting
  list.zig array.zig match.zig prim.zig sym.zig     containers
  lex.zig      tokenizer
  eval.zig     expression evaluation
  links.zig cfg.zig fcg.zig                         link/graph analyses
  json.zig     machine-readable output
  te.zig       regular-expression engine
  prep.zig     preprocessing and driver front end
  lib.zig      interactive command layer
  prog.zig     interpreter core
  main.zig     entry point
```

Rules for every module:

1. No `extern var` cross-talk. Shared state lives in `state.zig` and is passed
   or accessed through it explicitly.
2. Functions ≤ 70 lines, lines ≤ 100 columns, `snake_case`, `zig fmt`.
3. Two meaningful assertions per function on average; preconditions on
   arguments, postconditions on results.
4. Bounded loops with a stated bound; Cobra's recursive walks become explicit
   stacks.
5. Errors return; only genuine invariants assert.
6. One owner per piece of state; no module writes another's fields directly.

## Landing strategy

Units already link through exported symbols, so a rewrite can land **one unit
at a time** without touching the rest:

- `engine/<unit>.zig` exports the same symbol names and signatures.
- The build prefers `engine/<stem>.zig` when the file exists, otherwise
  `generated/<part>.zig`. Removing a file reverts that unit to the reference.
- Parity gate per unit: the full differential suite plus the platform replay
  must stay green after swapping it in. `tools/replay.zig` continues to protect
  the generator itself and is unaffected by rewrites.

## Work partition for parallel agents

| Group | Modules | Reference lines |
|---|---|---:|
| 1 | `c.zig`, `state.zig` (foundation, lands first) | 5,631 removed |
| 2 | `heap`, `list`, `array`, `match`, `prim` | 10,840 |
| 3 | `lex` | 4,643 |
| 4 | `eval`, `sym`, `stub` | 8,313 |
| 5 | `links`, `cfg`, `fcg` | 8,595 |
| 6 | `json` | 3,169 |
| 7 | `te` | 8,804 |
| 8 | `prep` | 6,663 |
| 9 | `lib` | 9,546 |
| 10 | `prog` (largest; can be split by function cluster) | 26,385 |

Groups 2–6 are independent of each other and depend only on foundation.
Group 10 depends on containers and `eval`.
