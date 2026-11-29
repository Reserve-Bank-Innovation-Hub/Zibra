// SPDX-License-Identifier: Apache-2.0

//! The interactive loop and the engine's start-up sequence (`cobra_main`).
//!
//! `cobra_main` prepares the temporary file names, installs the SIGINT
//! handlers, and then either runs one `-c` command, reads the `-f` script, or
//! enters the line editor. The editor disables canonical input, reads one
//! character at a time and implements backspace, kill-line, word-erase and the
//! up/down/left/right escapes itself, redrawing the line in place.
//!
//! The C's editor is a `do/while` with four `goto` labels (`erase`, `X`, `Y`,
//! `out`). The rewrite turns each key into a `Key` outcome (`redraw`, `skip`,
//! `quit`, `plain`) and keeps one redraw block after the switch, so the
//! observable writes, their order and the loop condition are unchanged.
//! `cobra_main` must not be entered twice: it installs `atexit(re_enable)`.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const prim = @import("prim.zig");
const state = @import("state.zig");
const args = @import("args.zig");
const dispatch = @import("dispatch.zig");
const misc = @import("misc.zig");
const script = @import("script.zig");

/// The graph viewer command the C hard-codes (`DOT` in cobra.h).
const dot_command = "dot -Tx11";
/// `SIGINT` and `SIG_IGN` as the C passes them.
const sigint: c_int = 2;
/// The C's `buf[MAXYYTEXT]` and the escape sequence second byte (`[`).
const esc_prefix: c_int = 91;
/// The C's `p_stop < 10` exit condition for a interrupted line.
const stop_limit: c_int = 10;

/// What one key press asks the editor to do.
const Key = enum { plain, redraw, skip, quit };

/// The editor's pending redraw width (C `m`) and column counter (C `i`).
var redraw_width: c_int = 0;

extern var C_TMP: [*c]u8;
extern var no_echo: c_int;
extern fn set_tmpname(buf: [*c]u8, nm: [*c]const u8, size: usize) void;
extern fn cobra_te(texpr: [*c]u8, which: c_int, arg1: c_int, arg2: c_int) void;

/// The C's `SIG_IGN`: the handler value 1, which is not a function address.
///
/// `abi.signal` passes the handler as `?*const anyopaque`, so this value needs
/// no function alignment; on AArch64 a function pointer is 4-byte aligned and
/// `1` cannot be represented, which is why the ABI spells the handler this way.
fn sig_ign() ?*const anyopaque {
    assert(sigint == 2);
    assert(@sizeOf(usize) == 8);
    return @ptrFromInt(1);
}

/// `cobra_main`: the engine's start-up, then the editor or a one-shot command.
///
/// The C symbol `cobra_main` is bound once per program, by whichever root owns
/// the process: `main.zig` for the CLI, `apps_entry.zig` for an auxiliary
/// checker, which replaces this body with its own. The loop itself therefore
/// carries no `export`, like any other function of the module.
pub fn cobra_main() callconv(.c) void {
    assert(abi.max_yytext > 0);
    misc.ctokens(1); // calls set_ranges
    if (prim.cobra_target != null and abi.cobra_texpr != null) {
        _ = abi.printf("cobra: cannot specify both -f and -expr or -pattern\n");
        return;
    }
    prepare_names();
    abi.yytext = @ptrCast(@alignCast(abi.emalloc(abi.max_yytext, 67)));
    if (abi.cobra_texpr != null) {
        cobra_te(abi.cobra_texpr, 0, 0, 0);
        misc.done();
        return;
    }
    if (prim.cobra_target != null) {
        prim.no_match = 1;
        script.read_scripts();
        if (abi.cobra_commands == null) {
            misc.done();
            return;
        }
    }
    if (abi.cobra_commands != null) {
        run_commands();
        return;
    }
    if (abi.gui == 0) enter_raw_mode();
    loop();
    if (abi.gui == 0) misc.re_enable();
    misc.done();
}

