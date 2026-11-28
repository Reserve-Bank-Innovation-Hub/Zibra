// SPDX-License-Identifier: Apache-2.0

//! The driver's option state: every `cobra_prep.c` file-scope flag and path.
//!
//! The C's `main` stores each option in a file-scope variable, and the whole
//! engine reads those variables: the lexer's language profile, the pattern
//! units' `tokrange`, the command layer's `-N` handling. A rewritten driver
//! cannot keep that state private, so the definitions live here and the patched
//! copy of the translated unit declares them `extern` (`tools/patch_prep.zig`
//! makes that change, count-checked, and refuses to build when this file and the
//! copy disagree about a type or an initial value).
//!
//! Every initialiser is the C's, and every one is spelled exactly as the
//! generated unit spells it so the build-time comparison stays a plain text
//! comparison. `abi.zig` declares the same symbols for the driver's own use;
//! the declarations are not definitions and the linker resolves both to the
//! storage below.
//!
//! `-var` assignments (`cl_var`) and the worker-thread table (`t_id`) are owned
//! by `values.zig` and `files.zig` but defined here, with everything else the
//! option loop writes.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const pattern = @import("zibra_pattern").abi;

/// C `struct ArgList`: one `-var name=value` assignment.
const ArgList = abi.ArgList;
/// C `struct Pass`: one worker's renumbering base.
const Pass = abi.Pass;
/// `pthread_t`: one worker thread handle.
const pthread_t = abi.pthread_t;
/// One worker's token window, the array `tokrange` points at.
const TokRange = pattern.tok_range;

// --- language and tagging profile -----------------------------------------

/// `-ada`: Ada keywords and attributes.
pub export var ada: c_int = 0;
/// `-allheaderfiles`: read every header file, not only the first.
pub export var all_headers: c_int = 0;
/// `-c++`: C++ keywords and scopes.
pub export var cplusplus: c_int = 0;
/// `-java`: Java keywords.
pub export var java: c_int = 0;
/// `-html`: document mode; `handle_typedefs` goes off with it.
pub export var html: c_int = 0;
/// `-Python`: Python keywords and indentation.
pub export var python: c_int = 0;
/// `-m`: lex macro bodies instead of preprocessing.
pub export var parse_macros: c_int = 0;
/// `-text`: text strings and symbols only, no token types.
pub export var textmode: c_int = 0;
/// `-i`: case-insensitive matching.
pub export var case_insensitive: c_int = 0;
/// `-notypes` clears this; the lexer then never tags a type name.
pub export var with_type: c_int = 1;
/// `-noqualifiers` clears this; the lexer then never tags a qualifier.
pub export var with_qual: c_int = 1;
/// `-notypedefs`, `-html` and `-text` clear this; the typedef pass is skipped.
pub export var handle_typedefs: c_int = 1;

// --- token and comment output ---------------------------------------------

/// `-eol`: emit end-of-line tokens.
pub export var eol: c_int = 0;
/// `-eof`: cleared by `-eof`, which omits the end-of-file token.
pub export var eof: c_int = 1;
/// `-echo`: echo the input as it is read.
pub export var echo: c_int = 0;
/// `-noecho`: do not echo typed characters in the interactive loop.
pub export var no_echo: c_int = 0;
/// `-terse`: `d`, `l` and `p` print no token display.
pub export var no_display: c_int = 0;
/// `-quiet`: no script echo and no match counter.
pub export var no_match: c_int = 0;
/// `-noheaderfiles`, `-z`: skip header files.
pub export var no_headers: c_int = 0;
/// `-tok`: tokenize only.
pub export var Ctok: c_int = 0;
/// `-tgrep`: reserved for tgrep; the flag only records it.
pub export var tgrep: c_int = 0;
/// `-tcount`: count tokens.
pub export var tcount: c_int = 0;
/// `-lcount`: count lines.
pub export var lcount: c_int = 0;
/// `-scrub`: scrub format.
pub export var scrub: c_int = 0;
/// `-global`: match across file boundaries.
pub export var across_file_match: c_int = 0;

// --- preprocessing --------------------------------------------------------

