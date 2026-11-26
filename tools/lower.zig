// SPDX-License-Identifier: Apache-2.0

//! Lower translated C goto markers to a Zig program-counter state machine.
//! The C frontend still translates all expressions, types, layouts and calls.
//! This pass only rewrites statement control flow, and fails on unknown shapes.
//!
//! Statements are lowered back to front: each statement receives the state that
//! follows it and returns its own entry state. Nested statements are processed
//! with an explicit work stack instead of recursion. Every syntax node is
//! evaluated at most once, so the stack and the number of steps are bounded by
//! the node count of the parsed file. Exceeding either bound is a defect in this
//! pass and is asserted. State numbers are allocated in the same order as the
//! original recursive formulation, so generated output is unchanged.
const std = @import("std");
const assert = std.debug.assert;
const Ast = std.zig.Ast;
const Allocator = std.mem.Allocator;
const Node = Ast.Node.Index;
const Env = std.StringHashMap([]const u8);
const State = struct { code: []const u8, jump: ?[]const u8 = null };
const Target = struct { name: ?[]const u8 = null, done: usize, again: ?usize = null };
/// Emitted for a marker state; `{d}` is the destination state number.
const jump_format = "__zibra_pc = {d}; continue :__zibra_machine;\n";

/// Upper bound for files read by the command-line entry point.
const input_size_max = 32 * 1024 * 1024;

pub fn main(init: std.process.Init) !void {
    const allocator = init.arena.allocator();
    const args = try init.minimal.args.toSlice(allocator);
    assert(args.len > 0);
    if (args.len != 3) return error.UsageLowerInputOutput;
    const cwd = std.Io.Dir.cwd();
    const input = try cwd.readFileAllocOptions(
        init.io,
        args[1],
        allocator,
        .limited(input_size_max),
        .@"1",
        0,
    );
    const output = try lower(allocator, input);
    try cwd.writeFile(init.io, .{ .sub_path = args[2], .data = output });
}

pub fn lower(allocator: Allocator, input: [:0]const u8) ![]const u8 {
    var tree = try Ast.parse(allocator, input, .{});
    defer tree.deinit(allocator);
    if (tree.errors.len != 0) return error.InvalidTranslatedZig;
    var output: std.ArrayList(u8) = .empty;
    var cursor: usize = 0;
    for (tree.rootDecls()) |node| {
        if (tree.nodeTag(node) != .fn_decl) continue;
        const body = tree.nodeData(node).node_and_node[1];
        const source = tree.getNodeSource(body);
        if (std.mem.find(u8, source, "__zibra_goto(") == null and
            std.mem.find(u8, source, "__zibra_label(") == null) continue;
        const start = tree.tokenStart(tree.firstToken(body));
        const last = tree.lastToken(body);
        const end = tree.tokenStart(last) + tree.tokenSlice(last).len;
        assert(cursor <= start);
        assert(start < end);
        try output.appendSlice(allocator, input[cursor..start]);
        try lower_function(allocator, &tree, node, body, &output);
        cursor = end;
    }
    assert(cursor <= input.len);
    try output.appendSlice(allocator, input[cursor..]);
    return output.toOwnedSlice(allocator);
}

fn lower_function(
    allocator: Allocator,
    tree: *const Ast,
    node: Node,
    body: Node,
    writer: *std.ArrayList(u8),
) !void {
    var pass = try Pass.init(allocator, tree, body);
    const final = try pass.add("return;");
    var proto_buffer: [1]Node = undefined;
    const proto = tree.fullFnProto(&proto_buffer, node).?;
    // A prototype lost to a parse error has no return type; parse errors were
    // rejected above, so only the `void` spelling suppresses the guard.
    const returns_void = if (proto.ast.return_type.unwrap()) |return_type|
        std.mem.eql(u8, tree.getNodeSource(return_type), "void")
    else
        false;
    if (!returns_void) {
        pass.states.items[final].code = "unreachable;";
    }
    var env = Env.init(allocator);
    const first = try pass.lower_body(body, final, &env);
    assert(first < pass.states.items.len);
    try writer.appendSlice(allocator, "{\n");
    try writer.appendSlice(allocator, pass.declarations.items);
    try writer.print(
        allocator,
        "var __zibra_pc: usize = {d};\n__zibra_machine: while (true) {{\nswitch (__zibra_pc) {{\n",
        .{first},
    );
    for (pass.states.items, 0..) |state, index| {
        try writer.print(allocator, "{d} => {{\n", .{index});
        if (state.jump) |name| {
            const destination = pass.labels.get(name) orelse return error.MissingGotoLabel;
            assert(destination < pass.states.items.len);
            try writer.print(allocator, jump_format, .{destination});
        } else {
            try writer.appendSlice(allocator, state.code);
        }
        try writer.appendSlice(allocator, "\n},\n");
    }
    try writer.appendSlice(allocator, "else => unreachable,\n}\n}\n}\n");
}

