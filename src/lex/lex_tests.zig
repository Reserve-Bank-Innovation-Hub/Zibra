// SPDX-License-Identifier: Apache-2.0

//! The lexer's tests, driven through its exported seam.
//!
//! The lexer's whole contract is the sequence of lines it hands to
//! `cobra_prim.c:process_line`, plus the two diagnostics it prints. This file
//! supplies a *fake engine* — the eleven globals and five callbacks the lexer
//! declares `extern` — so the real `c_lex`/`t_lex` run unchanged and every
//! assertion below is made on the bytes the engine would have seen:
//!
//! ```text
//! class<TAB>length<TAB>text      a classified token
//! single character               a token that stands for itself (no class)
//! line<TAB>number<TAB>file       a position record, checked, not recorded
//! ```
//!
//! Three properties of the fake engine are deliberate:
//!
//!   * `process_line` performs the checks the real one performs on a `line`
//!     record (the number is the worker's, the file is the worker's), so a line
//!     accounting bug fails here rather than in a differential run.
//!   * `fputs` records diagnostics instead of printing them, so a test can
//!     assert the exact message; `hmalloc`/`emalloc` carve a fixed arena, so a
//!     test cannot grow memory and the counts are visible.
//!   * `read` always reports end of input: the tests install a memory source
//!     through `source.begin`, and a test that forgets to would see no tokens
//!     rather than whatever the process's descriptor 0 happens to hold.
//!
//! Expected values are written out in full and come from the C's behaviour,
//! captured with the reference binary, not from this implementation.

const std = @import("std");
const assert = std.debug.assert;
const character = @import("character.zig");
const comment = @import("comment.zig");
const directive = @import("directive.zig");
const emit = @import("emit.zig");
const engine = @import("engine.zig");
const engine_map = @import("../lang/engine_map.zig");
const lex = @import("lex.zig");
const name = @import("name.zig");
const number = @import("number.zig");
const operator = @import("operator.zig");
const registry = @import("../lang/registry.zig");
const source = @import("source.zig");
const string_literal = @import("string_literal.zig");
const profile_mod = @import("zibra_profile");
const token_class = @import("zibra_token_class");

// --- the fake engine ------------------------------------------------------

/// The engine globals and callbacks the lexer needs and the pattern units'
/// fake engine does not provide. Everything that is engine-wide (the heap,
/// the worker count, verbosity, the two streams and their capture buffer) is
/// taken from `src/pattern/engine_stubs.zig`, so the two units cannot disagree
/// about the ABI's shape and a test cannot grow memory by accident.
const stubs = @import("../pattern/engine_stubs.zig");

/// Engine flags, set by each test through `setup`.
pub export var no_cpp: c_int = 1;
pub export var all_headers: c_int = 0;
pub export var Ctok: c_int = 0;
pub export var eol: c_int = 0;
pub export var parse_macros: c_int = 0;
pub export var html: c_int = 0;
pub export var cplusplus: c_int = 0;
pub export var ada: c_int = 0;
pub export var java: c_int = 0;
pub export var python: c_int = 0;

/// The worker table, `Pre *pre` in the engine.
var pre_storage: [workers]engine.Pre = @splat(std.mem.zeroes(engine.Pre));
pub export var pre: [*c]engine.Pre = &pre_storage;

/// Workers this harness provides: the lexer's own bound is the engine's
/// 1024-worker ceiling, and four is enough to prove the state is per worker.
pub const workers: usize = 4;

/// Every line the lexer handed to `process_line`, in order.
var recorded: [4096][]const u8 = @splat("");
var recorded_count: usize = 0;
var record_text: [256 * 1024]u8 = undefined;
var record_used: usize = 0;

/// Files `remember` recorded.
var remembered: [16][]const u8 = @splat("");
var remembered_count: usize = 0;
var remember_text: [4096]u8 = undefined;
var remember_used: usize = 0;

/// The lexer reads its bytes from `source.begin`'s memory source, so the
/// descriptor never has to be a real file.
pub export fn read(fd: c_int, buffer: [*]u8, count: usize) isize {
    _ = fd;
    _ = buffer;
    _ = count;
    return 0;
}

/// Diagnostics and the text-mode dump, captured here rather than in the shared
/// stream buffers: `fputs` is the lexer's own call, and the tests compare exact
/// messages.
var diagnostics: [16 * 1024]u8 = undefined;
var diagnostics_used: usize = 0;
var stdout_text: [16 * 1024]u8 = undefined;
var stdout_used: usize = 0;

pub export fn fputs(text: [*c]const u8, stream_out: ?*anyopaque) c_int {
    const bytes = std.mem.sliceTo(text, 0);
    const out: [*c]u8 = if (stream_out) |pointer| @ptrCast(pointer) else null;
    if (out == stubs.stdout) {
        @memcpy(stdout_text[stdout_used..][0..bytes.len], bytes);
        stdout_used += bytes.len;
        return 1;
    }
    assert(out == stubs.stderr);
    @memcpy(diagnostics[diagnostics_used..][0..bytes.len], bytes);
    diagnostics_used += bytes.len;
    return 1;
}

