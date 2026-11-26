// SPDX-License-Identifier: Apache-2.0

//! Splits the translated Cobra lexer number routine before goto lowering.
//! Exact signatures, labels, and the following source span are count-checked so
//! a changed translator output fails instead of receiving a partial rewrite.
const std = @import("std");
const assert = std.debug.assert;

const number_signature =
    "pub fn number(arg_c: c_int, arg_cid: c_int) callconv(.c) [*c]u8 {";
const name_signature = "pub fn name(arg_c: c_int, arg_cid: c_int) callconv(.c) void {";

const Span = struct { first: usize, last: usize };

/// The behavior-preserving pre-lowering replacement for exactly one function.
const number_source =
    \\pub fn number(arg_c: c_int, arg_cid: c_int) callconv(.c) [*c]u8 {
    \\    var c = arg_c;
    \\    _ = &c;
    \\    var cid = arg_cid;
    \\    _ = &cid;
    \\    const static_local___func__ = struct {
    \\        const __func__: [6:0]u8 = "number".*;
    \\    };
    \\    _ = &static_local___func__;
    \\    var n: c_int = undefined;
    \\    _ = &n;
    \\    var m: c_int = 0;
    \\    _ = &m;
    \\    var s: [*c]u8 = if (c == @as(c_int, '.'))
    \\        @constCast("const_flt")
    \\    else
    \\        @constCast("const_int");
    \\    _ = &s;
    \\    _ = ((cid >= @as(c_int, 0)) and (cid < Ncore)) or ((blk: {
    \\        __assert_fail("cid >= 0 && cid < Ncore", "reference/upstream/src/cobra_lex.c", 558,
    \\            @ptrCast(@alignCast(&static_local___func__.__func__)));
    \\        break :blk 0;
    \\    }) != 0);
    \\    _ = strcpy(
    \\        @ptrCast(@alignCast(&pre[@bitCast(@as(isize, @intCast(cid)))].lex_yytext)),
    \\        "",
    \\    );
    \\    if (c == @as(c_int, '.')) {
    \\        n = c;
    \\        number_decimal(&n, &m, &s, cid, true);
    \\    } else {
    \\        m = append_char(c, 0, cid);
    \\        if (c == @as(c_int, '0')) {
    \\            n = nextchar(cid);
    \\            if (n == @as(c_int, '.')) {
    \\                number_decimal(&n, &m, &s, cid, true);
    \\            } else {
    \\                number_based(&n, &m, &s, cid);
    \\            }
    \\        } else {
    \\            number_decimal(&n, &m, &s, cid, false);
    \\        }
    \\    }
    \\    _ = (m < @as(c_int, 2048)) or ((blk: {
    \\        __assert_fail("m < MAXYYTEXT", "reference/upstream/src/cobra_lex.c", 650,
    \\            @ptrCast(@alignCast(&static_local___func__.__func__)));
    \\        break :blk 0;
    \\    }) != 0);
    \\    pre[@bitCast(@as(isize, @intCast(cid)))].lex_yytext[
    \\        @bitCast(@as(isize, @intCast(m)))
    \\    ] = '\x00';
    \\    return s;
    \\}
    \\fn number_based(arg_n: *c_int, arg_m: *c_int, arg_s: *[*c]u8, cid: c_int) void {
    \\    const n = arg_n;
    \\    const m = arg_m;
    \\    const s = arg_s;
    \\    if ((cplusplus != 0) and
    \\        ((n.* == @as(c_int, 'b')) or (n.* == @as(c_int, 'B'))))
    \\    {
    \\        m.* = append_char(n.*, m.*, cid);
    \\        n.* = nextchar(cid);
    \\        while (((n.* == @as(c_int, '0')) or (n.* == @as(c_int, '1'))) or
    \\            (n.* == @as(c_int, '\'')))
    \\        {
    \\            m.* = append_char(n.*, m.*, cid);
    \\            n.* = nextchar(cid);
    \\        }
    \\        s.* = @constCast("const_bin");
    \\    } else if ((n.* == @as(c_int, 'x')) or (n.* == @as(c_int, 'X'))) {
    \\        m.* = append_char(n.*, m.*, cid);
    \\        n.* = nextchar(cid);
    \\        while (((((n.* >= @as(c_int, '0')) and (n.* <= @as(c_int, '9'))) or
    \\            ((n.* >= @as(c_int, 'a')) and (n.* <= @as(c_int, 'f')))) or
    \\            ((n.* >= @as(c_int, 'A')) and (n.* <= @as(c_int, 'F')))) or
    \\            ((cplusplus != 0) and (n.* == @as(c_int, '\''))))
    \\        {
    \\            m.* = append_char(n.*, m.*, cid);
    \\            n.* = nextchar(cid);
    \\        }
    \\        s.* = @constCast("const_hex");
    \\    } else {
    \\        while (((n.* >= @as(c_int, '0')) and (n.* <= @as(c_int, '7'))) or
    \\            ((cplusplus != 0) and (n.* == @as(c_int, '\''))))
    \\        {
    \\            m.* = append_char(n.*, m.*, cid);
    \\            n.* = nextchar(cid);
    \\        }
    \\        s.* = if (m.* == @as(c_int, 1))
    \\            @constCast("const_int")
    \\        else
    \\            @constCast("const_oct");
    \\    }
    \\    number_suffix(n, m, s, cid, false);
    \\    pushback(n.*, cid);
    \\}
    \\fn number_decimal(
    \\    arg_n: *c_int,
    \\    arg_m: *c_int,
    \\    arg_s: *[*c]u8,
    \\    cid: c_int,
    \\    enter_f: bool,
    \\) void {
    \\    const n = arg_n;
    \\    const m = arg_m;
    \\    const s = arg_s;
    \\    if (enter_f) {
    \\        m.* = append_char(n.*, m.*, cid);
    \\        s.* = @constCast("const_flt");
    \\    }
    \\    while (true) {
    \\        n.* = nextchar(cid);
    \\        if (n.* == -@as(c_int, 1)) break;
    \\        if ((if (false)
    \\            isdigit(@as(uchar, @bitCast(@as(i8, @truncate(n.*)))))
    \\        else
    \\            @intFromBool((@as(c_uint,
    \\                @as(uchar, @bitCast(@as(i8, @truncate(n.*))))) -%
    \\                @as(c_uint, '0')) < @as(c_uint, 10))) != 0)
    \\        {
    \\            m.* = append_char(n.*, m.*, cid);
    \\            continue;
    \\        }
    \\        if ((cplusplus != 0) and (n.* == @as(c_int, '\''))) {
    \\            m.* = append_char(n.*, m.*, cid);
    \\            continue;
    \\        }
    \\        if (n.* == @as(c_int, '.')) {
    \\            m.* = append_char(n.*, m.*, cid);
    \\            s.* = @constCast("const_flt");
    \\            continue;
    \\        }
    \\        if ((n.* == @as(c_int, 'e')) or (n.* == @as(c_int, 'E'))) {
    \\            m.* = append_char(n.*, m.*, cid);
    \\            s.* = @constCast("const_flt");
    \\            n.* = nextchar(cid);
    \\            if ((n.* == @as(c_int, '-')) or (n.* == @as(c_int, '+'))) {
    \\                m.* = append_char(n.*, m.*, cid);
    \\            } else {
    \\                pushback(n.*, cid);
    \\            }
    \\            continue;
    \\        }
    \\        number_suffix(n, m, s, cid, true);
    \\        pushback(n.*, cid);
    \\        break;
    \\    }
    \\}
    \\fn number_suffix(
    \\    n: *c_int,
    \\    m: *c_int,
    \\    s: *const [*c]u8,
    \\    cid: c_int,
    \\    allow_float_suffix: bool,
    \\) void {
    \\    while (((((n.* == @as(c_int, 'l')) or (n.* == @as(c_int, 'L'))) or
    \\        (n.* == @as(c_int, 'u'))) or (n.* == @as(c_int, 'U'))) or
    \\        (((n.* == @as(c_int, 'f')) or (n.* == @as(c_int, 'F'))) and
    \\        allow_float_suffix and (strcmp(s.*, "const_flt") == @as(c_int, 0))))
    \\    {
    \\        m.* = append_char(n.*, m.*, cid);
    \\        n.* = nextchar(cid);
    \\    }
    \\}
    \\
