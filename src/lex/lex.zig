// SPDX-License-Identifier: Apache-2.0

//! The lexer's driver: `c_lex`, `t_lex` and the two records the engine calls.
//!
//! `c_lex` is the loop of `cobra_lex.c`: read a byte, decide what it starts,
//! hand it to the module that knows (`comment`, `string_literal`, `number`,
//! `name`, `operator`), and emit what came back. The order of the decisions is
//! the C's order, because the order is behaviour: `#` is a comment in Python's
//! map *before* it is a directive; `"` inside a preprocessor line is a marker
//! line *before* it is a string; a `.` at end of input ends the scan and emits
//! nothing; and the language checks that used to be globals (`ada`, `python`,
//! `java`, `cplusplus`) are now the mode's data (`profile_mod.zig`).
//!
//! This module is the only place that names those decisions, and it names none
//! of them in terms of a language: every branch asks the profile.
//!
//! Why the driver stays a streaming loop rather than a token list: the engine
//! consumes tokens through `process_line` as they are produced, and a token
//! reaches it with the line and file that were current when it was scanned.
//! Buffering would have to reproduce `Pre`'s state anyway, and the C's
//! pushback decides where multi-byte operators end, so the stream is the
//! contract.
//!
//! Control plane and data plane: the assertions are on entry to each helper
//! (`cid` in range, mode resolved, buffer bounds) and inside the emit path;
//! the inner loops that walk bytes carry none, and process one byte per
//! iteration with no batch to size.
//!
//! Bounds: `whitespace` formats into `output_max` bytes like the C's
//! `char ws[NOUT]` did, and stops when it is full instead of overrunning; the
//! `@>` file-name reader keeps at most the engine's text limit.

const std = @import("std");
const assert = std.debug.assert;
const character = @import("character.zig");
const comment = @import("comment.zig");
const directive = @import("directive.zig");
const emit = @import("emit.zig");
const engine = @import("engine.zig");
const name = @import("name.zig");
const number = @import("number.zig");
const operator = @import("operator.zig");
const source = @import("source.zig");
const string_literal = @import("string_literal.zig");
const profile_mod = @import("zibra_profile");
const scan = @import("scan.zig");

/// The `line` record: called by the driver at every newline and by the engine
/// before each file.
pub export fn line(cid: c_int) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    emit.line(cid);
}

/// The `cpp EOF` record the engine asks for when `-eof` is on.
pub export fn add_eof(cid: c_int) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    emit.add_eof(cid);
}

/// Scans one file. Returns 0 at end of input, or 1 after a stray backslash,
/// which is what the C returns (and what makes the engine call it again).
pub export fn c_lex(cid: c_int) c_int {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    if (profile_mod.for_run().leading_eol) source.pushback('\n', cid);
    while (true) {
        const n = source.nextchar(cid);
        if (n == engine.eof) return 0;
        if (scan_one(cid, n)) |value| return value;
    }
}

/// Decides what the byte `n` starts. Returns a value for `c_lex` to return when
/// the scan is over, or null to keep going.
fn scan_one(cid: c_int, n: c_int) ?c_int {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    assert(n >= -128 and n <= 127);
    if (n == '\n') {
        scan.newline(cid);
        return null;
    }
    if (n == '\r') return null;
    if (n == '\\') return scan.backslash(cid);
    if (comment.starts_single(cid, n)) |marker| {
        comment.scan_line(cid, marker);
        return null;
    }
    if (comment.starts_block(cid, n)) |opener| {
        if (scan.consumed(cid, opener)) {
            comment.scan_block(cid, opener);
            return null;
        }
    }
    if (comment.starts_long(cid, n)) |marker| {
        if (scan.consumed(cid, marker)) {
            comment.scan_line(cid, marker);
            return null;
        }
    }
    // A language without a directive list has no preprocessor, so `#` is an
    // operator there. Rust attributes (`#[derive(...)]`) otherwise lose the
    // character and the token stream no longer matches the source.
    const active = profile_mod.for_run();
    if (n == active.directive_marker and active.directive_count != 0) {
        const state = engine.at(cid);
        if (engine.parse_macros != 0) {
            // `-macros`: the rest of the line is one record.
            directive.scan_line(cid);
            return null;
        }
        if (state.lex_preprocessing == 0) {
            // The next identifier is a directive name; no token for the `#`.
            state.lex_preprocessing = 1;
            return null;
        }
    }
    if (n == 'L') {
        if (scan.wide_literal(cid)) return null;
    }
    if (n == '"') return scan.quoted(cid, '"');
    if (n == '\'') return scan.quoted(cid, '\'');
    if (n == ' ' or n == '\t') return null;
    return scan.rest(cid, n);
}

pub export fn t_lex(cid: c_int) void {
    assert(cid >= 0);
    assert(cid < engine.Ncore);
    while (true) {
        var n = source.nextchar(cid);
        var restart = false;
        while (n != engine.eof) {
            if (character.is_space(n)) {
                n = source.nextchar(cid);
                continue;
            }
            source.set_text("", cid);
            var m: c_int = 0;
            if (character.is_word(n)) {
                m = source.append(n, 0, cid);
                while (true) {
                    n = source.nextchar(cid);
                    if (n == engine.eof) break;
                    if (!character.is_word(n)) {
                        source.pushback(n, cid);
                        break;
                    }
                    m = source.append(n, m, cid);
                }
            } else if (n == '@' and scan.tonext(cid) == '>') {
                _ = scan.at_file_name(cid);
                restart = true;
                break;
            } else {
                m = source.append(n, 0, cid);
            }
            source.terminate(m, cid);
            if (engine.Ctok != 0) {
                scan.dump(cid);
            } else {
                engine.basic_prim(@ptrCast(&engine.at(cid).lex_yytext), cid);
            }
            n = source.nextchar(cid);
        }
        if (!restart) return;
    }
}
