// SPDX-License-Identifier: Apache-2.0

//! Reading one file into a worker's token stream, and slicing the stream into
//! per-core ranges.
//!
//! `add_file` is where a name becomes tokens: stdin is copied to a temporary
//! file first (so the preprocessor can be run on it), `-cpp` runs the
//! configured preprocessor into a second temporary file, and the lexer then
//! drains that file through `process`. The `-stream` window is enforced while
//! the stdin copy is read, and the C's `stream_margin` adjustment is reported
//! the same way.
//!
//! `set_ranges` divides the token list into `Ncore` contiguous windows and
//! `add_stream` re-reads the next window for `-stream`, carrying the bracket
//! state from one window to the next. Both allocate through the C's caller
//! ids, because `-MaxMem` accounting is compared with the reference.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const files = @import("files.zig");
const process_mod = @import("process.zig");
const lex = @import("zibra_lex");
const pattern = @import("zibra_pattern").abi;

/// A source token: `struct Prim` from cobra_prim.h.
const Prim = pattern.prim;
/// One worker's token window: `struct TokRange` from cobra_prim.h.
const TokRange = pattern.tok_range;

/// The per-core windows; reallocated when `Ncore` grows.
pub extern var tokrange: [*c][*c]TokRange;
/// The token list's head and tail.
pub extern var prim: ?*Prim;
pub extern var plst: ?*Prim;

/// `static short tokmaxrange`: the window table's current length.
var tokmaxrange: c_short = 0;
/// `static int warned` in `add_file`'s stdin branch.
var warned: c_int = 0;
/// `static long total_read` in the same branch.
var total_read: c_long = 0;
/// `static short` bracket state between `-stream` windows.
var carried_bracket: c_short = 0;
var carried_curly: c_short = 0;
var carried_round: c_short = 0;

/// `char buff[1024]`: the stdin copy buffer.
const buffer_max: usize = 1024;
/// `char fnm[32]` / `char tfn[32]`.
const name_max: usize = 32;
/// `O_RDONLY` is 0 on every target the engine builds for.
const o_rdonly: c_int = 0;

/// `add_file`: read `f` for worker `cid`, starting at line `slno`.
pub fn add_file(name: [*c]u8, cid: c_int, slno: c_int) c_int {
    assert(cid >= 0);
    assert(cid < abi.Ncore);
    assert(name != null);
    var f = name;
    const worker = lex.engine.at(cid);
    worker.lex_lineno = slno;
    worker.lex_fname = f;
    var fnm: [name_max]u8 = @splat(0);
    var stdin_name: [name_max]u8 = @splat(0);
    var line_count: c_int = 0;
    var from_stdin = false;
    var descriptor: c_int = -1;
    if (abi.strlen(f) == 0) {
        if (copy_stdin(&stdin_name, &line_count) == null) return 0;
        from_stdin = true;
        f = @ptrCast(&stdin_name);
    }
    if (abi.no_cpp != 0) {
        descriptor = abi.open(f, o_rdonly);
        if (descriptor < 0) {
            if (abi.view == 0) _ = abi.fprintf(abi.stderr(), "cannot open file '%s'\n", f);
            return 0;
        }
    } else {
        descriptor = preprocess(f, &fnm, cid);
        if (descriptor < 0) return 0;
    }
    worker.lex_yyin = descriptor;
    const imbalance = process_mod.process(cid);
    assert(worker.lex_pcnt == 0);
    _ = abi.close(worker.lex_yyin);
    if (abi.strlen(&fnm) > 0) _ = abi.unlink(&fnm);
    if (from_stdin) {
        _ = abi.unlink(f);
        return line_count;
    }
    abi.remember(f, imbalance, cid);
    return 1;
}

/// The stdin branch: copy stdin to `af1`, enforcing the `-stream` window.
fn copy_stdin(name: *[name_max]u8, line_count: *c_int) ?*anyopaque {
    assert(line_count.* == 0);
    assert(abi.read_stdin != 0);
    process_mod.set_tmpname(name, "af1", @intCast(name_max));
    const file = abi.fopen(name, "w") orelse {
        _ = abi.fprintf(abi.stderr(), "cannot open tmp file %s\n", name);
        return null;
    };
    var buffer: [buffer_max]u8 = undefined;
    line_count.* = 0;
    while (abi.fgets(&buffer, @intCast(buffer_max), abi.stdin()) != null) {
        _ = abi.fprintf(file, "%s", &buffer);
        line_count.* += @intCast(abi.strlen(&buffer));
        if (abi.stream == 1 and line_count.* > abi.stream_lim) break;
    }
    _ = abi.fclose(file);
    if (abi.stream == 1) adjust_margin(line_count.*);
    return file;
}

