// SPDX-License-Identifier: Apache-2.0

//! The file list: where file names come from, and the loops that consume them.
//!
//! Three sources feed the engine: the command line (`seq_scan` in sequence,
//! `ini_files` plus one worker loop per core in parallel), a file of names
//! (`prep_args`, `-F`), and the output of `find` (`-recursive`, whose result is
//! the `-F` file). Whatever the source, the C keeps one rule: each name goes
//! through `strip_directives`, because a name line may carry `-D`/`-I`/`-U`
//! words, and slot 0 of `Preproc` is restored after every file so one file's
//! words never leak into the next.
//!
//! Ownership: `prep_args` allocates the vector and the copied names with the
//! C's caller ids (111) and never frees them — the process is about to read
//! every file and exit, and `emalloc` has no free. `Recursive`'s temporary file
//! is removed by `clear_file_list` only when `-recursive` created it.
//!
//! Sequencing: a worker takes names under the engine's own lock
//! (`do_lock(cid, 5)`) so `-N` and `-N1` read the same files, just in a
//! different order. `renumber` then gives each worker's tokens one contiguous
//! sequence range before the streams are merged.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const cpp = @import("cpp.zig");
const typedefs = @import("typedefs.zig");
const lex = @import("zibra_lex");

/// `struct Prim` as `cobra_prim.h` declares it; `zibra_pattern.abi.prim` is
/// checked against the C offsets by `src/pattern/abi.zig`.
const Prim = @import("zibra_pattern").abi.prim;

/// Longest `-F` line the C reads, `char buf[512]`.
pub const line_max: usize = 512;

/// One name for worker `cid`, taken under the driver's lock.
pub fn get_work(cid: c_int) [*c]u8 {
    assert(cid >= 0);
    assert(cid < abi.Ncore);
    abi.do_lock(cid, 5);
    const name = abi.get_file(cid);
    abi.do_unlock(cid, 5);
    return name;
}

/// One worker's file loop: every name it is handed, then its typedef pass.
pub fn one_core(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    assert(arg != null);
    const worker: [*c]c_int = @ptrCast(@alignCast(arg));
    const cid = worker.*;
    assert(cid >= 0);
    assert(cid < abi.N_max);
    assert(abi.Preproc != null);
    const words = abi.Preproc[@intCast(cid)];
    while (true) {
        const name = get_work(cid);
        if (name == null) break;
        _ = abi.add_file(name, cid, 1);
        // `get_work`/`get_file` may replace this slot; the worker's words are
        // the ones it started with.
        abi.Preproc[@intCast(cid)] = words;
    }
    if (abi.handle_typedefs != 0) typedefs.typedefs(cid);
    return null;
}

/// Gives worker `cid`'s tokens sequence numbers starting at its pass base.
pub fn renumber(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    assert(arg != null);
    const index: [*c]c_int = @ptrCast(@alignCast(arg));
    const cid = index.*;
    assert(cid >= 0);
    assert(cid < abi.N_max);
    assert(abi.pass_arg != null);
    var sequence = abi.pass_arg[@intCast(cid)].start_nr;
    const worker = lex.engine.at(cid);
    const last: [*c]Prim = @ptrCast(@alignCast(worker.lex_plst));
    var token: [*c]Prim = @ptrCast(@alignCast(worker.lex_prim));
    while (token != null) : (token = @ptrCast(token.*.nxt)) {
        token.*.seq = sequence;
        sequence += 1;
        if (token == last) break;
    }
    return null;
}

/// Seeds the file queue from the command line before the workers start.
pub fn ini_files(argc: c_int, argv: [*c][*c]u8) void {
    assert(argc >= 0);
    assert(argv != null);
    assert(abi.Preproc != null);
    const words = abi.Preproc[0];
    if (abi.verbose != 0) {
        _ = abi.printf("%d files, using %d cores\n", argc, abi.Ncore);
    }
    var index: c_int = 1;
    while (index < argc) : (index += 1) {
        abi.rem_file(argv[@intCast(index)], 0);
        abi.Preproc[0] = words;
    }
}

/// Reads every command-line file for worker 0, in order.
pub fn seq_scan(argc: c_int, argv: [*c][*c]u8) void {
    assert(argc >= 0);
    assert(argv != null);
    assert(abi.Preproc != null);
    const words = abi.Preproc[0];
    if (abi.verbose > 1) _ = abi.printf("parse\n");
    abi.start_timer(0);
    var index: c_int = 1;
    while (index < argc) : (index += 1) {
        const name = cpp.strip_directives(argv[@intCast(index)], 0);
        _ = abi.add_file(name, 0, 1);
        abi.Preproc[0] = words;
    }
    abi.stop_timer(0, 0, "G");
}

