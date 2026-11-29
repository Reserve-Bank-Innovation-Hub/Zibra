// SPDX-License-Identifier: Apache-2.0

//! `ticks on|off`'s re-read: the engine half of the Zibra extension.
//!
//! A rule script runs after the input has been read, so turning `ticks` on or
//! off cannot change the tokens already in memory. `pre_scan.zig` handles the
//! command and calls `zibra_relex_input`, which throws the token lists away and
//! repeats everything `main` does after a first read: rescan the files, run the
//! post-read passes, split the comment stream, then the document or Python pass
//! and the `-prune` pass. The result is the same stream a first read with the
//! new setting would have produced.
//!
//! `tools/extend.zig` still emits this body for the replay oracle, whose
//! reference tree must stay byte-identical; `tools/patch_prep.zig` removes it
//! from the copy the engine builds, so this function is the only definition of
//! the symbol. `src/library/pre_scan.zig` declares it `extern`.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const comments = @import("comments.zig");
const html = @import("html.zig");
const pattern = @import("zibra_pattern").abi;
const prune = @import("prune.zig");
const python = @import("python.zig");
const state = @import("state.zig");

/// A source token: `struct Prim` from cobra_prim.h.
const Prim = pattern.prim;

/// The token list's head and tail, `cobra_prim.c`'s `prim` and `plst`.
extern var prim: ?*Prim;
extern var plst: ?*Prim;

/// `cobra_lex.c`'s `rescan`: read every input file again from the start.
extern fn rescan() void;

/// `zibra_relex_input`: rebuild the token stream for a changed lexer setting.
///
/// Switching back from the comment stream to the source stream prints the C's
/// warning first, exactly as `comments_or_source` does.
pub export fn zibra_relex_input() callconv(.c) void {
    if (comments.s_prim != null) {
        _ = abi.fprintf(abi.stderr(), "warning: switching back to source stream\n");
        comments.comments_or_source(0);
    }
    // `comments_or_source` leaves the source stream in charge.
    assert(comments.s_prim == null);
    comments.cmnt_head = null;
    comments.cmnt_tail = null;
    prim = null;
    plst = null;
    abi.count = 0;
    rescan();
    abi.post_process(1);
    comments.strip_comments_and_renumber(1);
    if (state.html != 0) {
        html.handle_html();
    } else if (state.python != 0) {
        python.handle_python();
    }
    if (state.pruneifzero != 0) prune.prune_if_zero();
    // The comment list is built from both ends at once: either both are set
    // (input carried comments) or neither is.
    assert((comments.cmnt_head == null) == (comments.cmnt_tail == null));
}
