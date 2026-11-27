// SPDX-License-Identifier: Apache-2.0

//! The constraint-expression parser and the C entry points `yyparse`,
//! `prep_eval` and `do_eval`.
//!
//! The reference is the Bison grammar `cobra_eval.y`: the same precedence
//! (`||` < `&&` < equality < ordering < `+ -` < `* / %` < unary `! -` < `:`),
//! left associativity for every binary operator, and the two prefix forms
//! `'.' NAME` and `':' NAME`.  The parser here is a shunting-yard with explicit
//! stacks instead of the generated LALR tables: it reads one token at a time,
//! holds operators on an `Op` stack and operands on a value stack, and attaches
//! children to the operator's own `Lextok`, which is what the grammar's actions
//! did.  `(expr)` disappears without a node of its own, `SIZE` keeps its number
//! in `rgt`, `.` takes the name's string and `:` keeps the name in `rgt`.
//!
//! Both stacks are one entry per byte of the expression, allocated from the
//! engine heap when the parse starts and never freed, exactly like the `Lextok`
//! nodes the lexer allocates.  One byte can produce at most one token, so the
//! capacity cannot be exceeded; the assertions still check it.
//!
//! A syntax error is reported once and aborts the parse, because the grammar
//! had no `error` rule.  As in the Bison skeleton, `yyparse` returns 1 for both
//! success and failure; `prep_eval` returns `e_tree` either way, and `do_eval`
//! checks `parse_error` before evaluating, so a failed parse leaves the
//! previous tree in place but reports zero.

const std = @import("std");
const assert = std.debug.assert;
const evaluate_module = @import("evaluate.zig");
const lexer = @import("lexer.zig");
const value = @import("value.zig");

const Prim = value.Prim;
const Operand = [*c]value.Lextok;

/// Non-zero when the current tree came from a failed parse.
var parse_error: c_int = 0;
/// The last tree a parse completed; `prep_eval` returns it.
var e_tree: Operand = null;

/// Precedence of the unary operators, as Bison's `UMIN` level.
const unary_prec: u8 = 7;
/// Precedence of `||`, the loosest binary operator.
const loosest_prec: u8 = 1;

/// One pending operator: a binary operator's token, a unary token, or a null
/// node marking an opening parenthesis.
const Op = struct {
    node: Operand,
    prefix: bool,
    prec: u8,
};

/// The two parser stacks and their shared capacity, one entry per input byte.
const Stacks = struct {
    values: [*]Operand,
    ops: [*]Op,
    len_values: usize,
    len_ops: usize,
    capacity: usize,
};

const State = enum {
    /// An operand (or prefix form) is expected.
    operand,
    /// An operator, `)` or the end of the expression is expected.
    binary,
    /// The form was accepted.
    done,
    /// A syntax error was reported.
    fail,
};

/// Reads one token and records it the way the C `yylex` and skeleton did.
fn lex() c_int {
    const token = lexer.eval_lex();
    lexer.yychar = token;
    lexer.last_tok = token;
    return token;
}

/// Reports one syntax error and stops the parse, as the Bison skeleton did.
fn syntax_error() State {
    lexer.yynerrs += 1;
    lexer.yyerror("syntax error");
    parse_error += 1;
    return .fail;
}

fn push_value(stacks: *Stacks, node: Operand) void {
    assert(node != null);
    assert(stacks.len_values < stacks.capacity);
    stacks.values[stacks.len_values] = node;
    stacks.len_values += 1;
}

fn push_op(stacks: *Stacks, op: Op) void {
    assert(op.node != null or !op.prefix);
    assert(stacks.len_ops < stacks.capacity);
    stacks.ops[stacks.len_ops] = op;
    stacks.len_ops += 1;
}