/// Reads the names in `path` (one per line, `#` lines are comments) and
/// returns an `argv`-shaped vector whose first entry is `progname`. Returns
/// null on an unreadable file or a read error; `count` then holds the number of
/// entries, `0` when nothing could be read.
pub fn prep_args(path: [*c]const u8, count: [*c]c_int) [*c][*c]u8 {
    assert(path != null);
    assert(count != null);
    assert(abi.progname != null);
    count.* = 0;
    var file = abi.fopen(path, "r") orelse return null;
    var buffer: [line_max]u8 = undefined;
    var names: c_int = 0;
    while (abi.fgets(&buffer, @intCast(line_max), file) != null) {
        if (buffer[0] != '#') names += 1;
    }
    _ = abi.fclose(file);
    assert(names >= 0);
    const slots: usize = @intCast(names + 1);
    const vector: [*c][*c]u8 = @ptrCast(@alignCast(abi.emalloc(
        slots * @sizeOf([*c]u8),
        111,
    ).?));
    assert(vector != null);
    vector[0] = abi.progname;
    if (names == 0) {
        count.* = 1;
        return vector;
    }
    file = abi.fopen(path, "r") orelse return null;
    var filled: c_int = 1;
    while (filled <= names) : (filled += 1) {
        if (abi.fgets(&buffer, @intCast(line_max), file) == null) {
            _ = abi.fclose(file);
            return null;
        }
        if (buffer[0] == '#') {
            filled -= 1;
            continue;
        }
        trim_line_end(&buffer);
        const name: [*c]u8 = @ptrCast(@alignCast(abi.emalloc(
            abi.strlen(&buffer) + 1,
            111,
        ).?));
        assert(name != null);
        _ = abi.strcpy(name, &buffer);
        vector[@intCast(filled)] = name;
    }
    _ = abi.fclose(file);
    count.* = names + 1;
    return vector;
}

/// Removes every CR and LF as the C's `while ((q = strchr(buf,'\n')) ||
/// (q = strchr(buf,'\r'))) *q = 0;` does: the later of the two is cut first, so
/// a line ending in `\r\n` ends up cut at the `\r` as well.
fn trim_line_end(buffer: *[line_max]u8) void {
    assert(@as([*c]u8, buffer) != null);
    while (true) {
        var cut = abi.strchr(buffer, '\n');
        if (cut == null) cut = abi.strchr(buffer, '\r');
        if (cut == null) break;
        cut.* = 0;
    }
}

/// Removes `-recursive`'s temporary file list, if this run created one.
pub fn clear_file_list() void {
    if (abi.recursive != null and abi.file_list != null) {
        _ = abi.unlink(abi.file_list);
    }
}

/// `static short` high-water marks for the three per-core tables.
var t_idmax: c_short = 0;
var passmax: c_short = 0;
var premax: c_short = 0;

/// `ini_par`: (re)allocate the thread ids, the pass records and the `Pre`
/// table when `Ncore` grew past their current length.
pub fn ini_par() void {
    assert(abi.Ncore >= 1);
    assert(abi.N_max >= abi.Ncore);
    if (abi.t_id == null or abi.Ncore > t_idmax) {
        abi.t_id = @ptrCast(@alignCast(abi.emalloc(
            @as(usize, @intCast(abi.Ncore)) * @sizeOf(abi.pthread_t),
            23,
        ).?));
        if (abi.Ncore > t_idmax) t_idmax = @intCast(abi.Ncore);
    }
    if (abi.pass_arg == null or abi.Ncore > passmax) {
        abi.pass_arg = @ptrCast(@alignCast(abi.emalloc(
            @as(usize, @intCast(abi.Ncore)) * @sizeOf(abi.Pass),
            24,
        ).?));
        if (abi.Ncore > passmax) passmax = @intCast(abi.Ncore);
    }
    if (lex.engine.pre == null or abi.Ncore > premax) {
        lex.engine.pre = @ptrCast(@alignCast(abi.emalloc(
            @as(usize, @intCast(abi.Ncore)) * @sizeOf(lex.engine.Pre),
            25,
        ).?));
        if (abi.Ncore > premax) premax = @intCast(abi.Ncore);
    }
}

/// `par_scan`: read the files on `Ncore` workers, then renumber their streams.
pub fn par_scan() void {
    assert(abi.Ncore >= 1);
    ini_par();
    if (abi.verbose > 1) _ = abi.printf("parse\n");
    var index: c_int = 0;
    while (index < abi.Ncore) : (index += 1) {
        const slot: usize = @intCast(index);
        abi.pass_arg[slot].who = index;
        abi.start_timer(index);
        _ = abi.pthread_create(
            &abi.t_id[slot],
            null,
            one_core,
            @ptrCast(&abi.pass_arg[slot].who),
        );
    }
    index = 0;
    while (index < abi.Ncore) : (index += 1) {
        _ = abi.pthread_join(abi.t_id[@intCast(index)], null);
        abi.stop_timer(index, 0, "E");
    }
    if (abi.verbose > 1) _ = abi.printf("renumber\n");
    var sequence: c_int = 0;
    index = 0;
    while (index < abi.Ncore) : (index += 1) {
        if (abi.verbose > 1) _ = abi.printf("%d\t%d\n", index, sequence);
        abi.pass_arg[@intCast(index)].start_nr = sequence;
        const worker = lex.engine.at(index);
        if (worker.lex_plst != null) {
            const last: *Prim = @ptrCast(@alignCast(worker.lex_plst));
            sequence += last.seq + 1;
        }
    }
    if (abi.verbose > 1) _ = abi.printf("total:\t%d\n", sequence);
    index = 1;
    while (index < abi.Ncore) : (index += 1) {
        const slot: usize = @intCast(index);
        abi.pass_arg[slot].who = index;
        _ = abi.pthread_create(
            &abi.t_id[slot],
            null,
            renumber,
            @ptrCast(&abi.pass_arg[slot].who),
        );
    }
    index = 1;
    while (index < abi.Ncore) : (index += 1) {
        _ = abi.pthread_join(abi.t_id[@intCast(index)], null);
    }
}
