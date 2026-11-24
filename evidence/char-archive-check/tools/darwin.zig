//! Darwin ABI repairs applied around the official translate-c pipeline.
const std = @import("std");
const tokenize = @import("prepare.zig").tokenize;

pub const Aliases = struct { output: []const u8, declarations: usize, renamed: usize, unavailable_prototypes: usize = 0 };

/// Restore the linker names carried by Darwin C asm labels. The official
/// translator currently ignores these attributes. Every declaration must match
/// one actual extern prototype, including labels requiring no spelling change.
pub fn restoreAliases(a: std.mem.Allocator, source: []const u8, input: [:0]const u8) !Aliases {
    return restorePlatformAliases(a, source, input, true);
}

pub fn restoreCoffAliases(a: std.mem.Allocator, source: []const u8, input: [:0]const u8) !Aliases {
    return restorePlatformAliases(a, source, input, false);
}

fn restorePlatformAliases(a: std.mem.Allocator, source: []const u8, input: [:0]const u8, macho: bool) !Aliases {
    const Alias = struct { symbol: []const u8, matched: bool = false };
    var aliases = std.StringHashMap(Alias).init(a);
    const tokens = try tokenize(a, source);
    var parens: usize = 0;
    var braces: usize = 0;
    var function: ?[]const u8 = null;
    for (tokens, 0..) |token, index| {
        const word = source[token.start..token.end];
        if (std.mem.eql(u8, word, "__asm") or std.mem.eql(u8, word, "__asm__")) {
            if (braces != 0 or parens != 0) return error.UnsupportedDarwinAssembly;
            const name = function orelse source[tokens[index - 1].start..tokens[index - 1].end];
            if (name.len == 0 or !(std.ascii.isAlphabetic(name[0]) or name[0] == '_'))
                return error.UnidentifiedDarwinAsmDeclaration;
            var cursor = index + 1;
            if (!std.mem.eql(u8, source[tokens[cursor].start..tokens[cursor].end], "(")) return error.InvalidAsmLabel;
            cursor += 1;
            var label = std.ArrayList(u8).init(a);
            while (cursor < tokens.len) : (cursor += 1) {
                const literal = source[tokens[cursor].start..tokens[cursor].end];
                if (std.mem.eql(u8, literal, ")")) break;
                if (!std.mem.startsWith(u8, literal, "\"")) return error.NonliteralAsmLabel;
                try label.appendSlice(try std.zig.string_literal.parseAlloc(a, literal));
            }
            if (label.items.len == 0 or (macho and (label.items.len < 2 or label.items[0] != '_'))) return error.UnexpectedDarwinSymbolPrefix;
            const symbol = if (macho) label.items[1..] else label.items; // Mach-O adds its ABI underscore itself.
            const entry = try aliases.getOrPut(name);
            if (entry.found_existing) {
                if (!std.mem.eql(u8, entry.value_ptr.symbol, symbol)) return error.ConflictingAsmLabels;
            } else entry.value_ptr.* = .{ .symbol = symbol };
        }
        if (std.mem.eql(u8, word, "(")) {
            if (braces == 0 and parens == 0 and function == null and index > 0) {
                const prior = source[tokens[index - 1].start..tokens[index - 1].end];
                if (!std.mem.eql(u8, prior, "__attribute__") and !std.mem.eql(u8, prior, "__asm") and
                    !std.mem.eql(u8, prior, "__asm__") and !std.mem.eql(u8, prior, "__typeof__")) function = prior;
            }
            parens += 1;
        } else if (std.mem.eql(u8, word, ")")) {
            if (parens == 0) return error.UnbalancedDarwinDeclaration;
            parens -= 1;
        } else if (std.mem.eql(u8, word, "{")) {
            braces += 1;
        } else if (std.mem.eql(u8, word, "}")) {
            if (braces == 0) return error.UnbalancedDarwinDeclaration;
            braces -= 1;
            if (braces == 0) function = null;
        } else if (std.mem.eql(u8, word, ";") and braces == 0 and parens == 0) function = null;
    }
    var tree = try std.zig.Ast.parse(a, input, .zig);
    defer tree.deinit(a);
    if (tree.errors.len != 0) return error.InvalidTranslatedDarwinZig;
    var output = std.ArrayList(u8).init(a);
    var footer = std.ArrayList(u8).init(a);
    var position: usize = 0;
    var renamed: usize = 0;
    var unavailable: usize = 0;
    for (tree.rootDecls()) |node| {
        var buffer: [1]std.zig.Ast.Node.Index = undefined;
        const proto = tree.fullFnProto(&buffer, node);
        const variable = tree.fullVarDecl(node);
        const token = if (proto) |p| p.name_token orelse continue else if (variable) |v| v.ast.mut_token + 1 else continue;
        const spelling = tree.tokenSlice(token);
        const name = if (std.mem.startsWith(u8, spelling, "@\"")) try std.zig.string_literal.parseAlloc(a, spelling[1..]) else spelling;
        const alias = aliases.getPtr(name) orelse continue;
        if (alias.matched) return error.DuplicateDarwinExtern;
        alias.matched = true;
        const modifier = if (proto) |p| p.extern_export_inline_token else variable.?.extern_export_token;
        if (modifier == null or tree.tokens.items(.tag)[modifier.?] != .keyword_extern) {
            if (variable != null and std.mem.eql(u8, tree.getNodeSource(variable.?.ast.init_node), "@compileError(\"unable to resolve prototype of function\")")) {
                // Some unused Darwin Blocks APIs have no translate-c prototype.
                // Preserve their compile error: any use remains a hard failure.
                unavailable += 1;
                continue;
            }
            std.debug.print("Darwin asm symbol {s}: translated declaration {s}\n", .{ name, tree.getNodeSource(node) });
            return error.NonexternAsmLabel;
        }
        if (std.mem.eql(u8, name, alias.symbol)) continue;
        if (variable != null) return error.DarwinVariableRenameRequiresReferenceRewrite;
        if (!macho) {
            const p = proto.?;
            if (p.ast.callconv_expr != 0) return error.UnsupportedCoffAliasCallingConvention;
            const start = tree.tokens.items(.start)[p.firstToken()];
            const return_start = tree.tokens.items(.start)[tree.firstToken(p.ast.return_type)];
            const return_end = tree.tokens.items(.start)[tree.lastToken(p.ast.return_type)] + tree.tokenSlice(tree.lastToken(p.ast.return_type)).len;
            try output.appendSlice(input[position..start]);
            try output.writer().print("pub const {} = @extern(*const fn {s}callconv(.c) {s}, .{{ .name = \"{s}\" }});", .{
                std.zig.fmtId(name), input[tree.tokens.items(.start)[p.lparen]..return_start], input[return_start..return_end], alias.symbol,
            });
            position = return_end;
            while (position < input.len and std.ascii.isWhitespace(input[position])) position += 1;
            if (position == input.len or input[position] != ';') return error.UnexpectedCoffAliasTerminator;
            position += 1;
            renamed += 1;
            continue;
        }
        const start = tree.tokens.items(.start)[token];
        try output.appendSlice(input[position..start]);
        try output.writer().print("{}", .{std.zig.fmtId(alias.symbol)});
        position = start + spelling.len;
        try footer.writer().print("\npub const {} = {};\n", .{ std.zig.fmtId(name), std.zig.fmtId(alias.symbol) });
        renamed += 1;
    }
    var entries = aliases.iterator();
    while (entries.next()) |entry| {
        if (!entry.value_ptr.matched) {
            std.debug.print("unmatched Darwin asm declaration {s} -> {s}\n", .{ entry.key_ptr.*, entry.value_ptr.symbol });
            return error.UnmatchedDarwinAsmDeclaration;
        }
    }
    try output.appendSlice(input[position..]);
    try output.appendSlice(footer.items);
    return .{ .output = output.items, .declarations = aliases.count(), .renamed = renamed, .unavailable_prototypes = unavailable };
}

