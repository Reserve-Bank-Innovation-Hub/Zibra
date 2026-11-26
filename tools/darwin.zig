// SPDX-License-Identifier: Apache-2.0

//! Darwin ABI repairs applied around the official translate-c pipeline.
//!
//! Every loop below walks a finite token list, syntax tree, or table once, so
//! work is bounded by the size of the input. The helpers allocate from the
//! caller's allocator (an arena in every caller) and return borrowed slices.
const std = @import("std");
const assert = std.debug.assert;
const Allocator = std.mem.Allocator;
const Ast = std.zig.Ast;
const prepare_zig = @import("prepare.zig");
const tokenize = prepare_zig.tokenize;
const Token = prepare_zig.Token;

pub const Aliases = struct {
    output: []const u8,
    declarations: usize,
    renamed: usize,
    unavailable_prototypes: usize = 0,
};

const Alias = struct { symbol: []const u8, matched: bool = false };
const AliasMap = std.StringHashMap(Alias);

/// Restore the linker names carried by Darwin C asm labels. The official
/// translator currently ignores these attributes. Every declaration must match
/// one actual extern prototype, including labels requiring no spelling change.
pub fn restore_aliases(
    allocator: Allocator,
    source: []const u8,
    input: [:0]const u8,
) !Aliases {
    assert(source.len <= 64 * 1024 * 1024);
    return restore_platform_aliases(allocator, source, input, true);
}

pub fn restore_coff_aliases(
    allocator: Allocator,
    source: []const u8,
    input: [:0]const u8,
) !Aliases {
    assert(source.len <= 64 * 1024 * 1024);
    return restore_platform_aliases(allocator, source, input, false);
}

fn restore_platform_aliases(
    allocator: Allocator,
    source: []const u8,
    input: [:0]const u8,
    macho: bool,
) !Aliases {
    var aliases = try collect_asm_labels(allocator, source, macho);
    var tree = try Ast.parse(allocator, input, .{});
    defer tree.deinit(allocator);
    if (tree.errors.len != 0) return error.InvalidTranslatedDarwinZig;
    var rewrite: AliasRewrite = .{
        .allocator = allocator,
        .tree = &tree,
        .input = input,
        .macho = macho,
        .output = .empty,
        .footer = .empty,
    };
    for (tree.rootDecls()) |node| try rewrite.declaration(&aliases, node);
    var entries = aliases.iterator();
    while (entries.next()) |entry| {
        if (!entry.value_ptr.matched) {
            std.debug.print("unmatched Darwin asm declaration {s} -> {s}\n", .{
                entry.key_ptr.*,
                entry.value_ptr.symbol,
            });
            return error.UnmatchedDarwinAsmDeclaration;
        }
    }
    assert(rewrite.position <= input.len);
    // Each alias matches exactly one declaration, which is renamed, kept as a
    // compile error, or already correct.
    assert(rewrite.renamed + rewrite.unavailable <= aliases.count());
    try rewrite.output.appendSlice(allocator, input[rewrite.position..]);
    try rewrite.output.appendSlice(allocator, rewrite.footer.items);
    return .{
        .output = rewrite.output.items,
        .declarations = aliases.count(),
        .renamed = rewrite.renamed,
        .unavailable_prototypes = rewrite.unavailable,
    };
}

fn token_text(source: []const u8, token: Token) []const u8 {
    assert(token.start <= token.end);
    assert(token.end <= source.len);
    return source[token.start..token.end];
}

fn is_asm_keyword(word: []const u8) bool {
    assert(word.len <= 64 * 1024 * 1024);
    return std.mem.eql(u8, word, "__asm") or std.mem.eql(u8, word, "__asm__");
}

/// Collect `declarator __asm("label")` pairs at file scope. The declarator is
/// the first identifier called at file scope in the current declaration.
fn collect_asm_labels(allocator: Allocator, source: []const u8, macho: bool) !AliasMap {
    assert(source.len <= 64 * 1024 * 1024);
    var aliases = AliasMap.init(allocator);
    const tokens = try tokenize(allocator, source);
    var scan: DeclarationScan = .{};
    for (tokens, 0..) |token, index| {
        if (is_asm_keyword(token_text(source, token))) {
            if (scan.braces != 0 or scan.parens != 0) return error.UnsupportedDarwinAssembly;
            const name = scan.function orelse token_text(source, tokens[index - 1]);
            try record_asm_label(allocator, &aliases, source, tokens, index, name, macho);
        }
        try scan.advance(source, tokens, index);
    }
    // Every label is introduced by its own `__asm` token.
    assert(aliases.count() <= tokens.len);
    return aliases;
}

