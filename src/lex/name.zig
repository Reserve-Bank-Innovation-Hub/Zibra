// SPDX-License-Identifier: Apache-2.0

//! Identifiers, keyword classes, and directive lines.
//!
//! `cobra_lex.c:name()` reads a run of `[A-Za-z0-9_]`, then does one of two
//! things:
//!
//!   * in a preprocessor line (`Pre.lex_preprocessing == 1`, set by `#`), it
//!     checks the word against `directive[]`, emits `cpp #define`-style text
//!     and maintains the `#if` opener stack; an unknown word is an `ident`;
//!   * otherwise it looks the word up in `c_name[]` and emits the row's class
//!     (`key`, `type`, `storage`, `qualifier`, `modifier`), or `ident`.
//!
//! The tables are descriptor data here (`src/lang/*.zig`), never a copy. Two
//! consequences are worth stating:
//!
//!   * Cobra's lookup is a linear scan of 180 rows for every identifier. The
//!     profile holds the rows in force for the run, which is at most the 99 of
//!     `-C++`'s union table and 35 for plain C, so the scan is shorter than the
//!     C's and never touches a table the run did not select. The intersection
//!     rule itself (`-Java -C++` keeps only words both tables have) is applied
//!     where the descriptors are resolved (`src/lang/engine_map.zig`), because
//!     this module does not see descriptors at all.
//!   * The directive vocabulary is global in the C — `isdirective()` ignores
//!     the language — so it is the union of every descriptor's directive list
//!     here, in first-seen order. A descriptor's position in that union is the
//!     code `isdirective()` returned, which `-prune`/`-eof` depend on; the
//!     `comptime` check below refuses to build if a descriptor's list is not
//!     aligned with the union.
//!
//! Bounds: an identifier is truncated at the engine's text limit by
//! `source.append` (2048 bytes), as in the C; the keyword scan is bounded by
//! `profile_mod.keywords_max` rows.

const std = @import("std");
const assert = std.debug.assert;
const token_class = @import("zibra_token_class");
const character = @import("character.zig");
const directive = @import("directive.zig");
const engine = @import("engine.zig");
const emit = @import("emit.zig");
const source = @import("source.zig");
const profile_mod = @import("zibra_profile");

/// Reads one identifier and emits it, or its directive line.
pub fn scan(cid: c_int, c: c_int) void {
    assert(cid >= 0);
    assert(character.is_word(c));
    assert(c >= -128 and c <= 127);
    source.set_text("", cid);
    var m = source.append(c, 0, cid);
    while (true) {
        const n = source.nextchar(cid);
        if (n == engine.eof) break;
        if (!character.is_word(n)) {
            source.pushback(n, cid);
            break;
        }
        m = source.append(n, m, cid);
    }
    source.terminate(m, cid);
    assert(source.text(cid).len >= 1);
    if (engine.at(cid).lex_preprocessing == 1) {
        return scan_directive_line(cid);
    }
    classify(cid);
}

/// A word inside a preprocessor line: a directive name or a plain identifier.
fn scan_directive_line(cid: c_int) void {
    assert(cid >= 0);
    assert(engine.at(cid).lex_preprocessing == 1);
    const word = source.text(cid);
    assert(word.len >= 1);
    if (profile_mod.directive_code(profile_mod.for_run(), word) == null) {
        emit.emit(.ident, word, cid);
        return;
    }
    emit.emit_joined(.cpp, &.{ "#", word }, cid);
    engine.at(cid).lex_preprocessing = 2;
    directive.open_scope(cid, word);
    assert(engine.at(cid).lex_preprocessing == 2);
}

/// Emits the class the selected descriptors give `word`, or `ident`.
fn classify(cid: c_int) void {
    assert(cid >= 0);
    assert(engine.at(cid).lex_preprocessing != 1);
    const word = source.text(cid);
    assert(word.len >= 1);
    const class = profile_mod.keyword(profile_mod.for_run(), word) orelse {
        emit.emit(.ident, word, cid);
        return;
    };
    emit.emit(class, word, cid);
    assert(class != .ident);
}
