// SPDX-License-Identifier: Apache-2.0

//! Copy the generated `cobra_prog.zig` and hand its parser half to `zibra_parse`.
//!
//! The reference tree is the replay oracle and must stay byte-identical, so
//! this tool writes a patched copy under `intermediate/generated/src_prog/`.
//! It has a directory of its own because Zig refuses to compile one file into
//! two modules, and `cobra_lib.zig` already owns `c_builtins.zig` from
//! `intermediate/generated/src/`. Exactly two mechanical changes are made, and
//! each one is checked by count:
//!
//! 1. The file-scope statics the parser and the evaluator share become
//!    `extern` declarations. The hand-written parser module (`zibra_parse`,
//!    `src/parse/context.zig`) is their single definition, so the tree the
//!    parser builds and the tables it fills are the ones `exec_prog`,
//!    `eval_prog`, `slice_set` and `rm_var` read.
//! 2. `xxparse` and the five parser-side globals stop being defined here; the
//!    hand-written parser exports them. `prep_prog` still calls `xxparse()`,
//!    which now resolves to the hand-written parse.
//!
//! 3. The trees/table actions the hand-written side now owns are replaced by
//!    `extern` declarations (`delegated` below). Their bodies are dropped with
//!    brace matching, so the translated half calls the hand-written
//!    implementation through the same symbol the C had; no copy of the body
//!    stays behind.
//!
//! 4. The evaluator functions the hand-written `zibra_eval_prog` module owns
//!    are replaced the same way (`eval_delegated`), and the evaluator's own
//!    file-scope statics become `extern` declarations (`eval_vars`) because
//!    that module now defines them.
//!
//! 5. The Bison skeleton that is left after `xxparse` moved out is deleted
//!    outright (`bison_functions`, `bison_tables`): nothing can reach it, and a
//!    translated copy would be dead weight in the rewrite. Every removal is
//!    marker-guarded and counted, so an unexpected shape fails the build.
//!
//! 6. The `<math.h>` scaffolding (the bit-cast and comparison helpers), the
//!    libc prelude wrappers, the `zb_*` container and the generator's
//!    `__zibra_*` tail helpers are deleted (`patch_shims.floating`). The
//!    evaluator and the parser are hand-written, so no body in the copy calls
//!    them; a surviving call fails the build instead of the link.
//!
//! `test-replay` still compares the untouched generator output. Re-run with
//! `zig run tools/patch_prog.zig` or through any build (`zibra` and the trace
//! target depend on this step).

const std = @import("std");
const assert = std.debug.assert;
const patch_shims = @import("patch_shims.zig");

const source_path = "reference/generated/src/cobra_prog.zig";
const destination_dir = "intermediate/generated/src_prog";
const destination_path = destination_dir ++ "/cobra_prog.zig";
const helpers = [_][]const u8{ "c_builtins.zig", "helpers.zig" };
const source_max = 8 * 1024 * 1024;

/// File-scope statics of `cobra_prog.y` that both halves read. The parser
/// module owns the only definition of each.
const shared_vars = [_][]const u8{
    "block",     "b_free",   "cstack",  "c_free",    "v_names",  "v_free",
    "functions", "none",     "p_tree",  "break_out", "break_nm", "in_fct_def",
    "my_tree",   "sep",      "lab_lst", "has_lock",  "nest",     "p_lnr",
    "p_seq",     "n_blocks", "a_cnt",   "v_cnt",     "t_stop",   "pfd",
};

/// Exported symbols the parser module defines. `xxparse` is an exported
/// function, the rest are exported globals.
const parser_exports = [_][]const u8{
    "Cdepth", "xxchar", "xxdebug", "xxlval", "xxnerrs",
};

/// Functions the hand-written parser module owns. Each has exactly one
/// definition in the C unit; the translated copy becomes an `extern`
/// declaration so every caller — `prep_prog`, `cpush`, `cpop`, the evaluator —
/// reaches the hand-written implementation and no second copy can drift.
const delegated = [_][]const u8{
    "hash2",      "new_lex",      "find_label",  "mk_var",
    "check_var",  "rm_var",       "ini_vars",    "ini_blocks",
    "mk_varpool", "fix_while",    "opt_fsm",     "mk_fsm",
    "find_fct",   "push_context", "pop_context", "bfree",
    "dup_tree",   "clr_marks",
};