/// Bracket depth and the current file-scope declarator of the C token scan.
const DeclarationScan = struct {
    parens: usize = 0,
    braces: usize = 0,
    function: ?[]const u8 = null,

    fn advance(
        scan: *DeclarationScan,
        source: []const u8,
        tokens: []const Token,
        index: usize,
    ) !void {
        assert(index < tokens.len);
        const word = token_text(source, tokens[index]);
        if (std.mem.eql(u8, word, "(")) {
            if (scan.braces == 0 and scan.parens == 0 and scan.function == null and index > 0) {
                const prior = token_text(source, tokens[index - 1]);
                if (!is_attribute_keyword(prior)) scan.function = prior;
            }
            scan.parens += 1;
        } else if (std.mem.eql(u8, word, ")")) {
            if (scan.parens == 0) return error.UnbalancedDarwinDeclaration;
            scan.parens -= 1;
        } else if (std.mem.eql(u8, word, "{")) {
            scan.braces += 1;
        } else if (std.mem.eql(u8, word, "}")) {
            if (scan.braces == 0) return error.UnbalancedDarwinDeclaration;
            scan.braces -= 1;
            if (scan.braces == 0) scan.function = null;
        } else if (std.mem.eql(u8, word, ";") and scan.braces == 0 and scan.parens == 0) {
            scan.function = null;
        }
        // A declarator is always the token preceding a parenthesis.
        assert(scan.function == null or index > 0);
    }
};

/// Keywords followed by parentheses that never name the declared function.
fn is_attribute_keyword(word: []const u8) bool {
    assert(word.len <= 64 * 1024 * 1024);
    return std.mem.eql(u8, word, "__attribute__") or is_asm_keyword(word) or
        std.mem.eql(u8, word, "__typeof__");
}

fn record_asm_label(
    allocator: Allocator,
    aliases: *AliasMap,
    source: []const u8,
    tokens: []const Token,
    index: usize,
    name: []const u8,
    macho: bool,
) !void {
    assert(index < tokens.len);
    assert(is_asm_keyword(token_text(source, tokens[index])));
    if (name.len == 0 or !(std.ascii.isAlphabetic(name[0]) or name[0] == '_'))
        return error.UnidentifiedDarwinAsmDeclaration;
    const label = try parse_asm_label(allocator, source, tokens, index + 1);
    if (label.len == 0 or (macho and (label.len < 2 or label[0] != '_')))
        return error.UnexpectedDarwinSymbolPrefix;
    const symbol = if (macho) label[1..] else label; // Mach-O adds its ABI underscore itself.
    assert(symbol.len != 0);
    const entry = try aliases.getOrPut(name);
    if (entry.found_existing) {
        if (!std.mem.eql(u8, entry.value_ptr.symbol, symbol)) return error.ConflictingAsmLabels;
    } else entry.value_ptr.* = .{ .symbol = symbol };
    assert(aliases.contains(name));
}

/// Concatenate the adjacent string literals of `__asm("a" "b")`.
fn parse_asm_label(
    allocator: Allocator,
    source: []const u8,
    tokens: []const Token,
    open: usize,
) ![]const u8 {
    assert(open > 0);
    if (!std.mem.eql(u8, token_text(source, tokens[open]), "(")) return error.InvalidAsmLabel;
    var label: std.ArrayList(u8) = .empty;
    var cursor = open + 1;
    while (cursor < tokens.len) : (cursor += 1) {
        const literal = token_text(source, tokens[cursor]);
        if (std.mem.eql(u8, literal, ")")) break;
        if (!std.mem.startsWith(u8, literal, "\"")) return error.NonliteralAsmLabel;
        const parsed = try std.zig.string_literal.parseAlloc(allocator, literal);
        try label.appendSlice(allocator, parsed);
    }
    assert(cursor <= tokens.len);
    return label.items;
}

