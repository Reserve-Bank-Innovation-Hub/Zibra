// SPDX-License-Identifier: Apache-2.0

//! One line of preprocessor output, turned into tokens.
//!
//! The lexer formats each token as a line and hands it here; the C's
//! `process_line` decides what the line is and then calls the builder:
//!
//!   * `-tok` (`Ctok`) echoes the line instead of tokenising it;
//!   * empty lines, the GCC markers for built-in and command-line headers, and
//!     anything longer than the C's 3,000-byte scratch buffer are dropped;
//!   * `line\t<n>\t<file>` is the `#line` marker the preprocessor emits. It
//!     carries the file and line number every diagnostic later prints, so the
//!     two `assert`s that check it against the record are kept with the C's
//!     own positions;
//!   * a file named `.h` is skipped under `-headers off`, and a file already
//!     read (`lex_dontcare`) is skipped unless `-v` or `-nocpp`;
//!   * a line with no tab in it is a single token (`single`), otherwise
//!     `<class>\t<length>\t<text>` (`triple`), split by `nxt_field`.
//!
//! The newline is removed in place before either form knows about it, except
//! for `cmnt` lines, whose text keeps its newline — that is the C's rule and the
//! comment stream depends on it.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const brackets = @import("brackets.zig");
const builder = @import("builder.zig");

const Pre = abi.Pre;

/// C `"line"`: the `#line` marker's first word.
const line_word = "line";
/// The two GCC markers that name no real file.
const builtin_marker = "<built-in>";
const command_line_marker = "<command-line>";

/// C `process_line`: one formatted line for worker `cid`.
pub export fn process_line(arg_buf: [*c]u8, arg_cid: c_int) void {
    assert(arg_cid >= 0);
    assert(arg_cid < abi.Ncore);
    if (abi.Ctok != 0) {
        _ = abi.printf("%s\n", arg_buf);
        return;
    }
    if (drop_line(arg_buf)) return;
    abi.c_assert(
        arg_cid >= 0 and arg_cid < abi.Ncore,
        "cid >= 0 && cid < Ncore",
        747,
        "process_line",
    );
    assert(arg_buf != null);
    const record = abi.worker(arg_cid);
    if (abi.starts_with(arg_buf, line_word)) {
        note_position(record, arg_buf);
        return;
    }
    if (abi.no_headers != 0 and abi.strstr(record.lex_fname, ".h") != null) return;
    if (record.lex_dontcare != 0 and abi.verbose == 0 and abi.no_cpp == 0) return;
    const newline = abi.strchr(arg_buf, '\n');
    if (newline != null and abi.strncmp(arg_buf, "cmnt", 4) != 0) newline.* = 0;
    if (abi.strchr(arg_buf, '\t') == null) {
        brackets.single(arg_buf, arg_cid);
    } else {
        triple(arg_buf, arg_cid);
    }
    assert(arg_buf != null);
}

/// The C's opening filter: lines the preprocessor emits but Cobra ignores.
fn drop_line(line: [*c]u8) bool {
    assert(abi.field_max == 3000);
    if (line == null) return true;
    if (line[0] == '\n' or line[0] == 0) return true;
    if (abi.strstr(line, builtin_marker) != null) return true;
    if (abi.strstr(line, command_line_marker) != null) return true;
    return abi.strlen(line) > abi.field_max;
}

/// C's `line\t<n>\t<file>` branch: check and adopt the reported position.
///
/// The C reads the number and the first word of the name with `sscanf`, checks
/// the number against the record, then replaces the scratch text with
/// everything after the *last* tab so a name containing spaces survives.
fn note_position(record: *Pre, line: [*c]u8) void {
    assert(line != null);
    assert(record.lex_count >= 0);
    var number: c_int = 0;
    var scratch: [abi.field_max]u8 = undefined;
    const matched = abi.sscanf(
        line,
        "line\t%d\t%s",
        &number,
        @as([*c]u8, @ptrCast(&scratch)),
    );
    if (matched != 2) return;
    abi.c_assert(record.lex_lineno == number, "Px.lex_lineno == y", 751, "process_line");
    const tab = abi.strrchr(line, '\t');
    assert(tab != null);
    _ = abi.strncpy(
        @ptrCast(&scratch),
        tab + 1,
        abi.field_max - 1,
    );
    abi.c_assert(
        abi.strcmp(record.lex_fname, @ptrCast(&scratch)) == 0,
        "strcmp(Px.lex_fname, z) == 0",
        754,
        "process_line",
    );
    assert(record.lex_lineno == number);
}

/// C `triple`: `<class>\t<length>\t<text>`, the class being the first field.
fn triple(arg_buf: [*c]u8, cid: c_int) void {
    abi.c_assert(cid >= 0 and cid < abi.Ncore, "cid >= 0 && cid < Ncore", 623, "triple");
    assert(arg_buf != null);
    assert(abi.strchr(arg_buf, '\t') != null);
    const first = nxt_field(arg_buf, cid);
    if (first == null) {
        // Unreachable: the caller only gets here when the line has a tab.
        const record = abi.worker(cid);
        _ = abi.printf("cannot happen? %s:%d\n", record.lex_fname, record.lex_lineno);
        return;
    }
    const text = nxt_field(first, cid);
    if (text != null) _ = builder.new_prim(text, arg_buf, cid);
    assert(abi.worker(cid).lex_count >= 0);
}

/// C `nxt_field`: cut `s` at its first tab, returning the text after it.
pub fn nxt_field(arg_s: [*c]u8, cid: c_int) [*c]u8 {
    abi.c_assert(cid >= 0 and cid < abi.Ncore, "cid >= 0 && cid < Ncore", 570, "nxt_field");
    assert(arg_s != null);
    assert(cid >= 0);
    const tab = abi.strchr(arg_s, '\t');
    if (tab == null) {
        const record = abi.worker(cid);
        _ = abi.fprintf(
            abi.stderr(),
            "%s:%d: cnt %d: bad input '%s'\n",
            record.lex_fname,
            record.lex_lineno,
            record.lex_count,
            arg_s,
        );
        return null;
    }
    tab.* = 0;
    assert(@intFromPtr(tab) >= @intFromPtr(arg_s));
    return tab + 1;
}

comptime {
    // The C's scratch buffer splits a line at one tab, so the bound is exact.
    assert(abi.field_max == 3000);
    assert(line_word.len == 4);
}
