// SPDX-License-Identifier: Apache-2.0

//! The C ABI the hand-written driver stands on.
//!
//! `cobra_prep.c` owns the option flags as file-scope globals; the rest of the
//! engine (the lexer, the evaluator, the checkers) reads the same globals
//! through `cobra_pre.h`. A rewritten driver cannot keep that state private:
//! a second copy would be a second owner and the lexer's language profile would
//! be resolved from whichever copy it happened to see. This file therefore
//! declares, in one place, exactly the symbols the driver reads and writes,
//! with the types the defining unit uses.
//!
//! Two kinds of symbol are declared:
//!
//!   * globals defined by `cobra_prep.c` itself. Thirteen of them were `static`
//!     in the C; `tools/patch_prep.zig` widens their linkage in its private
//!     copy of the translated unit so this module can name them. They are the
//!     driver's own state and no other unit may write them.
//!   * globals and entry points defined by other units (`cobra_prim.c`'s
//!     token stream, `cobra_lex.c`'s `line`/`c_lex`, the output unit's flags).
//!     Those are borrowed: the driver calls them exactly where the C did.
//!
//! Nothing here allocates, imports another unit or has logic: it is
//! declarations plus the `Hooks` record that carries the few still-translated
//! `cobra_prep.c` functions the driver calls (`set_base`, `list_checkers`,
//! `do_configure`). The engine record types (`Prim`, `Pre`) are named by the
//! module that walks them (`files.zig`, `process.zig`), not here, so this file
//! can be compiled on its own by `src/driver_test.zig`.
//! They are function pointers rather than `extern` calls because those
//! functions stay internal to the translated unit, so exporting them would
//! widen a symbol set for no reason.

const std = @import("std");
const assert = std.debug.assert;

/// `struct Pass` from `cobra_prep.c`: a worker id and the first sequence
/// number its tokens are renumbered from.
pub const Pass = extern struct {
    who: c_int,
    start_nr: c_int,
};

/// C `struct ArgList` (`cobra_prim.h`): one `-var name=value` assignment.
/// The driver's `set_par` is the only writer.
pub const ArgList = extern struct {
    s: [*c]u8,
    nm: [*c]u8,
    nxt: [*c]ArgList,
};

/// The translated `cobra_prep.c` functions the driver still calls. Each is a
/// `callconv(.c)` function in the translated unit; `tools/patch_prep.zig`
/// builds this record inside that unit so no symbol has to be exported.
pub const Hooks = struct {
    /// `set_base`: locates the installation through `~/.cobra`.
    set_base: *const fn () callconv(.c) c_int,
    /// `list_checkers`: prints the predefined `-f` checks.
    list_checkers: *const fn () callconv(.c) void,
    /// `do_configure`: records the installation directory.
    do_configure: *const fn ([*c]const u8) callconv(.c) c_int,
    /// The rest of the translated main: it takes the remaining `argc`/`argv`
    /// and the state number to enter.
    continue_main: Continuation,
};

/// Signature of the translated main's post-option body: the remaining
/// `argc`/`argv`, and the state to enter (`148` is "options done", `139` is
/// Cobra's `goto cwe_mode` target).
pub const Continuation = *const fn (c_int, [*c][*c]u8, c_int) callconv(.c) c_int;

/// State number of the translated body just after the option loop.
pub const continue_after_options: c_int = 148;
/// State number of Cobra's `cwe_mode:` label, reached by `goto` from `-cwe`.
pub const continue_cwe_mode: c_int = 139;

// --- option state owned by the driver -------------------------------------

/// One `char *Preproc[N_max]`: the `-D`/`-I`/`-U` words, one set per worker.
/// `cpp.zig` allocates it with the C's caller id and grows it for `-N`.
pub extern var Preproc: [*c][*c]u8;
/// NUL-terminated C strings; the initialisers are the C's literals.
pub extern var CPP: [*c]u8;
pub extern var lang: [*c]u8;
pub extern var file_list: [*c]u8;
pub extern var recursive: [*c]u8;
pub extern var seedfile: [*c]u8;
/// `static int` in the C: how many `Preproc` slots exist.
pub extern var N_max: c_int;
/// `static char tmpf[32]`: the `-recursive` file list's temporary name.
pub extern var tmpf: [32]u8;
/// `static int` flags the C kept private.
pub extern var with_qual: c_int;
pub extern var with_type: c_int;
pub extern var handle_typedefs: c_int;
pub extern var textmode: c_int;
/// `static Pass *pass_arg`: per-worker renumbering bases.
pub extern var pass_arg: [*c]Pass;

// --- option flags and paths, defined by the translated unit ----------------

/// Every `int` flag `cobra_prep.c` exports, with the C's initial value.
pub extern var ada: c_int;
pub extern var across_file_match: c_int;
pub extern var all_headers: c_int;
pub extern var case_insensitive: c_int;
pub extern var cplusplus: c_int;
pub extern var Ctok: c_int;
pub extern var echo: c_int;
pub extern var eol: c_int;
pub extern var eof: c_int;
pub extern var gui: c_int;
pub extern var html: c_int;
pub extern var java: c_int;
pub extern var Ncore: c_int;
pub extern var no_cpp: c_int;
pub extern var no_cpp_sticks: c_int;
pub extern var no_echo: c_int;
pub extern var no_display: c_int;
pub extern var no_headers: c_int;
pub extern var no_match: c_int;
pub extern var parse_macros: c_int;
pub extern var p_debug: c_int;
pub extern var preserve: c_int;
pub extern var pruneifzero: c_int;
pub extern var python: c_int;
pub extern var runtimes: c_int;
pub extern var scrub: c_int;
pub extern var showprog: c_int;
pub extern var solo: c_int;
pub extern var stream_lim: c_int;
pub extern var stream_margin: c_int;
pub extern var stream_margin_set: c_int;
pub extern var stream_override: c_int;
pub extern var lcount: c_int;
pub extern var tcount: c_int;
pub extern var tgrep: c_int;
pub extern var verbose: c_int;
pub extern var view: c_int;
/// `-MaxMem N`, in megabytes.
pub extern var MaxMemory: c_ulong;
/// The C strings the option loop stores.
pub extern var progname: [*c]u8;
pub extern var backend: [*c]u8;
pub extern var cobra_target: [*c]u8;
pub extern var cobra_commands: [*c]u8;
pub extern var C_BASE: [*c]u8;
pub extern var C_TMP: [*c]u8;
/// `-var` assignments; `set_par` owns the list.
pub extern var cl_var: [*c]ArgList;