/// One pending unit of work. `statement` produces an entry state; every other
/// variant is a continuation that consumes the entry state produced last.
const Work = union(enum) {
    statement: Statement,
    if_then: IfThen,
    if_else: IfElse,
    while_increment: WhileIncrement,
    while_body: WhileBody,
    switch_case: SwitchCase,
    block_child: BlockChild,

    const Statement = struct {
        node: Node,
        next: usize,
        env: *const Env,
        targets: []const Target,

        /// The same successor, environment and targets for a child node.
        fn with(self: Statement, node: Node) Statement {
            assert(@backingInt(node) < 32 * 1024 * 1024);
            var child = self;
            child.node = node;
            return child;
        }
    };
    const IfThen = struct { statement: Statement };
    const IfElse = struct { statement: Statement, yes: usize };
    const WhileIncrement = struct { statement: Statement, condition: usize };
    const WhileBody = struct { statement: Statement, condition: usize };
    const SwitchCase = struct {
        statement: Statement,
        cases: []const Node,
        index: usize,
        text: *std.ArrayList(u8),
    };
    const BlockChild = struct {
        next: usize,
        children: []const Node,
        snapshots: []const Env,
        targets: []const Target,
        index: usize,
    };
};

/// The result of starting a statement: either its entry state is already known,
/// or continuation work was pushed that will produce it.
const Step = union(enum) { entry: usize, pushed };

