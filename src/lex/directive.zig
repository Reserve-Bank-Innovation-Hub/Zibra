// SPDX-License-Identifier: Apache-2.0

//! Directive lines: `#define`, `#if` and friends, the `#` line marker, and the
//! conditional opener stack.
//!
//! The engine lexes C preprocessor output, so the lexer sees two kinds of `#`
//! line:
//!
//!   * a *marker* line, `# 42 "file.c" 1 2`, which changes the current file
//!     name and line number (`setlineno`) and re-runs the recall check that
//!     records a finished file (`check_recall`);
//!   * a *directive* line, `#define X 1`, of which only the directive name is a
//!     token (`cpp #define`).
//!
//! A third mode exists for `-macros`, where the engine is given raw source and
//! `dodirective` reads the whole line into one `cpp` token.
//!
//! Why this is its own module: nothing else in the lexer touches the file name
//! or line number, the opener stack, or the two callbacks that record a file.
//! Everything here is a faithful port of a `cobra_lex.c` function whose shape
//! matters — including the C's `sscanf("# %d \"%s\"")` acceptance rules, which
//! are narrower than they look: a file name containing a space is cut at the
//! space, and its opening quote is kept as part of the name.
//!
//! Bounds and ownership:
//!
//!   * The opener stack is a chain of `Triple` records from Cobra's global heap
//!     (`emalloc`), recycled through one free list per worker. The C keeps one
//!     free list for the whole process, which two workers can corrupt; one list
//!     per worker is the only deliberate deviation here, and it is invisible in
//!     output (see `docs/stream2.md`).
//!   * A file name is copied with `hmalloc`, exactly as the C copies it, so the
//!     worker's heap accounting in `-vv` stays comparable. The old name is not
//!     freed, which is also what the C does.
//!   * A `-macros` line longer than the engine's text limit is truncated at the
//!     limit instead of overrunning a buffer, as the C would.

const std = @import("std");
const assert = std.debug.assert;
const character = @import("character.zig");
const engine = @import("engine.zig");
const emit = @import("emit.zig");
const source = @import("source.zig");

/// The file-name prefix the preprocessor's recall check ignores, C's `HEADER`.
const header_prefix = "/usr/";

/// Longest line marker `setlineno` parses, C's `char b[1024]`.
const marker_max: usize = 1024;

/// Caller tag the C passes to `hmalloc` for a file name.
const caller_file_name = 118;

/// Caller tag the C passes to `emalloc` for an opener record.
const caller_triple = 44;

/// Recycled opener records, one list per worker. The C shares one list.
var free_triples: [workers_max]?*engine.Triple = @splat(null);

/// Most workers whose opener records this module can recycle. Sized by the
/// engine's own ceiling (`constants.core_count_max`, 1024); a larger `Ncore`
/// would be refused by `task`'s own bound first.
const workers_max: usize = 1024;

/// What a directive line does to the opener stack. Cobra keeps one stack level
/// per conditional so `#else` can restore the bracket depth the `#if` started
/// at (`cobra_lex.c:push_triple`/`top_triple`).
pub const Action = enum {
    /// Not a conditional directive.
    none,
    /// Save the current depths and open a level.
    push,
    /// Restore the depths the level opened with, keeping the level.
    restore,
    /// Drop the level, restoring nothing.
    pop,
};

/// The conditional directives, by name: the preprocessor's own words, not a
/// language's. Anything else is `none`.
pub const actions = [_]struct { name: []const u8, action: Action }{
    .{ .name = "elif", .action = .restore },
    .{ .name = "else", .action = .restore },
    .{ .name = "endif", .action = .pop },
    .{ .name = "if", .action = .push },
    .{ .name = "ifdef", .action = .push },
    .{ .name = "ifndef", .action = .push },
};

/// The `Action` of a directive name.
pub fn action_for(word: []const u8) Action {
    assert(word.len <= 64 * 1024);
    assert(actions.len >= 6);
    for (&actions) |*row| {
        if (std.mem.eql(u8, row.name, word)) return row.action;
    }
    return .none;
}

/// Applies a directive's effect on the opener stack, C `name()`'s switch.
pub fn open_scope(cid: c_int, word: []const u8) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    switch (action_for(word)) {
        .none => {},
        .push => push_triple(cid),
        .restore => _ = top_triple(cid, true),
        .pop => pop_triple(cid),
    }
}

/// Saves the current bracket depths and opens a level, C `push_triple`.
fn push_triple(cid: c_int) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    const state = engine.at(cid);
    const triple = acquire_triple(cid);
    triple.lex_bracket = state.lex_bracket;
    triple.lex_curly = state.lex_curly;
    triple.lex_roundb = state.lex_roundb;
    triple.next = if (state.triples != null) &state.triples[0] else null;
    state.triples = @ptrCast(triple);
    assert(state.triples != null);
}