/// Precedence of a binary operator token; zero means "not a binary operator".
fn precedence(token: c_int) u8 {
    return switch (token) {
        value.OR => 1,
        value.AND => 2,
        value.EQ, value.NE => 3,
        value.GT, value.LT, value.GE, value.LE => 4,
        '+', '-' => 5,
        '*', '/', '%' => 6,
        else => 0,
    };
}

/// Reduces the operator on top of the stack into the operands below it.  A
/// prefix operator consumes one operand, a binary operator two; false means
/// the stack did not hold enough operands, a syntax error.
fn reduce_one(stacks: *Stacks) bool {
    assert(stacks.len_ops > 0);
    assert(stacks.len_ops <= stacks.capacity);
    const op = stacks.ops[stacks.len_ops - 1];
    if (op.prefix) {
        if (stacks.len_values < 1) return false;
        stacks.len_ops -= 1;
        op.node.*.rgt = stacks.values[stacks.len_values - 1];
        stacks.values[stacks.len_values - 1] = op.node;
        return true;
    }
    if (op.node == null) return false;
    if (stacks.len_values < 2) return false;
    stacks.len_ops -= 1;
    op.node.*.rgt = stacks.values[stacks.len_values - 1];
    op.node.*.lft = stacks.values[stacks.len_values - 2];
    stacks.len_values -= 1;
    stacks.values[stacks.len_values - 1] = op.node;
    return true;
}

/// Reduces every pending operator that binds at least as tightly as `prec`.
/// Every unary prefix qualifies; binary operators are left associative.
fn reduce_for(stacks: *Stacks, prec: u8) bool {
    assert(prec >= loosest_prec);
    assert(prec <= 6);
    while (stacks.len_ops > 0) {
        const op = stacks.ops[stacks.len_ops - 1];
        if (op.node == null) break;
        if (!op.prefix and op.prec < prec) break;
        if (!reduce_one(stacks)) return false;
    }
    return true;
}

/// Closes a group: reduce to the matching `(` marker and drop it.
fn close_paren(stacks: *Stacks) bool {
    assert(stacks.len_ops <= stacks.capacity);
    while (stacks.len_ops > 0 and stacks.ops[stacks.len_ops - 1].node != null) {
        if (!reduce_one(stacks)) return false;
    }
    if (stacks.len_ops == 0) return false;
    stacks.len_ops -= 1;
    return true;
}

/// Accepts the form: no group may remain open and exactly one value must be
/// left.  The value becomes `e_tree`, the tree the grammar action stored.
fn finish(stacks: *Stacks) bool {
    assert(stacks.len_ops <= stacks.capacity);
    while (stacks.len_ops > 0) {
        if (stacks.ops[stacks.len_ops - 1].node == null) return false;
        if (!reduce_one(stacks)) return false;
    }
    if (stacks.len_values != 1) return false;
    e_tree = stacks.values[0];
    return true;
}

/// A prefix token: `(` opens a group, `!`, `-` and `~` await one operand.
fn prefix_operand(stacks: *Stacks, token: c_int) State {
    assert(token == '(' or token == '!' or token == '-' or token == '~');
    if (token == '(') {
        push_op(stacks, .{ .node = null, .prefix = false, .prec = 0 });
    } else {
        push_op(stacks, .{ .node = lexer.yylval, .prefix = true, .prec = unary_prec });
    }
    return .operand;
}

/// `size NR` or `size '(' NR ')'`; both store the number in `SIZE.rgt`.
fn size_operand(stacks: *Stacks) State {
    const size = lexer.yylval;
    assert(size != null);
    assert(size.*.typ == value.SIZE);
    var token = lex();
    if (token == value.NR) {
        size.*.rgt = lexer.yylval;
        push_value(stacks, size);
        return .binary;
    }
    if (token != '(') return syntax_error();
    token = lex();
    if (token != value.NR) return syntax_error();
    const number = lexer.yylval;
    token = lex();
    if (token != ')') return syntax_error();
    size.*.rgt = number;
    push_value(stacks, size);
    return .binary;
}