const Pass = struct {
    allocator: Allocator,
    tree: *const Ast,
    states: std.ArrayList(State),
    declarations: std.ArrayList(u8),
    labels: std.StringHashMap(usize),
    work: std.ArrayList(Work),
    /// Every nesting level spans at least one token of the function body and
    /// holds at most one statement and one continuation on the stack.
    work_max: usize,

    fn init(allocator: Allocator, tree: *const Ast, body: Node) !Pass {
        assert(@backingInt(body) < tree.nodes.len);
        const tokens = tree.lastToken(body) - tree.firstToken(body) + 1;
        assert(tokens > 0);
        const work_max = 2 * tokens + 2;
        var work: std.ArrayList(Work) = .empty;
        try work.ensureTotalCapacityPrecise(allocator, work_max);
        return .{
            .allocator = allocator,
            .tree = tree,
            .states = .empty,
            .declarations = .empty,
            .labels = std.StringHashMap(usize).init(allocator),
            .work = work,
            .work_max = work_max,
        };
    }

    fn add(self: *Pass, code: []const u8) !usize {
        assert(code.len <= 64 * 1024 * 1024);
        const id = self.states.items.len;
        try self.states.append(self.allocator, .{ .code = code });
        assert(self.states.items.len == id + 1);
        return id;
    }

    fn go(self: *Pass, code: []const u8, next: usize) !usize {
        assert(next < self.states.items.len);
        assert(code.len <= 64 * 1024 * 1024);
        const text = try std.fmt.allocPrint(
            self.allocator,
            "{s}\n__zibra_pc = {d}; continue :__zibra_machine;",
            .{ code, next },
        );
        return self.add(text);
    }

    fn push(self: *Pass, item: Work) void {
        // Capacity was reserved for the whole function in `init`.
        assert(self.work.items.len < self.work_max);
        assert(self.work.capacity == self.work_max);
        self.work.appendAssumeCapacity(item);
    }

    /// Runs the work stack to completion and returns the body's entry state.
    fn lower_body(self: *Pass, body: Node, next: usize, env: *const Env) !usize {
        assert(self.work.items.len == 0);
        self.push(.{ .statement = .{ .node = body, .next = next, .env = env, .targets = &.{} } });
        var entry: ?usize = null;
        var steps: usize = 0;
        const steps_max = 2 * self.work_max;
        while (self.work.pop()) |item| {
            steps += 1;
            assert(steps <= steps_max);
            const step = switch (item) {
                .statement => |s| try self.start(s),
                else => try self.resume_work(item, entry.?),
            };
            entry = switch (step) {
                .entry => |id| id,
                .pushed => null,
            };
        }
        assert(self.work.items.len == 0);
        return entry.?;
    }

    fn resume_work(self: *Pass, item: Work, entry: usize) !Step {
        assert(entry < self.states.items.len);
        assert(item != .statement);
        return switch (item) {
            .statement => unreachable,
            .if_then => |w| self.if_then(w, entry),
            .if_else => |w| self.if_else(w, entry),
            .while_increment => |w| self.while_increment(w, entry),
            .while_body => |w| self.while_body(w, entry),
            .switch_case => |w| self.switch_case(w, entry),
            .block_child => |w| self.block_child(w, entry),
        };
    }

    /// Pushes `continuation`, then the child statement whose entry it consumes.
    fn descend(self: *Pass, continuation: Work, child: Work.Statement) Step {
        assert(self.tree.nodes.len > 0);
        assert(self.work.items.len + 2 <= self.work_max);
        self.push(continuation);
        self.push(.{ .statement = child });
        return .pushed;
    }

    fn start(self: *Pass, s: Work.Statement) !Step {
        assert(@backingInt(s.node) < self.tree.nodes.len);
        assert(s.next <= self.states.items.len);
        if (s.node == .root) return .{ .entry = s.next };
        const tree = self.tree;
        const tag = tree.nodeTag(s.node);
        switch (tag) {
            .block, .block_two, .block_semicolon, .block_two_semicolon => return self.block(s),
            .simple_var_decl, .aligned_var_decl, .local_var_decl, .global_var_decl => {
                return .{ .entry = try self.local_assignment(s) };
            },
            .@"return", .unreachable_literal => {
                const text = try self.expression(s.node, s.env);
                return .{ .entry = try self.add(try self.format("{s};", .{text})) };
            },
            .@"break", .@"continue" => return .{ .entry = try self.jump_target(s) },
            else => {},
        }
        if (tree.fullIf(s.node)) |branch| {
            if (branch.payload_token != null or branch.error_token != null) {
                return error.PayloadIfUnsupported;
            }
            return self.descend(.{ .if_then = .{ .statement = s } }, s.with(branch.ast.then_expr));
        }
        if (tree.fullWhile(s.node)) |loop| {
            if (loop.payload_token != null or loop.error_token != null or
                loop.ast.else_expr != .none)
            {
                return error.PayloadWhileUnsupported;
            }
            const condition = try self.add("");
            // A missing continuation lowers as the root node, which starts no
            // statement and enters `condition` directly.
            const cont = loop.ast.cont_expr.unwrap() orelse .root;
            var increment = s.with(cont);
            increment.next = condition;
            const continuation: Work = .{
                .while_increment = .{ .statement = s, .condition = condition },
            };
            return self.descend(continuation, increment);
        }
        if (tree.fullSwitch(s.node)) |selection| return self.switch_start(s, selection);
        return .{ .entry = try self.simple_statement(s) };
    }

    fn local_assignment(self: *Pass, s: Work.Statement) !usize {
        assert(self.tree.nodes.len > 0);
        assert(@backingInt(s.node) < self.tree.nodes.len);
        const tree = self.tree;
        const decl = tree.fullVarDecl(s.node).?;
        const name = s.env.get(tree.tokenSlice(decl.ast.mut_token + 1)) orelse {
            return error.MissingLocal;
        };
        const init_node = decl.ast.init_node.unwrap() orelse return s.next;
        if (is_static(tree, init_node)) return s.next;
        const value = try self.expression(init_node, s.env);
        return self.go(try self.format("{s} = {s};", .{ name, value }), s.next);
    }

    fn jump_target(self: *Pass, s: Work.Statement) !usize {
        assert(@backingInt(s.node) < self.tree.nodes.len);
        const tree = self.tree;
        const tag = tree.nodeTag(s.node);
        assert(tag == .@"break" or tag == .@"continue");
        const label_token, const value_node = tree.nodeData(s.node).opt_token_and_opt_node;
        if (tag == .@"break" and value_node != .none) return error.BreakValueInStatement;
        const label: ?[]const u8 =
            if (label_token.unwrap()) |token| tree.tokenSlice(token) else null;
        var index = s.targets.len;
        while (index > 0) {
            index -= 1;
            const target = s.targets[index];
            if (label) |name| {
                if (target.name == null or !std.mem.eql(u8, name, target.name.?)) continue;
            } else if (target.again == null) continue;
            if (tag == .@"break") return target.done;
            return target.again orelse error.ContinueToBlock;
        }
        return error.MissingControlTarget;
    }

    fn if_then(self: *Pass, w: Work.IfThen, yes: usize) Step {
        assert(self.tree.nodes.len > 0);
        assert(yes < self.states.items.len);
        const branch = self.tree.fullIf(w.statement.node).?;
        const continuation: Work = .{ .if_else = .{ .statement = w.statement, .yes = yes } };
        // A missing `else` lowers as the root node, which enters the state
        // after the `if`.
        const no = branch.ast.else_expr.unwrap() orelse .root;
        return self.descend(continuation, w.statement.with(no));
    }

    fn if_else(self: *Pass, w: Work.IfElse, no: usize) !Step {
        assert(self.tree.nodes.len > 0);
        assert(no < self.states.items.len);
        const branch = self.tree.fullIf(w.statement.node).?;
        const condition = try self.expression(branch.ast.cond_expr, w.statement.env);
        const text = try self.format(
            "__zibra_pc = if ({s}) {d} else {d}; continue :__zibra_machine;",
            .{ condition, w.yes, no },
        );
        return .{ .entry = try self.add(text) };
    }

    fn while_increment(self: *Pass, w: Work.WhileIncrement, increment: usize) !Step {
        assert(self.tree.nodes.len > 0);
        assert(increment < self.states.items.len);
        const tree = self.tree;
        const loop = tree.fullWhile(w.statement.node).?;
        const outer = w.statement.targets;
        const scoped = try self.allocator.alloc(Target, outer.len + 1);
        @memcpy(scoped[0..outer.len], outer);
        scoped[outer.len] = .{
            .done = w.statement.next,
            .again = increment,
            .name = if (loop.label_token) |token| tree.tokenSlice(token) else null,
        };
        var body = w.statement.with(loop.ast.then_expr);
        body.next = increment;
        body.targets = scoped;
        const continuation: Work = .{
            .while_body = .{ .statement = w.statement, .condition = w.condition },
        };
        return self.descend(continuation, body);
    }

    fn while_body(self: *Pass, w: Work.WhileBody, body: usize) !Step {
        const loop = self.tree.fullWhile(w.statement.node).?;
        assert(w.condition < self.states.items.len);
        assert(self.states.items[w.condition].code.len == 0);
        const condition = try self.expression(loop.ast.cond_expr, w.statement.env);
        self.states.items[w.condition].code = try self.format(
            "__zibra_pc = if ({s}) {d} else {d}; continue :__zibra_machine;",
            .{ condition, body, w.statement.next },
        );
        return .{ .entry = w.condition };
    }

    fn switch_start(self: *Pass, s: Work.Statement, selection: Ast.full.Switch) !Step {
        assert(@backingInt(s.node) < self.tree.nodes.len);
        if (selection.label_token != null) return error.LabeledSwitchUnsupported;
        const text = try self.allocator.create(std.ArrayList(u8));
        text.* = .empty;
        const condition = try self.expression(selection.ast.condition, s.env);
        try text.print(self.allocator, "__zibra_pc = switch ({s}) {{\n", .{condition});
        return self.switch_arm(.{
            .statement = s,
            .cases = selection.ast.cases,
            .index = 0,
            .text = text,
        });
    }

    /// Writes the values of arm `w.index` and descends into its body, or
    /// finishes the switch state after the last arm.
    fn switch_arm(self: *Pass, w: Work.SwitchCase) !Step {
        assert(w.index <= w.cases.len);
        if (w.index == w.cases.len) {
            const gpa = self.allocator;
            try w.text.appendSlice(gpa, "}; continue :__zibra_machine;");
            return .{ .entry = try self.add(try w.text.toOwnedSlice(gpa)) };
        }
        const arm = self.tree.fullSwitchCase(w.cases[w.index]).?;
        if (arm.payload_token != null or arm.inline_token != null) {
            return error.PayloadSwitchUnsupported;
        }
        const gpa = self.allocator;
        if (arm.ast.values.len == 0) try w.text.appendSlice(gpa, "else");
        for (arm.ast.values, 0..) |value, index| {
            if (index != 0) try w.text.appendSlice(gpa, ", ");
            try w.text.appendSlice(gpa, try self.expression(value, w.statement.env));
        }
        return self.descend(.{ .switch_case = w }, w.statement.with(arm.ast.target_expr));
    }

    fn switch_case(self: *Pass, w: Work.SwitchCase, entry: usize) !Step {
        assert(w.index < w.cases.len);
        try w.text.print(self.allocator, " => {d},\n", .{entry});
        var following = w;
        following.index += 1;
        return self.switch_arm(following);
    }

    fn simple_statement(self: *Pass, s: Work.Statement) !usize {
        assert(@backingInt(s.node) < self.tree.nodes.len);
        const tree = self.tree;
        var call_buffer: [1]Node = undefined;
        if (tree.fullCall(&call_buffer, s.node)) |call| {
            const callee = tree.getNodeSource(call.ast.fn_expr);
            const is_goto = std.mem.eql(u8, callee, "__zibra_goto");
            const is_label = std.mem.eql(u8, callee, "__zibra_label");
            if (is_goto or is_label) {
                if (call.ast.params.len != 1) return error.InvalidMarker;
                const name = tree.getNodeSource(call.ast.params[0]);
                if (name.len < 2 or name[0] != '"') return error.InvalidMarker;
                if (is_label) {
                    if (self.labels.contains(name)) return error.DuplicateLabel;
                    try self.labels.put(name, s.next);
                    return s.next;
                }
                const id = try self.add("");
                self.states.items[id].jump = name;
                return id;
            }
        }
        const text = try self.expression(s.node, s.env);
        if (std.mem.find(u8, text, "__zibra_goto(") != null or
            std.mem.find(u8, text, "__zibra_label(") != null)
        {
            return error.MarkerInUnsupportedExpression;
        }
        return self.go(try self.format("{s};", .{text}), s.next);
    }

    fn block(self: *Pass, s: Work.Statement) !Step {
        const tree = self.tree;
        const children = try block_children(self.allocator, tree, s.node);
        var scoped = s.targets;
        const brace = tree.nodeMainToken(s.node);
        if (brace >= 2 and tree.tokenTag(brace - 1) == .colon) {
            const expanded = try self.allocator.alloc(Target, s.targets.len + 1);
            @memcpy(expanded[0..s.targets.len], s.targets);
            expanded[s.targets.len] = .{ .done = s.next, .name = tree.tokenSlice(brace - 2) };
            scoped = expanded;
        }
        const snapshots = try self.block_locals(children, s.env);
        assert(snapshots.len == children.len);
        return self.block_child(.{
            .next = s.next,
            .children = children,
            .snapshots = snapshots,
            .targets = scoped,
            .index = children.len,
        }, s.next);
    }

    /// Hoists block locals to function-scope declarations, returning the
    /// environment visible to each child statement.
    fn block_locals(self: *Pass, children: []const Node, env: *const Env) ![]const Env {
        assert(children.len <= self.tree.nodes.len);
        const tree = self.tree;
        const snapshots = try self.allocator.alloc(Env, children.len);
        var current = try env.clone();
        for (children, 0..) |child, index| {
            if (tree.fullVarDecl(child)) |decl| {
                const old = tree.tokenSlice(decl.ast.mut_token + 1);
                const name = try self.format("__zibra_v{d}_{s}", .{ child, old });
                try current.put(old, name);
                const init_node = decl.ast.init_node.unwrap() orelse
                    return error.MissingExpression;
                const gpa = self.allocator;
                if (is_static(tree, init_node)) {
                    const value = try self.expression(init_node, &current);
                    try self.declarations.print(gpa, "const {s} = {s};\n", .{ name, value });
                } else {
                    const type_text = if (decl.ast.type_node.unwrap()) |type_node|
                        try self.expression(type_node, &current)
                    else
                        try self.format(
                            "@TypeOf({s})",
                            .{try self.expression(init_node, &current)},
                        );
                    try self.declarations.print(
                        gpa,
                        "var {s}: {s} = undefined;\n",
                        .{ name, type_text },
                    );
                }
            }
            snapshots[index] = try current.clone();
        }
        return snapshots;
    }

    /// Children are chained back to front; `entry` is the state after child
    /// `w.index`, or the block's successor before the last child is lowered.
    fn block_child(self: *Pass, w: Work.BlockChild, entry: usize) Step {
        assert(w.index <= w.children.len);
        if (w.index == 0) return .{ .entry = entry };
        var following = w;
        following.index -= 1;
        const child: Work.Statement = .{
            .node = w.children[following.index],
            .next = entry,
            .env = &w.snapshots[following.index],
            .targets = w.targets,
        };
        return self.descend(.{ .block_child = following }, child);
    }

    fn format(self: *Pass, comptime template: []const u8, args: anytype) ![]const u8 {
        assert(template.len <= 64 * 1024);
        return std.fmt.allocPrint(self.allocator, template, args);
    }

    fn expression(self: *Pass, n: Node, env: *const Env) ![]const u8 {
        if (n == .root) return error.MissingExpression;
        const tree = self.tree;
        const first = tree.firstToken(n);
        const last = tree.lastToken(n);
        assert(first <= last);
        const gpa = self.allocator;
        var text: std.ArrayList(u8) = .empty;
        var shadows: std.ArrayList(Env) = .empty;
        try shadows.append(gpa, Env.init(gpa));
        var cursor: usize = tree.tokenStart(first);
        var token = first;
        while (token <= last) : (token += 1) {
            const tag = tree.tokenTag(token);
            if (tag == .l_brace) try shadows.append(gpa, Env.init(gpa));
            if (tag == .r_brace and shadows.items.len > 1) _ = shadows.pop();
            const word = tree.tokenSlice(token);
            if (tag != .identifier) continue;
            const previous = if (token > first) tree.tokenTag(token - 1) else .invalid;
            if (previous == .keyword_var or previous == .keyword_const) {
                try shadows.items[shadows.items.len - 1].put(word, word);
                continue;
            }
            if (previous == .period) continue;
            if (std.mem.eql(u8, word, "c") and token >= first + 2 and
                tree.tokenTag(token - 1) == .asterisk and
                tree.tokenTag(token - 2) == .l_bracket and
                token < last and tree.tokenTag(token + 1) == .r_bracket) continue;
            if (is_shadowed(shadows.items, word)) continue;
            if (env.get(word)) |replacement| {
                try text.appendSlice(gpa, tree.source[cursor..tree.tokenStart(token)]);
                try text.appendSlice(gpa, replacement);
                cursor = tree.tokenStart(token) + word.len;
            }
        }
        const end = tree.tokenStart(last) + tree.tokenSlice(last).len;
        assert(cursor <= end);
        try text.appendSlice(gpa, tree.source[cursor..end]);
        return text.toOwnedSlice(gpa);
    }
};

