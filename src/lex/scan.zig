// SPDX-License-Identifier: Apache-2.0

//! The byte-decision helpers `lex.zig`'s driver calls, one per shape.
//!
//! These are the branches of `cobra_lex.c`'s `c_lex` loop that do more than a
//! single classification: a backslash continuation, a multi-byte comment or
//! string marker, a wide literal, a preprocessor marker line, a newline's
//! records, and the fall-through that reads a number, an identifier, an
//! operator or a single character. They live here so the driver stays a
//! readable dispatch and each file stays under the line cap; the split is
//! structural, not behavioural, and every helper keeps the C's order.
//!
//! Every helper takes the worker id first and asserts it; none allocates. The
//! text a helper emits is the engine's `lex_yytext` or a bounded stack buffer,
//! exactly as in the driver.

const std = @import("std");
const assert = std.debug.assert;
const character = @import("character.zig");
const directive = @import("directive.zig");
const emit = @import("emit.zig");
const engine = @import("engine.zig");
const name = @import("name.zig");
const number = @import("number.zig");
const operator = @import("operator.zig");
const source = @import("source.zig");
const string_literal = @import("string_literal.zig");
const profile_mod = @import("zibra_profile");

/// A backslash: a line continuation, or a token of its own. The C returns 1
/// after the token, which the engine treats as "call me again".
pub fn backslash(cid: c_int) ?c_int {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    const n = source.nextchar(cid);
    if (n == '\n') return null;
    source.pushback(n, cid);
    source.set_text("\\", cid);
    emit.emit_single(source.text(cid), cid);
    assert(source.text(cid).len == 1);
    return 1;
}

/// True when the bytes after `n` spell `marker`; otherwise they are pushed
/// back and the marker does not start here.
pub fn consumed(cid: c_int, marker: []const u8) bool {
    assert(cid >= 0);
    assert(marker.len >= 2 and marker.len <= 4);
    var tail: [4]c_int = @splat(0);
    var used: usize = 0;
    var ok = true;
    while (used < marker.len - 1) {
        const n = source.nextchar(cid);
        tail[used] = n;
        used += 1;
        if (n != marker[used]) {
            ok = false;
            break;
        }
    }
    if (ok) return true;
    while (used > 0) {
        used -= 1;
        source.pushback(tail[used], cid);
    }
    return false;
}

/// The C's `case 'L'`: `L"` and `L'` are an `ident L` plus the literal, and
/// anything else makes `L` an ordinary identifier.
pub fn wide_literal(cid: c_int) bool {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    const n = source.nextchar(cid);
    if (n == '"') {
        emit.emit(.ident, "L", cid);
        string_literal.scan(cid, '"');
        emit.emit(string_literal.class_of(cid, '"'), source.text(cid), cid);
        return true;
    }
    if (n == '\'') {
        string_literal.scan(cid, '\'');
        emit.emit(string_literal.class_of(cid, '\''), source.text(cid), cid);
        return true;
    }
    source.pushback(n, cid);
    return false;
}

/// A quote: a marker line inside a preprocessor line, a triple-quoted literal
/// when the mode declares one, or a string/character literal.
pub fn quoted(cid: c_int, which: c_int) ?c_int {
    assert(cid >= 0);
    assert(which == '"' or which == '\'');
    if (which == '"' and engine.at(cid).lex_preprocessing == 1) {
        marker_line(cid);
        return null;
    }
    if (which == '"' and string_literal.triple_enabled(cid) and triple_ahead(cid)) {
        string_literal.scan_triple(cid);
        // The C's `triple_quoted` reports its own token; the text is ready.
        emit.emit(.str, source.text(cid), cid);
        return null;
    }
    string_literal.scan(cid, which);
    emit.emit(string_literal.class_of(cid, which), source.text(cid), cid);
    return null;
}

