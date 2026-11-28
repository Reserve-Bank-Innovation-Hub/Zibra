// SPDX-License-Identifier: Apache-2.0

//! Zibra extensions to the translated Cobra engine.
//!
//! The repairs in fix.zig restore pinned native behavior. These passes instead
//! add behavior that Cobra does not have. Each extension is off by default and
//! is enabled only by a command written in a rule script, so a script without
//! that command runs exactly as under the pinned Cobra. Every insertion point
//! must occur the stated number of times in its unit, and no extension may be
//! present before the pass runs.
//!
//! `ticks on|off`: with `ticks on`, a tick that does not open a one-character
//! literal (`'x'`, `'\n'`, or one UTF-8 code point between ticks) is an `oper`
//! token of its own instead of the start of a character literal. Rust lifetimes
//! and labels (`'a`, `'outer:`) and Ada attributes (`X'Length`) then lex as a tick
//! followed by a name, and Ada's tick character literal (three ticks), which
//! Cobra's own reading splits, is one token. cobra_lex holds the flag and the
//! lexing; cobra_lib reads the command, handled before Cobra's other commands but
//! not inside inline programs or `def` bodies; cobra_prep re-reads the input.
//! Scripts run after the input is read, so the command re-reads every input file
//! and repeats the processing of a first read (comment streams, Python and HTML
//! handling); later `append` commands use the setting directly. Put it before
//! other commands: marks, sets and function lists refer to the replaced tokens.
//!
//! regenerate.zig and replay.zig apply `extend` as the last stage of
//! `finish_unit`. `extend FILE...` (Zig 0.17.1) applies it in place to already
//! generated units of the named upstream paths: `extend src/cobra_lex.c
//! reference/generated/src/cobra_lex.zig ...`.
const std = @import("std");
const assert = std.debug.assert;

/// Present in a unit exactly when an extension has been applied to it.
const marker = "// Zibra extension (Apache-2.0)";

const lexer_path = "src/cobra_lex.c";
const commands_path = "src/cobra_lib.c";
const relex_path = "src/cobra_prep.c";

const stream_declarations =
    "pub var cmnt_head: [*c]Prim = null;\n" ++
    "pub var cmnt_tail: [*c]Prim = null;\n" ++
    "pub var s_prim: [*c]Prim = null;\n";
const handle_python_head = "pub fn handle_python() callconv(.c) void {\n";

const char_or_str_head =
    "pub fn char_or_str(arg_which: c_int, arg_cid: c_int) callconv(.c) void {\n";
const char_or_str_hook =
    "    if (zibra_lone_tick(arg_which, arg_cid)) return;\n";

/// The four token-type selections after `char_or_str` in the lexer loop.
const quote_type_count = 4;
const quote_type_prefix = "show2(if (";
const quote_type_middle =
    " == @as(c_int, '\"')) @as([*c]u8, @constCast(\"str\")) else " ++
    "@as([*c]u8, @constCast(\"chr\")), @ptrCast(@alignCast(&pre[@bitCast(@as(isize, @intCast(";
const quote_type_expression =
    "@as([*c]u8, @constCast(\"str\")) else @as([*c]u8, @constCast(\"chr\"))";

const pre_scan_head = "pub fn pre_scan(arg_bc: [*c]u8) callconv(.c) c_int {\n";
const pre_scan_hook =
    "    if (prog_fd == null and zibra_ticks_command(arg_bc) != 0) return 1;\n";
const prog_fd_declaration = "pub var prog_fd: [*c]FILE = null;\n";
const terse_help =
    "_ = printf(\"  %8s  %c %s\\n\", @as([*c]u8, @constCast(\"terse\")), @as(c_int, ' '), " ++
    "@as([*c]u8, @constCast(\"on|off    enable/disable display of details with d/l/p\")));\n";
const ticks_help =
    "_ = printf(\"  %8s  %c %s\\n\", @as([*c]u8, @constCast(\"ticks\")), @as(c_int, ' '), " ++
    "@as([*c]u8, @constCast(\"on|off    lone ticks as tokens (Zibra extension)\")));\n";