/// The C's streaming report after a stdin copy: the cumulative total and the
/// one-time `stream_margin` adjustment.
fn adjust_margin(read: c_int) void {
    assert(read >= 0);
    if (abi.verbose > 1) {
        total_read += read;
        _ = abi.printf(
            "\tRead %d bytes of %d max\tcumulative: %ld\n",
            read,
            abi.stream_lim,
            total_read,
        );
    }
    if (abi.stream_margin_set != 0) {
        if (1000 * abi.stream_margin > abi.stream_lim and warned == 0) {
            _ = abi.printf(
                "cobra: reduce memory with -stream_margin %d",
                @divTrunc(abi.stream_lim, 1000),
            );
            _ = abi.printf(
                " (< 0.1%% of the window size of -stream %d)\n",
                abi.stream_lim,
            );
            warned = 1;
        }
    } else if (abi.stream_lim >= 10000) {
        abi.stream_margin = @divTrunc(abi.stream_lim, 1000);
        if (warned == 0 and abi.verbose != 0) {
            warned = 1;
            _ = abi.printf("cobra: adjusted stream_margin to %d\n", abi.stream_margin);
        }
    }
}

/// The `-cpp` branch: run the preprocessor into `fnm` and open the result.
fn preprocess(f: [*c]u8, fnm: *[name_max]u8, cid: c_int) c_int {
    assert(f != null);
    assert(cid < abi.N_max);
    process_mod.set_tmpname(fnm, "af2", @intCast(name_max));
    const command_size = abi.strlen(abi.CPP) + abi.strlen(" ") +
        abi.strlen(abi.Preproc[@intCast(cid)]) + abi.strlen(" -w -E -x c ") +
        abi.strlen(f) + abi.strlen(" > ") + abi.strlen(fnm) + 8;
    const n: c_int = @intCast(command_size);
    const command: [*c]u8 = @ptrCast(@alignCast(abi.hmalloc(@intCast(n), cid, 124).?));
    assert(command != null);
    _ = abi.snprintf(
        command,
        @intCast(n),
        "%s %s -w -E -x %s %s > %s",
        abi.CPP,
        abi.Preproc[@intCast(cid)],
        abi.lang,
        f,
        fnm,
    );
    if (abi.verbose == 1) _ = abi.printf("%s\n", command);
    if (abi.system(command) < 0) {
        abi.perror("add_file");
        abi.efree(command);
        _ = abi.unlink(fnm);
        return -1;
    }
    abi.efree(command);
    const descriptor = abi.open(fnm, o_rdonly);
    if (descriptor < 0) {
        _ = abi.fprintf(abi.stderr(), "cannot open '%s'\n", fnm);
        _ = abi.unlink(fnm);
    }
    return descriptor;
}

/// `set_ranges`: divide `a`..`b` into `Ncore` windows of `count/Ncore` tokens.
pub fn set_ranges(a: ?*anyopaque, b: ?*anyopaque, who: c_int) void {
    const first: ?*Prim = @ptrCast(@alignCast(a));
    const last: ?*Prim = @ptrCast(@alignCast(b));
    const span = @divTrunc(abi.count, abi.Ncore);
    if (first == null or last == null) {
        if (abi.verbose != 0) {
            _ = abi.fprintf(
                abi.stderr(),
                "%d: set_ranges: %p -> %p\n",
                who,
                @as(?*anyopaque, @ptrCast(first)),
                @as(?*anyopaque, @ptrCast(last)),
            );
        }
        return;
    }
    report_ranges(first.?, last.?, span);
    files.ini_par();
    if (tokrange == null or abi.Ncore > tokmaxrange) {
        tokrange = @ptrCast(@alignCast(abi.emalloc(
            @as(usize, @intCast(abi.Ncore)) * @sizeOf([*c]TokRange),
            18,
        ).?));
        if (abi.Ncore > tokmaxrange) tokmaxrange = @intCast(abi.Ncore);
    }
    assert(tokrange != null);
    var index: c_int = 0;
    var cursor = first;
    while (index < abi.Ncore) : (index += 1) {
        if (tokrange[@intCast(index)] == null) {
            tokrange[@intCast(index)] = @ptrCast(@alignCast(abi.emalloc(
                @sizeOf(TokRange),
                19,
            ).?));
        }
        const raw = tokrange[@intCast(index)];
        assert(raw != null);
        const window: *TokRange = @ptrCast(raw);
        window.seq = index;
        window.from = cursor;
        var steps: c_int = 0;
        while (cursor != null and steps < span) : (steps += 1) cursor = cursor.?.nxt;
        window.upto = if (cursor) |token| token.prv else last;
    }
    const tail_window: *TokRange = @ptrCast(tokrange[@intCast(abi.Ncore - 1)]);
    tail_window.upto = last;
    if (abi.cobra_texpr != null or abi.Ncore <= 1) return;
    report_windows();
}