/// Output state for rewriting the translated Zig declarations named by labels.
const AliasRewrite = struct {
    allocator: Allocator,
    tree: *const Ast,
    input: [:0]const u8,
    macho: bool,
    output: std.ArrayList(u8),
    footer: std.ArrayList(u8),
    position: usize = 0,
    renamed: usize = 0,
    unavailable: usize = 0,

    fn declaration(rewrite: *AliasRewrite, aliases: *AliasMap, node: Ast.Node.Index) !void {
        assert(@backingInt(node) < rewrite.tree.nodes.len);
        const tree = rewrite.tree;
        var buffer: [1]Ast.Node.Index = undefined;
        const proto = tree.fullFnProto(&buffer, node);
        const variable = tree.fullVarDecl(node);
        const token = if (proto) |p| p.name_token orelse return else if (variable) |v|
            v.ast.mut_token + 1
        else
            return;
        const spelling = tree.tokenSlice(token);
        const name = if (std.mem.startsWith(u8, spelling, "@\""))
            try std.zig.string_literal.parseAlloc(rewrite.allocator, spelling[1..])
        else
            spelling;
        const alias = aliases.getPtr(name) orelse return;
        if (alias.matched) return error.DuplicateDarwinExtern;
        alias.matched = true;
        const modifier = if (proto) |p|
            p.extern_export_inline_token
        else
            variable.?.extern_export_token;
        if (modifier == null or tree.tokens.items(.tag)[modifier.?] != .keyword_extern) {
            if (variable != null and is_unresolved_prototype(tree, variable.?)) {
                // Some unused Darwin Blocks APIs have no translate-c prototype.
                // Preserve their compile error: any use remains a hard failure.
                rewrite.unavailable += 1;
                return;
            }
            std.debug.print("Darwin asm symbol {s}: translated declaration {s}\n", .{
                name,
                tree.getNodeSource(node),
            });
            return error.NonexternAsmLabel;
        }
        if (std.mem.eql(u8, name, alias.symbol)) return;
        if (variable != null) return error.DarwinVariableRenameRequiresReferenceRewrite;
        assert(proto != null);
        if (rewrite.macho) {
            try rewrite.macho_alias(token, name, alias.symbol);
        } else {
            try rewrite.coff_alias(proto.?, name, alias.symbol);
        }
    }

    /// Mach-O: rename the extern itself and keep the C name as a Zig alias.
    fn macho_alias(
        rewrite: *AliasRewrite,
        token: Ast.TokenIndex,
        name: []const u8,
        symbol: []const u8,
    ) !void {
        assert(rewrite.macho);
        const start = rewrite.tree.tokens.items(.start)[token];
        assert(rewrite.position <= start);
        const allocator = rewrite.allocator;
        try rewrite.output.appendSlice(allocator, rewrite.input[rewrite.position..start]);
        try rewrite.output.print(allocator, "{f}", .{std.zig.fmtId(symbol)});
        rewrite.position = start + rewrite.tree.tokenSlice(token).len;
        try rewrite.footer.print(allocator, "\npub const {f} = {f};\n", .{
            std.zig.fmtId(name),
            std.zig.fmtId(symbol),
        });
        rewrite.renamed += 1;
    }

    /// COFF: replace the prototype by an `@extern` carrying the linker name.
    fn coff_alias(
        rewrite: *AliasRewrite,
        proto: Ast.full.FnProto,
        name: []const u8,
        symbol: []const u8,
    ) !void {
        assert(!rewrite.macho);
        if (proto.ast.callconv_expr != .none) return error.UnsupportedCoffAliasCallingConvention;
        const tree = rewrite.tree;
        const input = rewrite.input;
        const starts = tree.tokens.items(.start);
        const start = starts[proto.firstToken()];
        // A prototype without a return type kept node 0 before Ast typed the
        // field as an optional index, so `.root` preserves that reading.
        const return_node = proto.ast.return_type.unwrap() orelse .root;
        const return_last = tree.lastToken(return_node);
        const return_start = starts[tree.firstToken(return_node)];
        const return_end = starts[return_last] + tree.tokenSlice(return_last).len;
        assert(rewrite.position <= start);
        assert(start < return_start and return_start < return_end);
        const allocator = rewrite.allocator;
        try rewrite.output.appendSlice(allocator, input[rewrite.position..start]);
        const format = "pub const {f} = @extern(*const fn {s}callconv(.c) {s}, " ++
            ".{{ .name = \"{s}\" }});";
        try rewrite.output.print(allocator, format, .{
            std.zig.fmtId(name),
            input[starts[proto.lparen]..return_start],
            input[return_start..return_end],
            symbol,
        });
        var position = return_end;
        while (position < input.len and std.ascii.isWhitespace(input[position])) position += 1;
        if (position == input.len or input[position] != ';')
            return error.UnexpectedCoffAliasTerminator;
        rewrite.position = position + 1;
        rewrite.renamed += 1;
    }
};

fn is_unresolved_prototype(tree: *const Ast, variable: Ast.full.VarDecl) bool {
    const unresolved = "@compileError(\"unable to resolve prototype of function\")";
    // A variable without an initializer kept node 0 before Ast typed the field
    // as an optional index, so `.root` preserves that reading.
    const init_node = variable.ast.init_node.unwrap() orelse .root;
    return std.mem.eql(u8, tree.getNodeSource(init_node), unresolved);
}

/// A Clang builtin replaced by an ordinary extern declaration for translation.
const FortifiedBuiltin = struct {
    name: []const u8,
    declaration: []const u8,
    /// Null for checked operations: the libc name is `name` without `__builtin_`.
    replacement: ?[]const u8 = null,
};