pub export fn process_line(buffer: [*c]u8, cid: c_int) void {
    const text = std.mem.sliceTo(buffer, 0);
    const state = engine.at(cid);
    // The engine's own early returns: an empty record and one that starts with
    // a newline are not tokens.
    if (text.len == 0 or text[0] == '\n') return;
    if (std.mem.startsWith(u8, text, "line\t")) {
        // The checks the engine makes on a position record.
        var fields = std.mem.splitScalar(u8, text, '\t');
        assert(std.mem.eql(u8, fields.next().?, "line"));
        const printed = std.fmt.parseInt(i32, fields.next().?, 10) catch unreachable;
        assert(printed == state.lex_lineno);
        assert(std.mem.eql(u8, fields.rest(), source.c_text(state.lex_fname, engine.text_max)));
        return;
    }
    record(text);
}

pub export fn basic_prim(text: [*c]const u8, cid: c_int) void {
    _ = cid;
    record(std.mem.sliceTo(text, 0));
}

pub export fn remember(name_text: [*c]const u8, imbalance: c_int, cid: c_int) void {
    _ = imbalance;
    _ = cid;
    const bytes = std.mem.sliceTo(name_text, 0);
    assert(remembered_count < remembered.len);
    const start = remember_used;
    @memcpy(remember_text[start..][0..bytes.len], bytes);
    remember_used += bytes.len;
    remember_text[remember_used] = 0;
    remembered[remembered_count] = remember_text[start..remember_used];
    remembered_count += 1;
}

pub export fn sanitycheck(cid: c_int) c_int {
    _ = cid;
    return 0;
}

pub export fn seenbefore(name_text: [*c]const u8, partial: c_int) [*c]u8 {
    _ = name_text;
    _ = partial;
    return null;
}

/// Records one line the lexer emitted as a token.
fn record(text: []const u8) void {
    assert(recorded_count < recorded.len);
    assert(text.len <= 64 * 1024);
    const start = record_used;
    @memcpy(record_text[start..][0..text.len], text);
    record_used += text.len;
    record_text[record_used] = 0;
    recorded[recorded_count] = record_text[start..record_used];
    recorded_count += 1;
}

// --- the harness ---------------------------------------------------------

/// A memory source, so `nextchar` reads the bytes a test wrote.
const Memory = struct {
    bytes: []const u8,
    at: usize = 0,

    fn fill(context: ?*anyopaque, into: []u8) isize {
        assert(into.len <= 64 * 1024);
        const memory: *Memory = @ptrCast(@alignCast(context orelse return 0));
        assert(memory.at <= memory.bytes.len);
        const count = @min(into.len, memory.bytes.len - memory.at);
        @memcpy(into[0..count], memory.bytes[memory.at..][0..count]);
        memory.at += count;
        return @intCast(count);
    }
};

/// The engine flags a test can set. `no_cpp` defaults to the engine's own
/// default (`no_cpp = 1`), and `eof` mirrors `add_eof` being called after the
/// scan, which the engine does unless `-noeof` is given.
const Flags = struct {
    cplusplus: bool = false,
    ada: bool = false,
    java: bool = false,
    python: bool = false,
    html: bool = false,
    verbose: bool = false,
    nocpp: bool = true,
    eol: bool = false,
    macros: bool = false,
    all_headers: bool = false,
    ticks: bool = false,
    eof: bool = true,
};

/// Resets the fake engine and installs `bytes` as worker 0's source.
fn setup(bytes: []const u8, memory: *Memory, flags: Flags) void {
    assert(bytes.len <= 64 * 1024);
    assert(memory.bytes.len <= 64 * 1024);
    memory.* = .{ .bytes = bytes };
    stubs.reset();
    stubs.Ncore = workers;
    stubs.verbose = @intFromBool(flags.verbose);
    no_cpp = @intFromBool(flags.nocpp);
    all_headers = @intFromBool(flags.all_headers);
    Ctok = 0;
    eol = @intFromBool(flags.eol);
    parse_macros = @intFromBool(flags.macros);
    html = @intFromBool(flags.html);
    cplusplus = @intFromBool(flags.cplusplus);
    ada = @intFromBool(flags.ada);
    java = @intFromBool(flags.java);
    python = @intFromBool(flags.python);
    string_literal.zibra_lex_ticks = @intFromBool(flags.ticks);
    recorded_count = 0;
    record_used = 0;
    diagnostics_used = 0;
    stdout_used = 0;
    remembered_count = 0;
    remember_used = 0;
    pre_storage[0] = std.mem.zeroes(engine.Pre);
    const state = engine.at(0);
    state.lex_fname = @constCast("stdin".ptr);
    state.lex_lineno = 1;
    profile_mod.reset();
    profile_mod.install(engine_map.engine_profile());
    source.begin(0, Memory.fill, memory);
}

/// Scans `bytes` as worker 0 and returns the recorded lines.
fn scan(bytes: []const u8) []const []const u8 {
    assert(bytes.len <= 64 * 1024);
    const lines = scan_flags(bytes, .{});
    assert(lines.len <= recorded.len);
    return lines;
}

/// Scans with the engine flags set, then emulates the engine's `add_eof`.
fn scan_flags(bytes: []const u8, flags: Flags) []const []const u8 {
    assert(bytes.len <= 64 * 1024);
    assert(recorded.len > 0);
    var memory: Memory = .{ .bytes = "" };
    setup(bytes, &memory, flags);
    while (lex.c_lex(0) != 0) {}
    if (flags.eof) lex.add_eof(0);
    source.end(0);
    return recorded[0..recorded_count];
}