/// True when the two bytes after a `"` are also `"`, having pushed them back
/// when they are not: the C reads both and pushes both.
pub fn triple_ahead(cid: c_int) bool {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    const first = source.nextchar(cid);
    if (first != '"') {
        source.pushback(first, cid);
        return false;
    }
    const second = source.nextchar(cid);
    if (second != '"') {
        source.pushback(first, cid);
        source.pushback(second, cid);
        return false;
    }
    return true;
}

/// The `# <line> "<file>"` marker a preprocessor line starts with, C's
/// `case '"'` inside `lex_preprocessing == 1`: read the name, remember which
/// `1`..`4` flags followed it, then move the file and line.
pub fn marker_line(cid: c_int) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    const state = engine.at(cid);
    string_literal.scan(cid, '"');
    var buffer: [engine.output_max + 64]u8 = @splat(0);
    const text = emit.marker(state.lex_lineno, source.text(cid), &buffer, cid);
    assert(text.len >= 2);
    @memset(state.lex_cpp[0..], 0);
    if (engine.no_cpp != 0) {
        skip_to_newline(cid);
    } else {
        read_flags(cid);
    }
    directive.set_line(@ptrCast(&buffer[0]), cid);
    emit.line(cid);
    state.lex_preprocessing = 0;
    @memset(state.lex_cpp[0..], 0);
    assert(state.lex_preprocessing == 0);
}

/// Skips to the end of the line, leaving the newline consumed.
pub fn skip_to_newline(cid: c_int) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    var n = source.nextchar(cid);
    while (n != engine.eof and n != '\n') n = source.nextchar(cid);
    assert(n == engine.eof or n == '\n');
}

/// Reads the `1`..`4` flags after a marker line's file name. Any other digit
/// trips the C's assertion and still must, so it does.
pub fn read_flags(cid: c_int) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    const state = engine.at(cid);
    var n: c_int = 0;
    while (true) {
        n = source.nextchar(cid);
        if (character.is_digit(n)) {
            assert(n > '0' and n < '5');
            const slot: usize = @intCast(n - '0');
            assert(slot < state.lex_cpp.len);
            state.lex_cpp[slot] = 1;
        } else if (!character.is_space(n) and n != engine.eof and n != '\n') {
            skip_to_newline(cid);
            return;
        }
        if (n == engine.eof or n == '\n') return;
    }
}

/// A newline: the line record, then the `EOL` and whitespace records a
/// statement-per-line mode asks for.
pub fn newline(cid: c_int) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    const state = engine.at(cid);
    const profile = profile_mod.for_run();
    emit.line(cid);
    const wanted = state.lex_preprocessing == 2 or engine.eol != 0 or
        (profile.statement_eol and state.lex_roundb == 0);
    if (wanted) {
        emit.emit(.cpp, "EOL", cid);
        if (profile.statement_eol) whitespace(cid);
    }
    state.lex_preprocessing = 0;
    assert(state.lex_preprocessing == 0);
}

/// Reports the indentation of the line that follows an `EOL`, C `whitespace`:
/// a quoted run where a tab is four spaces.
pub fn whitespace(cid: c_int) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    var buffer: [engine.output_max]u8 = @splat(0);
    var used: usize = 1;
    buffer[0] = '"';
    while (true) {
        const n = source.nextchar(cid);
        if (n == ' ' or n == '\t') {
            const expansion: []const u8 = if (n == ' ') " " else "    ";
            // The C's `strcat` had no bound; the record has one.
            if (used + expansion.len < buffer.len - 1) {
                @memcpy(buffer[used..][0..expansion.len], expansion);
                used += expansion.len;
            }
            continue;
        }
        source.pushback(n, cid);
        buffer[used] = '"';
        emit.emit(.cpp, buffer[0 .. used + 1], cid);
        break;
    }
    assert(used < buffer.len - 1);
}