/// True when a level is open; when `restore`, also reinstates its depths.
/// An unbalanced `#else`/`#endif` warns under `-v` and is otherwise ignored,
/// exactly as in the C.
fn top_triple(cid: c_int, restore: bool) bool {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    const state = engine.at(cid);
    if (state.triples == null) {
        if (engine.verbose != 0) {
            _ = engine.fputs(engine.c_string("warning: top_triple error\n"), engine.stderr());
        }
        return false;
    }
    if (restore) {
        state.lex_bracket = state.triples[0].lex_bracket;
        state.lex_curly = state.triples[0].lex_curly;
        state.lex_roundb = state.triples[0].lex_roundb;
    }
    assert(state.triples != null);
    return true;
}

/// Drops the top level and recycles its record, C `pop_triple`.
fn pop_triple(cid: c_int) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    if (!top_triple(cid, false)) return;
    const state = engine.at(cid);
    const worker: usize = @intCast(cid);
    const triple: *engine.Triple = @ptrCast(state.triples);
    state.triples = if (triple.next != null) @ptrCast(triple.next) else null;
    triple.next = free_triples[worker];
    free_triples[worker] = triple;
    assert(worker < workers_max);
}

/// A recycled opener record or a fresh one from the worker's heap, C
/// `push_triple`'s first four lines.
fn acquire_triple(cid: c_int) *engine.Triple {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    const worker: usize = @intCast(cid);
    if (free_triples[worker]) |recycled| {
        free_triples[worker] = recycled.next;
        return recycled;
    }
    const bytes: [*]u8 = @ptrCast(engine.emalloc(@sizeOf(engine.Triple), caller_triple) orelse
        @panic("lex: emalloc returned null"));
    const fresh: *engine.Triple = @ptrCast(@alignCast(bytes));
    assert(@intFromPtr(fresh) != 0);
    return fresh;
}

/// `# <line> "<file>"` marker lines: moves the current line and file, C
/// `setlineno`. A line the C refused to parse is reported and skipped.
pub fn set_line(s: [*c]const u8, cid: c_int) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    if (engine.no_cpp != 0) return;
    if (s == null) return;
    const text = source.c_text(s, engine.text_max);
    if (text.len == 0) return;
    if (text[0] == '\n' or text[0] == 0) return;
    if (std.mem.indexOf(u8, text, "<built-in>") != null) return;
    if (std.mem.indexOf(u8, text, "<command-line>") != null) return;
    if (text.len > marker_max) return;
    const marker = parse_marker(text, cid) orelse {
        const state = engine.at(cid);
        engine.report(
            engine.stderr(),
            "{s}:{d}: error: setlino '{s}'\n",
            .{
                source.c_text(state.lex_fname, engine.text_max),
                state.lex_lineno,
                source.c_text(s, engine.text_max),
            },
        );
        return;
    };
    rename(marker.name, cid);
    assert(engine.at(cid).lex_lineno >= 0);
}

/// One parsed marker line.
const Marker = struct { name: []const u8 };

/// Parses `# %d "%s"` the way `sscanf` does, writing the line number as soon
/// as it is accepted, because the C's error message prints the new value.
fn parse_marker(text: []const u8, cid: c_int) ?Marker {
    assert(cid >= 0);
    assert(text.len >= 1);
    assert(text.len <= marker_max);
    if (text[0] != '#') return null;
    var at: usize = 1;
    while (at < text.len and std.ascii.isWhitespace(text[at])) at += 1;
    var negative = false;
    if (at < text.len and (text[at] == '-' or text[at] == '+')) {
        negative = text[at] == '-';
        at += 1;
    }
    const digits_start = at;
    while (at < text.len and character.is_digit(text[at])) at += 1;
    assert(at <= text.len);
    if (at == digits_start) return null;
    const digits = text[digits_start..at];
    assert(digits.len >= 1);
    var line: i64 = 0;
    for (digits) |digit| {
        line = line * 10 + @as(i64, @intCast(digit - '0'));
        if (line > std.math.maxInt(i32)) return null;
    }
    if (negative) line = -line;
    const state = engine.at(cid);
    state.lex_lineno = @intCast(line);
    while (at < text.len and std.ascii.isWhitespace(text[at])) at += 1;
    if (at >= text.len or text[at] != '"') return null;
    at += 1;
    const name_start = at;
    while (at < text.len and !std.ascii.isWhitespace(text[at])) at += 1;
    var name = text[name_start..at];
    // The C strips one trailing quote if there is one; a name cut at a space
    // keeps the quote it started with.
    if (name.len > 0 and name[name.len - 1] == '"') name = name[0 .. name.len - 1];
    return .{ .name = name };
}