pub fn prepare(a: std.mem.Allocator, input: []const u8) ![]const u8 {
    const tokens = try tokenize(a, input);
    var out = std.ArrayList(u8).init(a);
    var declarations = std.ArrayList(u8).init(a);
    var declared = std.StringHashMap(void).init(a);
    var pos: usize = 0;
    for (tokens, 0..) |token, index| {
        if (token.start < pos) continue;
        const word = input[token.start..token.end];
        if (std.mem.eql(u8, word, "__builtin_object_size")) {
            if (try objectSizeSideEffects(input, tokens, index)) |call| {
                if (!declared.contains("__zibra_object_size_unknown")) {
                    try declared.put("__zibra_object_size_unknown", {});
                    try declarations.appendSlice("extern unsigned long __zibra_object_size_unknown(int);\n");
                }
                try out.appendSlice(input[pos..token.start]);
                try out.writer().print("__zibra_object_size_unknown({s})", .{call.mode});
                pos = call.end;
                continue;
            }
        }
        const declaration = if (std.mem.eql(u8, word, "__builtin_object_size"))
            "extern unsigned long __zibra_object_size(const void *, int);\n"
        else if (std.mem.eql(u8, word, "__builtin_inf"))
            "extern double __zibra_inf(void);\n"
        else if (std.mem.eql(u8, word, "__builtin_infl"))
            "extern long double __zibra_infl(void);\n"
        else if (std.mem.eql(u8, word, "__builtin_fabsl"))
            "extern long double __zibra_fabsl(long double);\n"
        else if (std.mem.eql(u8, word, "__builtin___strcpy_chk"))
            "extern char *__strcpy_chk(char *, const char *, unsigned long);\n"
        else if (std.mem.eql(u8, word, "__builtin___strcat_chk"))
            "extern char *__strcat_chk(char *, const char *, unsigned long);\n"
        else if (std.mem.eql(u8, word, "__builtin___strncpy_chk"))
            "extern char *__strncpy_chk(char *, const char *, unsigned long, unsigned long);\n"
        else if (std.mem.eql(u8, word, "__builtin___strncat_chk"))
            "extern char *__strncat_chk(char *, const char *, unsigned long, unsigned long);\n"
        else if (std.mem.eql(u8, word, "__builtin___memcpy_chk"))
            "extern void *__memcpy_chk(void *, const void *, unsigned long, unsigned long);\n"
        else if (std.mem.eql(u8, word, "__builtin___memmove_chk"))
            "extern void *__memmove_chk(void *, const void *, unsigned long, unsigned long);\n"
        else if (std.mem.eql(u8, word, "__builtin___memset_chk"))
            "extern void *__memset_chk(void *, int, unsigned long, unsigned long);\n"
        else if (std.mem.eql(u8, word, "__builtin___sprintf_chk"))
            "extern int __sprintf_chk(char *, int, unsigned long, const char *, ...);\n"
        else if (std.mem.eql(u8, word, "__builtin___snprintf_chk"))
            "extern int __snprintf_chk(char *, unsigned long, int, unsigned long, const char *, ...);\n"
        else if (std.mem.startsWith(u8, word, "__builtin___") and std.mem.endsWith(u8, word, "_chk")) {
            std.debug.print("unsupported fortified builtin {s}\n", .{word});
            return error.UnsupportedFortifiedBuiltin;
        } else continue;
        const replacement = if (std.mem.eql(u8, word, "__builtin_object_size")) "__zibra_object_size" else if (std.mem.eql(u8, word, "__builtin_inf")) "__zibra_inf" else if (std.mem.eql(u8, word, "__builtin_infl")) "__zibra_infl" else if (std.mem.eql(u8, word, "__builtin_fabsl")) "__zibra_fabsl" else word["__builtin_".len..];
        if (!declared.contains(word)) {
            try declared.put(word, {});
            try declarations.appendSlice(declaration);
        }
        try out.appendSlice(input[pos..token.start]);
        try out.appendSlice(replacement);
        pos = token.end;
    }
    try out.appendSlice(input[pos..]);
    return std.mem.concat(a, u8, &.{ declarations.items, out.items });
}

