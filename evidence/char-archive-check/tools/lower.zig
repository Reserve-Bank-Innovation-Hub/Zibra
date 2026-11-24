//! Lower translated C goto markers to a Zig program-counter state machine.
//! The C frontend still translates all expressions, types, layouts and calls.
//! This pass only rewrites statement control flow, and fails on unknown shapes.
const std = @import("std");
const Ast = std.zig.Ast;
const A = std.mem.Allocator;
const Node = Ast.Node.Index;
const Env = std.StringHashMap([]const u8);
const State = struct { code: []const u8, jump: ?[]const u8 = null };
const Target = struct { name: ?[]const u8 = null, done: usize, again: ?usize = null };

pub fn main() !void {
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    const a = arena.allocator();
    const args = try std.process.argsAlloc(a);
    if (args.len != 3) return error.UsageLowerInputOutput;
    const input = try std.fs.cwd().readFileAllocOptions(a, args[1], 32 * 1024 * 1024, null, 1, 0);
    const output = try lower(a, input);
    try std.fs.cwd().writeFile(.{ .sub_path = args[2], .data = output });
}

pub fn lower(a: A, input: [:0]const u8) ![]const u8 {
    var tree = try Ast.parse(a, input, .zig);
    defer tree.deinit(a);
    if (tree.errors.len != 0) return error.InvalidTranslatedZig;
    var output = std.ArrayList(u8).init(a);
    var cursor: usize = 0;
    for (tree.rootDecls()) |node| {
        if (tree.nodes.items(.tag)[node] != .fn_decl) continue;
        const body = tree.nodes.items(.data)[node].rhs;
        const source = tree.getNodeSource(body);
        if (std.mem.indexOf(u8, source, "__zibra_goto(") == null and
            std.mem.indexOf(u8, source, "__zibra_label(") == null) continue;
        const start = tree.tokens.items(.start)[tree.firstToken(body)];
        const end = tree.tokens.items(.start)[tree.lastToken(body)] + tree.tokenSlice(tree.lastToken(body)).len;
        try output.appendSlice(input[cursor..start]);
        var pass = Pass.init(a, &tree);
        const final = try pass.add("return;");
        var proto_buf: [1]Node = undefined;
        const proto = tree.fullFnProto(&proto_buf, node).?;
        if (!std.mem.eql(u8, tree.getNodeSource(proto.ast.return_type), "void")) {
            pass.states.items[final].code = "unreachable;";
        }
        var env = Env.init(a);
        const first = try pass.statement(body, final, &env, &.{});
        try output.appendSlice("{\n");
        try output.appendSlice(pass.declarations.items);
        try output.writer().print("var __zibra_pc: usize = {d};\n__zibra_machine: while (true) {{\nswitch (__zibra_pc) {{\n", .{first});
        for (pass.states.items, 0..) |state, i| {
            try output.writer().print("{d} => {{\n", .{i});
            if (state.jump) |name| {
                const destination = pass.labels.get(name) orelse return error.MissingGotoLabel;
                try output.writer().print("__zibra_pc = {d}; continue :__zibra_machine;\n", .{destination});
            } else try output.appendSlice(state.code);
            try output.appendSlice("\n},\n");
        }
        try output.appendSlice("else => unreachable,\n}\n}\n}\n");
        cursor = end;
    }
    try output.appendSlice(input[cursor..]);
    return output.toOwnedSlice();
}