/// Points the worker's file name at a copy of `name` and re-runs the recall
/// check, C `setlineno`'s second half.
fn rename(name: []const u8, cid: c_int) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    const state = engine.at(cid);
    assert(name.len <= engine.text_max);
    const current = source.c_text(state.lex_fname, engine.text_max);
    if (std.mem.eql(u8, current, name)) return;
    check_recall(cid);
    const bytes: [*]u8 = @ptrCast(engine.hmalloc(name.len + 1, cid, caller_file_name) orelse
        @panic("lex: hmalloc returned null"));
    @memcpy(bytes[0..name.len], name);
    bytes[name.len] = 0;
    state.lex_fname = bytes;
    state.lex_dontcare = if (engine.seenbefore(bytes, 0) != null) 1 else 0;
    assert(state.lex_fname != null);
}

/// A `@>` line's file name: a fresh copy on the worker's heap and line 1, C
/// `c_lex`'s embedded-filename path. Unlike `rename`, this is not a
/// preprocessor transition, so no recall check runs for it.
pub fn rename_file(name: []const u8, cid: c_int) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    assert(name.len >= 1);
    const state = engine.at(cid);
    assert(name.len <= engine.text_max);
    const bytes: [*]u8 = @ptrCast(engine.hmalloc(name.len + 1, cid, caller_file_name) orelse
        @panic("lex: hmalloc returned null"));
    @memcpy(bytes[0..name.len], name);
    bytes[name.len] = 0;
    state.lex_fname = bytes;
    state.lex_lineno = 1;
    assert(state.lex_lineno == 1);
}

/// Records the file that just ended, C `check_recall`. The trigger is flag 2
/// of the *new* marker ("returning to a file"), and a name under `/usr/` is
/// skipped unless `-allheaders` asks for those too.
fn check_recall(cid: c_int) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    const state = engine.at(cid);
    if (state.lex_cpp[2] == 0) return;
    const name = source.c_text(state.lex_fname, engine.text_max);
    const ignored = std.mem.startsWith(u8, name, header_prefix);
    if (engine.all_headers == 0 and ignored) return;
    engine.remember(state.lex_fname, engine.sanitycheck(cid), cid);
    assert(state.lex_cpp[2] != 0);
}

/// `-macros`: reads the rest of a `#` line as one `cpp` token, C
/// `dodirective`. Backslash-newline is a continuation and is removed.
pub fn scan_line(cid: c_int) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    source.set_text("# ", cid);
    var n = skip_space(cid);
    if (n == engine.eof) return;
    const numeric = character.is_digit(n);
    var at: usize = 2;
    while (n != engine.eof and n != '\n') {
        // The C writes `lex_yytext[i]` with no bound; the engine's text limit
        // is the bound here, and a longer line is truncated rather than
        // overrunning the record.
        if (at >= engine.text_max - 1) break;
        source.write_at(at, n, cid);
        at += 1;
        const last = n;
        n = source.nextchar(cid);
        if (last == '\\' and n == '\n') {
            at -= 1;
            n = source.nextchar(cid);
        }
    }
    source.terminate_at(at, cid);
    if (numeric) set_line(@ptrCast(&source.text(cid)[0]), cid);
    emit.emit(.cpp, source.text(cid), cid);
    emit.line(cid);
    assert(at >= 2);
}

/// Skips spaces and tabs, C `skip_white`; any other byte is returned.
fn skip_space(cid: c_int) c_int {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    var n = source.nextchar(cid);
    while (n == ' ' or n == '\t') n = source.nextchar(cid);
    assert(n != ' ' and n != '\t');
    return n;
}

test "directive: every conditional directive is a table row" {
    try std.testing.expectEqual(Action.push, action_for("ifdef"));
    try std.testing.expectEqual(Action.restore, action_for("else"));
    try std.testing.expectEqual(Action.pop, action_for("endif"));
    try std.testing.expectEqual(Action.none, action_for("define"));
    try std.testing.expectEqual(Action.none, action_for(""));
    try std.testing.expect(actions.len >= 6);
}

test "directive: marker lines parse the way sscanf does" {
    // The parse is exercised through the fake engine in `lex_tests.zig`,
    // because it writes the worker's line counter; here the shapes are pinned.
    try std.testing.expectEqual(@as(usize, 1024), marker_max);
    try std.testing.expectEqualStrings("/usr/", header_prefix);
    try std.testing.expectEqual(@as(c_int, 118), caller_file_name);
    try std.testing.expectEqual(@as(c_int, 44), caller_triple);
}
