// SPDX-License-Identifier: Apache-2.0

//! The C ABI surface the command layer reads and calls.
//!
//! `cobra_lib.c` is the engine's command layer: it owns the interactive loop's
//! state and dispatches one command at a time. The hand-written replacement
//! keeps the same C symbols and the same `printf` formats, so this file
//! restates the records, libc calls, engine globals and command handlers the
//! ported functions touch. Nothing here is exported; the exported seam lives in
//! `state.zig` (globals) and in the modules that own each ported function.
//!
//! The C source is the authority for every name and layout. `struct Commands`
//! is an `extern struct` here because the table stores function pointers and
//! `printf` reads the `int n`; the generated copy declares the same record and
//! the answer table in `table.zig` is built from the generated initialiser, not
//! from the C, so the two agree even where the pinned C differs.

const std = @import("std");
const c_stdio = @import("zibra_compat").stdio;
const assert = std.debug.assert;

/// The C `FILE` as the generated prelude translates it: a one-byte extern
/// struct. The unit only passes pointers back to libc.
pub const FILE = extern struct {
    __x: u8,
};

/// `struct History` (cobra.h): one command line, linked both ways.
pub const History = extern struct {
    s: [*c]u8,
    nxt: [*c]History,
    prv: [*c]History,
};

/// `struct Cmd` (cobra.h): one line of a named script.
pub const Cmd = extern struct {
    cmd: [*c]u8,
    work: [*c]u8,
    nxt: [*c]Cmd,
};

/// `struct ArgList` (cobra_fe.h): one formal parameter of a named script.
pub const ArgList = extern struct {
    s: [*c]u8,
    nm: [*c]u8,
    nxt: [*c]ArgList,
};

/// `struct Script` (cobra.h): a named script definition.
pub const Script = extern struct {
    nm: [*c]u8,
    arg: [*c]ArgList,
    txt: [*c]Cmd,
    nxt: [*c]Script,
};

/// `struct Qual` (cobra.h): an option qualifier and the flag it sets.
pub const Qual = extern struct {
    s: [*c]const u8,
    param: ?*c_int,
};

/// The script-call stack: `struct Stack` from `cobra_fe.h`. `MaxArg` is 8.
pub const Stack = extern struct {
    nm: [*c]const u8,
    na: c_int,
    sa: [max_script_args][*c]u8,
    nxt: [*c]Stack,
};

/// The musl `regex_t` the translated unit uses: `struct re_pattern_buffer`.
/// The layout is the one the generated prelude transcribes; `regcomp` fills it,
/// so the size and the field offsets are compiled facts below.
pub const regex_t = extern struct {
    re_nsub: usize,
    opaque_ref: ?*anyopaque,
    padding: [4]?*anyopaque,
    nsub2: usize,
    padding2: u8,
};

pub const regmatch_t = extern struct {
    rm_so: c_long,
    rm_eo: c_long,
};

/// One entry of the `map` command's token-retyping table (`struct Map`).
pub const Map = extern struct {
    txt: [*c]u8,
    typ: [*c]u8,
    nxt: [*c]Map,
};

/// The map table's bucket count (C `remap[256]`).
pub const max_map_buckets: usize = 256;

/// The command handler signature, `void (*f)(char *, char *)`.
pub const CommandFn = *const fn ([*c]u8, [*c]u8) callconv(.c) void;

/// `struct Commands` (cobra.h): one row of the answer table. The C arrays are
/// terminated by a row whose `cmd` is null.
pub const Commands = extern struct {
    cmd: [*c]u8,
    f: ?CommandFn,
    explanation: [*c]u8,
    n: c_int,
};