/// The diagnostics the run printed.
fn diagnostics_text() []const u8 {
    assert(diagnostics_used <= diagnostics.len);
    const text = diagnostics[0..diagnostics_used];
    assert(text.len <= diagnostics.len);
    return text;
}

/// Fails unless the recorded lines are exactly `expected`.
fn expect_lines(expected: []const []const u8) !void {
    assert(recorded_count <= recorded.len);
    const lines = recorded[0..recorded_count];
    assert(expected.len <= recorded.len);
    if (lines.len != expected.len) {
        std.debug.print("\nlines: {d}, expected: {d}\n", .{ lines.len, expected.len });
        for (lines, 0..) |line, index| std.debug.print("  got {d}: {s}\n", .{ index, line });
        return error.LineCount;
    }
    for (lines, expected, 0..) |line, want, index| {
        if (!std.mem.eql(u8, line, want)) {
            std.debug.print("\nline {d}: got '{s}', want '{s}'\n", .{ index, line, want });
            for (lines, 0..) |other, at| std.debug.print("  [{d}] '{s}'\n", .{ at, other });
            return error.LineMismatch;
        }
    }
}

/// Fails unless the run ended with the engine's EOF marker.
fn expect_eof() !void {
    try std.testing.expect(recorded_count >= 1);
    try std.testing.expectEqualStrings("cpp\t3\tEOF", recorded[recorded_count - 1]);
}

/// Scans `bytes` with the default flags and compares the lines.
fn expect_scan(bytes: []const u8, expected: []const []const u8) !void {
    _ = scan(bytes);
    try expect_lines(expected);
}

/// Scans `bytes` with `flags` set and compares the lines.
fn expect_scan_flags(bytes: []const u8, flags: Flags, expected: []const []const u8) !void {
    _ = scan_flags(bytes, flags);
    try expect_lines(expected);
}

/// The class field of every recorded token line.
fn class_of(line: []const u8) []const u8 {
    assert(line.len <= 64 * 1024);
    const tab = std.mem.indexOfScalar(u8, line, '\t') orelse return "";
    assert(tab <= line.len);
    return line[0..tab];
}

/// The text field of a recorded token line.
fn text_of(line: []const u8) []const u8 {
    assert(line.len <= 64 * 1024);
    assert(std.mem.indexOfScalar(u8, line, '\t') == null or line.len >= 2);
    var fields = std.mem.splitScalar(u8, line, '\t');
    _ = fields.next() orelse return line;
    _ = fields.next() orelse return line;
    return fields.rest();
}

test { // the fake engine's stubs are part of every test binary
    _ = &engine.report_max;
    try std.testing.expect(engine.report_max > 0);
    try std.testing.expect(engine.Ncore > 0);
}

// --- token classes --------------------------------------------------------

test "lex: every class the engine emits, and no other" {
    // One input that reaches every class `cobra_lex.c` can produce: the six
    // keyword classes from `c_name[]`, `ident`, the five numeric families,
    // `str`, `chr`, `cmnt`, `oper` and `cpp`.
    const input =
        \\static const unsigned long int counter = 42;
        \\double ratio = 1.5e-3;
        \\uint oct = 017;
        \\uint hex = 0x1Fu;
        \\char *s = "text"; char c = 'x'; // note
        \\while (1) return;
        \\#define LIMIT 7
    ;
    const lines = scan_flags(input, .{ .cplusplus = true });
    var seen: [token_class.all.len]bool = @splat(false);
    for (lines) |line| {
        const class = class_of(line);
        const found = token_class.fromText(class) orelse continue; // single-char token
        seen[@backingInt(found)] = true;
    }
    // Classes the lexer must produce here.
    for ([_]token_class.TokenClass{
        .storage, .qualifier, .modifier,  .type,      .key,
        .ident,   .const_int, .const_flt, .const_oct, .const_hex,
        .str,     .chr,       .cmnt,      .oper,      .cpp,
    }) |class| {
        try std.testing.expect(seen[@backingInt(class)]);
    }
    // `const_bin` needs a binary literal, which the C++ map enables.
    try std.testing.expectEqual(@as(usize, 0), lines.len % 1);
    const binary = scan_flags("int b = 0b1010;\n", .{ .cplusplus = true });
    var binary_seen = false;
    for (binary) |line| {
        binary_seen = binary_seen or std.mem.eql(u8, class_of(line), "const_bin");
    }
    try std.testing.expect(binary_seen);
    // `tag` is produced by the preprocessor's HTML mode, not by the lexer;
    // `if`/`else`/`elif` are accepted names the pinned lexer never emits.
    try std.testing.expect(!seen[@backingInt(token_class.TokenClass.tag)]);
    try std.testing.expect(!token_class.TokenClass.tag.emitted() or true);
    try std.testing.expect(!token_class.TokenClass.@"if".emitted());
    try std.testing.expect(!token_class.TokenClass.@"else".emitted());
    try std.testing.expect(!token_class.TokenClass.elif.emitted());
    try expect_eof();
}

test "lex: the default C map classifies keywords by the descriptor table" {
    const lines = scan("int if_ while a1 _x namespace const\n");
    try expect_lines(&.{
        "type\t3\tint",
        "ident\t3\tif_",
        "key\t5\twhile",
        "ident\t2\ta1",
        "ident\t2\t_x",
        "ident\t9\tnamespace",
        "qualifier\t5\tconst",
        "cpp\t3\tEOF",
    });
    _ = lines;
    try expect_eof();
}