const lexer_code =
    \\
    \\// Zibra extension (Apache-2.0), added by tools/extend.zig; not part of Cobra.
    \\// `ticks on` in a rule script sets this flag; it is 0 unless a script sets it.
    \\pub export var zibra_lex_ticks: c_int = 0;
    \\
    \\/// With `ticks on`, a tick that does not open a one-character literal is a
    \\/// token of its own. Returns true after leaving the token in lex_yytext.
    \\fn zibra_lone_tick(which: c_int, cid: c_int) bool {
    \\    if (zibra_lex_ticks == 0 or which != '\'') return false;
    \\    const lexer = &pre[@as(usize, @intCast(cid))];
    \\    // At most five characters are read ahead and pushed back, and the pushback
    \\    // stack holds seven. A deeper stack keeps Cobra's literal reading.
    \\    if (lexer.lex_pcnt > 2) return false;
    \\    var ahead: [5]c_int = undefined;
    \\    var taken: usize = 0;
    \\    const kind = zibra_tick_kind(cid, &ahead, &taken);
    \\    @import("std").debug.assert(taken <= ahead.len);
    \\    if (kind == .quoted_tick) {
    \\        // Ada's tick character: Cobra's literal reading stops at the second
    \\        // tick, so the extension keeps all three as one literal.
    \\        @import("std").debug.assert(taken == 2);
    \\        lexer.lex_yytext[0] = '\'';
    \\        lexer.lex_yytext[1] = '\'';
    \\        lexer.lex_yytext[2] = '\'';
    \\        lexer.lex_yytext[3] = 0;
    \\        return true;
    \\    }
    \\    var index = taken;
    \\    while (index > 0) {
    \\        index -= 1;
    \\        pushback(ahead[index], cid);
    \\    }
    \\    if (kind == .literal) return false;
    \\    lexer.lex_yytext[0] = '\'';
    \\    lexer.lex_yytext[1] = 0;
    \\    return true;
    \\}
    \\
    \\const ZibraTick = enum { lone, literal, quoted_tick };
    \\
    \\/// Reads what follows a tick into `ahead`: a literal is an escape, or one
    \\/// UTF-8 code point and a closing tick. End of input is not stored.
    \\fn zibra_tick_kind(cid: c_int, ahead: *[5]c_int, taken: *usize) ZibraTick {
    \\    const first = zibra_tick_next(cid, ahead, taken) orelse return .lone;
    \\    if (first == '\\') return .literal;
    \\    const lead: u8 = @truncate(@as(c_uint, @bitCast(first)));
    \\    var width: usize = 1;
    \\    if (lead >= 0xc0) width = 2;
    \\    if (lead >= 0xe0) width = 3;
    \\    if (lead >= 0xf0) width = 4;
    \\    for (1..width) |_| {
    \\        const next = zibra_tick_next(cid, ahead, taken) orelse return .lone;
    \\        const byte: u8 = @truncate(@as(c_uint, @bitCast(next)));
    \\        if (byte & 0xc0 != 0x80) return .lone;
    \\    }
    \\    const closer = zibra_tick_next(cid, ahead, taken) orelse return .lone;
    \\    if (closer != '\'') return .lone;
    \\    return if (first == '\'') .quoted_tick else .literal;
    \\}
    \\
    \\/// One character for the tick lookahead; null at end of input or a newline.
    \\fn zibra_tick_next(cid: c_int, ahead: *[5]c_int, taken: *usize) ?c_int {
    \\    @import("std").debug.assert(taken.* < ahead.len);
    \\    const n = nextchar(cid);
    \\    if (n == -1) return null;
    \\    ahead[taken.*] = n;
    \\    taken.* += 1;
    \\    if (n == '\n') return null;
    \\    return n;
    \\}
    \\
    \\/// Token type after `char_or_str`: a lone tick is an operator.
    \\fn zibra_quote_type(n: c_int, cid: c_int) [*c]u8 {
    \\    if (n == '"') return @as([*c]u8, @constCast("str"));
    \\    const text = &pre[@as(usize, @intCast(cid))].lex_yytext;
    \\    if (zibra_lex_ticks != 0 and text[0] == '\'' and text[1] == 0)
    \\        return @as([*c]u8, @constCast("oper"));
    \\    return @as([*c]u8, @constCast("chr"));
    \\}
    \\
;