;

/// Locates the unique unlowered number function and its exact following span.
fn source_span(input: []const u8) !Span {
    assert(input.len <= 64 * 1024 * 1024);
    assert(input.len > 0);
    if (std.mem.count(u8, input, number_signature) != 1) {
        return error.LexerNumberSignatureChanged;
    }
    if (std.mem.count(u8, input, name_signature) != 1) {
        return error.LexerNameSignatureChanged;
    }
    const first = std.mem.find(u8, input, number_signature).?;
    const last = std.mem.find(u8, input, name_signature).?;
    if (first >= last) return error.LexerNumberSourceOrderChanged;
    const original = input[first..last];
    if (std.mem.count(u8, original, "__zibra_goto(\"F\")") != 2 or
        std.mem.count(u8, original, "__zibra_label(\"F\")") != 1)
    {
        return error.LexerNumberSourceChanged;
    }
    assert(last > first);
    return .{ .first = first, .last = last };
}

/// Replaces only src/cobra_lex.c's number span, before `lower` consumes gotos.
pub fn repair(allocator: std.mem.Allocator, input: []const u8, path: []const u8) ![]const u8 {
    assert(input.len <= 64 * 1024 * 1024);
    assert(std.mem.endsWith(u8, path, ".c"));
    if (!std.mem.eql(u8, path, "src/cobra_lex.c")) return input;
    const span = try source_span(input);
    const original_len = span.last - span.first;
    const output = try std.mem.concat(allocator, u8, &.{
        input[0..span.first], number_source, input[span.last..],
    });
    assert(output.len == input.len - original_len + number_source.len);
    return output;
}