/// Evaluator functions `src/eval_prog/` owns. Same replacement as `delegated`:
/// the hand-written module defines the symbol, the copy declares it `extern`.
/// A name is added here only once its hand-written body exists.
const eval_delegated = [_][]const u8{
    "eval_eq",       "what_type",        "set_string_type",   "str2val",
    "val2str",       "nr_marks_int",     "reset_int",         "doindent",
    "count_commas",  "bad_param_counts", "format_string",     "addargs",
    "ref_at_type",   "tok_prog2eval",    "convert_prog2eval", "strrstr",
    "do_common",     "do_strstr",        "do_strrstr",        "do_strcmp",
    "disambiguate",  "match_anywhere",   "match_at_start",    "substr",
    "prog_regstart", "prog_regmatch",    "split",             "gsub",
    "set_pre",       "re_matches",       "set_var",           "get_var",
    "new_scalar",    "new_global",       "handle_global",     "bad_ref",
    "handle_arg",    "save_int",         "restore_int",       "fcts_int",
    "cpush",         "cpop",             "unwind_stack",      "print_args",
    "print_format",  "plus",             "binexp",            "do_and",
    "do_or",         "do_incr_decr",     "do_assignment",     "get_field",
    "do_dot",        "convert2string",   "derive_string",     "convert_list2set",
    "do_sum",        "sum_var",          "get_cumulative",    "name_to_set",
    "dot_chain",     "eval_prog",        "exec_prog",         "streamable",
    "prep_prog",     "stop_threads",     "has_stop_cmd",      "has_stop",
    "hash2_cum",     "hash3",            "map_var",           "set_actuals",
    "tok2txt",       "draw_ast",         "draw_fsm",          "dump_graph",
    "slice_set",
};

/// Evaluator-only file-scope statics. `src/eval_prog/state.zig` defines them;
/// the copy declares them `extern` so the two halves read one set of tables.
const eval_vars = [_][]const u8{
    "re_lst", "re_free", "argfrst", "arglast", "argcnt",
    "r_str",  "r_free",  "ncommas",
};

/// Tables the evaluator module defines now. Their initialisers span lines, so
/// they cannot go through `externate`; each whole declaration is replaced by
/// the `extern` declaration given here.
const moved_tables = [_]struct { name: []const u8, decl: []const u8 }{
    .{ .name = "nr_tbl", .decl = "pub extern var nr_tbl: [10][*c]u8;" },
};

/// The Bison skeleton's unreachable helpers. `xxparse` is an `extern`
/// declaration now, so nothing in the unit can call these.
const bison_functions = [_][]const u8{
    "yysymbol_name",  "yy_symbol_value_print", "yy_symbol_print",
    "yy_stack_print", "yy_reduce_print",       "yydestruct",
};

/// The parser half's own actions, now that the hand-written parser owns them
/// (`src/parse/tree.zig`, `src/parse/lexer.zig`). Nothing in the tree calls
/// these names, and the Bison parser that used to is gone.
const parser_leftovers = [_][]const u8{
    "set_break",                   "add_return", "replace_break", "replace_continue",
    "mk_foreach_token_in_pattern", "mk_foreach", "mk_for",        "check_global",
    "mk_lab",                      "expect",     "fixstr",        "prog_lex",
    "string",                      "add_fct",    "xxerror",       "xxlex",
};