// The C library surface, declared exactly as the generated prelude does. The
// command layer never inspects libc state, only passes pointers back.
pub extern fn printf(format: [*c]const u8, ...) c_int;
pub extern fn fprintf(stream: [*c]FILE, format: [*c]const u8, ...) c_int;
pub extern fn fopen(path: [*c]const u8, mode: [*c]const u8) [*c]FILE;
pub extern fn fclose(stream: [*c]FILE) c_int;
pub extern fn fflush(stream: [*c]FILE) c_int;
pub extern fn perror(text: [*c]const u8) void;
pub extern fn strcmp(a: [*c]const u8, b: [*c]const u8) c_int;
pub extern fn strncmp(a: [*c]const u8, b: [*c]const u8, n: usize) c_int;
pub extern fn strlen(text: [*c]const u8) usize;
pub extern fn strcpy(dest: [*c]u8, src: [*c]const u8) [*c]u8;
pub extern fn strcat(dest: [*c]u8, src: [*c]const u8) [*c]u8;
pub extern fn strncpy(dest: [*c]u8, src: [*c]const u8, n: usize) [*c]u8;
pub extern fn strchr(text: [*c]const u8, byte: c_int) [*c]u8;
pub extern fn strrchr(text: [*c]const u8, byte: c_int) [*c]u8;
pub extern fn strstr(haystack: [*c]const u8, needle: [*c]const u8) [*c]u8;
pub extern fn snprintf(dest: [*c]u8, size: usize, format: [*c]const u8, ...) c_int;
pub extern fn atoi(text: [*c]const u8) c_int;
pub extern fn isalnum(value: c_int) c_int;
pub extern fn isalpha(value: c_int) c_int;
pub extern fn sscanf(source: [*c]const u8, format: [*c]const u8, ...) c_int;
pub extern fn isdigit(value: c_int) c_int;
pub extern fn putchar(byte: c_int) c_int;
pub extern fn memset(dest: ?*anyopaque, value: c_int, count: usize) ?*anyopaque;
pub extern fn getchar() c_int;
pub extern fn fgetc(stream: [*c]FILE) c_int;
pub extern fn fgets(dest: [*c]u8, size: c_int, stream: [*c]FILE) [*c]u8;
pub extern fn system(command: [*c]const u8) c_int;
pub extern fn exit(code: c_int) noreturn;
pub extern fn atexit(callback: ?*const fn () callconv(.c) void) c_int;
pub extern fn isatty(fd: c_int) c_int;
pub extern fn setbuf(stream: [*c]FILE, buffer: [*c]u8) void;
/// The C `signal`, whose handler is a bare function pointer.
///
/// The handler is declared `?*const anyopaque` rather than a function pointer
/// because two of the three values the C passes are not functions a program may
/// call: `SIG_IGN` is the value 1 and `SIG_DFL` the value 0. A Zig function
/// pointer must satisfy its own alignment, and on AArch64 a function pointer is
/// 4-byte aligned, so `1` cannot be represented; the C ABI only passes the value
/// in a register, which is what this declaration states.
pub extern fn signal(signum: c_int, handler: ?*const anyopaque) ?*const anyopaque;

/// The libc termios the interactive loop saves and restores (musl layout).
pub const cc_t = u8;
pub const tcflag_t = c_uint;
pub const speed_t = c_uint;
pub const termios = extern struct {
    c_iflag: tcflag_t,
    c_oflag: tcflag_t,
    c_cflag: tcflag_t,
    c_lflag: tcflag_t,
    c_line: cc_t,
    c_cc: [32]cc_t,
    c_ispeed: speed_t,
    c_ospeed: speed_t,
};

pub extern fn tcgetattr(fd: c_int, tio: [*c]termios) c_int;
pub extern fn tcsetattr(fd: c_int, action: c_int, tio: [*c]const termios) c_int;

/// The musl constants the interactive loop uses.
pub const icanon: tcflag_t = 0o2;
pub const echo: tcflag_t = 0o10;
pub const isig: tcflag_t = 0o1;
pub const igncr: tcflag_t = 0o200;
pub const tcsanow: c_int = 0;
pub const stdin_fd: c_int = 0;
pub extern fn regcomp(pattern: [*c]regex_t, text: [*c]const u8, flags: c_int) c_int;
pub extern fn regexec(
    pattern: [*c]const regex_t,
    text: [*c]const u8,
    nmatch: usize,
    matches: [*c]regmatch_t,
    flags: c_int,
) c_int;
pub extern fn regfree(pattern: [*c]regex_t) void;
pub extern fn regerror(code: c_int, pattern: [*c]const regex_t, buffer: [*c]u8, size: usize) usize;
pub extern fn write(fd: c_int, bytes: ?*const anyopaque, count: usize) isize;
pub extern fn close(fd: c_int) c_int;
pub extern fn mkstemp(template: [*c]u8) c_int;
pub extern fn unlink(path: [*c]const u8) c_int;
/// The C `stdin`, through the compat seam.
pub fn stdin() [*c]FILE {
    return @ptrCast(c_stdio.stdin());
}
/// The C `stdout`, through the compat seam.
pub fn stdout() [*c]FILE {
    return @ptrCast(c_stdio.stdout());
}
/// The C `stderr`, through the compat seam.
pub fn stderr() [*c]FILE {
    return @ptrCast(c_stdio.stderr());
}

/// `emalloc` never returns null in this engine: the hand-written heap prints
/// the C diagnostic and exits. The declaration keeps the C's nullable pointer.
pub extern fn emalloc(size: usize, caller: c_int) ?*anyopaque;

// Engine functions the command layer calls. `pre_scan` handles the commands
// that are not in the table and returns 0 (quit), 1 (handled) or 2 (continue).
pub extern fn pre_scan(bc: [*c]u8) c_int;
pub extern fn do_script(fnd: [*c]u8, a: [*c]u8, b: [*c]u8) void;
pub extern fn try_read(s: [*c]const u8) c_int;
pub extern fn prep_eval() ?*anyopaque;
pub extern fn dp_help() void;
pub extern fn pe_help() void;