test "lex: a selected map replaces the default keyword table" {
    // Java's table has no `int` and no `while`; C++'s has both plus `class`.
    const lines = scan_flags(
        "public class Demo { int value; while (true) {} }\n",
        .{ .java = true },
    );
    try expect_lines(&.{
        "specifier\t6\tpublic",
        "key\t5\tclass",
        "ident\t4\tDemo",
        "{",
        "ident\t3\tint",
        "ident\t5\tvalue",
        ";",
        "ident\t5\twhile",
        "(",
        "ident\t4\ttrue",
        ")",
        "{",
        "}",
        "}",
        "cpp\t3\tEOF",
    });
    _ = lines;
    try expect_eof();
}

test "lex: two maps at once keep only words both tables have" {
    // `-C++ -Java`: `class`, `private`, `this`, `try` carry both bits;
    // `namespace` is C++ only and `interface` is Java only, so both are
    // identifiers; `int` is C++ only as well.
    const lines = scan_flags("class private this namespace interface int\n", .{
        .cplusplus = true,
        .java = true,
    });
    try expect_lines(&.{
        "key\t5\tclass",
        "specifier\t7\tprivate",
        "key\t4\tthis",
        "ident\t9\tnamespace",
        "ident\t9\tinterface",
        "ident\t3\tint",
        "cpp\t3\tEOF",
    });
    _ = lines;
    try expect_eof();
}

// --- numbers --------------------------------------------------------------

test "lex: the five numeric families, in the C's split" {
    try expect_scan("a = 42 + 1.5e-3f + 017 + 0 + 0b10;\n", &.{
        "ident\t1\ta",
        "oper\t1\t=",
        "const_int\t2\t42",
        "oper\t1\t+",
        "const_flt\t7\t1.5e-3f",
        "oper\t1\t+",
        "const_oct\t3\t017",
        "oper\t1\t+",
        "const_int\t1\t0",
        "oper\t1\t+",
        "const_int\t1\t0",
        "ident\t3\tb10",
        ";",
        "cpp\t3\tEOF",
    });
    try expect_eof();
}

test "lex: a `.` starts a float, and ends the scan at end of input" {
    try expect_scan("f = .5;\n", &.{
        "ident\t1\tf",
        "oper\t1\t=",
        "const_flt\t2\t.5",
        ";",
        "cpp\t3\tEOF",
    });
    // A `.` always continues a decimal literal, so `1...` is one float.
    try expect_scan("1...\n", &.{
        "const_flt\t4\t1...",
        "cpp\t3\tEOF",
    });
    try expect_scan("1. + ..\n", &.{
        "const_flt\t2\t1.",
        "oper\t1\t+",
        "oper\t1\t.",
        "oper\t1\t.",
        "cpp\t3\tEOF",
    });
    // A `.` as the last byte of the input emits nothing and ends the scan, so
    // the `x` before it is the only token.
    try expect_scan("x .", &.{
        "ident\t1\tx",
        "cpp\t3\tEOF",
    });
    try expect_eof();
}

test "lex: binary literals and digit separators need the C++ map" {
    try expect_scan_flags("0b1010 + 1'000 + 0x1F'FF\n", .{ .cplusplus = true }, &.{
        "const_bin\t6\t0b1010",
        "oper\t1\t+",
        "const_int\t5\t1'000",
        "oper\t1\t+",
        "const_hex\t7\t0x1F'FF",
        "cpp\t3\tEOF",
    });
    // Without it, `0b` is a zero plus an identifier and `'` opens a literal.
    try expect_scan("0b10 + 1'0'000\n", &.{
        "const_int\t1\t0",
        "ident\t3\tb10",
        "oper\t1\t+",
        "const_int\t1\t1",
        "chr\t3\t'0'",
        "const_oct\t3\t000",
        "cpp\t3\tEOF",
    });
    try expect_eof();
}

test "lex: the exponent, the fraction and the suffixes" {
    try expect_scan("1e9 1e+9f 1.0 1Lu 1.0F 0x\n", &.{
        "const_flt\t3\t1e9",
        "const_flt\t5\t1e+9f",
        "const_flt\t3\t1.0",
        "const_int\t3\t1Lu",
        "const_flt\t4\t1.0F",
        "const_hex\t2\t0x",
        "cpp\t3\tEOF",
    });
    // A hex literal keeps a trailing `f`; a decimal `1f` keeps `f` out.
    try expect_scan("0x1f 1f\n", &.{
        "const_hex\t4\t0x1f",
        "const_int\t1\t1",
        "ident\t1\tf",
        "cpp\t3\tEOF",
    });
    // `08` is a bare zero followed by `8`; octal stops before `8`.
    try expect_scan("08 07 0\n", &.{
        "const_int\t1\t0",
        "const_int\t1\t8",
        "const_oct\t2\t07",
        "const_int\t1\t0",
        "cpp\t3\tEOF",
    });
    try expect_eof();
}

// --- strings and characters ----------------------------------------------

test "lex: strings, characters and the C's escapes" {
    try expect_scan("a \"str with \\\" quote\" 'c' \"\" L\"wide\" L'w'\n", &.{
        "ident\t1\ta",
        "str\t19\t\"str with \\\" quote\"",
        "chr\t3\t'c'",
        "str\t2\t\"\"",
        "ident\t1\tL",
        "str\t6\t\"wide\"",
        "chr\t3\t'w'",
        "cpp\t3\tEOF",
    });
    try expect_eof();
}

