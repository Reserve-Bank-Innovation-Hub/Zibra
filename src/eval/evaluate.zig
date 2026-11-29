// SPDX-License-Identifier: Apache-2.0

//! The iterative expression evaluator: C `evaluate`.
//!
//! The tree is the `Lextok` graph `command.zig` builds; leaves are token
//! fields, bound variables and regular expressions.  The C wrote `evaluate`
//! as a direct recursion over that tree.  Here the same walk is an explicit
//! bounded machine: one stack of pending frames plus the value being
//! completed, so no recursion and no heap are involved.  The stack lives in
//! thread-local storage and holds `capacity` frames — four times the largest
//! token stream a 2048-byte grammar line can produce; a deeper expression
//! aborts with a diagnostic instead of overflowing the C stack.
//!
//! The evaluation order is part of the observable behaviour, because a
//! failure prints to stderr: `+ - *` and the plain comparisons evaluate the
//! left operand first and the right second; `/` and `%` evaluate the *right*
//! operand first and skip the left one when it is zero (C returns after
//! reporting the zero divisor); `||` and `&&` short-circuit.  The bound and
//! dotted comparisons (`dot_match`, `do_bound`) never evaluate their operands
//! as integers: they compare field strings and pointers instead.
//!
//! Each frame records the operator whose next operand is being evaluated and
//! the value already computed to its left.  Entering a node either yields its
//! value at once (a leaf, a string comparison, an unknown node) or pushes the
//! parent frame and descends into one child.
//!
//! The integer arithmetic wraps on overflow, as the reference C does on
//! x86_64; `%` is C's truncating remainder, and a division or remainder that
//! overflows traps instead of returning a wrapped value.

const std = @import("std");
const assert = std.debug.assert;
const operator = @import("operator.zig");
const value = @import("value.zig");

const Prim = value.Prim;
const Lextok = value.Lextok;

/// Frames one evaluation may hold.  A 2048-byte expression produces at most
/// 2048 tokens, so this is four times the grammar's input bound; the check in
/// `push_frame` reports a deeper tree instead of overrunning the stack.
const capacity: usize = 8192;

/// What has been evaluated for the frame's operator so far.
const Phase = enum {
    /// The single operand of `!` or unary `-` is evaluated.
    unary,
    /// The left operand of an arithmetic operator or plain comparison.
    left_operand,
    /// The right operand of an arithmetic operator or plain comparison; `carry`
    /// holds the left value.
    right_operand,
    /// The left operand of `||`/`&&`; `carry` is unused.
    logical_left,
    /// The right operand of `||`/`&&`; `carry` holds the left value.
    logical_right,
    /// The divisor of `/` or `%`.
    divisor,
    /// The dividend of `/` or `%`; `carry` holds the divisor.
    dividend,
};

const Frame = struct {
    node: [*c]const Lextok,
    phase: Phase,
    carry: c_int,
};

const Stack = struct {
    frames: [capacity]Frame,
    top: usize,
    /// Set while an evaluation is running.  No caller evaluates from inside an
    /// evaluation, so one stack per thread suffices; the flag turns an
    /// accidental nesting into a caught invariant instead of a corrupt stack.
    in_use: bool,
};

/// The evaluation frames of the calling thread.  They live in thread-local
/// storage and are zero-filled once by the loader, so an evaluation costs no
/// allocation and no initialisation of the 8192 entries.  The engine calls
/// `evaluate` per token on several worker threads, so the storage must be per
/// thread rather than one global.
threadlocal var stack_storage: Stack = std.mem.zeroes(Stack);

/// Pushes a frame for `node` and returns the child to evaluate next.
fn push_frame(
    stack: *Stack,
    node: [*c]const Lextok,
    phase: Phase,
    carry: c_int,
    child: [*c]const Lextok,
) [*c]const Lextok {
    assert(node != null);
    assert(child != null);
    assert(stack.top <= capacity);
    if (stack.top == capacity) @panic("eval: expression too deep");
    stack.frames[stack.top] = .{ .node = node, .phase = phase, .carry = carry };
    stack.top += 1;
    return child;
}

/// `is_bound(n)`: at least one side of the comparison is a bound variable.
fn is_bound(node: [*c]const Lextok) bool {
    assert(node != null);
    assert(node.*.lft != null);
    assert(node.*.rgt != null);
    return node.*.rgt.*.typ == value.COLON or node.*.lft.*.typ == value.COLON;
}