const fortified_builtins = [_]FortifiedBuiltin{
    .{
        .name = "__builtin_object_size",
        .declaration = "extern unsigned long __zibra_object_size(const void *, int);\n",
        .replacement = "__zibra_object_size",
    },
    .{
        .name = "__builtin_inf",
        .declaration = "extern double __zibra_inf(void);\n",
        .replacement = "__zibra_inf",
    },
    .{
        .name = "__builtin_infl",
        .declaration = "extern long double __zibra_infl(void);\n",
        .replacement = "__zibra_infl",
    },
    .{
        .name = "__builtin_fabsl",
        .declaration = "extern long double __zibra_fabsl(long double);\n",
        .replacement = "__zibra_fabsl",
    },
    .{
        .name = "__builtin___strcpy_chk",
        .declaration = "extern char *__strcpy_chk(char *, const char *, unsigned long);\n",
    },
    .{
        .name = "__builtin___strcat_chk",
        .declaration = "extern char *__strcat_chk(char *, const char *, unsigned long);\n",
    },
    .{
        .name = "__builtin___strncpy_chk",
        .declaration = "extern char *__strncpy_chk(char *, const char *, unsigned long, " ++
            "unsigned long);\n",
    },
    .{
        .name = "__builtin___strncat_chk",
        .declaration = "extern char *__strncat_chk(char *, const char *, unsigned long, " ++
            "unsigned long);\n",
    },
    .{
        .name = "__builtin___memcpy_chk",
        .declaration = "extern void *__memcpy_chk(void *, const void *, unsigned long, " ++
            "unsigned long);\n",
    },
    .{
        .name = "__builtin___memmove_chk",
        .declaration = "extern void *__memmove_chk(void *, const void *, unsigned long, " ++
            "unsigned long);\n",
    },
    .{
        .name = "__builtin___memset_chk",
        .declaration = "extern void *__memset_chk(void *, int, unsigned long, unsigned long);\n",
    },
    .{
        .name = "__builtin___sprintf_chk",
        .declaration = "extern int __sprintf_chk(char *, int, unsigned long, const char *, ...);\n",
    },
    .{
        .name = "__builtin___snprintf_chk",
        .declaration = "extern int __snprintf_chk(char *, unsigned long, int, unsigned long, " ++
            "const char *, ...);\n",
    },
};

const object_size_unknown_declaration = "extern unsigned long __zibra_object_size_unknown(int);\n";

fn fortified_builtin_index(word: []const u8) ?usize {
    assert(word.len <= 64 * 1024 * 1024);
    for (fortified_builtins, 0..) |builtin, index| {
        if (std.mem.eql(u8, word, builtin.name)) return index;
    }
    return null;
}

fn fortified_replacement(builtin: FortifiedBuiltin) []const u8 {
    assert(std.mem.startsWith(u8, builtin.name, "__builtin_"));
    const replacement = builtin.replacement orelse builtin.name["__builtin_".len..];
    assert(replacement.len != 0);
    return replacement;
}

pub fn prepare(allocator: Allocator, input: []const u8) ![]const u8 {
    const tokens = try tokenize(allocator, input);
    var output: std.ArrayList(u8) = .empty;
    var declarations: std.ArrayList(u8) = .empty;
    // Each declaration is emitted once, in order of first use.
    // 0.17 removed array multiplication; @splat works on both toolchains.
    var declared: [fortified_builtins.len]bool = @splat(false);
    var unknown_declared = false;
    var position: usize = 0;
    for (tokens, 0..) |token, index| {
        if (token.start < position) continue;
        const word = token_text(input, token);
        if (std.mem.eql(u8, word, "__builtin_object_size")) {
            if (try object_size_side_effects(input, tokens, index)) |call| {
                if (!unknown_declared) {
                    unknown_declared = true;
                    try declarations.appendSlice(allocator, object_size_unknown_declaration);
                }
                try output.appendSlice(allocator, input[position..token.start]);
                try output.print(allocator, "__zibra_object_size_unknown({s})", .{call.mode});
                assert(call.end > token.end);
                position = call.end;
                continue;
            }
        }
        const builtin_index = fortified_builtin_index(word) orelse {
            const checked = std.mem.startsWith(u8, word, "__builtin___") and
                std.mem.endsWith(u8, word, "_chk");
            if (checked) {
                std.debug.print("unsupported fortified builtin {s}\n", .{word});
                return error.UnsupportedFortifiedBuiltin;
            }
            continue;
        };
        if (!declared[builtin_index]) {
            declared[builtin_index] = true;
            try declarations.appendSlice(
                allocator,
                fortified_builtins[builtin_index].declaration,
            );
        }
        try output.appendSlice(allocator, input[position..token.start]);
        try output.appendSlice(allocator, fortified_replacement(fortified_builtins[builtin_index]));
        position = token.end;
    }
    assert(position <= input.len);
    try output.appendSlice(allocator, input[position..]);
    return std.mem.concat(allocator, u8, &.{ declarations.items, output.items });
}