pub fn fix(a: std.mem.Allocator, input: []const u8, source_path: []const u8) ![]const u8 {
    var repaired = input;
    // C's signal function carries SIG_IGN (address 1) and SIG_ERR (all bits 1)
    // as well as actual code addresses. On arm64 a normal function pointer has
    // alignment 4. Preserve the pointer ABI while allowing these sentinels.
    const signal_decl = "pub extern fn signal(c_int, ?*const fn (c_int) callconv(.c) void) ?*const fn (c_int) callconv(.c) void;";
    if (std.mem.indexOf(u8, repaired, "pub extern fn signal(")) |_| {
        if (std.mem.count(u8, repaired, signal_decl) != 1) return error.DarwinSignalPrototypeChanged;
        repaired = try std.mem.replaceOwned(u8, a, repaired, signal_decl, "pub extern fn signal(c_int, ?*align(1) const fn (c_int) callconv(.c) void) ?*align(1) const fn (c_int) callconv(.c) void;");
    }
    const builtins = [_]struct { declaration: []const u8, body: []const u8 }{
        .{ .declaration = "pub extern fn __zibra_object_size_unknown(c_int) c_ulong;", .body = "inline fn __zibra_object_size_unknown(comptime mode: c_int) c_ulong { return if ((mode & 2) != 0) 0 else ~@as(c_ulong, 0); }" },
        .{ .declaration = "pub extern fn __zibra_inf() f64;", .body = "inline fn __zibra_inf() f64 { return @import(\"std\").math.inf(f64); }" },
        .{ .declaration = "pub extern fn __zibra_infl() c_longdouble;", .body = "inline fn __zibra_infl() c_longdouble { return @import(\"std\").math.inf(c_longdouble); }" },
        .{ .declaration = "pub extern fn __zibra_fabsl(c_longdouble) c_longdouble;", .body = "inline fn __zibra_fabsl(value: c_longdouble) c_longdouble { return @abs(value); }" },
    };
    for (builtins) |builtin| {
        const count = std.mem.count(u8, repaired, builtin.declaration);
        if (count > 1) return error.DuplicateBuiltinDeclaration;
        if (count == 1) repaired = try std.mem.replaceOwned(u8, a, repaired, builtin.declaration, builtin.body);
    }
    for ([_][]const u8{ "sem", "psem" }) |name| {
        const comparison = try std.fmt.allocPrint(a, "({s} == @as([*c]sem_t, @ptrFromInt(@as(usize, @intCast(-@as(c_int, 1))))))", .{name});
        const expected: usize = @intFromBool(std.mem.eql(u8, source_path, "src/cobra_heap.c"));
        if (std.mem.count(u8, repaired, comparison) != expected) return error.DarwinSemaphoreSentinelChanged;
        const replacement = try std.fmt.allocPrint(a, "(@intFromPtr({s}) == ~@as(usize, 0))", .{name});
        repaired = try std.mem.replaceOwned(u8, a, repaired, comparison, replacement);
    }
    const needle = "pub extern fn __zibra_object_size(?*const anyopaque, c_int) c_ulong;";
    if (std.mem.indexOf(u8, repaired, "pub extern fn __zibra_object_size(")) |start| {
        const end = std.mem.indexOfScalarPos(u8, repaired, start, ';').? + 1;
        const actual = repaired[start..end];
        // The exact declaration is checked after the first target translation;
        // no marker may survive into a binary as an external function.
        if (!std.mem.eql(u8, actual, needle)) {
            std.debug.print("object size declaration: {s}\n", .{actual});
            return error.UnexpectedObjectSizeDeclaration;
        }
        if (std.mem.count(u8, repaired, needle) != 1) return error.DuplicateObjectSizeDeclaration;
        const preserved = try preserveObjectTypes(a, try a.dupeZ(u8, repaired));
        return std.mem.replaceOwned(u8, a, preserved, needle, object_size);
    }
    return repaired;
}