fn is_shadowed(scopes: []const Env, word: []const u8) bool {
    assert(word.len <= 64 * 1024);
    for (scopes) |scope| {
        if (scope.contains(word)) return true;
    }
    return false;
}

fn block_children(allocator: Allocator, tree: *const Ast, n: Node) ![]const Node {
    switch (tree.nodeTag(n)) {
        .block, .block_semicolon => {
            const range = tree.nodeData(n).extra_range;
            assert(@backingInt(range.start) <= @backingInt(range.end));
            return tree.extraDataSlice(range, Node);
        },
        .block_two, .block_two_semicolon => {
            // Two-statement blocks store children in the node's own data.
            const first, const second = tree.nodeData(n).opt_node_and_opt_node;
            const count = @as(usize, @intFromBool(first != .none)) +
                @as(usize, @intFromBool(second != .none));
            const pair = try allocator.alloc(Node, 2);
            pair[0] = first.unwrap() orelse .root;
            pair[1] = second.unwrap() orelse .root;
            return pair[0..count];
        },
        else => unreachable,
    }
}

fn is_static(tree: *const Ast, n: Node) bool {
    assert(@backingInt(n) < tree.nodes.len);
    if (n == .root) return false;
    return switch (tree.nodeTag(n)) {
        .container_decl,
        .container_decl_arg,
        .container_decl_two,
        .container_decl_trailing,
        .container_decl_arg_trailing,
        .container_decl_two_trailing,
        => true,
        else => false,
    };
}