pub fn fix(allocator: Allocator, input: []const u8, source_path: []const u8) ![]const u8 {
    assert(input.len <= 64 * 1024 * 1024);
    var repaired = try fix_signal_prototype(allocator, input);
    repaired = try replace_marker_builtins(allocator, repaired);
    repaired = try fix_semaphore_sentinels(allocator, repaired, source_path);
    const needle = "pub extern fn __zibra_object_size(?*const anyopaque, c_int) c_ulong;";
    if (std.mem.find(u8, repaired, "pub extern fn __zibra_object_size(")) |start| {
        const end = std.mem.findScalarPos(u8, repaired, start, ';').? + 1;
        const actual = repaired[start..end];
        // The exact declaration is checked after the first target translation;
        // no marker may survive into a binary as an external function.
        if (!std.mem.eql(u8, actual, needle)) {
            std.debug.print("object size declaration: {s}\n", .{actual});
            return error.UnexpectedObjectSizeDeclaration;
        }
        if (std.mem.count(u8, repaired, needle) != 1) return error.DuplicateObjectSizeDeclaration;
        const sentinel = try allocator.dupeSentinel(u8, repaired, 0);
        const preserved = try preserve_object_types(allocator, sentinel);
        return std.mem.replaceOwned(u8, allocator, preserved, needle, object_size);
    }
    assert(std.mem.find(u8, repaired, needle) == null);
    return repaired;
}

// C's signal function carries SIG_IGN (address 1) and SIG_ERR (all bits 1)
// as well as actual code addresses. On arm64 a normal function pointer has
// alignment 4. Preserve the pointer ABI while allowing these sentinels.
fn fix_signal_prototype(allocator: Allocator, input: []const u8) ![]const u8 {
    const signal_decl = "pub extern fn signal(c_int, " ++
        "?*const fn (c_int) callconv(.c) void) ?*const fn (c_int) callconv(.c) void;";
    const signal_fixed = "pub extern fn signal(c_int, " ++
        "?*align(1) const fn (c_int) callconv(.c) void) " ++
        "?*align(1) const fn (c_int) callconv(.c) void;";
    if (std.mem.find(u8, input, "pub extern fn signal(") == null) return input;
    if (std.mem.count(u8, input, signal_decl) != 1) return error.DarwinSignalPrototypeChanged;
    const repaired = try std.mem.replaceOwned(u8, allocator, input, signal_decl, signal_fixed);
    assert(std.mem.count(u8, repaired, signal_fixed) >= 1);
    assert(repaired.len == input.len + signal_fixed.len - signal_decl.len);
    return repaired;
}

const marker_builtins = [_]struct { declaration: []const u8, body: []const u8 }{
    .{
        .declaration = "pub extern fn __zibra_object_size_unknown(c_int) c_ulong;",
        .body = "inline fn __zibra_object_size_unknown(comptime mode: c_int) c_ulong { " ++
            "return if ((mode & 2) != 0) 0 else ~@as(c_ulong, 0); }",
    },
    .{
        .declaration = "pub extern fn __zibra_inf() f64;",
        .body = "inline fn __zibra_inf() f64 { return @import(\"std\").math.inf(f64); }",
    },
    .{
        .declaration = "pub extern fn __zibra_infl() c_longdouble;",
        .body = "inline fn __zibra_infl() c_longdouble { " ++
            "return @import(\"std\").math.inf(c_longdouble); }",
    },
    .{
        .declaration = "pub extern fn __zibra_fabsl(c_longdouble) c_longdouble;",
        .body = "inline fn __zibra_fabsl(value: c_longdouble) c_longdouble { return @abs(value); }",
    },
};

/// Replace each translated marker extern by its inline Zig implementation.
fn replace_marker_builtins(allocator: Allocator, input: []const u8) ![]const u8 {
    assert(input.len <= 64 * 1024 * 1024);
    var repaired = input;
    for (marker_builtins) |builtin| {
        const count = std.mem.count(u8, repaired, builtin.declaration);
        if (count > 1) return error.DuplicateBuiltinDeclaration;
        if (count == 1) {
            repaired = try std.mem.replaceOwned(
                u8,
                allocator,
                repaired,
                builtin.declaration,
                builtin.body,
            );
        }
        assert(std.mem.count(u8, repaired, builtin.declaration) == 0);
    }
    return repaired;
}