/// Whether a comparison names a string-like operand, which `dot_match`
/// compares instead of evaluating both sides to integers.
fn has_text_operand(node: [*c]const Lextok) bool {
    assert(node != null);
    assert(node.*.lft != null);
    assert(node.*.rgt != null);
    const left = node.*.lft.*.typ;
    const right = node.*.rgt.*.typ;
    return left == value.NAME or left == value.REGEX or
        right == value.NAME or right == value.REGEX;
}

/// The integer leaves: a dotted field, a number, `size`, or a bound reference.
fn evaluate_leaf(q: [*c]const Prim, node: [*c]const Lextok, ix: c_int) c_int {
    assert(node != null);
    return switch (node.*.typ) {
        value.DOT => blk: {
            assert(q != null);
            const name = if (node.*.s == null and node.*.rgt != null)
                node.*.rgt.*.s
            else
                node.*.s;
            break :blk value.lookup(q, name);
        },
        value.NR => node.*.val,
        value.SIZE => blk: {
            assert(node.*.rgt != null);
            break :blk value.nr_marks(node.*.rgt.*.val);
        },
        value.COLON => bound_leaf(q, node, ix),
        else => unreachable,
    };
}

/// A `:` node either yields the integer field of a bound variable or reports
/// that the reference is a string and contributes zero.
fn bound_leaf(q: [*c]const Prim, node: [*c]const Lextok, ix: c_int) c_int {
    assert(node != null);
    if (node.*.rgt != null and node.*.rgt.*.s != null and
        value.strchr(node.*.rgt.*.s, '.') != null)
    {
        return operator.bound_reference(node.*.rgt.*.s, ix);
    }
    const left = if (node.*.lft != null)
        node.*.lft.*.s
    else
        @as([*c]u8, @constCast(""));
    const right = if (node.*.rgt != null)
        node.*.rgt.*.s
    else
        @as([*c]u8, @constCast(""));
    _ = value.fprintf(
        value.stderr(),
        "%s:%d (%s) invalid use of ':', expect int, saw string (%s %s)\n",
        value.cstr(q.*.fnm),
        q.*.lnr,
        value.cstr(q.*.typ),
        left,
        right,
    );
    return 0;
}

/// Resolves a comparison that names a bound variable or a string operand into
/// `acc` and returns true.  Returns false when both sides are ordinary integer
/// expressions, which the caller then evaluates as operands.
fn compare_in_place(
    q: [*c]const Prim,
    node: [*c]const Lextok,
    te_call: c_int,
    ix: c_int,
    acc: *c_int,
) bool {
    assert(node != null);
    const typ = node.*.typ;
    if (is_bound(node)) {
        if (typ == value.EQ or typ == value.NE) {
            acc.* = operator.do_bound(q, node, typ, te_call, ix);
        } else {
            acc.* = @intFromBool(operator.dot_match(q, typ, node.*.lft, node.*.rgt, ix) == 0);
        }
        return true;
    }
    if ((typ == value.EQ or typ == value.NE) and has_text_operand(node)) {
        const order = operator.dot_match(q, typ, node.*.lft, node.*.rgt, ix);
        acc.* = @intFromBool(if (typ == value.EQ) order == 0 else order != 0);
        return true;
    }
    return false;
}

/// Enters `node`: computes its value into `acc` and returns null, or pushes a
/// frame and returns the child whose value the operator needs next.
fn enter(
    q: [*c]const Prim,
    stack: *Stack,
    node: [*c]const Lextok,
    te_call: c_int,
    ix: c_int,
    acc: *c_int,
) ?[*c]const Lextok {
    assert(node != null);
    assert(stack.top <= capacity);
    switch (node.*.typ) {
        value.DOT, value.NR, value.SIZE, value.COLON => {
            acc.* = evaluate_leaf(q, node, ix);
            return null;
        },
        '+', '*', '-' => {
            assert(node.*.rgt != null);
            if (node.*.typ == '-' and node.*.lft == null) {
                return push_frame(stack, node, .unary, 0, node.*.rgt);
            }
            assert(node.*.lft != null);
            return push_frame(stack, node, .left_operand, 0, node.*.lft);
        },
        '!' => {
            assert(node.*.rgt != null);
            return push_frame(stack, node, .unary, 0, node.*.rgt);
        },
        '/', '%' => {
            assert(node.*.rgt != null);
            return push_frame(stack, node, .divisor, 0, node.*.rgt);
        },
        value.OR, value.AND => {
            assert(node.*.lft != null);
            return push_frame(stack, node, .logical_left, 0, node.*.lft);
        },
        value.EQ, value.NE, value.GT, value.LT, value.GE, value.LE => {
            if (compare_in_place(q, node, te_call, ix, acc)) return null;
            assert(node.*.lft != null);
            return push_frame(stack, node, .left_operand, 0, node.*.lft);
        },
        else => {
            _ = value.fprintf(value.stderr(), "expr: unknown type %d\n", node.*.typ);
            acc.* = 0;
            return null;
        },
    }
}