const object_size =
    \\extern fn @"llvm.objectsize.i64.p0"(?*const anyopaque, bool, bool, bool) callconv(.auto) usize;
    \\inline fn __zibra_object_size(pointer: anytype, comptime mode: c_int) c_ulong {
    \\    if (@TypeOf(pointer) == @TypeOf(null)) return if ((mode & 2) != 0) 0 else ~@as(c_ulong, 0);
    \\    if ((mode & 1) != 0) {
    \\        const info = @typeInfo(@TypeOf(pointer));
    \\        if (info == .pointer and info.pointer.size == .one) return @sizeOf(info.pointer.child);
    \\    }
    \\    return @"llvm.objectsize.i64.p0"(@ptrCast(pointer), (mode & 2) != 0, true, false);
    \\}
    \\inline fn __zibra_object_size_offset(pointer: anytype, comptime offset: usize, comptime mode: c_int) c_ulong {
    \\    const info = @typeInfo(@TypeOf(pointer)).pointer;
    \\    const child = @typeInfo(info.child);
    \\    const stride = if (info.size == .one and child == .array) @sizeOf(child.array.child) else @sizeOf(info.child);
    \\    const bytes = offset * stride;
    \\    if ((mode & 1) != 0 and info.size == .one and child == .array) return @sizeOf(info.child) -| bytes;
    \\    return @"llvm.objectsize.i64.p0"(@as([*]const u8, @ptrCast(pointer)) + bytes, (mode & 2) != 0, true, false);
    \\}
    \\inline fn __zibra_object_size_index(container: anytype, comptime __zibra_element_index: usize, comptime mode: c_int) c_ulong {
    \\    const child = @typeInfo(@typeInfo(@TypeOf(container)).pointer.child);
    \\    if (child == .pointer) return __zibra_object_size_offset(container.*, __zibra_element_index, mode);
    \\    return __zibra_object_size_offset(container, __zibra_element_index, mode);
    \\}