/// SEM_FAILED is all address bits set; compare addresses, not C pointers.
fn fix_semaphore_sentinels(
    allocator: Allocator,
    input: []const u8,
    source_path: []const u8,
) ![]const u8 {
    var repaired = input;
    const expected: usize = @intFromBool(std.mem.eql(u8, source_path, "src/cobra_heap.c"));
    for ([_][]const u8{ "sem", "psem" }) |name| {
        const comparison = try std.fmt.allocPrint(
            allocator,
            "({s} == @as([*c]sem_t, @ptrFromInt(@as(usize, @intCast(-@as(c_int, 1))))))",
            .{name},
        );
        if (std.mem.count(u8, repaired, comparison) != expected)
            return error.DarwinSemaphoreSentinelChanged;
        const replacement = try std.fmt.allocPrint(
            allocator,
            "(@intFromPtr({s}) == ~@as(usize, 0))",
            .{name},
        );
        repaired = try std.mem.replaceOwned(u8, allocator, repaired, comparison, replacement);
        assert(std.mem.count(u8, repaired, comparison) == 0);
    }
    assert(expected <= 1);
    return repaired;
}

// Inline implementations replacing the translated object-size marker. Long
// emitted lines are split with `++`; the generated bytes are unchanged.
const object_size =
    \\extern fn @"llvm.objectsize.i64.p0"(?*const anyopaque, bool, bool, bool)