/// The Bison parse tables, one named row per table.
const bison_tables = [_][]const u8{
    "yytranslate", "yyrline", "yytname", "yypact", "yydefact", "yypgoto",
    "yydefgoto",   "yytable", "yycheck", "yystos", "yyr1",     "yyr2",
};

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const allocator = init.arena.allocator();
    assert(@intFromPtr(allocator.ptr) != 0);
    const source = try std.Io.Dir.cwd().readFileAlloc(
        io,
        source_path,
        allocator,
        .limited(source_max),
    );
    assert(source.len > 0);
    const patched = try patch(allocator, source);
    assert(patched.len <= source.len);
    try std.Io.Dir.cwd().createDirPath(io, destination_dir);
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = destination_path, .data = patched });
    for (helpers) |name| {
        const from = try std.fmt.allocPrint(allocator, "reference/generated/src/{s}", .{name});
        const to = try std.fmt.allocPrint(allocator, "{s}/{s}", .{ destination_dir, name });
        const bytes = try std.Io.Dir.cwd().readFileAlloc(
            io,
            from,
            allocator,
            .limited(source_max),
        );
        try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = to, .data = bytes });
    }
}

/// Returns the generated unit with the shared statics declared `extern` and
/// the parser-side definitions removed.
fn patch(allocator: std.mem.Allocator, source: []const u8) ![]const u8 {
    assert(source.len > 0);
    assert(source.len <= source_max);
    var output = try externate(allocator, source);
    output = try drop_xxparse(allocator, output);
    for (delegated) |name| output = try delegate(allocator, output, name);
    for (eval_delegated) |name| output = try delegate(allocator, output, name);
    for (bison_functions) |name| output = try remove_item(allocator, output, name, .function);
    for (bison_tables) |name| output = try remove_item(allocator, output, name, .constant);
    for (parser_leftovers) |name| output = try remove_item(allocator, output, name, .function);
    for (moved_tables) |table| {
        output = try replace_item(allocator, output, table.name, .variable, table.decl);
    }
    if (std.mem.find(u8, output, "pub export var Cdepth") != null) return error.ParserExportKept;
    if (std.mem.find(u8, output, "pub export var xxchar") != null) return error.ParserExportKept;
    if (std.mem.find(u8, output, "pub export fn xxparse") != null) return error.XxparseKept;
    output = try drop_shims(allocator, output);
    return output;
}

/// Deletes the math scaffolding, the libc prelude and the `zb_*` container.
fn drop_shims(allocator: std.mem.Allocator, source: []const u8) ![]const u8 {
    assert(source.len > 0);
    const shims = patch_shims.all;
    assert(shims.len <= patch_shims.shim_max);
    return patch_shims.drop(allocator, source, &shims);
}

/// Rewrites `pub var NAME: TYPE = INIT;` to `pub extern var NAME: TYPE;` for
/// every shared static and every evaluator static, and
/// `pub export var NAME: TYPE = INIT;` the same way for the five parser-side
/// globals. A missing or duplicated declaration fails the step rather than
/// producing a unit with a second copy of the state.
fn externate(allocator: std.mem.Allocator, source: []const u8) ![]const u8 {
    assert(source.len > 0);
    var out: std.ArrayList(u8) = .empty;
    errdefer out.deinit(allocator);
    try out.ensureTotalCapacity(allocator, source.len);
    var converted: usize = 0;
    var first = true;
    var lines = std.mem.splitScalar(u8, source, '\n');
    while (lines.next()) |line| {
        if (!first) try out.append(allocator, '\n');
        first = false;
        const matched = match_decl(line, "pub var ", &shared_vars) orelse
            match_decl(line, "pub var ", &eval_vars) orelse
            match_decl(line, "pub export var ", &parser_exports);
        if (matched) |decl| {
            try out.print(allocator, "pub extern var {s}: {s};", .{ decl.name, decl.typ });
            converted += 1;
        } else {
            try out.appendSlice(allocator, line);
        }
    }
    const expected = shared_vars.len + eval_vars.len + parser_exports.len;
    if (converted != expected) return error.SharedVarCountChanged;
    assert(converted == expected);
    return try out.toOwnedSlice(allocator);
}

const Declaration = struct { name: []const u8, typ: []const u8 };

/// Returns the name and type when `line` defines one of `names` after
/// `prefix`.
fn match_decl(line: []const u8, prefix: []const u8, names: []const []const u8) ?Declaration {
    assert(line.len <= source_max);
    assert(prefix.len > 0);
    if (!std.mem.startsWith(u8, line, prefix)) return null;
    const rest = line[prefix.len..];
    const colon = std.mem.findScalar(u8, rest, ':') orelse return null;
    const name = rest[0..colon];
    for (names) |candidate| {
        if (!std.mem.eql(u8, candidate, name)) continue;
        const body = std.mem.trimEnd(u8, rest[colon + 1 ..], ";");
        const eq = std.mem.find(u8, body, " = ") orelse return null;
        const typ = std.mem.trim(u8, body[0..eq], " ");
        assert(typ.len > 0);
        return .{ .name = name, .typ = typ };
    }
    return null;
}