/// `'.' NAME`: the dot node takes the name's string.
fn dotted_operand(stacks: *Stacks) State {
    const dot = lexer.yylval;
    assert(dot != null);
    const token = lex();
    if (token != value.NAME) return syntax_error();
    dot.*.s = lexer.yylval.*.s;
    push_value(stacks, dot);
    return .binary;
}

/// `':' NAME`: the colon node keeps the name as its right operand.
fn bound_operand(stacks: *Stacks) State {
    const colon = lexer.yylval;
    assert(colon != null);
    const token = lex();
    if (token != value.NAME) return syntax_error();
    colon.*.rgt = lexer.yylval;
    push_value(stacks, colon);
    return .binary;
}

/// The operand state: a leaf, a group opener, or a prefix form.
fn operand(stacks: *Stacks) State {
    assert(stacks.len_values <= stacks.capacity);
    const token = lex();
    switch (token) {
        value.NR, value.NAME => {
            push_value(stacks, lexer.yylval);
            return .binary;
        },
        value.REGEX => {
            const text = lexer.yylval.*.s;
            assert(text != null);
            value.set_regex(text + 1);
            push_value(stacks, lexer.yylval);
            return .binary;
        },
        value.DOT => return dotted_operand(stacks),
        value.COLON => return bound_operand(stacks),
        value.SIZE => return size_operand(stacks),
        '(', '!', '-', '~' => return prefix_operand(stacks, token),
        else => return syntax_error(),
    }
}

/// The operator state: a binary operator, a closing parenthesis, or the end.
fn binary(stacks: *Stacks) State {
    assert(stacks.len_ops <= stacks.capacity);
    const token = lex();
    const prec = precedence(token);
    if (prec != 0) {
        if (!reduce_for(stacks, prec)) return syntax_error();
        push_op(stacks, .{ .node = lexer.yylval, .prefix = false, .prec = prec });
        return .operand;
    }
    switch (token) {
        ')' => return if (close_paren(stacks)) .binary else syntax_error(),
        value.EOE => return if (finish(stacks)) .done else syntax_error(),
        else => return syntax_error(),
    }
}

/// C `yyparse`: parses `b_cmd` into `e_tree`.  It returns 1 for both a
/// completed form and a syntax error, as the Bison skeleton did; the caller
/// checks `parse_error`, which `prep_eval` clears.
pub export fn yyparse() c_int {
    const length = value.strlen(value.b_cmd);
    const capacity = length + 1;
    assert(capacity > 0);
    const values_raw = value.emalloc(capacity * @sizeOf(Operand), 20) orelse
        @panic("eval: out of memory");
    const ops_raw = value.emalloc(capacity * @sizeOf(Op), 21) orelse
        @panic("eval: out of memory");
    var stacks = Stacks{
        .values = @ptrCast(@alignCast(values_raw)),
        .ops = @ptrCast(@alignCast(ops_raw)),
        .len_values = 0,
        .len_ops = 0,
        .capacity = capacity,
    };
    var state: State = .operand;
    while (state == .operand or state == .binary) {
        state = switch (state) {
            .operand => operand(&stacks),
            .binary => binary(&stacks),
            else => unreachable,
        };
    }
    if (state == .fail) return 1;
    assert(state == .done);
    return 1;
}

/// C `prep_eval`: parses the expression in `b_cmd` and hands back the tree.
pub export fn prep_eval() Operand {
    parse_error = 0;
    lexer.iscan = 0;
    var result: Operand = null;
    if (yyparse() != 0) result = e_tree;
    lexer.iscan = 0;
    return result;
}

/// C `do_eval`: evaluates the tree the last `prep_eval` produced.
pub export fn do_eval(q: [*c]const Prim, ix: c_int) c_int {
    assert(ix >= 0);
    assert(ix < value.Ncore);
    if (parse_error != 0) return 0;
    return evaluate_module.evaluate(q, e_tree, 0, ix);
}