/// Applies `!` or unary `-` to the completed operand.
fn finish_unary(node: [*c]const Lextok, operand: c_int) c_int {
    assert(node != null);
    return if (node.*.typ == '!') @intFromBool(operand == 0) else -%operand;
}

/// Combines both operands of an arithmetic operator or plain comparison.
fn finish_binary(node: [*c]const Lextok, left: c_int, right: c_int) c_int {
    assert(node != null);
    return switch (node.*.typ) {
        '+' => left +% right,
        '-' => left -% right,
        '*' => left *% right,
        value.GT => @intFromBool(left > right),
        value.LT => @intFromBool(left < right),
        value.GE => @intFromBool(left >= right),
        value.LE => @intFromBool(left <= right),
        value.EQ => @intFromBool(left == right),
        value.NE => @intFromBool(left != right),
        else => unreachable,
    };
}

/// Combines both operands of `||` or `&&`.
fn finish_logical(node: [*c]const Lextok, left: c_int, right: c_int) c_int {
    assert(node != null);
    assert(node.*.typ == value.OR or node.*.typ == value.AND);
    const holds = if (node.*.typ == value.OR)
        (left != 0 or right != 0)
    else
        (left != 0 and right != 0);
    return @intFromBool(holds);
}

/// Divides or takes the remainder; `divisor` is known to be non-zero.
fn finish_division(node: [*c]const Lextok, divisor: c_int, dividend: c_int) c_int {
    assert(node != null);
    assert(divisor != 0);
    return if (node.*.typ == '/')
        @divTrunc(dividend, divisor)
    else
        @rem(dividend, divisor);
}

/// Reports a zero divisor and yields zero without evaluating the dividend.
fn zero_divisor(node: [*c]const Lextok) c_int {
    assert(node != null);
    assert(node.*.typ == '/' or node.*.typ == '%');
    if (node.*.typ == '/') {
        _ = value.fprintf(value.stderr(), "error: divsion by zero\n");
    } else {
        _ = value.fprintf(value.stderr(), "error: modulo of zero\n");
    }
    return 0;
}

/// C `evaluate`: the integer value of `node` for the token `q`.  A null node
/// is zero, and `ix` must be a live worker slot.
pub export fn evaluate(q: [*c]const Prim, node: [*c]const Lextok, te_call: c_int, ix: c_int) c_int {
    assert(ix >= 0);
    assert(ix < value.Ncore);
    if (node == null) return 0;

    const stack = &stack_storage;
    assert(!stack.in_use);
    stack.in_use = true;
    stack.top = 0;
    var acc: c_int = 0;
    var current: ?[*c]const Lextok = node;
    while (true) {
        if (current) |next| {
            current = enter(q, stack, next, te_call, ix, &acc);
            continue;
        }
        if (stack.top == 0) break;
        const frame = &stack.frames[stack.top - 1];
        switch (frame.phase) {
            .unary => {
                acc = finish_unary(frame.node, acc);
                stack.top -= 1;
            },
            .left_operand => {
                frame.carry = acc;
                frame.phase = .right_operand;
                current = frame.node.*.rgt;
            },
            .right_operand => {
                acc = finish_binary(frame.node, frame.carry, acc);
                stack.top -= 1;
            },
            .logical_left => {
                const decided = if (frame.node.*.typ == value.OR) acc != 0 else acc == 0;
                if (decided) {
                    acc = @intFromBool(frame.node.*.typ == value.OR);
                    stack.top -= 1;
                } else {
                    frame.carry = acc;
                    frame.phase = .logical_right;
                    current = frame.node.*.rgt;
                }
            },
            .logical_right => {
                acc = finish_logical(frame.node, frame.carry, acc);
                stack.top -= 1;
            },
            .divisor => {
                if (acc == 0) {
                    acc = zero_divisor(frame.node);
                    stack.top -= 1;
                } else {
                    frame.carry = acc;
                    frame.phase = .dividend;
                    current = frame.node.*.lft;
                }
            },
            .dividend => {
                acc = finish_division(frame.node, frame.carry, acc);
                stack.top -= 1;
            },
        }
    }
    assert(stack.top == 0);
    stack.in_use = false;
    return acc;
}