;

fn preserveObjectTypes(a: std.mem.Allocator, input: [:0]const u8) ![]const u8 {
    var tree = try std.zig.Ast.parse(a, input, .zig);
    defer tree.deinit(a);
    if (tree.errors.len != 0) return error.InvalidObjectSizeZig;
    const Edit = struct { start: usize, end: usize, text: []const u8 };
    var edits = std.ArrayList(Edit).init(a);
    for (tree.nodes.items(.tag), 0..) |_, index| {
        var buffer: [1]std.zig.Ast.Node.Index = undefined;
        const call = tree.fullCall(&buffer, @intCast(index)) orelse continue;
        if (!std.mem.eql(u8, tree.getNodeSource(call.ast.fn_expr), "__zibra_object_size")) continue;
        if (call.ast.params.len != 2) return error.InvalidObjectSizeCall;
        const argument = call.ast.params[0];
        const node = uncast(&tree, argument);
        const data = tree.nodes.items(.data)[node];
        const tag = tree.nodes.items(.tag)[node];
        const mode = tree.getNodeSource(call.ast.params[1]);
        const replacement: ?[]const u8 = if (tag == .add)
            try std.fmt.allocPrint(a, "__zibra_object_size_offset({s}, {s}, {s})", .{ tree.getNodeSource(uncast(&tree, data.lhs)), tree.getNodeSource(data.rhs), mode })
        else if (tag == .address_of and tree.nodes.items(.tag)[data.lhs] == .array_access) value: {
            const access = tree.nodes.items(.data)[data.lhs];
            break :value try std.fmt.allocPrint(a, "__zibra_object_size_index(&{s}, {s}, {s})", .{ tree.getNodeSource(access.lhs), tree.getNodeSource(access.rhs), mode });
        } else null;
        if (replacement) |text| {
            const call_node: std.zig.Ast.Node.Index = @intCast(index);
            const last = tree.lastToken(call_node);
            try edits.append(.{ .start = tree.tokens.items(.start)[tree.firstToken(call_node)], .end = tree.tokens.items(.start)[last] + tree.tokenSlice(last).len, .text = text });
            continue;
        }
        if (node == argument) continue;
        const start = tree.tokens.items(.start)[tree.firstToken(argument)];
        const last = tree.lastToken(argument);
        try edits.append(.{ .start = start, .end = tree.tokens.items(.start)[last] + tree.tokenSlice(last).len, .text = tree.getNodeSource(node) });
    }
    std.mem.sort(Edit, edits.items, {}, struct {
        fn less(_: void, left: Edit, right: Edit) bool {
            return left.start < right.start;
        }
    }.less);
    var output = std.ArrayList(u8).init(a);
    var cursor: usize = 0;
    for (edits.items) |edit| {
        if (edit.start < cursor) return error.OverlappingObjectSizeEdits;
        try output.appendSlice(input[cursor..edit.start]);
        try output.appendSlice(edit.text);
        cursor = edit.end;
    }
    try output.appendSlice(input[cursor..]);
    return output.items;
}

fn uncast(tree: *const std.zig.Ast, argument: std.zig.Ast.Node.Index) std.zig.Ast.Node.Index {
    var node = argument;
    while (tree.nodes.items(.tag)[node] == .builtin_call_two) {
        const builtin = tree.tokenSlice(tree.nodes.items(.main_token)[node]);
        const data = tree.nodes.items(.data)[node];
        if (std.mem.eql(u8, builtin, "@ptrCast") or std.mem.eql(u8, builtin, "@alignCast")) node = data.lhs else if (std.mem.eql(u8, builtin, "@as")) node = data.rhs else break;
    }
    return node;
}