/// Everything that is not whitespace, a comment, a quote or a backslash:
/// `.` before digits, numbers, `@>` file names, identifiers, operators, and
/// single-character tokens.
pub fn rest(cid: c_int, n: c_int) ?c_int {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    var at = n;
    if (at == '.') {
        const next = source.nextchar(cid);
        // A `.` as the last byte of the input ends the scan and emits nothing.
        if (next == engine.eof) return 0;
        source.pushback(next, cid);
        if (!character.is_digit(next)) {
            at = '.';
            return punctuator(cid, at);
        }
        at = '.';
        return number_token(cid, at);
    }
    if (character.is_digit(at)) return number_token(cid, at);
    if (at == '@') return at_file_name(cid);
    if (character.is_alpha(at) or at == '_') {
        name.scan(cid, at);
        return null;
    }
    return punctuator(cid, at);
}

/// A number, unless it is a plain integer inside a preprocessor line, which is
/// a line number rather than a token.
pub fn number_token(cid: c_int, c: c_int) ?c_int {
    assert(cid >= 0);
    assert(character.is_digit(c) or c == '.');
    const class = number.scan(cid, c);
    const state = engine.at(cid);
    if (class == .const_int and state.lex_preprocessing == 1 and engine.no_cpp == 0) {
        state.lex_lineno = decimal_of(source.text(cid), cid);
        return null;
    }
    emit.emit(class, source.text(cid), cid);
    return null;
}

/// `atoi` of a literal the lexer just read. The C used `atoi`, whose overflow
/// is undefined; this refuses to overflow and clamps, which no line number in
/// a real preprocessor output can reach.
pub fn decimal_of(text: []const u8, cid: c_int) i32 {
    assert(cid >= 0);
    assert(text.len >= 1);
    assert(character.is_digit(text[0]));
    var value: i64 = 0;
    for (text) |byte| {
        if (!character.is_digit(byte)) break;
        value = @min(value * 10 + @as(i64, @intCast(byte - '0')), std.math.maxInt(i32));
    }
    assert(value >= 0 and value <= std.math.maxInt(i32));
    return @intCast(value);
}

/// `@>` followed by a file name on the rest of the line: a concatenated input
/// names the file it came from. Anything else is a `@` token.
pub fn at_file_name(cid: c_int) ?c_int {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    const n = source.nextchar(cid);
    if (n != '>') {
        source.pushback(n, cid);
        source.set_text("@", cid);
        emit.emit_single(source.text(cid), cid);
        return null;
    }
    source.set_text("", cid);
    var m: c_int = 0;
    var at = source.nextchar(cid);
    while (at != '\n' and at != engine.eof) {
        m = source.append(at, m, cid);
        at = source.nextchar(cid);
    }
    source.terminate(m, cid);
    if (m > 0) {
        const file = source.text(cid);
        directive.rename_file(file, cid);
    }
    return null;
}

/// An operator when `c` starts one, otherwise a single-character token.
pub fn punctuator(cid: c_int, c: c_int) ?c_int {
    assert(cid >= 0);
    assert(c >= -128 and c <= 127);
    if (operator.scan(cid, c)) |text| {
        emit.emit(.oper, text, cid);
        return null;
    }
    if (c == engine.eof) return 0;
    source.set_text("", cid);
    const m = source.append(c, 0, cid);
    source.terminate(m, cid);
    emit.emit_single(source.text(cid), cid);
    assert(m == 1);
    return null;
}

/// Raw-text mode (`-text`): every whitespace-separated word, without classes,
/// The text dump `-text` prints instead of building tokens.
pub fn dump(cid: c_int) void {
    assert(cid >= 0);
    assert(engine.Ctok != 0);
    const state = engine.at(cid);
    engine.report(
        engine.stdout(),
        "line\t{d}\t{s}\n",
        .{ state.lex_lineno, source.text(cid) },
    );
    assert(state.lex_lineno >= 0);
}

/// The byte after `@`, pushed back; `t_lex` only needs to know whether it is
/// `>`, and the real reader runs afterwards.
pub fn tonext(cid: c_int) c_int {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    const n = source.nextchar(cid);
    source.pushback(n, cid);
    return n;
}