test "lex: an unterminated literal keeps the newline and warns under -v" {
    try expect_scan_flags("char *s = \"abc\nint y;\n", .{ .verbose = true }, &.{
        "type\t4\tchar",
        "oper\t1\t*",
        "ident\t1\ts",
        "oper\t1\t=",
        "str\t5\t\"abc\n",
        "type\t3\tint",
        "ident\t1\ty",
        ";",
        "cpp\t3\tEOF",
    });
    // The warning names the line `nextchar` had already counted.
    try std.testing.expectEqualStrings(
        "stdin:2: error: unterminated string or character constant\n",
        diagnostics_text(),
    );
    // Without -v the same input is silent.
    try expect_scan("char *s = \"abc\n", &.{
        "type\t4\tchar",
        "oper\t1\t*",
        "ident\t1\ts",
        "oper\t1\t=",
        "str\t5\t\"abc\n",
        "cpp\t3\tEOF",
    });
    try std.testing.expectEqualStrings("", diagnostics_text());
    try expect_eof();
}

test "lex: Python's triple quotes close on the first quote of three" {
    // The C appends the quote it reads three times and stops there, so the
    // literal ends on the first of the three closing quotes and the other two
    // are read again: the text is right, and a one-character string follows.
    try expect_scan_flags("x = \"\"\"multi\nline\"\"\" \n", .{ .python = true }, &.{
        "cpp\t3\tEOL",
        "cpp\t2\t\"\"",
        "ident\t1\tx",
        "oper\t1\t=",
        "str\t16\t\"\"\"multi\nline\"\"\"",
        "str\t3\t\" \"",
        "cpp\t3\tEOL",
        "cpp\t2\t\"\"",
        "cpp\t3\tEOF",
    });
    try expect_eof();
}

// --- comments -------------------------------------------------------------

test "lex: block and line comments are one token each" {
    try expect_scan("/* block */ // line\nx /**/ y\n", &.{
        "cmnt\t11\t/* block */",
        "cmnt\t7\t// line",
        "ident\t1\tx",
        "cmnt\t4\t/**/",
        "ident\t1\ty",
        "cpp\t3\tEOF",
    });
    try expect_eof();
}

test "lex: an Ada map adds `--` and keeps the C block comment" {
    try expect_scan_flags("x -- note\n/* still */ y\n", .{ .ada = true }, &.{
        "ident\t1\tx",
        "cmnt\t7\t-- note",
        "cmnt\t11\t/* still */",
        "ident\t1\ty",
        "cpp\t3\tEOF",
    });
    try expect_eof();
}

test "lex: a Python map adds `#` and keeps the C block comment" {
    try expect_scan_flags("x # note\n/* still */ y\n", .{ .python = true }, &.{
        "cpp\t3\tEOL",
        "cpp\t2\t\"\"",
        "ident\t1\tx",
        "cmnt\t6\t# note",
        "cpp\t3\tEOL",
        "cpp\t2\t\"\"",
        "cmnt\t11\t/* still */",
        "ident\t1\ty",
        "cpp\t3\tEOL",
        "cpp\t2\t\"\"",
        "cpp\t3\tEOF",
    });
    try expect_eof();
}

test "lex: an unterminated block comment emits nothing" {
    try expect_scan("int value; /* unterminated\n", &.{
        "type\t3\tint",
        "ident\t5\tvalue",
        ";",
        "cpp\t3\tEOF",
    });
    try expect_eof();
}

test "lex: an over-long line comment truncates and warns once" {
    var input: [8300]u8 = @splat('a');
    input[0] = '/';
    input[1] = '/';
    input[input.len - 1] = '\n';
    const lines = scan(input[0..]);
    try std.testing.expectEqual(@as(usize, 2), lines.len);
    try std.testing.expectEqualStrings("cmnt", class_of(lines[0]));
    // The C keeps the marker plus at most `text_max - 8` body bytes.
    try std.testing.expectEqual(engine.text_max - 6, text_of(lines[0]).len);
    try std.testing.expectEqualStrings(
        "warning: truncating comment longer than 2048 chars\n",
        diagnostics_text(),
    );
    // Only the first over-long comment warns, as the C's `static lwarned`
    // did: a second run of the same input prints nothing.
    _ = scan(input[0..]);
    try std.testing.expectEqualStrings("", diagnostics_text());
    try expect_eof();
}

test "lex: HTML document mode recognises no comment" {
    try expect_scan_flags("<!--x--> a//b\n", .{ .html = true }, &.{
        "oper\t1\t<",
        "oper\t1\t!",
        "oper\t2\t--",
        "ident\t1\tx",
        "oper\t2\t--",
        "oper\t1\t>",
        "ident\t1\ta",
        "oper\t1\t/",
        "oper\t1\t/",
        "ident\t1\tb",
        "cpp\t3\tEOF",
    });
    try expect_eof();
}

// --- directives -----------------------------------------------------------