++ " callconv(.auto) usize;\n" ++
    \\inline fn __zibra_object_size(pointer: anytype, comptime mode: c_int) c_ulong {
    \\    if (@TypeOf(pointer) == @TypeOf(null))
++ " return if ((mode & 2) != 0) 0 else ~@as(c_ulong, 0);\n" ++
    \\    if ((mode & 1) != 0) {
    \\        const info = @typeInfo(@TypeOf(pointer));
    \\        if (info == .pointer and info.pointer.size == .one)
++ " return @sizeOf(info.pointer.child);\n" ++
    \\    }
    \\    return @"llvm.objectsize.i64.p0"(@ptrCast(pointer), (mode & 2) != 0, true, false);
    \\}
    \\inline fn __zibra_object_size_offset(
++ "pointer: anytype, comptime offset: usize, comptime mode: c_int) c_ulong {\n" ++
    \\    const info = @typeInfo(@TypeOf(pointer)).pointer;
    \\    const child = @typeInfo(info.child);
    \\    const stride = if (info.size == .one and child == .array)
++ " @sizeOf(child.array.child) else @sizeOf(info.child);\n" ++
    \\    const bytes = offset * stride;
    \\    if ((mode & 1) != 0 and info.size == .one and child == .array)
++ " return @sizeOf(info.child) -| bytes;\n" ++
    \\    return @"llvm.objectsize.i64.p0"(
++ "@as([*]const u8, @ptrCast(pointer)) + bytes, (mode & 2) != 0, true, false);\n" ++
    \\}
    \\inline fn __zibra_object_size_index(container: anytype,
++ " comptime __zibra_element_index: usize, comptime mode: c_int) c_ulong {\n" ++
    \\    const child = @typeInfo(@typeInfo(@TypeOf(container)).pointer.child);
    \\    if (child == .pointer)
++ " return __zibra_object_size_offset(container.*, __zibra_element_index, mode);\n" ++
    \\    return __zibra_object_size_offset(container, __zibra_element_index, mode);
    \\}
;

const ObjectSizeEdit = struct { start: usize, end: usize, text: []const u8 };

/// Rewrite object-size calls so the inline helpers observe the C operand type.
fn preserve_object_types(allocator: Allocator, input: [:0]const u8) ![]const u8 {
    var tree = try Ast.parse(allocator, input, .{});
    defer tree.deinit(allocator);
    if (tree.errors.len != 0) return error.InvalidObjectSizeZig;
    var edits: std.ArrayList(ObjectSizeEdit) = .empty;
    for (0..tree.nodes.len) |index| {
        var buffer: [1]Ast.Node.Index = undefined;
        const call_node: Ast.Node.Index = @fromBackingInt(@intCast(index));
        const call = tree.fullCall(&buffer, call_node) orelse continue;
        if (!std.mem.eql(u8, tree.getNodeSource(call.ast.fn_expr), "__zibra_object_size")) continue;
        if (call.ast.params.len != 2) return error.InvalidObjectSizeCall;
        if (try object_size_edit(allocator, &tree, call_node, call)) |edit| {
            assert(edit.start < edit.end);
            try edits.append(allocator, edit);
        }
    }
    std.mem.sort(ObjectSizeEdit, edits.items, {}, struct {
        fn less_than(_: void, left: ObjectSizeEdit, right: ObjectSizeEdit) bool {
            return left.start < right.start;
        }
    }.less_than);
    var output: std.ArrayList(u8) = .empty;
    var cursor: usize = 0;
    for (edits.items) |edit| {
        if (edit.start < cursor) return error.OverlappingObjectSizeEdits;
        try output.appendSlice(allocator, input[cursor..edit.start]);
        try output.appendSlice(allocator, edit.text);
        cursor = edit.end;
    }
    assert(cursor <= input.len);
    try output.appendSlice(allocator, input[cursor..]);
    return output.items;
}

fn node_end(tree: *const Ast, node: Ast.Node.Index) usize {
    assert(tree.nodes.len > 0);
    assert(@backingInt(node) < tree.nodes.len);
    const last = tree.lastToken(node);
    return tree.tokens.items(.start)[last] + tree.tokenSlice(last).len;
}

fn node_start(tree: *const Ast, node: Ast.Node.Index) usize {
    assert(@backingInt(node) < tree.nodes.len);
    assert(tree.tokens.len > 0);
    return tree.tokens.items(.start)[tree.firstToken(node)];
}

/// Choose the edit for one `__zibra_object_size(argument, mode)` call: a
/// pointer offset or array element becomes an offset/index helper call, and
/// other casts are removed so the argument keeps its translated type.
fn object_size_edit(
    allocator: Allocator,
    tree: *const Ast,
    call_node: Ast.Node.Index,
    call: Ast.full.Call,
) !?ObjectSizeEdit {
    assert(@backingInt(call_node) < tree.nodes.len);
    assert(call.ast.params.len == 2);
    const argument = call.ast.params[0];
    const node = uncast(tree, argument);
    const tags = tree.nodes.items(.tag);
    const data = tree.nodes.items(.data)[@backingInt(node)];
    const tag = tags[@backingInt(node)];
    const mode = tree.getNodeSource(call.ast.params[1]);
    const replacement: ?[]const u8 = if (tag == .add)
        try std.fmt.allocPrint(allocator, "__zibra_object_size_offset({s}, {s}, {s})", .{
            tree.getNodeSource(uncast(tree, data.node_and_node[0])),
            tree.getNodeSource(data.node_and_node[1]),
            mode,
        })
    else if (tag == .address_of and tags[@backingInt(data.node)] == .array_access) value: {
        const access = tree.nodes.items(.data)[@backingInt(data.node)].node_and_node;
        const format = "__zibra_object_size_index(&{s}, {s}, {s})";
        break :value try std.fmt.allocPrint(allocator, format, .{
            tree.getNodeSource(access[0]),
            tree.getNodeSource(access[1]),
            mode,
        });
    } else null;
    if (replacement) |text| {
        return .{
            .start = node_start(tree, call_node),
            .end = node_end(tree, call_node),
            .text = text,
        };
    }
    if (node == argument) return null;
    return .{
        .start = node_start(tree, argument),
        .end = node_end(tree, argument),
        .text = tree.getNodeSource(node),
    };
}

/// Strip `@ptrCast`, `@alignCast` and `@as` wrappers. The syntax tree is
/// acyclic, so the chain of operands is bounded by the node count.
fn uncast(tree: *const Ast, argument: Ast.Node.Index) Ast.Node.Index {
    assert(@backingInt(argument) < tree.nodes.len);
    var node = argument;
    for (0..tree.nodes.len) |_| {
        if (tree.nodes.items(.tag)[@backingInt(node)] != .builtin_call_two) break;
        const builtin = tree.tokenSlice(tree.nodes.items(.main_token)[@backingInt(node)]);
        const operands = tree.nodes.items(.data)[@backingInt(node)].opt_node_and_opt_node;
        if (std.mem.eql(u8, builtin, "@ptrCast") or std.mem.eql(u8, builtin, "@alignCast")) {
            node = operands[0].unwrap().?;
        } else if (std.mem.eql(u8, builtin, "@as")) {
            node = operands[1].unwrap().?;
        } else break;
    } else unreachable; // A longer operand chain would require a cycle.
    assert(@backingInt(node) < tree.nodes.len);
    return node;
}

const UnevaluatedCall = struct { end: usize, mode: []const u8 };

/// Return the call extent and mode of `__builtin_object_size(argument, mode)`
/// when the argument has side effects, which Clang never evaluates.
fn object_size_side_effects(
    input: []const u8,
    tokens: []const Token,
    start: usize,
) !?UnevaluatedCall {
    assert(start < tokens.len);
    if (start + 1 >= tokens.len or !std.mem.eql(u8, token_text(input, tokens[start + 1]), "("))
        return error.MalformedObjectSize;
    var depth: usize = 1;
    var comma: ?usize = null;
    var side_effects = false;
    var index = start + 2;
    while (index < tokens.len) : (index += 1) {
        const word = token_text(input, tokens[index]);
        if (std.mem.eql(u8, word, "(")) {
            if (comma == null and index > start + 2) {
                if (is_effectful_callee(token_text(input, tokens[index - 1]))) side_effects = true;
            }
            depth += 1;
        } else if (std.mem.eql(u8, word, ")")) {
            assert(depth > 0);
            depth -= 1;
            if (depth == 0) {
                const separator = comma orelse return error.MalformedObjectSize;
                assert(separator < index);
                if (!side_effects) return null;
                return .{
                    .end = tokens[index].end,
                    .mode = input[tokens[separator].end..tokens[index].start],
                };
            }
        } else if (std.mem.eql(u8, word, ",") and depth == 1) {
            if (comma != null) return error.MalformedObjectSize;
            comma = index;
        } else if (comma == null and index + 1 < tokens.len) {
            if (is_effectful_operator(input, tokens, index)) side_effects = true;
        }
    }
    return error.MalformedObjectSize;
}

/// A called identifier other than an unevaluated type operator.
fn is_effectful_callee(prior: []const u8) bool {
    assert(prior.len <= 64 * 1024 * 1024);
    assert(prior.len != 0);
    return (std.ascii.isAlphabetic(prior[0]) or prior[0] == '_') and
        !std.mem.eql(u8, prior, "sizeof") and !std.mem.eql(u8, prior, "_Alignof") and
        !std.mem.eql(u8, prior, "__typeof__");
}

/// `++`, `--`, or a plain assignment `=` (not `==`, `!=`, `<=`, `>=`).
fn is_effectful_operator(input: []const u8, tokens: []const Token, index: usize) bool {
    assert(index > 0);
    assert(index + 1 < tokens.len);
    const word = token_text(input, tokens[index]);
    const next = token_text(input, tokens[index + 1]);
    const prior = token_text(input, tokens[index - 1]);
    if ((std.mem.eql(u8, word, "+") or std.mem.eql(u8, word, "-")) and std.mem.eql(u8, word, next))
        return true;
    return std.mem.eql(u8, word, "=") and !std.mem.eql(u8, next, "=") and
        !std.mem.eql(u8, prior, "=") and !std.mem.eql(u8, prior, "!") and
        !std.mem.eql(u8, prior, "<") and !std.mem.eql(u8, prior, ">");
}

test "fortified operation preparation retains runtime checks and ignores strings" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const output = try prepare(arena.allocator(), "void f() { __builtin___strcpy_chk(a, b, " ++
        "__builtin_object_size(a, 1)); puts(\"__builtin___strcpy_chk\"); }");
    const checked_call = "__strcpy_chk(a, b, __zibra_object_size(a, 1))";
    try std.testing.expect(std.mem.find(u8, output, checked_call) != null);
    try std.testing.expect(std.mem.find(u8, output, "puts(\"__builtin___strcpy_chk\")") != null);
    const declarations = std.mem.count(u8, output, "extern char *__strcpy_chk");
    try std.testing.expectEqual(@as(usize, 1), declarations);
}

