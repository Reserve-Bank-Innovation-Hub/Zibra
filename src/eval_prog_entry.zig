// SPDX-License-Identifier: Apache-2.0

//! Module root for the hand-written inline-program evaluator.
//!
//! The evaluator is the second half of `cobra_prog.y`: everything between
//! `prep_prog` and `exec_prog` that walks the tree the parser built. The C is
//! `reference/upstream/src/cobra_prog.c` lines 3207–8685. The translated copy
//! in `intermediate/generated/src_prog/cobra_prog.zig` keeps an `extern`
//! declaration for every function this module defines, so each C action has
//! exactly one implementation.
//!
//! The modules follow the C's own grouping: values and conversion
//! (`value.zig`, `compare.zig`), strings and matches (`strings.zig`), the
//! derived index strings (`derive.zig`), assignment (`assign.zig`), variables
//! and call frames (`vars.zig`, `calls.zig`), formatted output (`print.zig`),
//! arithmetic (`arith.zig`), the statement machine (`program.zig`), the
//! entry points (`exec.zig`) and the diagnostic printers (`debug.zig`).
//!
//! The tree, the variable tables, the block stack and the call frames come
//! from `zibra_parse`: one set of statics serves both halves, exactly as the C
//! had one set.

pub const externs = @import("eval_prog/externs.zig");
pub const state = @import("eval_prog/state.zig");
pub const guard = @import("eval_prog/guard.zig");
pub const debug = @import("eval_prog/debug.zig");
pub const value = @import("eval_prog/value.zig");
pub const compare = @import("eval_prog/compare.zig");
pub const strings = @import("eval_prog/strings.zig");
pub const derive = @import("eval_prog/derive.zig");
pub const arith = @import("eval_prog/arith.zig");
pub const assign = @import("eval_prog/assign.zig");
pub const vars = @import("eval_prog/vars.zig");
pub const calls = @import("eval_prog/calls.zig");
pub const print = @import("eval_prog/print.zig");
pub const operators = @import("eval_prog/operators.zig");
pub const statements = @import("eval_prog/statements.zig");
pub const program = @import("eval_prog/program.zig");
pub const exec = @import("eval_prog/exec.zig");

// The exports are what the translated half binds to; naming them here is what
// keeps them in the link when nothing in this module calls them.
comptime {
    _ = &debug.tok2txt;
    _ = &debug.draw_ast;
    _ = &debug.draw_fsm;
    _ = &debug.dump_graph;
    _ = &value.what_type;
    _ = &value.str2val;
    _ = &value.val2str;
    _ = &value.set_string_type;
    _ = &value.reset_int;
    _ = &value.nr_marks_int;
    _ = &value.doindent;
    _ = &compare.eval_eq;
    _ = &strings.split;
    _ = &strings.gsub;
    _ = &strings.strrstr;
    _ = &strings.do_common;
    _ = &strings.do_strstr;
    _ = &strings.do_strrstr;
    _ = &strings.do_strcmp;
    _ = &strings.substr;
    _ = &strings.disambiguate;
    _ = &strings.match_anywhere;
    _ = &strings.match_at_start;
    _ = &strings.re_matches;
    _ = &strings.prog_regmatch;
    _ = &derive.convert2string;
    _ = &derive.derive_string;
    _ = &arith.plus;
    _ = &arith.binexp;
    _ = &arith.do_and;
    _ = &arith.do_or;
    _ = &arith.do_incr_decr;
    _ = &arith.do_sum;
    _ = &arith.sum_var;
    _ = &arith.get_cumulative;
    _ = &arith.name_to_set;
    _ = &arith.convert_list2set;
    _ = &arith.hash2_cum;
    _ = &arith.hash3;
    _ = &assign.get_field;
    _ = &assign.do_dot;
    _ = &assign.dot_chain;
    _ = &assign.do_assignment;
    _ = &vars.set_var;
    _ = &vars.get_var;
    _ = &vars.bad_ref;
    _ = &vars.handle_arg;
    _ = &vars.new_scalar;
    _ = &vars.new_global;
    _ = &vars.handle_global;
    _ = &vars.set_actuals;
    _ = &vars.map_var;
    _ = &calls.cpush;
    _ = &calls.cpop;
    _ = &calls.unwind_stack;
    _ = &calls.bad_param_counts;
    _ = &calls.count_commas;
    _ = &calls.ref_at_type;
    _ = &calls.save_int;
    _ = &calls.restore_int;
    _ = &calls.fcts_int;
    _ = &print.print_args;
    _ = &print.print_format;
    _ = &print.format_string;
    _ = &print.addargs;
    _ = &program.eval_prog;
    _ = &exec.exec_prog;
    _ = &exec.prep_prog;
    _ = &exec.streamable;
    _ = &exec.stop_threads;
    _ = &exec.has_stop;
    _ = &exec.has_stop_cmd;
    _ = &exec.tok_prog2eval;
    _ = &exec.convert_prog2eval;
    _ = &exec.slice_set;
}
