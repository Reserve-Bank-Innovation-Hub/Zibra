// SPDX-License-Identifier: Apache-2.0

//! Module root for the hand-written inline-program parser.
//!
//! This module replaces the parser half of `cobra_prog.y` — the Bison grammar,
//! the lexer and the parse-tree actions. The evaluator half is still the
//! translated unit; `docs/stream4.md` records that split and the keep/revert
//! decision.
//!
//! The root exists so `src/parse/` can import `zibra_pattern` and the shared
//! units without a relative path escaping the module. It also gives the C
//! entry points one place to live.

pub const context = @import("parse/context.zig");
pub const lexer = @import("parse/lexer.zig");
pub const state = @import("parse/state.zig");
pub const errors = @import("parse/errors.zig");
pub const tree = @import("parse/tree.zig");
pub const vars = @import("parse/vars.zig");
pub const blocks = @import("parse/blocks.zig");
pub const fsm = @import("parse/fsm.zig");
pub const passes = @import("parse/passes.zig");
pub const lvalue = @import("parse/lvalue.zig");
pub const expression = @import("parse/expression.zig");
pub const primary = @import("parse/primary.zig");
pub const calls = @import("parse/calls.zig");
pub const declaration = @import("parse/declaration.zig");
pub const block = @import("parse/block.zig");
pub const statement = @import("parse/statement.zig");
pub const b_stmnt = @import("parse/b_stmnt.zig");
pub const parser = @import("parse/parser.zig");
pub const stack = @import("parse/stack.zig");
pub const lexer_tables = @import("parse/lexer_tables.zig");

/// The C entry point: `xxparse`.
pub export fn xxparse() c_int {
    return parser.run();
}

// The tree walks the translated evaluator half calls. They are exported from
// `fsm.zig` and `passes.zig`, and nothing in the parser itself calls them, so
// the references below are what keeps the exports in the link.
comptime {
    _ = &fsm.mk_fsm;
    _ = &fsm.find_fct;
    _ = &passes.fix_while;
    _ = &passes.opt_fsm;
    _ = &passes.dup_tree;
    _ = &passes.clr_marks;
    _ = &blocks.push_context;
    _ = &blocks.pop_context;
    _ = &blocks.bfree;
}
