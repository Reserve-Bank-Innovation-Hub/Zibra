// SPDX-License-Identifier: Apache-2.0

//! Quoted literals: strings, characters, triple-quoted strings, and the `ticks`
//! extension.
//!
//! Four forms exist in the pinned lexer, and all four are here:
//!
//!   * `"..."` and `'...'`, read by `char_or_str`: a backslash takes the next
//!     byte with it, the closing quote ends the literal, and a newline ends it
//!     with a warning under `-v` and no error status;
//!   * Python's `"""..."""`, read by `triple_quoted`, which is the odd one: the
//!     C appends the byte it just read *three* times when that byte is `"`, so
//!     the first `"` of a closing `"""` ends the literal and the other two are
//!     read again as an empty string. That is what the engine has always done,
//!     so it is what this module does;
//!   * the `L"`/`L'` prefix, which the main loop splits into an `ident L` token
//!     and the literal;
//!   * `ticks on`, a Zibra extension (not Cobra's): a `'` that does not open a
//!     one-character literal becomes a token of its own, so Rust lifetimes and
//!     Ada attributes read as ticks. It is reproduced from the generated unit
//!     byte for byte, because `-ticks on` is part of the engine's behaviour and
//!     the extension tests compare it.
//!
//! Which quote opens a literal is not descriptor data, and the reason is the
//! engine's own output: Cobra classifies every `'...'` as `chr`, including in
//! Python, where the descriptor says `'` is a string delimiter and there is no
//! character literal. Following the descriptor would change `-tok` output, so
//! the pinned rule wins; the divergence is recorded in `docs/stream2.md`. What
//! *is* descriptor data is `triple_quotes`, which only a mode that declares it
//! enables.
//!
//! Bounds: a literal is truncated at the engine's text limit by
//! `source.append`; the scan stops at end of input.

const std = @import("std");
const assert = std.debug.assert;
const engine = @import("engine.zig");
const source = @import("source.zig");
const profile_mod = @import("zibra_profile");
const token_class = @import("zibra_token_class");

/// The engine's `ticks on` switch, exported where the generated unit exported
/// it (`cobra_lib.c` sets it from a rule script). A global because the
/// extension is a process-wide setting, exactly as in the C.
pub export var zibra_lex_ticks: c_int = 0;

/// Reads the literal opened by `which` (`"` or `'`), leaving its text in the
/// worker's buffer. A lone tick under `ticks on` leaves a one-byte text.
pub fn scan(cid: c_int, which: c_int) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    assert(which == '"' or which == '\'');
    if (lone_tick(cid, which)) return;
    source.set_text("", cid);
    var m = source.append(which, 0, cid);
    while (true) {
        const n = source.nextchar(cid);
        if (n == engine.eof) break;
        m = source.append(n, m, cid);
        if (n == '\\') {
            const escaped = source.nextchar(cid);
            m = source.append(escaped, m, cid);
            assert(m >= 1);
            continue;
        }
        if (n == which) break;
        if (n == '\n') {
            report_unterminated(cid);
            break;
        }
    }
    source.terminate(m, cid);
    assert(source.text(cid).len >= 1);
}

/// The class a finished literal has: `str` for `"`, `chr` for `'`, and `oper`
/// for a lone tick when `ticks on` is set.
pub fn class_of(cid: c_int, which: c_int) token_class.TokenClass {
    assert(cid >= 0);
    assert(which == '"' or which == '\'');
    if (which == '"') return .str;
    const text = source.text(cid);
    assert(text.len >= 1);
    if (zibra_lex_ticks != 0 and text.len == 1 and text[0] == '\'') return .oper;
    return .chr;
}

/// True when the mode's baseline or any selected descriptor declares
/// triple-quoted strings, i.e. when `"""` opens a literal.
pub fn triple_enabled(cid: c_int) bool {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    return profile_mod.for_run().triple_quotes;
}