// --- flags other units define ---------------------------------------------

/// `cobra_json.c`'s output selection and `stream`'s tri-state (`-1`, `0`, `1`).
pub extern var json_format: c_int;
pub extern var json_plus: c_int;
pub extern var stream: c_int;
pub extern var p_matched: c_int;
/// The inline expression `-e`/`-re`/`-pe` selected; `cobra_json.c` defines it.
pub extern var cobra_texpr: [*c]u8;
/// Set by the inline-program parser; `cobra_json.c` defines it.
pub extern var unnumbered: c_int;
/// Tokens handed out by the preprocessor, `cobra_prim.c`; a new worker stream
/// starts counting from here (`ini_pre`).
pub extern var count: c_int;

// --- libc ----------------------------------------------------------------

/// The two standard streams, as `FILE *`.
pub extern var stdout: ?*anyopaque;
pub extern var stderr: ?*anyopaque;

pub extern fn emalloc(size: usize, caller: c_int) ?*anyopaque;
pub extern fn printf(format: [*c]const u8, ...) c_int;
pub extern fn fputs(text: [*c]const u8, stream: ?*anyopaque) c_int;
pub extern fn fprintf(stream: ?*anyopaque, format: [*c]const u8, ...) c_int;
pub extern fn sprintf(buffer: [*c]u8, format: [*c]const u8, ...) c_int;
pub extern fn snprintf(buffer: [*c]u8, size: usize, format: [*c]const u8, ...) c_int;
pub extern fn strlen(text: [*c]const u8) usize;
pub extern fn strcpy(destination: [*c]u8, source: [*c]const u8) [*c]u8;
pub extern fn strcmp(left: [*c]const u8, right: [*c]const u8) c_int;
pub extern fn strncmp(left: [*c]const u8, right: [*c]const u8, n: usize) c_int;
pub extern fn strchr(text: [*c]const u8, symbol: c_int) [*c]u8;
pub extern fn strrchr(text: [*c]const u8, symbol: c_int) [*c]u8;
pub extern fn strstr(haystack: [*c]const u8, needle: [*c]const u8) [*c]u8;
pub extern fn atoi(text: [*c]const u8) c_int;
pub extern fn fopen(path: [*c]const u8, mode: [*c]const u8) ?*anyopaque;
pub extern fn fgets(buffer: [*c]u8, size: c_int, file: ?*anyopaque) [*c]u8;
pub extern fn fclose(file: ?*anyopaque) c_int;
pub extern fn mkstemp(template: [*c]u8) c_int;
pub extern fn close(descriptor: c_int) c_int;
pub extern fn system(command: [*c]const u8) c_int;
pub extern fn unlink(path: [*c]const u8) c_int;
/// libc `exit`, so buffered stdout is flushed exactly as the C flushed it.
pub extern fn exit(status: c_int) noreturn;

// --- engine entry points other units export ------------------------------

/// Reads one file into worker `cid`'s token stream; `cobra_prep.c` keeps it.
pub extern fn add_file(name: [*c]u8, cid: c_int, line_zero: c_int) c_int;
/// Records a file name for worker `cid`; `cobra_prim.c`.
pub extern fn rem_file(name: [*c]u8, cid: c_int) void;
/// Hands out the next file name for worker `cid`; `cobra_prim.c`.
pub extern fn get_file(cid: c_int) [*c]u8;
/// Calibrates a worker's typedef table; `cobra_prep.c` keeps the body, but it
/// is reached from the hand-written worker loop, so it is exported.
pub extern fn typedefs(cid: c_int) void;
pub extern fn do_lock(cid: c_int, caller: c_int) void;
pub extern fn do_unlock(cid: c_int, caller: c_int) void;
pub extern fn start_timer(cid: c_int) void;
pub extern fn stop_timer(cid: c_int, print: c_int, tag: [*c]const u8) void;
/// The lexer's per-file entry points, exported by `zibra_lex`.
pub extern fn line(cid: c_int) void;
pub extern fn add_eof(cid: c_int) void;
pub extern fn c_lex(cid: c_int) c_int;
pub extern fn t_lex(cid: c_int) void;
/// The bracket-balance check at end of file; `cobra_prim.c`.
pub extern fn sanitycheck(cid: c_int) c_int;

comptime {
    // Layouts other units write through: a drift here is a misread field.
    assert(@sizeOf(Pass) == 2 * @sizeOf(c_int));
    assert(@offsetOf(Pass, "start_nr") == @offsetOf(Pass, "who") + @sizeOf(c_int));
    assert(@sizeOf(ArgList) == 3 * @sizeOf(usize));
    assert(@offsetOf(ArgList, "nxt") == 2 * @sizeOf(usize));
    assert(@sizeOf([*c]u8) == @sizeOf(usize));
}