test "number repair preserves surrounding source and inserts three helpers" {
    const allocator = std.testing.allocator;
    const input = "prefix\n" ++ number_signature ++
        "\n__zibra_goto(\"F\");\n__zibra_goto(\"F\");\n__zibra_label(\"F\");\n}\n" ++
        name_signature ++ "\nname_body;\n}\nsuffix\n";
    const output = try repair(allocator, input, "src/cobra_lex.c");
    defer allocator.free(output);
    try std.testing.expect(std.mem.startsWith(u8, output, "prefix\n"));
    try std.testing.expect(std.mem.endsWith(u8, output, name_signature ++
        "\nname_body;\n}\nsuffix\n"));
    try std.testing.expectEqual(@as(usize, 1), std.mem.count(u8, output, "fn number_based("));
    try std.testing.expectEqual(@as(usize, 1), std.mem.count(u8, output, "fn number_decimal("));
    try std.testing.expectEqual(@as(usize, 1), std.mem.count(u8, output, "fn number_suffix("));
    try std.testing.expectEqual(@as(usize, 0), std.mem.count(u8, output, "__zibra_goto"));
}

test "number repair rejects changed spans and leaves other units untouched" {
    const allocator = std.testing.allocator;
    const unrelated = "pub fn number(arg_c: c_int, arg_cid: c_int) callconv(.c) [*c]u8 {}";
    const output = try repair(allocator, unrelated, "src/other.c");
    try std.testing.expectEqualStrings(unrelated, output);
    try std.testing.expectError(
        error.LexerNameSignatureChanged,
        repair(allocator, unrelated, "src/cobra_lex.c"),
    );
    const no_labels = number_signature ++ "\n}\n" ++ name_signature ++ "\n}\n";
    try std.testing.expectError(
        error.LexerNumberSourceChanged,
        repair(allocator, no_labels, "src/cobra_lex.c"),
    );
}