/// `-nocpp`; the C's default is off, so this starts at 1 (`cpp off`).
pub export var no_cpp: c_int = 1;
/// Set by `-nocpp` written as an option: `-D` no longer re-enables cpp.
pub export var no_cpp_sticks: c_int = 0;
/// The preprocessor `-cpp=NAME` selected, and the language `-profile` selected.
pub export var CPP: [*c]u8 = @as([*c]u8, @constCast("gcc"));
pub export var lang: [*c]u8 = @as([*c]u8, @constCast("c"));
/// The `-D`/`-I`/`-U` words, one array of `N_max` slots.
pub export var Preproc: [*c][*c]u8 = null;
/// Slots in `Preproc`; `-N` grows it.
pub export var N_max: c_int = 128;
/// `-prune`: drop `#if 0` blocks after the read.
pub export var pruneifzero: c_int = 0;
/// Set when `strip_comments_and_renumber` sees a `@suppress` tag.
pub export var has_suppress_tags: c_int = 0;

// --- file sources ---------------------------------------------------------

/// `-F file`: the file holding the list of input files.
pub export var file_list: [*c]u8 = null;
/// `-recursive pattern`: the `find` pattern that fills `file_list`.
pub export var recursive: [*c]u8 = null;
/// `-seed file`: JSON output read back into the initial pattern sets.
pub export var seedfile: [*c]u8 = null;
/// Set when the option loop left no file argument: read standard input.
pub export var read_stdin: c_int = 0;
/// Files recorded by `remember`; a diagnostic counter.
pub export var Nfiles: c_int = 0;
/// `static char tmpf[32]`: the temporary file name `-recursive` writes.
pub export var tmpf: [32]u8 = std.mem.zeroes([32]u8);

// --- what to match and how to run -----------------------------------------

/// `-f file`, `-c commands`, `-var` assignments and the `cwe` arguments.
pub export var cobra_target: [*c]u8 = null;
pub export var cobra_commands: [*c]u8 = null;
pub export var cl_var: [*c]ArgList = null;
pub export var cwe_args: [*c]u8 = null;
/// `-solo`: run an inline program without input files.
pub export var solo: c_int = 0;
/// `-preserve`: keep the temporary files in `/tmp`.
pub export var preserve: c_int = 0;
/// `-runtimes`: report commands that took longer than a second.
pub export var runtimes: c_int = 0;
/// `-showprog`: draw the graph of the first inline program.
pub export var showprog: c_int = 0;
/// `-g`: the GUI; this build records the flag and never starts it.
pub export var gui: c_int = 0;
/// `-view`: draw the DFA of an expression instead of running it.
pub export var view: c_int = 0;
/// `-v`, twice for `p_debug`: the verbosity counters.
pub export var verbose: c_int = 0;
pub export var p_debug: c_int = 0;
/// `-N`: how many worker threads read the input.
pub export var Ncore: c_int = 1;
/// The worker thread handles `ini_par` starts, one per core.
pub export var t_id: [*c]pthread_t = null;
/// `static Pass *pass_arg`: each worker's renumbering base.
pub export var pass_arg: [*c]Pass = null;
/// Each worker's token window, `TokRange **`, one per core.
pub export var tokrange: [*c][*c]TokRange = null;
/// `-MaxMem N`, in megabytes; the heap reads it once at start-up.
pub export var MaxMemory: c_ulong = 24000;

// --- stdin streaming ------------------------------------------------------

/// `-stream N`: the buffer limit, in tokens, for input read from stdin.
pub export var stream_lim: c_int = 100000;
/// `-stream_margin N`: how many tokens of the window are held back.
pub export var stream_margin: c_int = 100;
/// Non-zero once `-stream_margin` set `stream_margin` itself.
pub export var stream_margin_set: c_int = 0;
/// `-stream_override`: stream a script the engine would otherwise refuse.
pub export var stream_override: c_int = 0;

// --- paths ----------------------------------------------------------------

/// The installation root (`C_BASE`), its temporary directory, the program
/// name, and the extra arguments `--` passes to a standalone backend.
pub export var C_BASE: [*c]u8 = @as([*c]u8, @constCast("."));
pub export var C_TMP: [*c]u8 = @as([*c]u8, @constCast(""));
pub export var progname: [*c]u8 = @as([*c]u8, @constCast(""));
pub export var backend: [*c]u8 = @as([*c]u8, @constCast(""));

comptime {
    assert(@sizeOf([*c]u8) == @sizeOf(usize));
    assert(@sizeOf(ArgList) == 3 * @sizeOf(usize));
    assert(@sizeOf(@TypeOf(tmpf)) == 32);
    assert(@alignOf(TokRange) == @alignOf(usize));
    assert(@sizeOf(Pass) == 2 * @sizeOf(c_int));
}