const Pass = struct {
    a: A,
    tree: *const Ast,
    states: std.ArrayList(State),
    declarations: std.ArrayList(u8),
    labels: std.StringHashMap(usize),

    fn init(a: A, tree: *const Ast) Pass {
        return .{ .a = a, .tree = tree, .states = std.ArrayList(State).init(a), .declarations = std.ArrayList(u8).init(a), .labels = std.StringHashMap(usize).init(a) };
    }

    fn add(self: *Pass, code: []const u8) !usize {
        const id = self.states.items.len;
        try self.states.append(.{ .code = code });
        return id;
    }

    fn go(self: *Pass, code: []const u8, next: usize) !usize {
        return self.add(try std.fmt.allocPrint(self.a, "{s}\n__zibra_pc = {d}; continue :__zibra_machine;", .{ code, next }));
    }

    fn statement(self: *Pass, n: Node, next: usize, env: *const Env, targets: []const Target) anyerror!usize {
        if (n == 0) return next;
        const tree = self.tree;
        const tag = tree.nodes.items(.tag)[n];
        switch (tag) {
            .block, .block_semicolon, .block_two, .block_two_semicolon => return self.block(n, next, env, targets),
            .simple_var_decl, .aligned_var_decl, .local_var_decl, .global_var_decl => {
                const decl = tree.fullVarDecl(n).?;
                const name = env.get(tree.tokenSlice(decl.ast.mut_token + 1)) orelse return error.MissingLocal;
                if (decl.ast.init_node == 0) return next;
                if (isStatic(tree, decl.ast.init_node)) return next;
                const value = try self.expression(decl.ast.init_node, env);
                return self.go(try std.fmt.allocPrint(self.a, "{s} = {s};", .{ name, value }), next);
            },
            .@"return", .unreachable_literal => return self.add(try std.fmt.allocPrint(self.a, "{s};", .{try self.expression(n, env)})),
            .@"break", .@"continue" => {
                const data = tree.nodes.items(.data)[n];
                if (tag == .@"break" and data.rhs != 0) return error.BreakValueInStatement;
                const label: ?[]const u8 = if (data.lhs == 0) null else tree.tokenSlice(data.lhs);
                var i = targets.len;
                while (i > 0) {
                    i -= 1;
                    const target = targets[i];
                    if (label) |l| {
                        if (target.name == null or !std.mem.eql(u8, l, target.name.?)) continue;
                    } else if (target.again == null) continue;
                    return if (tag == .@"break") target.done else target.again orelse error.ContinueToBlock;
                }
                return error.MissingControlTarget;
            },
            else => {},
        }
        if (tree.fullIf(n)) |branch| {
            if (branch.payload_token != null or branch.error_token != null) return error.PayloadIfUnsupported;
            const yes = try self.statement(branch.ast.then_expr, next, env, targets);
            const no = try self.statement(branch.ast.else_expr, next, env, targets);
            return self.add(try std.fmt.allocPrint(self.a, "__zibra_pc = if ({s}) {d} else {d}; continue :__zibra_machine;", .{ try self.expression(branch.ast.cond_expr, env), yes, no }));
        }
        if (tree.fullWhile(n)) |loop| {
            if (loop.payload_token != null or loop.error_token != null or loop.ast.else_expr != 0)
                return error.PayloadWhileUnsupported;
            const condition = try self.add("");
            const increment = try self.statement(loop.ast.cont_expr, condition, env, targets);
            const scoped = try self.a.alloc(Target, targets.len + 1);
            @memcpy(scoped[0..targets.len], targets);
            scoped[targets.len] = .{ .done = next, .again = increment, .name = if (loop.label_token) |t| tree.tokenSlice(t) else null };
            const body = try self.statement(loop.ast.then_expr, increment, env, scoped);
            self.states.items[condition].code = try std.fmt.allocPrint(self.a, "__zibra_pc = if ({s}) {d} else {d}; continue :__zibra_machine;", .{ try self.expression(loop.ast.cond_expr, env), body, next });
            return condition;
        }
        if (tree.fullSwitch(n)) |selection| {
            if (selection.label_token != null) return error.LabeledSwitchUnsupported;
            var text = std.ArrayList(u8).init(self.a);
            try text.writer().print("__zibra_pc = switch ({s}) {{\n", .{try self.expression(selection.ast.condition, env)});
            for (selection.ast.cases) |case| {
                const arm = tree.fullSwitchCase(case).?;
                if (arm.payload_token != null or arm.inline_token != null) return error.PayloadSwitchUnsupported;
                if (arm.ast.values.len == 0) try text.appendSlice("else");
                for (arm.ast.values, 0..) |value, i| {
                    if (i != 0) try text.appendSlice(", ");
                    try text.appendSlice(try self.expression(value, env));
                }
                const entry = try self.statement(arm.ast.target_expr, next, env, targets);
                try text.writer().print(" => {d},\n", .{entry});
            }
            try text.appendSlice("}; continue :__zibra_machine;");
            return self.add(try text.toOwnedSlice());
        }
        var call_buffer: [1]Node = undefined;
        if (tree.fullCall(&call_buffer, n)) |call| {
            const callee = tree.getNodeSource(call.ast.fn_expr);
            if (std.mem.eql(u8, callee, "__zibra_goto") or std.mem.eql(u8, callee, "__zibra_label")) {
                if (call.ast.params.len != 1) return error.InvalidMarker;
                const name = tree.getNodeSource(call.ast.params[0]);
                if (name.len < 2 or name[0] != '"') return error.InvalidMarker;
                if (std.mem.eql(u8, callee, "__zibra_label")) {
                    if (self.labels.contains(name)) return error.DuplicateLabel;
                    try self.labels.put(name, next);
                    return next;
                }
                const id = try self.add("");
                self.states.items[id].jump = name;
                return id;
            }
        }
        const expr = try self.expression(n, env);
        if (std.mem.indexOf(u8, expr, "__zibra_goto(") != null or
            std.mem.indexOf(u8, expr, "__zibra_label(") != null) return error.MarkerInUnsupportedExpression;
        return self.go(try std.fmt.allocPrint(self.a, "{s};", .{expr}), next);
    }

    fn block(self: *Pass, n: Node, next: usize, env: *const Env, targets: []const Target) !usize {
        const tree = self.tree;
        const data = tree.nodes.items(.data)[n];
        const tag = tree.nodes.items(.tag)[n];
        const pair = [_]Node{ data.lhs, data.rhs };
        const children: []const Node = switch (tag) {
            .block, .block_semicolon => tree.extra_data[data.lhs..data.rhs],
            else => pair[0 .. @as(usize, @intFromBool(data.lhs != 0)) + @as(usize, @intFromBool(data.rhs != 0))],
        };
        var scoped = targets;
        const brace = tree.nodes.items(.main_token)[n];
        if (brace >= 2 and tree.tokens.items(.tag)[brace - 1] == .colon) {
            const expanded = try self.a.alloc(Target, targets.len + 1);
            @memcpy(expanded[0..targets.len], targets);
            expanded[targets.len] = .{ .done = next, .name = tree.tokenSlice(brace - 2) };
            scoped = expanded;
        }
        const snapshots = try self.a.alloc(Env, children.len);
        var current = try env.clone();
        for (children, 0..) |child, i| {
            if (tree.fullVarDecl(child)) |decl| {
                const old = tree.tokenSlice(decl.ast.mut_token + 1);
                const name = try std.fmt.allocPrint(self.a, "__zibra_v{d}_{s}", .{ child, old });
                try current.put(old, name);
                if (isStatic(tree, decl.ast.init_node)) {
                    try self.declarations.writer().print("const {s} = {s};\n", .{ name, try self.expression(decl.ast.init_node, &current) });
                } else {
                    const typ = if (decl.ast.type_node != 0) try self.expression(decl.ast.type_node, &current) else try std.fmt.allocPrint(self.a, "@TypeOf({s})", .{try self.expression(decl.ast.init_node, &current)});
                    try self.declarations.writer().print("var {s}: {s} = undefined;\n", .{ name, typ });
                }
            }
            snapshots[i] = try current.clone();
        }
        var entry = next;
        var i = children.len;
        while (i > 0) {
            i -= 1;
            entry = try self.statement(children[i], entry, &snapshots[i], scoped);
        }
        return entry;
    }

    fn expression(self: *Pass, n: Node, env: *const Env) ![]const u8 {
        if (n == 0) return error.MissingExpression;
        const tree = self.tree;
        const first = tree.firstToken(n);
        const last = tree.lastToken(n);
        const starts = tree.tokens.items(.start);
        const tags = tree.tokens.items(.tag);
        var text = std.ArrayList(u8).init(self.a);
        var shadows = std.ArrayList(Env).init(self.a);
        try shadows.append(Env.init(self.a));
        var cursor: usize = starts[first];
        var token = first;
        while (token <= last) : (token += 1) {
            if (tags[token] == .l_brace) try shadows.append(Env.init(self.a));
            if (tags[token] == .r_brace and shadows.items.len > 1) _ = shadows.pop();
            const word = tree.tokenSlice(token);
            if (tags[token] != .identifier) continue;
            if (token > first and (tags[token - 1] == .keyword_var or tags[token - 1] == .keyword_const)) {
                try shadows.items[shadows.items.len - 1].put(word, word);
                continue;
            }
            if (token > first and tags[token - 1] == .period) continue;
            if (std.mem.eql(u8, word, "c") and token >= first + 2 and
                tags[token - 1] == .asterisk and tags[token - 2] == .l_bracket and
                token < last and tags[token + 1] == .r_bracket) continue;
            var hidden = false;
            for (shadows.items) |scope| {
                if (scope.contains(word)) hidden = true;
            }
            if (hidden) continue;
            if (env.get(word)) |replacement| {
                try text.appendSlice(tree.source[cursor..starts[token]]);
                try text.appendSlice(replacement);
                cursor = starts[token] + word.len;
            }
        }
        const end = starts[last] + tree.tokenSlice(last).len;
        try text.appendSlice(tree.source[cursor..end]);
        return text.toOwnedSlice();
    }
};

fn isStatic(tree: *const Ast, n: Node) bool {
    if (n == 0) return false;
    return switch (tree.nodes.items(.tag)[n]) {
        .container_decl, .container_decl_arg, .container_decl_two, .container_decl_trailing, .container_decl_arg_trailing, .container_decl_two_trailing => true,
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
    try std.testing.expect(std.mem.indexOf(u8, output, "__zibra_goto(") == null);
    try std.testing.expect(std.mem.indexOf(u8, output, "__zibra_label(") == null);
    const terminated = try arena.allocator().dupeZ(u8, output);
    var tree = try Ast.parse(arena.allocator(), terminated, .zig);
    defer tree.deinit(arena.allocator());
    try std.testing.expectEqual(@as(usize, 0), tree.errors.len);
}