test "Darwin assembly labels preserve exact suffixes and require matching externs" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const allocator = arena.allocator();
    const c = "int plain(void) __asm(\"_\" \"plain\"); " ++
        "int renamed(int) __attribute__((weak)) __asm(\"_renamed\" \"$DARWIN_EXTSN\");";
    const translated = "pub extern fn plain() c_int;\npub extern fn renamed(c_int) c_int;\n";
    const result = try restore_aliases(allocator, c, translated);
    try std.testing.expectEqual(@as(usize, 2), result.declarations);
    try std.testing.expectEqual(@as(usize, 1), result.renamed);
    const extern_renamed = "pub extern fn @\"renamed$DARWIN_EXTSN\"(c_int) c_int;";
    try std.testing.expect(std.mem.find(u8, result.output, extern_renamed) != null);
    const alias_renamed = "pub const renamed = @\"renamed$DARWIN_EXTSN\";";
    try std.testing.expect(std.mem.find(u8, result.output, alias_renamed) != null);
    try std.testing.expectError(
        error.UnmatchedDarwinAsmDeclaration,
        restore_aliases(allocator, c, "pub extern fn plain() c_int;\n"),
    );
}

test "Darwin semaphore failure comparison uses exact address bits and checked occurrence counts" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const allocator = arena.allocator();
    const input = "const a = (sem == @as([*c]sem_t, " ++
        "@ptrFromInt(@as(usize, @intCast(-@as(c_int, 1))))));\n" ++
        "const b = (psem == @as([*c]sem_t, " ++
        "@ptrFromInt(@as(usize, @intCast(-@as(c_int, 1))))));";
    const output = try fix(allocator, input, "src/cobra_heap.c");
    const sem = "(@intFromPtr(sem) == ~@as(usize, 0))";
    const psem = "(@intFromPtr(psem) == ~@as(usize, 0))";
    try std.testing.expect(std.mem.find(u8, output, sem) != null);
    try std.testing.expect(std.mem.find(u8, output, psem) != null);
    const changed = error.DarwinSemaphoreSentinelChanged;
    try std.testing.expectError(changed, fix(allocator, input, "other.c"));
    try std.testing.expectError(changed, fix(allocator, "", "src/cobra_heap.c"));
    const doubled = try std.mem.concat(allocator, u8, &.{ input, input });
    try std.testing.expectError(changed, fix(allocator, doubled, "src/cobra_heap.c"));
}