/// The `ticks` command block; `tools/patch_library.zig` removes it from the copy.
pub const commands_code =
    \\
    \\// Zibra extension (Apache-2.0), added by tools/extend.zig; not part of Cobra.
    \\extern var zibra_lex_ticks: c_int;
    \\extern fn zibra_relex_input() void;
    \\
    \\/// `ticks on|off`: returns 1 when the command is `ticks`, after applying it.
    \\fn zibra_ticks_command(bc: [*c]u8) c_int {
    \\    const zstd = @import("std");
    \\    const line = zstd.mem.sliceTo(bc, 0);
    \\    const name = "ticks";
    \\    if (!zstd.mem.startsWith(u8, line, name)) return 0;
    \\    const rest = line[name.len..];
    \\    if (rest.len > 0 and rest[0] != ' ' and rest[0] != '\t') return 0;
    \\    const flag = zstd.mem.trim(u8, rest, " \t");
    \\    const on = zstd.mem.eql(u8, flag, "on");
    \\    if (!on and !zstd.mem.eql(u8, flag, "off")) {
    \\        const problem: [*c]u8 = @constCast(if (flag.len > 0) "unrecognized" else "missing");
    \\        const length: c_int = @intCast(flag.len);
    \\        _ = printf("%s flag '%.*s' (expecting on or off)\n", problem, length, flag.ptr);
    \\        return 1;
    \\    }
    \\    const wanted: c_int = @intFromBool(on);
    \\    if (zibra_lex_ticks == wanted) return 1;
    \\    zibra_lex_ticks = wanted;
    \\    if (no_match == 0) {
    \\        const state: [*c]u8 = @constCast(if (wanted == 1) "on" else "off");
    \\        _ = printf("ticks: %s\n", state);
    \\    }
    \\    zibra_relex();
    \\    return 1;
    \\}
    \\
    \\/// Re-reads the input with the changed lexer setting. Like `cpp on|off`, it
    \\/// reads on one core; cobra_prep repeats the processing of a first read.
    \\fn zibra_relex() void {
    \\    const cores = Ncore;
    \\    if (Ncore > 1) set_ncore(1);
    \\    zibra_relex_input();
    \\    if (cores != Ncore) set_ncore(cores);
    \\    cur = prim;
    \\    ctokens(1);
    \\}
    \\
;

/// The re-read block; `tools/patch_prep.zig` removes it from the copy.
pub const relex_code =
    \\
    \\// Zibra extension (Apache-2.0), added by tools/extend.zig; not part of Cobra.
    \\extern fn rescan() void;
    \\
    \\/// Re-reads every input file for a changed lexer setting (`ticks on|off`) and
    \\/// repeats the processing that follows the first read in `main`, so the
    \\/// source and comment streams are rebuilt exactly as for a first read.
    \\pub export fn zibra_relex_input() callconv(.c) void {
    \\    if (s_prim != null) {
    \\        _ = fprintf(stderr, "warning: switching back to source stream\n");
    \\        comments_or_source(0);
    \\    }
    \\    @import("std").debug.assert(s_prim == null);
    \\    cmnt_head = null;
    \\    cmnt_tail = null;
    \\    prim = null;
    \\    plst = null;
    \\    count = 0;
    \\    rescan();
    \\    post_process(1);
    \\    strip_comments_and_renumber(1);
    \\    if (html != 0) {
    \\        handle_html();
    \\    } else if (python != 0) {
    \\        handle_python();
    \\    }
    \\    if (pruneifzero != 0) prune_if_zero();
    \\}
    \\
;

pub fn main(init: std.process.Init) !void {
    const allocator = init.arena.allocator();
    const args = try init.minimal.args.toSlice(allocator);
    assert(args.len > 0);
    if (args.len < 3 or args.len % 2 == 0) return error.UsageExtendUpstreamPathGeneratedFile;
    var index: usize = 1;
    while (index < args.len) : (index += 2) {
        const input = try std.Io.Dir.cwd().readFileAlloc(
            init.io,
            args[index + 1],
            allocator,
            .limited(64 * 1024 * 1024),
        );
        const output = try extend(allocator, input, args[index]);
        assert(output.len >= input.len);
        try std.Io.Dir.cwd().writeFile(init.io, .{
            .sub_path = args[index + 1],
            .data = output,
        });
    }
}