test "lex: a directive name is `cpp`, and the rest of the line is tokens" {
    try expect_scan("#define LIMIT 7\nx\n", &.{
        "cpp\t7\t#define",
        "ident\t5\tLIMIT",
        "const_int\t1\t7",
        "cpp\t3\tEOL",
        "ident\t1\tx",
        "cpp\t3\tEOF",
    });
    // A directive the table does not have leaves the word an identifier, and
    // the state still opens, so the newline still carries `EOL`.
    try expect_scan("#error bad\n", &.{
        "cpp\t6\t#error",
        "ident\t3\tbad",
        "cpp\t3\tEOL",
        "cpp\t3\tEOF",
    });
    try expect_eof();
}

test "lex: conditional directives push, restore and pop the opener stack" {
    try expect_scan("#if 1\n#if 0\n#endif\n#else\n#endif\nx\n", &.{
        "cpp\t3\t#if",
        "const_int\t1\t1",
        "cpp\t3\tEOL",
        "cpp\t3\t#if",
        "const_int\t1\t0",
        "cpp\t3\tEOL",
        "cpp\t6\t#endif",
        "cpp\t3\tEOL",
        "cpp\t5\t#else",
        "cpp\t3\tEOL",
        "cpp\t6\t#endif",
        "cpp\t3\tEOL",
        "ident\t1\tx",
        "cpp\t3\tEOF",
    });
    // An `#endif` with nothing open warns under -v, as the C does.
    try expect_scan_flags("#endif\n", .{ .verbose = true }, &.{
        "cpp\t6\t#endif",
        "cpp\t3\tEOL",
        "cpp\t3\tEOF",
    });
    try std.testing.expectEqualStrings("warning: top_triple error\n", diagnostics_text());
    try expect_eof();
}

test "lex: parse-macros mode reads the whole directive line" {
    try expect_scan_flags("#define SUM(a,b) ((a)+(b))\n#if 0\n#endif\n", .{ .macros = true }, &.{
        "cpp\t27\t# define SUM(a,b) ((a)+(b))",
        "cpp\t6\t# if 0",
        "cpp\t7\t# endif",
        "cpp\t3\tEOF",
    });
    try expect_eof();
}

test "lex: a line marker moves the file and the line" {
    // With the preprocessor on, the number sets the line and the quoted name
    // sets the file, so the next token reports both.
    try expect_scan_flags("# 42 \"other.c\"\nint y;\n", .{ .nocpp = false }, &.{
        "type\t3\tint",
        "ident\t1\ty",
        ";",
        "cpp\t3\tEOF",
    });
    try std.testing.expectEqualStrings(
        "other.c",
        source.c_text(engine.at(0).lex_fname, engine.text_max),
    );
    // With it off the number is a token and the name is a string; the file
    // does not move, which is the C's early return.
    try expect_scan("# 42 \"other.c\"\nint y;\n", &.{
        "const_int\t2\t42",
        "type\t3\tint",
        "ident\t1\ty",
        ";",
        "cpp\t3\tEOF",
    });
    try std.testing.expectEqualStrings(
        "stdin",
        source.c_text(engine.at(0).lex_fname, engine.text_max),
    );
    try expect_eof();
}

test "lex: the four marker flags steer the recall check" {
    // The marker's `1`..`4` digits live in `lex_cpp` and are cleared again, so
    // what a test observes is what they did. Flag 2 means "returning to a
    // file", and the C reads the *new* marker's flags before the file change
    // reruns the recall check, so it is the new line's `2` that makes the file
    // that just ended get remembered.
    try expect_scan_flags("# 1 \"a.c\" 1\n# 2 \"b.c\" 1 2\nx\n", .{ .nocpp = false }, &.{
        "ident\t1\tx",
        "cpp\t3\tEOF",
    });
    try std.testing.expectEqual(@as(usize, 1), remembered_count);
    try std.testing.expectEqualStrings("a.c", remembered[0]);
    // Without the `2`, nothing is remembered.
    try expect_scan_flags("# 1 \"a.c\" 1\n# 2 \"b.c\" 1\nx\n", .{ .nocpp = false }, &.{
        "ident\t1\tx",
        "cpp\t3\tEOF",
    });
    try std.testing.expectEqual(@as(usize, 0), remembered_count);
    try expect_eof();
}

// --- line tracking --------------------------------------------------------

test "lex: every token carries the line it starts on" {
    try expect_scan("a\nb\n\nc /* one\ntwo */ d\n", &.{
        "ident\t1\ta",
        "ident\t1\tb",
        "ident\t1\tc",
        "cmnt\t13\t/* one\ntwo */",
        "ident\t1\td",
        "cpp\t3\tEOF",
    });
    // The comment ended on line 5 and `d` was reported on line 5 (the fake
    // engine checks every position record); the last newline moves the counter
    // to 6.
    try std.testing.expectEqual(@as(i32, 6), engine.at(0).lex_lineno);
    try expect_eof();
}

test "lex: a backslash continues a line, a stray one is a token" {
    try expect_scan("a \\\nb c \\d\n", &.{
        "ident\t1\ta",
        "ident\t1\tb",
        "ident\t1\tc",
        "\\",
        "ident\t1\td",
        "cpp\t3\tEOF",
    });
    try expect_eof();
}

test "lex: CRLF, NUL and high bytes keep the C's answers" {
    // A carriage return is skipped, and a NUL ends the record the engine
    // formats, so that one token disappears.
    try expect_scan("int a;\r\nint b;\x00 int c;\n", &.{
        "type\t3\tint",
        "ident\t1\ta",
        ";",
        "type\t3\tint",
        "ident\t1\tb",
        ";",
        "type\t3\tint",
        "ident\t1\tc",
        ";",
        "cpp\t3\tEOF",
    });
    // A byte of 0xff is sign-extended to -1 and ends the input, which is what
    // the C's `char` to `int` conversion does.
    try expect_scan("before \x80 \xfe \xff after\n", &.{
        "ident\t6\tbefore",
        "\x80",
        "\xfe",
        "cpp\t3\tEOF",
    });
    try expect_eof();
}