/// `set_ranges`'s verbose header, before the windows are computed.
fn report_ranges(a: *Prim, b: *Prim, span: c_int) void {
    assert(a.seq >= 0);
    assert(b.seq >= 0);
    if (abi.verbose == 0) return;
    _ = abi.printf(
        "cobra: set_ranges %d -> %d count %d span %d\n",
        a.seq,
        b.seq,
        abi.count,
        span,
    );
    if (abi.count == 0) _ = abi.fprintf(abi.stderr(), "cobra: set_ranges, no input?\n");
    if (abi.cobra_texpr == null) {
        _ = abi.printf("span %d mult %d < %d\n", span, span * abi.Ncore, abi.count);
    }
}

/// `set_ranges`'s verbose per-window dump, only with exactly one `-v`.
fn report_windows() void {
    assert(abi.Ncore > 1);
    var index: c_int = 0;
    while (abi.verbose == 1 and index < abi.Ncore) : (index += 1) {
        const window: *TokRange = @ptrCast(tokrange[@intCast(index)]);
        if (window.from == null or window.upto == null) {
            _ = abi.printf(
                "error: tokrange[%d] from (%p) or upto (%p) not set\n",
                index,
                @as(?*anyopaque, @ptrCast(window.from)),
                @as(?*anyopaque, @ptrCast(window.upto)),
            );
            continue;
        }
        _ = abi.printf(
            "set %d: %d-%d <%d> (%s:%d - %s:%d) -- %p -> %p\n",
            index,
            window.from.?.seq,
            window.upto.?.seq,
            window.upto.?.seq - window.from.?.seq,
            window.from.?.fnm,
            window.from.?.lnr,
            window.upto.?.fnm,
            window.upto.?.lnr,
            @as(?*anyopaque, @ptrCast(window.from)),
            @as(?*anyopaque, @ptrCast(window.upto)),
        );
    }
}

/// `add_stream`: read the next `-stream` window for worker 0.
pub fn add_stream(pt: ?*anyopaque) c_int {
    assert(abi.textmode == 0 or abi.textmode == 1);
    assert(abi.Ncore >= 1);
    const incoming: ?*Prim = @ptrCast(@alignCast(pt));
    const notnew = plst;
    const correct: c_int = if (abi.textmode != 0) 0 else 1;
    report_stream("Add Stream", "pre_", incoming);
    if (incoming != null and plst != null and prim != null) {
        abi.recycle_token(@ptrCast(prim), @ptrCast(incoming));
        prim = incoming;
    }
    process_mod.ini_pre(0);
    const worker = lex.engine.at(0);
    worker.lex_bracket = carried_bracket;
    worker.lex_curly = carried_curly;
    worker.lex_roundb = carried_round;
    const line = if (plst) |last| last.lnr + correct else 1;
    if (add_file(@constCast(""), 0, line) == 0) return 0;
    carried_bracket = worker.lex_bracket;
    carried_curly = worker.lex_curly;
    carried_round = worker.lex_roundb;
    if (worker.lex_plst != null) {
        abi.post_process(if (notnew != null) 0 else 1);
        set_ranges(prim, plst, 4);
    }
    report_stream("Done Add Stream", "post", incoming);
    return 1;
}

/// The two `-vv` reports `add_stream` prints around the read.
fn report_stream(tag: [*c]const u8, field: [*c]const u8, pt: ?*Prim) void {
    assert(tag != null);
    if (abi.verbose <= 1) return;
    if (plst) |last| {
        _ = abi.printf("%s %d -- %d :: %s\n", tag, prim.?.lnr, last.lnr, last.txt);
        if (prim != null and pt != null) {
            _ = abi.printf(
                "%s: lnr: %d seq: %d -- lnr: %d seq: %d\n",
                field,
                pt.?.lnr - prim.?.lnr,
                pt.?.seq - prim.?.seq,
                last.lnr - pt.?.lnr,
                last.seq - pt.?.seq,
            );
        }
    } else {
        _ = abi.printf("%s\n", tag);
    }
}
