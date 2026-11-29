// SPDX-License-Identifier: Apache-2.0

//! The command layer's small commands and process-level helpers.
//!
//! `ctokens` reports the token count and rebinds the token ranges; `done`,
//! `cleanup` and `noreturn` are the exit paths; `re_enable` restores the
//! terminal; `set_ncore` rebuilds the heap and lock tables after `-N`;
//! `fcts` lists every function definition; `browse` shows a file window;
//! `prep_print` splits a print argument into prefix and suffix; and
//! `patterns_caption` attaches a message to a named set.
//!
//! The C keeps static state in three of these (`fcts`' caller-info flag,
//! `browse`'s file cursor and `patterns_caption`'s set counter), which lives in
//! module scope here. `set_ncore` is the one function that re-initialises the
//! heap and the locks: its order is the C's, because the token list it rebuilds
//! must exist before the timers start.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const prim = @import("prim.zig");
const state = @import("state.zig");
const script = @import("script.zig");

/// `fcts`' remembered caller-info setting.
var old_caller_info: c_int = 0;
/// `browse`'s cursor: the file, its line and the last name it showed.
var browse_file: [*c]const pattern.files = null;
var browse_line: c_int = 1;
var browse_lastcall: [*c]u8 = null;
/// `patterns_caption`'s generated set-name counter.
var caption_number: c_int = 1;

const pattern = @import("zibra_pattern").abi;
extern var flist: [*c][*c]pattern.f_htab;

/// The function tables `fcts` builds, one per `no_cpp` setting (C `flst`).
var flst: [2][*c][*c]pattern.f_htab = std.mem.zeroes([2][*c][*c]pattern.f_htab);
extern var no_caller_info: c_int;
extern var json_format: c_int;
extern var solo: c_int;
extern var preserve: c_int;
extern fn set_ranges(from: [*c]prim.Prim, upto: [*c]prim.Prim, which: c_int) void;
extern fn stop_threads() void;
extern fn clear_file_list() void;
extern fn memusage() void;
extern fn fct_defs() void;
extern fn hmalloc(size: usize, ix: c_int, caller: c_int) [*c]usize;
extern fn Nthreads_set(n: c_int) void;
extern fn ini_lock() void;
extern fn ini_heap() void;
extern fn ini_timers() void;
extern fn findset(nm: [*c]const u8, create: c_int) [*c]const pattern.named;
extern fn seenbefore(path: [*c]const u8, create: c_int) [*c]const pattern.files;
extern fn show_line(
    fd: [*c]abi.FILE,
    fnm: [*c]const u8,
    seq: c_int,
    from: c_int,
    upto: c_int,
    highlight: c_int,
) void;

/// `ctokens`: the `-talk` report and the token-range rebinding.
pub export fn ctokens(talk: c_int) callconv(.c) void {
    assert(talk == 0 or talk == 1);
    assert(@sizeOf(c_int) == 4);
    if (talk != 0 and prim.no_match == 0 and abi.cobra_commands == null and
        prim.cobra_target == null and abi.cobra_texpr == null)
    {
        const cores: [*c]const u8 = if (prim.Ncore > 1) "s" else "";
        _ = abi.printf(
            "%d core%s, %d files, %d tokens\n",
            prim.Ncore,
            cores,
            abi.Nfiles,
            abi.count,
        );
    }
    set_ranges(prim.prim, prim.plst, 3);
}

/// `ihandler`: SIGINT during a search sets `p_stop` and stops the workers.
pub export fn ihandler(unused: c_int) callconv(.c) void {
    assert(unused == 0 or unused != 0);
    state.p_stop += 1;
    stop_threads();
    _ = abi.printf("\ninterrupt\n: ");
    _ = abi.fflush(abi.stdout());
}

/// `done`: removes the temporary files and prints the memory report.
pub export fn done() callconv(.c) void {
    assert(state.CobraProg.len == 32);
    if (preserve == 0) {
        _ = abi.unlink(@ptrCast(&state.CobraProg));
        _ = abi.unlink(@ptrCast(&state.CobraDot));
        _ = abi.unlink(@ptrCast(&state.FsmDot));
        clear_file_list();
    }
    if (track_td() != null) _ = abi.fclose(track_td());
    memusage();
}

/// The tracking file `done` closes, when `track` is active.
fn track_td() [*c]abi.FILE {
    assert(@sizeOf([*c]abi.FILE) == @sizeOf(usize));
    assert(@sizeOf([*c]abi.FILE) == @sizeOf(usize));
    return abi.track_fd;
}

/// `cleanup`: the SIGINT exit path at start-up.
pub export fn cleanup(unused: c_int) callconv(.c) void {
    assert(unused == 0 or unused != 0);
    _ = abi.printf("interrupted\n");
    done();
    abi.exit(1);
}

/// `check_run`: reads `.cobra_run` before the first prompt.
pub export fn check_run() callconv(.c) c_int {
    assert(abi.max_yytext > 0);
    return script.try_read(".cobra_run");
}