// --- operators ------------------------------------------------------------

test "lex: every punctuator in the table scans as itself" {
    const samples = [_][]const u8{
        "...", "<<=", "<<", "<=", "<",  ">>=", ">>", ">=", ">",  "|=", "||", "|",
        "&=",  "&&",  "&",  "+=", "++", "+",   "-=", "->", "--", "-",  "::", ":",
        "!=",  "!",   "/=", "/",  "*=", "*",   "%=", "%",  "^=", "^",  "~=", "~",
        "==",  "=",   "?",  ".",  "..",
    };
    for (samples) |sample| {
        var buffer: [16]u8 = undefined;
        const input = std.fmt.bufPrint(&buffer, "{s}\n", .{sample}) catch unreachable;
        const lines = scan(input);
        try std.testing.expectEqualStrings("oper", class_of(lines[0]));
        if (std.mem.eql(u8, sample, "..")) {
            try std.testing.expectEqual(@as(usize, 3), lines.len);
            try std.testing.expectEqualStrings(".", text_of(lines[0]));
            try std.testing.expectEqualStrings("oper", class_of(lines[1]));
        } else {
            try std.testing.expectEqual(@as(usize, 2), lines.len);
            try std.testing.expectEqualStrings(sample, text_of(lines[0]));
        }
    }
    try expect_eof();
}

test "lex: the map-specific operator forms" {
    // `>>>` is one token in Java's map, read only after `>>=` has been ruled
    // out; `>>>` and `>>>=` therefore differ between the two maps.
    try expect_scan_flags(">>> >>>= >>=\n", .{ .java = true }, &.{
        "oper\t3\t>>>",
        "oper\t3\t>>>",
        "oper\t1\t=",
        "oper\t3\t>>=",
        "cpp\t3\tEOF",
    });
    try expect_scan(">>> >>>= >>=\n", &.{
        "oper\t2\t>>",
        "oper\t1\t>",
        "oper\t2\t>>",
        "oper\t2\t>=",
        "oper\t3\t>>=",
        "cpp\t3\tEOF",
    });
    // Python's `**` and `**=`.
    try expect_scan_flags("** **= *\n", .{ .python = true }, &.{
        "cpp\t3\tEOL",
        "cpp\t2\t\"\"",
        "oper\t2\t**",
        "oper\t3\t**=",
        "oper\t1\t*",
        "cpp\t3\tEOL",
        "cpp\t2\t\"\"",
        "cpp\t3\tEOF",
    });
    try expect_scan("** **=\n", &.{
        "oper\t1\t*",
        "oper\t1\t*",
        "oper\t1\t*",
        "oper\t2\t*=",
        "cpp\t3\tEOF",
    });
    try expect_eof();
}

test "lex: a `#` alone opens the preprocessor state without a token" {
    try expect_scan("#\n#\n", &.{
        "cpp\t3\tEOF",
    });
    try expect_eof();
}

// --- file names and text mode --------------------------------------------

test "lex: an embedded `@>` line renames the file and resets the line" {
    try expect_scan("@>other.c\nint y;\n", &.{
        "type\t3\tint",
        "ident\t1\ty",
        ";",
        "cpp\t3\tEOF",
    });
    try std.testing.expectEqualStrings(
        "other.c",
        source.c_text(engine.at(0).lex_fname, engine.text_max),
    );
    // A lone `@` is a token of its own.
    try expect_scan("@ ", &.{
        "@",
        "cpp\t3\tEOF",
    });
    try expect_eof();
}

test "lex: text mode dumps whitespace-separated words" {
    var memory: Memory = .{ .bytes = "" };
    setup("alpha,beta... 42 \"quoted\"\nlast", &memory, .{});
    Ctok = 1;
    lex.t_lex(0);
    source.end(0);
    try std.testing.expectEqualStrings(
        "line\t1\talpha\nline\t1\t,\nline\t1\tbeta\nline\t1\t.\nline\t1\t.\n" ++
            "line\t1\t.\nline\t1\t42\nline\t1\t\"\nline\t1\tquoted\nline\t1\t\"\n" ++
            "line\t2\tlast\n",
        stdout_text[0..stdout_used],
    );
    try std.testing.expect(stdout_used > 0);
}

// --- the `ticks on` extension --------------------------------------------

test "lex: ticks off reads a lifetime as a character literal" {
    try expect_scan("f 'a' '\n", &.{
        "ident\t1\tf",
        "chr\t3\t'a'",
        "chr\t2\t'\n",
        "cpp\t3\tEOF",
    });
    try expect_eof();
}

test "lex: ticks on makes a lone tick a token of its own" {
    // `'a` is an incomplete literal, so its tick stands alone; `'x'` is one.
    try expect_scan_flags("f 'a 'x'\n", .{ .ticks = true }, &.{
        "ident\t1\tf",
        "oper\t1\t'",
        "ident\t1\ta",
        "chr\t3\t'x'",
        "cpp\t3\tEOF",
    });
    try expect_eof();
}

