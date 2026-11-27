// SPDX-License-Identifier: Apache-2.0

//! Module root for the hand-written constraint-expression evaluator.
//!
//! This module replaces the translated `cobra_eval.c`: the lexer, the parser,
//! the evaluator, and the seven C symbols the engine links (`do_eval`,
//! `evaluate`, `prep_eval`, `yychar`, `yylval`, `yynerrs`, `yyparse`).  The
//! root exists because `src/eval/` imports the shared pattern ABI as
//! `zibra_pattern`, and a Zig file belongs to one module, so the units travel
//! together and `build.zig` attaches this module to every artifact that links
//! the engine.
//!
//! | file | C source | contents |
//! |---|---|---|
//! | `eval/value.zig` | declarations | ABI aliases, token and field numbers, externs |
//! | `eval/lexer.zig` | `eval_lex`, `yyerror`, `isregexp` | tokens, scan position |
//! | `eval/command.zig` | `cobra_eval.y` grammar, `prep_eval`, `do_eval` | tree, entry points |
//! | `eval/evaluate.zig` | `evaluate` | iterative walk |
//! | `eval/operator.zig` | `field_cmp`, `dot_match`, `bound_reference`, `do_bound` | comparisons |
//!
//! The lexer has a file of its own because a lexer and a parser are two
//! programs that meet at a token stream; `docs/stream5.md` records the split.
//!
//! The `comptime` block is what puts the exports in the link: `main.zig`
//! imports the module for its side effect, so the container has to reference
//! every unit whose `pub export fn` must be emitted.

pub const value = @import("eval/value.zig");
pub const lexer = @import("eval/lexer.zig");
pub const command = @import("eval/command.zig");
pub const evaluate = @import("eval/evaluate.zig");
pub const operator = @import("eval/operator.zig");

comptime {
    _ = value;
    _ = lexer;
    _ = command;
    _ = evaluate;
    _ = operator;
}