/// `set_cnt`: the engine sets the match counter from an inline program.
pub export fn set_cnt(n: c_int) callconv(.c) void {
    assert(@sizeOf(c_int) == 4);
    state.cnt = n;
}

/// `show_error`: prints the captured program text with the failing line marked.
pub export fn show_error(fd: [*c]abi.FILE, p_lnr: c_int) callconv(.c) void {
    assert(fd != null);
    assert(state.prog_fd != null);
    var buf: [abi.max_yytext]u8 = undefined;
    var lns: c_int = 0;
    rewind_stream(state.prog_fd);
    while (abi.fgets(@ptrCast(&buf), abi.max_yytext, state.prog_fd) != null) {
        lns += 1;
        const mark: c_int = if (lns == p_lnr) '>' else ' ';
        const line: [*c]const u8 = @ptrCast(&buf);
        _ = abi.fprintf(fd, "%c%2d %s", mark, lns, line);
    }
}

extern fn rewind(stream: [*c]abi.FILE) void;

fn rewind_stream(stream: [*c]abi.FILE) void {
    assert(stream != null);
    rewind(stream);
}

/// `re_enable`: restores canonical input and runs `stty sane`.
pub export fn re_enable() callconv(.c) void {
    assert(@sizeOf(abi.termios) == 60);
    state.n_tio.c_lflag |= abi.icanon | abi.echo;
    state.n_tio.c_iflag &= ~abi.igncr;
    _ = abi.tcsetattr(abi.stdin_fd, abi.tcsanow, &state.n_tio);
    if (abi.system("stty sane") < 0) {
        _ = abi.fprintf(abi.stderr(), "cobra: could not reset stty\n");
    }
}

/// `noreturn`: the fatal-error path.
pub export fn @"noreturn"() callconv(.c) void {
    assert(@sizeOf(abi.termios) == 60);
    _ = abi.fprintf(abi.stderr(), "cobra: fatal error\n");
    re_enable();
    abi.exit(1);
}

/// `set_ncore`: changes the worker count, then re-initialises heap and locks.
pub export fn set_ncore(n: c_int) callconv(.c) void {
    assert(n >= 1);
    assert(prim.Ncore >= 1);
    if (n < 1) {
        _ = abi.printf("ncore cannot be %d\n", n);
        return;
    }
    if (n == prim.Ncore) {
        ctokens(0);
        return;
    }
    if (solo != 0) grow_solo(n);
    Nthreads_set(n);
    ctokens(1);
    ini_lock();
    ini_heap();
    ini_timers();
}

/// The `solo` branch of `set_ncore`: pad or truncate the token list to `n`.
fn grow_solo(n: c_int) void {
    assert(solo != 0);
    assert(n >= 1);
    var width: c_int = 1;
    prim.cur = prim.prim;
    while (prim.cur.*.nxt != null and width < n) {
        width += 1;
        prim.cur = prim.cur.*.nxt;
    }
    if (prim.cur.*.nxt != null) {
        prim.cur.*.nxt = null;
    } else {
        while (prim.cur != null and width < n) {
            const next: [*c]prim.Prim = @ptrCast(@alignCast(hmalloc(@sizeOf(prim.Prim), 0, 0)));
            next.*.txt = @ptrCast(@constCast(""));
            next.*.typ = @ptrCast(@constCast(""));
            next.*.fnm = @ptrCast(@constCast(""));
            next.*.seq = width;
            next.*.prv = prim.cur;
            prim.cur.*.nxt = next;
            prim.cur = next;
            width += 1;
        }
    }
    prim.plst = prim.cur;
    prim.cur = prim.prim;
    abi.count = n;
}

/// `fcts`: the `fcts` command; marks and lists every function definition.
pub export fn fcts(used1: [*c]u8, unused2: [*c]u8) callconv(.c) void {
    assert(used1 != null and unused2 != null);
    assert(abi.no_cpp == 0 or abi.no_cpp == 1);
    const slot: usize = @intCast(abi.no_cpp);
    flst[slot] = flist;
    if (abi.strcmp(used1, "0") == 0) no_caller_info = 1;
    if (flist == null or (old_caller_info == 1 and no_caller_info == 0)) {
        old_caller_info = no_caller_info;
        fct_defs();
        if (flist == null) return;
        flst[slot] = flist;
    }
    mark_functions(flist[0]);
}

/// The bucket walk of `fcts`: count, optionally print, and mark each name.
fn mark_functions(table: [*c]pattern.f_htab) void {
    assert(table != null);
    var n: usize = 0;
    while (n < hash_buckets) : (n += 1) {
        assert(table.*.fht != null);
        var f = table.*.fht.?[n];
        while (f != null) : (f = f.?.nxt) {
            assert(f.?.p != null);
            state.cnt += 1;
            if (abi.verbose > 1) {
                const end = if (f.?.q != null and f.?.q.?.jmp != null)
                    f.?.q.?.jmp.?.lnr
                else
                    f.?.p.?.lnr;
                _ = abi.printf(
                    "%3d %s:%d-%d: %s\n",
                    state.cnt,
                    f.?.p.?.fnm,
                    f.?.p.?.lnr,
                    end,
                    f.?.detail,
                );
            }
            mark_function_name(f.?.p);
        }
    }
}