test "structured loops, forward and backward goto, scoped locals lower without marker calls" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const output = try lower(arena.allocator(),
        \\pub fn f(arg: i32) i32 {
        \\    var n = arg;
        \\    __zibra_label("again");
        \\    if (n == 0) __zibra_goto("done");
        \\    while (n > 0) : (n -= 1) { if (n == 3) break; }
        \\    { var n: i32 = 0; _ = &n; }
        \\    n -= 1;
        \\    __zibra_goto("again");
        \\    __zibra_label("done");
        \\    return n;
        \\}
    );
    try std.testing.expect(std.mem.find(u8, output, "__zibra_goto(") == null);
    try std.testing.expect(std.mem.find(u8, output, "__zibra_label(") == null);
    const terminated = try arena.allocator().dupeSentinel(u8, output, 0);
    var tree = try Ast.parse(arena.allocator(), terminated, .{});
    defer tree.deinit(arena.allocator());
    try std.testing.expectEqual(@as(usize, 0), tree.errors.len);
}

/// Depth used to prove the lowering work stack never recurses.
const depth_max = 20_000;
/// The 0.17 parser recurses once per nesting level and needs on the order of
/// 3 KiB of stack per level, so the deep case runs on a thread sized for it
/// instead of the 8 MiB the test main thread is given.
const deep_stack_size = 96 * 1024 * 1024;