/// Reads a `"""` literal, C `triple_quoted`, including its triple-append
/// quirk: a `"` is appended three times and ends the literal.
pub fn scan_triple(cid: c_int) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    source.set_text("\"\"\"", cid);
    var m: c_int = 3;
    while (true) {
        const n = source.nextchar(cid);
        if (n == engine.eof) break;
        m = source.append(n, m, cid);
        if (n != '"') continue;
        m = source.append(n, m, cid);
        m = source.append(n, m, cid);
        source.terminate(m, cid);
        return;
    }
    source.terminate(m, cid);
    assert(source.text(cid).len >= 3);
}

/// The warning the C printed for a literal ended by a newline, under `-v`.
fn report_unterminated(cid: c_int) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    if (engine.verbose == 0) return;
    const state = engine.at(cid);
    engine.report(
        engine.stderr(),
        "{s}:{d}: error: unterminated string or character constant\n",
        .{ source.c_text(state.lex_fname, engine.text_max), state.lex_lineno },
    );
    assert(state.lex_lineno >= 0);
}

// --- `ticks on`, the Zibra extension --------------------------------------

/// What a `'` turned out to be under `ticks on`.
const Tick = enum {
    /// A lone tick: a token of its own, class `oper`.
    lone,
    /// A quoted character literal: read by the normal path.
    literal,
    /// Ada's `'''` attribute form: one three-byte literal.
    quoted_tick,
};

/// True when a lone tick was emitted into the buffer instead of a literal.
fn lone_tick(cid: c_int, which: c_int) bool {
    assert(cid >= 0);
    assert(which == '"' or which == '\'');
    if (zibra_lex_ticks == 0 or which != '\'') return false;
    const state = engine.at(cid);
    // At most five bytes are read ahead and pushed back, and the pushback
    // stack holds seven. A deeper stack keeps Cobra's literal reading.
    if (state.lex_pcnt > 2) return false;
    var ahead: [5]c_int = undefined;
    var taken: usize = 0;
    const kind = tick_kind(cid, &ahead, &taken);
    assert(taken <= ahead.len);
    if (kind == .quoted_tick) {
        assert(taken == 2);
        source.write_at(0, '\'', cid);
        source.write_at(1, '\'', cid);
        source.write_at(2, '\'', cid);
        source.terminate_at(3, cid);
        return true;
    }
    var index = taken;
    while (index > 0) {
        index -= 1;
        source.pushback(ahead[index], cid);
    }
    if (kind == .literal) return false;
    source.write_at(0, '\'', cid);
    source.terminate_at(1, cid);
    return true;
}

/// Reads what follows a tick into `ahead`: a literal is a backslash, or one
/// UTF-8 code point followed by a closing tick.
fn tick_kind(cid: c_int, ahead: *[5]c_int, taken: *usize) Tick {
    assert(cid >= 0);
    assert(taken.* == 0);
    const first = tick_next(cid, ahead, taken) orelse return .lone;
    if (first == '\\') return .literal;
    const lead: u8 = @truncate(@as(c_uint, @bitCast(first)));
    var width: usize = 1;
    if (lead >= 0xc0) width = 2;
    if (lead >= 0xe0) width = 3;
    if (lead >= 0xf0) width = 4;
    for (1..width) |_| {
        const next = tick_next(cid, ahead, taken) orelse return .lone;
        const byte: u8 = @truncate(@as(c_uint, @bitCast(next)));
        if (byte & 0xc0 != 0x80) return .lone;
    }
    const closer = tick_next(cid, ahead, taken) orelse return .lone;
    if (closer != '\'') return .lone;
    // The lookahead read the code point and its closing tick, at least.
    assert(taken.* >= 2);
    return if (first == '\'') .quoted_tick else .literal;
}

/// One byte of tick lookahead; null at end of input or a newline.
fn tick_next(cid: c_int, ahead: *[5]c_int, taken: *usize) ?c_int {
    assert(cid >= 0);
    assert(cid >= 0);
    assert(taken.* < ahead.len);
    const n = source.nextchar(cid);
    if (n == engine.eof) return null;
    ahead[taken.*] = n;
    taken.* += 1;
    if (n == '\n') return null;
    return n;
}