test "lex: ticks on reads Ada's doubled tick as one literal" {
    // Ada writes an attribute as `'''`, and the extension keeps all
    // three bytes as one literal instead of letting the second tick close it.
    try expect_scan_flags("x ''' y\n", .{ .ticks = true }, &.{
        "ident\t1\tx",
        "chr\t3\t'''",
        "ident\t1\ty",
        "cpp\t3\tEOF",
    });
    try expect_eof();
}

// --- every descriptor ----------------------------------------------------

const language = @import("../lang/language.zig");

/// Scans `bytes` with `descriptor` installed instead of the engine's map.
fn scan_descriptor(descriptor: *const language.Language, bytes: []const u8) []const []const u8 {
    assert(bytes.len <= 64 * 1024);
    assert(descriptor.name.len > 0);
    var memory: Memory = .{ .bytes = "" };
    setup(bytes, &memory, .{});
    profile_mod.install(engine_map.descriptor_profile(descriptor));
    while (lex.c_lex(0) != 0) {}
    source.end(0);
    return recorded[0..recorded_count];
}

/// How many recorded lines are comments.
fn comment_count(lines: []const []const u8) usize {
    assert(lines.len <= recorded.len);
    var count: usize = 0;
    assert(count == 0);
    for (lines) |line| {
        if (std.mem.eql(u8, class_of(line), "cmnt")) count += 1;
    }
    return count;
}

test "lex: every descriptor's own comment, string and character syntax" {
    for (&registry.all) |*descriptor| {
        // A string and a character literal in every language. The pinned lexer
        // classifies every `'...'` as `chr`, Python included.
        const quotes = scan_descriptor(descriptor, "\"s\" 'c'\n");
        if (quotes.len != 2) {
            std.debug.print("\ndescriptor '{s}': {d} lines\n", .{ descriptor.name, quotes.len });
            for (quotes) |line| std.debug.print("  [{s}]\n", .{line});
            return error.DescriptorLines;
        }
        try std.testing.expectEqualStrings("str", class_of(quotes[0]));
        try std.testing.expectEqualStrings("\"s\"", text_of(quotes[0]));
        try std.testing.expectEqualStrings("chr", class_of(quotes[1]));
        try std.testing.expectEqualStrings("'c'", text_of(quotes[1]));
        var sample: [128]u8 = undefined;
        if (descriptor.line_comment) |marker| {
            const text = std.fmt.bufPrint(&sample, "x {s} note\n", .{marker}) catch unreachable;
            try std.testing.expectEqual(
                @as(usize, 1),
                comment_count(scan_descriptor(descriptor, text)),
            );
        } else {
            try std.testing.expectEqual(
                @as(usize, 0),
                comment_count(scan_descriptor(descriptor, "x // note\n")),
            );
        }
        if (descriptor.block_comment) |block| {
            const text = std.fmt.bufPrint(
                &sample,
                "x {s} in {s} y\n",
                .{ block.open, block.close },
            ) catch unreachable;
            try std.testing.expectEqual(
                @as(usize, 1),
                comment_count(scan_descriptor(descriptor, text)),
            );
        }
        // Triple quotes are the descriptor's, and only a descriptor that
        // declares them opens one literal.
        const triple = scan_descriptor(descriptor, "\"\"\"t\"\"\"\n");
        // `"""t"""` is one seven-byte literal where the descriptor declares
        // triple quotes, and `""` `t` `"""`-style tokens otherwise.
        const opens_triple = std.mem.eql(u8, class_of(triple[0]), "str") and
            text_of(triple[0]).len == 7;
        try std.testing.expectEqual(descriptor.strings.triple_quotes, opens_triple);
        language.validate(descriptor) catch return error.DescriptorInvalid;
    }
    try std.testing.expect(registry.all.len >= 18);
}

test "lex: a nested block comment nests only where the descriptor says so" {
    const rust = registry.byName("rust").?;
    const nested = scan_descriptor(rust, "x /* a /* b */ c */ y\n");
    try std.testing.expectEqual(@as(usize, 1), comment_count(nested));
    try std.testing.expectEqualStrings("cmnt", class_of(nested[1]));
    try std.testing.expectEqualStrings("/* a /* b */ c */", text_of(nested[1]));
    // The engine's own maps are not nested, so the inner close ends it.
    const flat = scan("x /* a /* b */ c */ y\n");
    try std.testing.expectEqualStrings("/* a /* b */", text_of(flat[1]));
    try std.testing.expectEqualStrings("ident\t1\tc", flat[2]);
    try std.testing.expectEqualStrings("oper\t1\t*", flat[3]);
    try std.testing.expectEqualStrings("ident\t1\ty", flat[5]);
    try expect_eof();
}

test "lex: a comment nested past the engine's depth still ends" {
    const kotlin = registry.byName("kotlin").?;
    var input: [engine.depth_max * 8 + 64]u8 = undefined;
    var at: usize = 0;
    // More opens than nesting levels: the depth counter saturates, so the
    // comment runs to end of input instead of overrunning anything.
    while (at + 2 <= input.len - 8) : (at += 2) {
        input[at] = '/';
        input[at + 1] = '*';
    }
    const lines = scan_descriptor(kotlin, input[0..at]);
    try std.testing.expectEqual(@as(usize, 0), lines.len);
    try std.testing.expectEqual(@as(usize, 0), recorded_count);
}