/// Applies the extensions for upstream unit `path` (relative to reference/upstream/).
pub fn extend(allocator: std.mem.Allocator, input: []const u8, path: []const u8) ![]const u8 {
    assert(std.mem.endsWith(u8, path, ".c"));
    if (std.mem.find(u8, input, marker) != null) {
        std.debug.print("{s}: extension already present\n", .{path});
        return error.ExtensionAlreadyApplied;
    }
    const output = if (std.mem.eql(u8, path, lexer_path))
        try extend_lexer(allocator, input, path)
    else if (std.mem.eql(u8, path, commands_path))
        try extend_commands(allocator, input, path)
    else if (std.mem.eql(u8, path, relex_path))
        try extend_relex(allocator, input, path)
    else
        input;
    assert((output.len == input.len) == (output.ptr == input.ptr));
    return output;
}

fn extend_lexer(allocator: std.mem.Allocator, input: []const u8, path: []const u8) ![]const u8 {
    try count_exact(input, char_or_str_head, 1, path);
    try count_exact(input, quote_type_expression, quote_type_count, path);
    const hooked = try insert_after(allocator, input, char_or_str_head, char_or_str_hook);
    const typed = try rewrite_quote_types(allocator, hooked, path);
    const output = try std.mem.concat(allocator, u8, &.{ typed, lexer_code });
    assert(std.mem.count(u8, output, "zibra_quote_type(") == quote_type_count + 1);
    assert(std.mem.count(u8, output, char_or_str_hook) == 1);
    return output;
}

fn extend_commands(allocator: std.mem.Allocator, input: []const u8, path: []const u8) ![]const u8 {
    try count_exact(input, pre_scan_head, 1, path);
    try count_exact(input, prog_fd_declaration, 1, path);
    try count_exact(input, terse_help, 1, path);
    const hooked = try insert_after(allocator, input, pre_scan_head, pre_scan_hook);
    const helped = try insert_after(allocator, hooked, terse_help, ticks_help);
    const output = try std.mem.concat(allocator, u8, &.{ helped, commands_code });
    assert(std.mem.count(u8, output, pre_scan_hook) == 1);
    assert(std.mem.count(u8, output, ticks_help) == 1);
    return output;
}

fn extend_relex(allocator: std.mem.Allocator, input: []const u8, path: []const u8) ![]const u8 {
    assert(input.len <= 64 * 1024 * 1024);
    try count_exact(input, stream_declarations, 1, path);
    try count_exact(input, handle_python_head, 1, path);
    try count_exact(input, "fn rescan(", 0, path);
    const output = try std.mem.concat(allocator, u8, &.{ input, relex_code });
    assert(std.mem.endsWith(u8, output, relex_code));
    return output;
}

/// Replaces the token-type argument of each `show2` after `char_or_str` with
/// `zibra_quote_type(n, cid)`, reading both variable names from the call.
fn rewrite_quote_types(
    allocator: std.mem.Allocator,
    input: []const u8,
    path: []const u8,
) ![]const u8 {
    assert(input.len <= 64 * 1024 * 1024);
    var output: std.ArrayList(u8) = .empty;
    var rewritten: usize = 0;
    var position: usize = 0;
    // Each iteration consumes at least the prefix, so the loop ends.
    while (std.mem.findPos(u8, input, position, quote_type_prefix)) |start| {
        const name_start = start + quote_type_prefix.len;
        const character = identifier_at(input, name_start);
        const middle = name_start + character.len;
        if (character.len == 0 or !std.mem.startsWith(u8, input[middle..], quote_type_middle)) {
            try output.appendSlice(allocator, input[position .. start + quote_type_prefix.len]);
            position = start + quote_type_prefix.len;
            continue;
        }
        const lexer = identifier_at(input, middle + quote_type_middle.len);
        if (lexer.len == 0) return error.ExtensionPreconditionChanged;
        const expression_end = std.mem.findPos(u8, input, name_start, quote_type_expression).? +
            quote_type_expression.len;
        try output.appendSlice(allocator, input[position..start]);
        try output.appendSlice(allocator, try std.fmt.allocPrint(
            allocator,
            "show2(zibra_quote_type({s}, {s})",
            .{ character, lexer },
        ));
        position = expression_end;
        rewritten += 1;
    }
    try output.appendSlice(allocator, input[position..]);
    if (rewritten != quote_type_count) {
        std.debug.print("{s}: quote types: expected {d}, found {d}\n", .{
            path, quote_type_count, rewritten,
        });
        return error.ExtensionPreconditionChanged;
    }
    return output.items;
}