/// The temporary names and the graph-viewer command lines.
fn prepare_names() void {
    assert(state.CobraProg.len == 32);
    assert(state.CobraDot.len == 64);
    set_tmpname(@ptrCast(&state.CobraProg), "cobra_prg", state.CobraProg.len);
    set_tmpname(@ptrCast(&state.CobraDot), "cobra_dot", state.CobraDot.len);
    set_tmpname(@ptrCast(&state.FsmDot), "cobra_fsm", state.FsmDot.len);
    _ = abi.signal(sigint, @ptrCast(&misc.cleanup));
    _ = abi.snprintf(
        @ptrCast(&ShowDot),
        ShowDot.len,
        "%s %s%s &",
        dot_command,
        C_TMP,
        @as([*c]const u8, @ptrCast(&state.CobraDot)),
    );
    _ = abi.snprintf(
        @ptrCast(&ShowFsm),
        ShowFsm.len,
        "%s %s%s &",
        dot_command,
        C_TMP,
        @as([*c]const u8, @ptrCast(&state.FsmDot)),
    );
}

extern var ShowDot: [128]u8;
extern var ShowFsm: [128]u8;

/// The `-c` one-shot: copy the command line and run it once.
fn run_commands() void {
    assert(abi.cobra_commands != null);
    assert(abi.cobra_commands != null);
    var buf: [abi.max_yytext]u8 = undefined;
    if (abi.strlen(abi.cobra_commands) >= buf.len) {
        _ = abi.printf("cobra: command too long (max %d chars)\n", @as(c_int, @intCast(buf.len)));
        misc.done();
        return;
    }
    if (abi.verbose > 1) _ = abi.printf("execute cobra commands\n");
    _ = abi.strcpy(@ptrCast(&buf), abi.cobra_commands);
    _ = dispatch.one_line(args.trimline(@ptrCast(&buf)));
    misc.done();
}

/// Disables canonical input and echo, keeps SIGINT, installs both handlers.
fn enter_raw_mode() void {
    assert(abi.stdin_fd == 0);
    assert(@sizeOf(abi.termios) == 60);
    _ = abi.tcgetattr(abi.stdin_fd, &state.n_tio);
    state.n_tio.c_lflag &= ~(abi.icanon | abi.echo);
    state.n_tio.c_lflag |= abi.isig;
    _ = abi.tcsetattr(abi.stdin_fd, abi.tcsanow, &state.n_tio);
    _ = abi.signal(sigint, @ptrCast(&misc.ihandler));
    _ = abi.atexit(misc.re_enable);
}

/// The editor loop: one line at a time until `one_line` says stop.
fn loop() void {
    assert(abi.max_yytext == 2048);
    assert(abi.max_yytext == 2048);
    var buf: [abi.max_yytext]u8 = undefined;
    var history: [*c]abi.History = null;
    while (true) {
        if (abi.gui != 0) {
            _ = abi.printf("Ready: \n");
            _ = abi.fflush(abi.stdout());
            if (abi.fgets(@ptrCast(&buf), abi.max_yytext, abi.stdin()) == null) break;
        } else if (!read_line(&buf, &history)) {
            break;
        }
        if (dispatch.one_line(args.trimline(@ptrCast(&buf))) == 0) break;
        history = null;
        state.p_stop = 0;
    }
}

/// Reads one edited line; false at end of input.
fn read_line(buf: *[abi.max_yytext]u8, history: *[*c]abi.History) bool {
    assert(state.p_stop >= 0);
    assert(buf.len == abi.max_yytext);
    if (state.prog_fd == null and no_echo == 0) _ = abi.printf("%c: ", @as(c_int, 13));
    var n: usize = 0;
    @memset(buf, 0);
    while (true) {
        redraw_width = 0;
        _ = abi.signal(sigint, sig_ign());
        const ch = abi.fgetc(abi.stdin());
        _ = abi.signal(sigint, @ptrCast(&misc.ihandler));
        buf[n] = @intCast(@as(u8, @truncate(@as(u32, @bitCast(ch)))));
        n += 1;
        switch (key_action(ch, buf, &n, history)) {
            .quit => return false,
            .skip => {},
            .plain => {},
            .redraw => redraw(buf, n),
        }
        if (ch == '\n' or n >= buf.len or state.p_stop >= stop_limit) break;
    }
    return true;
}