fn deep_source(allocator: Allocator, depth: usize) ![:0]const u8 {
    var source: std.ArrayList(u8) = .empty;
    const head = "pub fn f(n: i32) void {\n__zibra_label(\"top\");\n";
    try source.appendSlice(allocator, head);
    for (0..depth) |_| try source.appendSlice(allocator, "if (n > 0) {\n");
    try source.appendSlice(allocator, "__zibra_goto(\"top\");\n");
    for (0..depth) |_| try source.appendSlice(allocator, "}\n");
    try source.appendSlice(allocator, "}\n");
    return allocator.dupeSentinel(u8, source.items, 0);
}

fn lower_deep(allocator: Allocator, depth: usize, result: *?[]const u8, failure: *?anyerror) void {
    const source = deep_source(allocator, depth) catch |err| {
        failure.* = err;
        return;
    };
    result.* = lower(allocator, source) catch |err| {
        failure.* = err;
        return;
    };
}

test "deeply nested statements lower without recursion" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    var output: ?[]const u8 = null;
    var failure: ?anyerror = null;
    const thread = try std.Thread.spawn(
        .{ .stack_size = deep_stack_size },
        lower_deep,
        .{ arena.allocator(), depth_max, &output, &failure },
    );
    thread.join();
    if (failure) |err| return err;
    try std.testing.expect(std.mem.find(u8, output.?, "__zibra_goto(") == null);
    try std.testing.expect(std.mem.find(u8, output.?, "__zibra_machine") != null);
}
