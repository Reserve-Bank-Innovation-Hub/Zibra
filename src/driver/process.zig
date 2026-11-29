// SPDX-License-Identifier: Apache-2.0

//! The per-file driver: what the engine does to one source file.
//!
//! `process` is the whole file loop in the C: it clears the worker's
//! preprocessing markers, reads the file (`line`), then drains the lexer —
//! either through `c_lex` token by token, or all at once through `t_lex` in
//! `-text` mode — and appends the `EOF` token unless `-eof` turned it off.
//! Only `c_lex` returns the bracket-imbalance result (`sanitycheck`), which is
//! why the two modes do not share the tail.
//!
//! `ini_pre` resets the four per-worker token-stream pointers before a file is
//! read; `set_textmode` and `set_tmpname` are the two option-driven helpers the
//! streaming and `-recursive` paths call.
//!
//! Nothing here allocates: every buffer belongs to the lexer (`Pre`) or the
//! temporary-file name the caller passed. `set_tmpname` writes into `s`, and
//! `s` must have room for `n` bytes including the NUL.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const lex = @import("zibra_lex");

/// Processes one file for worker `cid`, returning `sanitycheck`'s result in
/// token mode (zero in text mode).
pub fn process(cid: c_int) c_int {
    assert(cid >= 0);
    assert(cid < abi.Ncore);
    const state = lex.engine.at(cid);
    // The C's `memset(Px.lex_cpp, 0, sizeof Px.lex_cpp)`: the preprocessing
    // markers of the previous file must not leak into this one.
    @memset(state.lex_cpp[0..], 0);
    abi.line(cid);
    if (abi.textmode != 0) {
        abi.t_lex(cid);
        if (abi.eof != 0) abi.add_eof(cid);
        return 0;
    }
    while (abi.c_lex(cid) > 0) {}
    if (abi.eof != 0) abi.add_eof(cid);
    return abi.sanitycheck(cid);
}

/// Resets worker `cid`'s token stream before its next file.
pub fn ini_pre(cid: c_int) void {
    assert(cid >= 0);
    assert(cid < abi.Ncore);
    const state = lex.engine.at(cid);
    state.lex_count = abi.count;
    state.lex_plst = null;
    state.lex_prim = null;
    state.lex_last = null;
}

/// Switches the whole run to text tokens; the streaming reader calls this
/// once, so it prints its notice once.
pub fn set_textmode() void {
    abi.textmode = 1;
    _ = abi.printf("stream mode: text\n");
}

/// Fills `s` with `/tmp/<tag>_XXXXXX` and creates the file; a failure only
/// warns, because the caller can still run without the temporary file.
pub fn set_tmpname(s: [*c]u8, tag: [*c]const u8, n: c_int) void {
    assert(s != null);
    assert(tag != null);
    assert(n > 0);
    const size: usize = @bitCast(@as(isize, n));
    _ = abi.snprintf(s, size, "/tmp/%s_XXXXXX", tag);
    const descriptor = abi.mkstemp(s);
    if (descriptor < 0) {
        _ = abi.fprintf(abi.stderr(), "warning: cannot create tmpfile '%s'\n", tag);
    } else {
        _ = abi.close(descriptor);
    }
}