/// Redraws the prompt and the line, blanking any leftovers.
fn redraw(buf: *[abi.max_yytext]u8, n: usize) void {
    assert(n <= buf.len);
    const prompt: [*c]const u8 = if (state.prog_fd != null) "" else ":";
    _ = abi.printf("%c%s %s", @as(c_int, 13), prompt, @as([*c]const u8, @ptrCast(buf)));
    var i: c_int = 0;
    while (i < redraw_width) : (i += 1) _ = abi.putchar(' ');
    i = 0;
    while (i < redraw_width) : (i += 1) _ = abi.putchar(8);
    assert(n <= 2048);
}

/// The `ESC [ <letter>` handling; returns the editor's next action.
fn escape_action(buf: *[abi.max_yytext]u8, n: *usize, history: *[*c]abi.History) Key {
    assert(n.* <= buf.len);
    assert(n.* >= 1);
    n.* -= 1;
    buf[n.*] = 0;
    if (abi.fgetc(abi.stdin()) != esc_prefix) return .skip;
    switch (abi.fgetc(abi.stdin())) {
        65 => {
            if (history.* != null and history.*.*.prv != null) {
                history.* = history.*.*.prv;
            } else if (history.* == null) {
                history.* = state.h_last;
            }
        },
        66 => {
            if (history.* == null) return .skip;
            if (history.*.*.nxt == null) {
                n.* = 0;
                redraw_width = @intCast(abi.strlen(@ptrCast(buf)));
                @memset(buf, 0);
                history.* = null;
                return .redraw;
            }
            history.* = history.*.*.nxt;
        },
        67 => return .skip,
        68 => return erase_char(buf, n),
        else => {},
    }
    const line = history.*;
    if (line != null and abi.strlen(line.*.s) < buf.len) {
        redraw_width = @intCast(abi.strlen(@ptrCast(buf)));
        @memset(buf, 0);
        _ = abi.snprintf(@ptrCast(buf), buf.len, "%s", line.*.s);
        n.* = abi.strlen(@ptrCast(buf));
        return .redraw;
    }
    return .skip;
}

/// The C's `erase` label: drop one character, remembering the old width. It is
/// guarded because the left-arrow path arrives here after its own erase.
fn erase_char(buf: *[abi.max_yytext]u8, n: *usize) Key {
    assert(n.* <= buf.len);
    assert(n.* <= buf.len);
    if (n.* > 0) {
        n.* -= 1;
        buf[n.*] = 0;
        redraw_width = 1;
    }
    return .redraw;
}

/// The backspace case: the C's `buf[--n] = 0;` followed by the `erase` label.
fn backspace(buf: *[abi.max_yytext]u8, n: *usize) Key {
    assert(n.* <= buf.len);
    assert(n.* >= 1);
    n.* -= 1;
    buf[n.*] = 0;
    return erase_char(buf, n);
}

/// The editor's key switch, minus the redraw the caller performs.
fn key_action(ch: c_int, buf: *[abi.max_yytext]u8, n: *usize, history: *[*c]abi.History) Key {
    assert(n.* <= buf.len);
    assert(n.* >= 1);
    switch (ch) {
        127, 8 => return backspace(buf, n),
        21 => {
            redraw_width = @intCast(abi.strlen(@ptrCast(buf)));
            n.* = 0;
            @memset(buf, 0);
        },
        23 => return word_erase(buf, n),
        27 => return escape_action(buf, n, history),
        -1 => return .quit,
        else => {
            if (no_echo == 0) _ = abi.putchar(ch);
            return .plain;
        },
    }
    return .redraw;
}

/// The C's ctl-w: erase the last word and its separating space.
fn word_erase(buf: *[abi.max_yytext]u8, n: *usize) Key {
    assert(n.* <= buf.len);
    assert(n.* >= 1);
    n.* -= 1;
    buf[n.*] = 0;
    redraw_width = @intCast(abi.strlen(@ptrCast(buf)));
    var i: isize = @intCast(n.*);
    while (i >= 0 and buf[@intCast(i)] != ' ') : (i -= 1) {
        buf[@intCast(i)] = 0;
    }
    n.* = if (i > 0) @intCast(i + 1) else 0;
    return .redraw;
}