/// Replaces the whole `xxparse` definition, body included, with an `extern`
/// declaration so `prep_prog` calls the hand-written parser.
fn drop_xxparse(allocator: std.mem.Allocator, source: []const u8) ![]const u8 {
    assert(source.len > 0);
    assert(std.mem.find(u8, source, "fn xxparse(") != null);
    const marker = "pub export fn xxparse(";
    if (std.mem.count(u8, source, marker) != 1) return error.XxparseMissing;
    const start = std.mem.find(u8, source, marker).?;
    const open = std.mem.findScalarPos(u8, source, start, '{') orelse return error.XxparseMalformed;
    var depth: usize = 0;
    var index = open;
    while (index < source.len) : (index += 1) {
        switch (source[index]) {
            '{' => depth += 1,
            '}' => {
                depth -= 1;
                if (depth == 0) break;
            },
            else => {},
        }
    }
    if (depth != 0) return error.XxparseMalformed;
    const end = index + 1;
    assert(end > open);
    const replacement = "pub extern fn xxparse() c_int;";
    const output = try std.mem.concat(allocator, u8, &.{
        source[0..start],
        replacement,
        source[end..],
    });
    assert(output.len < source.len);
    return output;
}

/// Replaces the definition of `name` with an `extern` declaration that keeps
/// the translated signature. The name must appear exactly once as a top-level
/// `fn`, otherwise the step fails instead of leaving a duplicate behind.
fn delegate(allocator: std.mem.Allocator, source: []const u8, name: []const u8) ![]const u8 {
    assert(name.len > 0);
    assert(name.len <= source_max);
    const plain = try std.fmt.allocPrint(allocator, "\npub fn {s}(", .{name});
    const exported = try std.fmt.allocPrint(allocator, "\npub export fn {s}(", .{name});
    const plain_hits = std.mem.count(u8, source, plain);
    const export_hits = std.mem.count(u8, source, exported);
    if (plain_hits + export_hits != 1) return error.DelegatedShapeChanged;
    const marker = if (export_hits == 1) exported else plain;
    const start = std.mem.find(u8, source, marker).? + 1;
    const open = std.mem.findScalarPos(u8, source, start, '{') orelse
        return error.DelegatedShapeChanged;
    const end = try closing_brace(source, open);
    assert(end > open);
    const prefix = if (export_hits == 1) "pub export fn " else "pub fn ";
    const signature = std.mem.trimEnd(u8, source[start..open], " ");
    if (!std.mem.startsWith(u8, signature, prefix)) return error.DelegatedShapeChanged;
    const extern_prefix = "pub extern fn ";
    const body = try std.fmt.allocPrint(allocator, "{s}{s};", .{
        extern_prefix, signature[prefix.len..],
    });
    const output = try std.mem.concat(allocator, u8, &.{
        source[0..start],
        body,
        source[end + 1 ..],
    });
    if (std.mem.find(u8, output, marker) != null) return error.DelegatedShapeChanged;
    return output;
}

/// What kind of top-level declaration `remove_item` and `replace_item` take.
const ItemKind = enum { function, constant, variable };

/// Rewrites the whole definition of `name` (a `pub var` with a multi-line
/// initialiser) into `declaration`. Same marker checks as `remove_item`.
fn replace_item(
    allocator: std.mem.Allocator,
    source: []const u8,
    name: []const u8,
    kind: ItemKind,
    declaration: []const u8,
) ![]const u8 {
    assert(name.len > 0);
    assert(declaration.len > 0);
    const marker = try item_marker(allocator, name, kind);
    if (std.mem.count(u8, source, marker) != 1) return error.UnreachableShapeChanged;
    const start = std.mem.find(u8, source, marker).? + 1;
    const open = std.mem.findScalarPos(u8, source, start, '{') orelse
        return error.UnreachableShapeChanged;
    var end = try closing_brace(source, open);
    if (end + 1 >= source.len or source[end + 1] != ';') return error.UnreachableShapeChanged;
    end += 1;
    const output = try std.mem.concat(allocator, u8, &.{
        source[0..start],
        declaration,
        source[end + 1 ..],
    });
    assert(std.mem.find(u8, output, marker) == null);
    return output;
}