// Engine globals owned by other units. `verbose` and `no_match` live in the
// translated prelude; the qualifier flags and the command text pointers are
// exported by the generated `cobra_lib` copy itself.
pub extern var verbose: c_int;
pub extern var python: c_int;
pub extern var no_cpp_sticks: c_int;
pub extern var cobra_commands: [*c]u8;
pub extern var cobra_texpr: [*c]u8;
pub extern var Nfiles: c_int;
pub extern var count: c_int;
pub extern var track_fd: [*c]FILE;
pub extern fn comments_or_source(which: c_int) void;
pub extern var view_mode: c_int;
pub extern var no_cpp: c_int;
pub extern fn is_comments_or_source() c_int;
pub extern var no_match: c_int;
pub extern var no_display: c_int;
pub extern var gui: c_int;
pub extern var runtimes: c_int;
pub extern var display_mode: c_int;
pub extern var scrub: c_int;
pub extern var scrub_caption: [*c]u8;
pub extern var json_format: c_int;
pub extern var json_plus: c_int;
pub extern var inverse: c_int;
pub extern var inside_range: c_int;
pub extern var and_mode: c_int;
pub extern var top_only: c_int;
pub extern var top_up: c_int;
pub extern var b_cmd: [*c]u8;
pub extern var yytext: [*c]u8;

// The command handlers that remain generated. The patch tool gives each one
// external linkage so this table can hold its address; their bodies and their
// C signatures are unchanged.
pub extern fn mark(s: [*c]u8, t: [*c]u8) void;
pub extern fn next(s: [*c]u8, t: [*c]u8) void;
pub extern fn back(s: [*c]u8, t: [*c]u8) void;
pub extern fn stretch(s: [*c]u8, t: [*c]u8) void;
pub extern fn inspect(s: [*c]u8, t: [*c]u8) void;
pub extern fn jump(s: [*c]u8, t: [*c]u8) void;
pub extern fn contains(s: [*c]u8, t: [*c]u8) void;
pub extern fn extend(s: [*c]u8, t: [*c]u8) void;
pub extern fn clear(s: [*c]u8, t: [*c]u8) void;
pub extern fn eval(s: [*c]u8, t: [*c]u8) void;
pub extern fn readf(s: [*c]u8, t: [*c]u8) void;
pub extern fn undo(s: [*c]u8, t: [*c]u8) void;
pub extern fn findtype(s: [*c]u8, t: [*c]u8) void;
pub extern fn fcts(s: [*c]u8, t: [*c]u8) void;
pub extern fn fcg(s: [*c]u8, t: [*c]u8) void;
pub extern fn var_links(s: [*c]u8, t: [*c]u8) void;
pub extern fn findfunction(s: [*c]u8, t: [*c]u8) void;
pub extern fn list(s: [*c]u8, t: [*c]u8) void;

/// The command layer's longest line, `MAXYYTEXT` in cobra_fe.h. `one_command`
/// copies the default command into the caller's buffer with this bound.
pub const max_yytext: usize = 2048;

/// The C's `MAX_RE`: distinct regular expressions per command.
pub const max_re: usize = 16;

/// `MaxArg` from cobra_fe.h: formal parameters a script may take.
pub const max_script_args: usize = 8;

comptime {
    assert(@sizeOf(termios) == 60);
    assert(@offsetOf(termios, "c_cc") == 17);
    assert(@offsetOf(termios, "c_ispeed") == 52);
    // The musl layout: 8 + 8 + 32 + 8 + 1 padded to 8 = 64 bytes.
    assert(@sizeOf(regex_t) == 64);
    assert(@alignOf(regex_t) == 8);
    assert(@offsetOf(regex_t, "re_nsub") == 0);
    assert(@offsetOf(Stack, "sa") == 16);
    assert(@offsetOf(Stack, "nxt") == 80);
    assert(@sizeOf(Stack) == 88);
}

/// `isspace` in the C locale. The engine never calls `setlocale`, so the six
/// ASCII whitespace bytes are the complete set; the generated unit reaches the
/// same answer through libc's `__isspace`.
pub fn is_space(byte: u8) bool {
    assert(@sizeOf(u8) == 1);
    assert(@bitSizeOf(u8) == 8);
    return switch (byte) {
        ' ', '\t', '\n', 0x0b, 0x0c, '\r' => true,
        else => false,
    };
}

/// Orders two C pointers by address: -1, 0 or 1. `[*c]` values may be null,
/// and the C compares the order of two distinct objects, so compare integers.
pub fn order(a: [*c]const u8, b: [*c]const u8) i32 {
    assert(@sizeOf([*c]const u8) == @sizeOf(usize));
    assert(@alignOf([*c]const u8) == @alignOf(usize));
    if (@intFromPtr(a) < @intFromPtr(b)) return -1;
    if (@intFromPtr(a) > @intFromPtr(b)) return 1;
    return 0;
}

/// A writable pointer to a string literal, as the C writes `char *cmd = "..."`.
pub inline fn text(comptime bytes: [:0]const u8) [*c]u8 {
    assert(bytes.len < max_yytext);
    assert(bytes[bytes.len] == 0);
    return @constCast(bytes.ptr);
}