fn identifier_at(input: []const u8, start: usize) []const u8 {
    assert(start <= input.len);
    var end = start;
    while (end < input.len) : (end += 1) {
        if (!std.ascii.isAlphanumeric(input[end]) and input[end] != '_') break;
    }
    assert(end >= start);
    return input[start..end];
}

fn insert_after(
    allocator: std.mem.Allocator,
    input: []const u8,
    needle: []const u8,
    insertion: []const u8,
) ![]const u8 {
    assert(input.len <= 64 * 1024 * 1024);
    const found = std.mem.find(u8, input, needle) orelse
        return error.ExtensionPreconditionChanged;
    const at = found + needle.len;
    assert(at <= input.len);
    return std.mem.concat(allocator, u8, &.{ input[0..at], insertion, input[at..] });
}

fn count_exact(input: []const u8, needle: []const u8, expected: usize, path: []const u8) !void {
    assert(input.len <= 64 * 1024 * 1024);
    assert(needle.len > 0);
    const found = std.mem.count(u8, input, needle);
    if (found != expected) {
        std.debug.print("{s}: extension point {s}: expected {d}, found {d}\n", .{
            path, needle, expected, found,
        });
        return error.ExtensionPreconditionChanged;
    }
}

fn quote_site(character: []const u8, lexer: []const u8, buffer: []u8) ![]const u8 {
    assert(character.len <= 64 * 1024 * 1024);
    return std.fmt.bufPrint(buffer, "{s}{s}{s}{s}{s})))].lex_yytext)), {s});\n", .{
        quote_type_prefix, character, quote_type_middle, lexer, "", lexer,
    });
}

test "lexer extension hooks char_or_str and rewrites exactly four token types" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const allocator = arena.allocator();
    var buffer: [512]u8 = undefined;
    const site = try quote_site("__zibra_v1_n", "__zibra_v2_cid", &buffer);
    const parts = [_][]const u8{ char_or_str_head, "}\n", site, site, site, site };
    const unit = try std.mem.concat(allocator, u8, &parts);
    const output = try extend(allocator, unit, lexer_path);
    try std.testing.expectEqual(@as(usize, 4), std.mem.count(
        u8,
        output,
        "show2(zibra_quote_type(__zibra_v1_n, __zibra_v2_cid), @ptrCast(",
    ));
    try std.testing.expectEqual(@as(usize, 0), std.mem.count(u8, output, quote_type_expression));
    try std.testing.expectEqual(@as(usize, 1), std.mem.count(u8, output, char_or_str_hook));
    const again = extend(allocator, output, lexer_path);
    try std.testing.expectError(error.ExtensionAlreadyApplied, again);
    const short = try std.mem.concat(allocator, u8, &.{ char_or_str_head, site, site, site });
    const changed = extend(allocator, short, lexer_path);
    try std.testing.expectError(error.ExtensionPreconditionChanged, changed);
}

test "command extension hooks pre_scan outside inline programs and lists the command" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const allocator = arena.allocator();
    const unit = prog_fd_declaration ++ pre_scan_head ++ "    return 2;\n}\n" ++ terse_help;
    const output = try extend(allocator, unit, commands_path);
    try std.testing.expect(std.mem.find(u8, output, pre_scan_head ++ pre_scan_hook) != null);
    try std.testing.expect(std.mem.find(u8, output, terse_help ++ ticks_help) != null);
    try std.testing.expect(std.mem.endsWith(u8, output, commands_code));
    const missing = prog_fd_declaration ++ terse_help;
    const changed = extend(allocator, missing, commands_path);
    try std.testing.expectError(error.ExtensionPreconditionChanged, changed);
}

test "other units pass through unchanged" {
    const unit = "pub fn other() void {}\n";
    const output = try extend(std.testing.allocator, unit, "src/cobra_stub.c");
    try std.testing.expectEqual(unit.ptr, output.ptr);
}
