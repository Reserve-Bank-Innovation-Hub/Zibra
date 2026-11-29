// SPDX-License-Identifier: Apache-2.0

//! Rereading the input: `rescan`, `prep_pre` and `rem_file`.
//!
//! Three entry points bracket a run of the preprocessor:
//!
//!   * `prep_pre` is the start-up call: it takes the heap, allocates one `Pre`
//!     per worker, and points every worker at `stdin` before any file is named;
//!   * `rem_file` records a name from the command line, after its `-D`/`-I`/`-U`
//!     words have been cut off, in bucket 0 of the global table — the command
//!     line's names are always the first ones `get_file` hands out;
//!   * `rescan` runs the whole read again: it resets each worker, clears the
//!     `Pre` table and the file cursor, reads every file again, empties the
//!     table and finally merges with `post_process(1)`, which replaces the
//!     chain instead of appending to it.
//!
//! `rescan` is what `|` (pipe through a shell command) and `!</` re-read an
//! input after it has changed, so it must leave the engine in exactly the state
//! a fresh run would. The preprocessing words in slot 0 are saved and restored
//! around the pass because reading a file may replace them.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const merge = @import("merge.zig");
const state = @import("state.zig");
const table = @import("table.zig");

const Files = abi.Files;
const Pre = abi.Pre;

/// C `rescan`: read every named file again and replace the token chain.
pub export fn rescan() void {
    assert(abi.Ncore > 0);
    const words = abi.get_preproc(0);
    assert(words != null);
    var cid: c_int = 0;
    while (cid < abi.Ncore) : (cid += 1) abi.ini_pre(cid);
    clear_workers();
    table.reset_fp();
    abi.par_scan();
    table.clr_files();
    abi.set_preproc(words, 0);
    merge.post_process(1);
    assert(state.prim == state.cur);
}

/// C's `memset(pre, 0, Ncore * sizeof(Pre))`: every worker record is reused,
/// so the table itself is kept and only its contents are cleared.
fn clear_workers() void {
    assert(abi.Ncore > 0);
    assert(state.pre != null);
    const bytes = @as(usize, @intCast(abi.Ncore)) * @sizeOf(Pre);
    assert(bytes <= 64 * 1024 * 1024);
    _ = abi.memset(@ptrCast(state.pre), 0, bytes);
    assert(state.pre[0].lex_count == 0);
}

/// C `prep_pre`: the heap, the worker records and their starting position.
pub export fn prep_pre() void {
    assert(abi.Ncore > 0);
    if (abi.verbose > 1) _ = abi.printf("ini_heap()\n");
    abi.ini_heap();
    abi.ini_par();
    assert(state.pre != null);
    var cid: c_int = 0;
    while (cid < abi.Ncore) : (cid += 1) {
        const record = abi.worker(cid);
        record.lex_lineno = 1;
        record.lex_fname = @constCast("stdin");
    }
    assert(state.pre[0].lex_lineno == 1);
}

/// C `rem_file`: record a command-line file name with its current words.
pub export fn rem_file(arg_s: [*c]u8, arg_cid: c_int) void {
    assert(arg_s != null);
    assert(arg_cid >= 0);
    assert(arg_cid < abi.Ncore);
    const words = abi.get_preproc(arg_cid);
    const name = abi.strip_directives(arg_s, arg_cid);
    assert(name != null);
    const memory = abi.emalloc(@sizeOf(Files), 72) orelse unreachable;
    const record: *Files = @ptrCast(@alignCast(memory));
    record.s = name;
    record.pp = abi.get_preproc(arg_cid);
    record.first_token = null;
    record.last_token = null;
    table.prepend(0, record);
    abi.set_preproc(words, arg_cid);
    assert(table.files[0] == record);
}

comptime {
    // The cleared table is `Ncore` records, and bucket 0 is where names go.
    assert(@sizeOf(Pre) > abi.field_max);
    assert(@sizeOf(Files) == 48);
    assert(abi.no_bucket == -1);
}