/// The marker of a top-level declaration of `name`.
fn item_marker(allocator: std.mem.Allocator, name: []const u8, kind: ItemKind) ![]const u8 {
    assert(name.len > 0);
    return switch (kind) {
        .function => try std.fmt.allocPrint(allocator, "\npub fn {s}(", .{name}),
        .constant => try std.fmt.allocPrint(allocator, "\npub const {s}:", .{name}),
        .variable => try std.fmt.allocPrint(allocator, "\npub var {s}:", .{name}),
    };
}

/// Deletes the whole definition of `name` (a `pub fn` or a `pub const` with an
/// initialiser) from the generated unit. The Bison printers and tables are
/// removed this way: they are unreachable once `xxparse` is a declaration, and
/// the copy must not carry translated code that nothing can call. A marker
/// that appears zero or more than once fails the step.
fn remove_item(
    allocator: std.mem.Allocator,
    source: []const u8,
    name: []const u8,
    kind: ItemKind,
) ![]const u8 {
    assert(name.len > 0);
    assert(name.len < 64);
    const marker = try item_marker(allocator, name, kind);
    if (std.mem.count(u8, source, marker) != 1) return error.UnreachableShapeChanged;
    const start = std.mem.find(u8, source, marker).? + 1;
    const open = std.mem.findScalarPos(u8, source, start, '{') orelse
        return error.UnreachableShapeChanged;
    var end = try closing_brace(source, open);
    if (kind == .constant) {
        if (end + 1 >= source.len or source[end + 1] != ';') return error.UnreachableShapeChanged;
        end += 1;
    }
    const output = try std.mem.concat(allocator, u8, &.{ source[0..start], source[end + 1 ..] });
    assert(output.len < source.len);
    if (std.mem.find(u8, output, marker) != null) return error.UnreachableShapeChanged;
    return output;
}

/// Returns the index of the `}` that closes the `{` at `open`, skipping braces
/// inside string literals, character literals and `//` comments. The generated
/// unit contains all three (token spellings such as `"}"`).
fn closing_brace(source: []const u8, open: usize) !usize {
    assert(open < source.len);
    assert(source[open] == '{');
    var depth: usize = 0;
    var index = open;
    while (index < source.len) : (index += 1) {
        switch (source[index]) {
            '"' => index = try skip_quoted(source, index, '"'),
            '\'' => index = try skip_quoted(source, index, '\''),
            // `//` starts a comment and `\\` a multiline string; both run to
            // the end of their line.
            '/', '\\' => {
                if (index + 1 >= source.len) return error.UnreachableShapeChanged;
                const twin = source[index + 1] == source[index];
                if (twin) index = skip_line(source, index);
            },
            '{' => depth += 1,
            '}' => {
                depth -= 1;
                if (depth == 0) return index;
            },
            else => {},
        }
    }
    return error.UnreachableShapeChanged;
}

/// Skips a single-line Zig literal starting at `at` and returns the index of
/// its closing `quote`.
fn skip_quoted(source: []const u8, at: usize, quote: u8) !usize {
    assert(at < source.len);
    assert(source[at] == quote);
    var index = at + 1;
    while (index < source.len) : (index += 1) {
        if (source[index] == '\\') {
            index += 1;
            continue;
        }
        if (source[index] == quote) return index;
    }
    return error.UnreachableShapeChanged;
}

/// Skips the rest of the line starting at `at` and returns the index of its
/// newline.
fn skip_line(source: []const u8, at: usize) usize {
    assert(at + 1 < source.len);
    var index = at;
    while (index < source.len and source[index] != '\n') : (index += 1) {}
    return index;
}