/// `NAHASH` from cobra_fe.h: the hash table's bucket count.
const hash_buckets: usize = 512;

/// Marks a function's name token, stepping to its `jmp` for C++ definitions.
fn mark_function_name(name: [*c]prim.Prim) void {
    assert(@sizeOf(prim.Prim) == 120);
    assert(name != null);
    var z = name;
    if (z.*.jmp != null) {
        z = z.*.jmp.?;
        if (z.*.prv != null) {
            z.*.prv.?.mark += 1;
        } else {
            z.*.mark += 1;
        }
        return;
    }
    z.*.mark += 1;
}

/// `browse`: the `B` command; shows 21 lines from the named file.
pub export fn browse(s: [*c]u8, t: [*c]u8) callconv(.c) void {
    assert(s != null and t != null);
    assert(abi.max_yytext > 0);
    var line: c_int = 1;
    var name = s;
    if (abi.isdigit(t[0]) != 0) {
        line = abi.atoi(t);
    } else if (abi.isdigit(s[0]) != 0) {
        line = abi.atoi(s);
        name = t;
    }
    if (abi.strlen(name) > 0) {
        browse_file = seenbefore(name, 1);
        browse_line = line;
    } else if (line > 1) {
        browse_line = line;
    } else {
        browse_line += 21;
    }
    if (browse_file == null) {
        _ = abi.printf("no such file '%s'\n", name);
        return;
    }
    prim.cur = browse_file.*.first_token;
    var shown = name;
    if (abi.strlen(browse_file.*.s) > 0 and
        (browse_lastcall == null or abi.strcmp(browse_lastcall, browse_file.*.s) != 0))
    {
        browse_lastcall = @ptrCast(@alignCast(abi.emalloc(abi.strlen(browse_file.*.s) + 1, 48)));
        _ = abi.strcpy(browse_lastcall, browse_file.*.s);
        shown = browse_file.*.s;
    } else if (abi.strlen(name) == 0 or abi.strlen(browse_file.*.s) == 0) {
        shown = browse_lastcall;
    }
    show_line(abi.stdout(), shown, 0, browse_line, browse_line + 20, 1);
}

/// `prep_print`: splits a print argument into the pattern and its suffix.
pub export fn prep_print(s: [*c]u8) callconv(.c) c_int {
    assert(s != null);
    assert(abi.max_yytext > 0);
    var text = s;
    while (text[0] != 0 and !abi.is_space(text[0])) text += 1;
    text = @constCast(@import("args.zig").skipwhite(text));
    if (text[0] == '"') {
        var t = text + 1;
        text += 1;
        while (t[0] != 0) {
            if (t[0] == '\\') t[0] = ' ';
            const was = t[0];
            t += 1;
            if (was == '"') break;
        }
        if ((t - 1)[0] != '"') {
            _ = abi.fprintf(abi.stderr(), "error: missing closing double-quote\n");
            return 0;
        }
        (t - 1)[0] = 0;
        state.prefix = text;
        state.suffix = t;
        return 1;
    }
    state.prefix = text;
    var t = text;
    while (t[0] != 0 and !abi.is_space(t[0])) t += 1;
    if (abi.is_space(t[0])) {
        t[0] = 0;
        t += 1;
    }
    state.suffix = @constCast(@import("args.zig").skipwhite(t));
    return 1;
}

/// `patterns_caption`: the `ps caption n message` command.
pub export fn patterns_caption(s: [*c]u8) callconv(.c) void {
    assert(s != null);
    assert(caption_number >= 1);
    var t = s;
    while (t[0] != 0 and !abi.is_space(t[0])) t += 1;
    if (!abi.is_space(t[0])) {
        _ = abi.fprintf(abi.stderr(), "error: bad format\n");
        return;
    }
    t[0] = 0;
    const named = findset(s, 0);
    if (named == null) {
        if (json_format == 0 and abi.no_display == 0 and prim.no_match == 0 and
            abi.verbose != 0)
        {
            _ = abi.fprintf(abi.stderr(), "warning: no such set '%s'\n", s);
        }
        return;
    }
    t += 1;
    set_caption(named.?, t);
}

/// Stores the caption text, growing the set's buffer when needed.
fn set_caption(named: [*c]const pattern.named, text: [*c]u8) void {
    assert(named != null);
    assert(text != null);
    const holder: [*c]pattern.named = @constCast(named);
    const current: [*c]const u8 = if (holder.*.msg) |m| @ptrCast(m) else null;
    if (current == null or abi.strlen(current) < abi.strlen(text)) {
        holder.*.msg = @ptrCast(@alignCast(abi.emalloc(abi.strlen(text) + 1, 100)));
    }
    _ = abi.strcpy(@ptrCast(holder.*.msg), text);
    caption_number += 1;
}