const UnevaluatedCall = struct { end: usize, mode: []const u8 };
fn objectSizeSideEffects(input: []const u8, tokens: []const @import("prepare.zig").Token, start: usize) !?UnevaluatedCall {
    if (start + 1 >= tokens.len or !std.mem.eql(u8, input[tokens[start + 1].start..tokens[start + 1].end], "(")) return error.MalformedObjectSize;
    var depth: usize = 1;
    var comma: ?usize = null;
    var side_effects = false;
    var index = start + 2;
    while (index < tokens.len) : (index += 1) {
        const word = input[tokens[index].start..tokens[index].end];
        if (std.mem.eql(u8, word, "(")) {
            if (comma == null and index > start + 2) {
                const prior = input[tokens[index - 1].start..tokens[index - 1].end];
                if ((std.ascii.isAlphabetic(prior[0]) or prior[0] == '_') and !std.mem.eql(u8, prior, "sizeof") and !std.mem.eql(u8, prior, "_Alignof") and !std.mem.eql(u8, prior, "__typeof__")) side_effects = true;
            }
            depth += 1;
        } else if (std.mem.eql(u8, word, ")")) {
            depth -= 1;
            if (depth == 0) {
                const separator = comma orelse return error.MalformedObjectSize;
                return if (side_effects) .{ .end = tokens[index].end, .mode = input[tokens[separator].end..tokens[index].start] } else null;
            }
        } else if (std.mem.eql(u8, word, ",") and depth == 1) {
            if (comma != null) return error.MalformedObjectSize;
            comma = index;
        } else if (comma == null and index + 1 < tokens.len) {
            const next = input[tokens[index + 1].start..tokens[index + 1].end];
            if ((std.mem.eql(u8, word, "+") or std.mem.eql(u8, word, "-")) and std.mem.eql(u8, word, next)) side_effects = true;
            const prior = input[tokens[index - 1].start..tokens[index - 1].end];
            if (std.mem.eql(u8, word, "=") and !std.mem.eql(u8, next, "=") and
                !std.mem.eql(u8, prior, "=") and !std.mem.eql(u8, prior, "!") and
                !std.mem.eql(u8, prior, "<") and !std.mem.eql(u8, prior, ">")) side_effects = true;
        }
    }
    return error.MalformedObjectSize;
}

test "fortified operation preparation retains runtime checks and ignores strings" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const output = try prepare(arena.allocator(), "void f() { __builtin___strcpy_chk(a, b, __builtin_object_size(a, 1)); puts(\"__builtin___strcpy_chk\"); }");
    try std.testing.expect(std.mem.indexOf(u8, output, "__strcpy_chk(a, b, __zibra_object_size(a, 1))") != null);
    try std.testing.expect(std.mem.indexOf(u8, output, "puts(\"__builtin___strcpy_chk\")") != null);
    try std.testing.expectEqual(@as(usize, 1), std.mem.count(u8, output, "extern char *__strcpy_chk"));
}

test "Darwin assembly labels preserve exact suffixes and require matching externs" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const a = arena.allocator();
    const c = "int plain(void) __asm(\"_\" \"plain\"); int renamed(int) __attribute__((weak)) __asm(\"_renamed\" \"$DARWIN_EXTSN\");";
    const translated = "pub extern fn plain() c_int;\npub extern fn renamed(c_int) c_int;\n";
    const result = try restoreAliases(a, c, translated);
    try std.testing.expectEqual(@as(usize, 2), result.declarations);
    try std.testing.expectEqual(@as(usize, 1), result.renamed);
    try std.testing.expect(std.mem.indexOf(u8, result.output, "pub extern fn @\"renamed$DARWIN_EXTSN\"(c_int) c_int;") != null);
    try std.testing.expect(std.mem.indexOf(u8, result.output, "pub const renamed = @\"renamed$DARWIN_EXTSN\";") != null);
    try std.testing.expectError(error.UnmatchedDarwinAsmDeclaration, restoreAliases(a, c, "pub extern fn plain() c_int;\n"));
}

test "Darwin semaphore failure comparison uses exact address bits and checked occurrence counts" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const a = arena.allocator();
    const input = "const a = (sem == @as([*c]sem_t, @ptrFromInt(@as(usize, @intCast(-@as(c_int, 1))))));\nconst b = (psem == @as([*c]sem_t, @ptrFromInt(@as(usize, @intCast(-@as(c_int, 1))))));";
    const output = try fix(a, input, "src/cobra_heap.c");
    try std.testing.expect(std.mem.indexOf(u8, output, "(@intFromPtr(sem) == ~@as(usize, 0))") != null);
    try std.testing.expect(std.mem.indexOf(u8, output, "(@intFromPtr(psem) == ~@as(usize, 0))") != null);
    try std.testing.expectError(error.DarwinSemaphoreSentinelChanged, fix(a, input, "other.c"));
    try std.testing.expectError(error.DarwinSemaphoreSentinelChanged, fix(a, "", "src/cobra_heap.c"));
    try std.testing.expectError(error.DarwinSemaphoreSentinelChanged, fix(a, try std.mem.concat(a, u8, &.{ input, input }), "src/cobra_heap.c"));
}
