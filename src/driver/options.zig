// SPDX-License-Identifier: Apache-2.0

//! The command line: every option Cobra accepts, parsed once into `Options`.
//!
//! The C's `main` is a 700-line `while (argc > 1 && argv[1][0] == '-')` around
//! a switch on `argv[1][1]`, with two `goto`s out of the middle (`RegEx` and
//! `cwe_mode`) and about thirty side effects on file-scope flags. The flags are
//! read by the rest of the engine, so they cannot simply move into this module:
//! `Options` is the typed form of them, and `apply` writes it back to the
//! engine's globals after *every* option. That makes the globals live at every
//! point where the C could observe them (a usage screen mid-parse reads
//! `-nocpp` and the stream limits; `-l` and `-p -view` call into the
//! installation through `Hooks`), without letting twenty handlers write fifty
//! globals directly.
//!
//! Two spelling rules are contracts and are kept literally:
//!
//!   * exact `strcmp` where the C used `strcmp`, and `strncmp` with the same
//!     length where the C used a prefix, so `-cpp=clang`, `-preserve` and
//!     `-prepare` are still distinct outcomes in the same order;
//!   * the C's first-match order, because `-pre` is tested before `-prune` and
//!     `-java` before `-json`.
//!
//! `goto cwe_mode` becomes `Result.cwe_mode`: the translated main is re-entered
//! at the C's label, with the option's hyphen removed in place exactly as
//! `argv[1]++` did. `check_argc` becomes `missing`, which prints the same
//! diagnostic and returns the same usage. Nothing allocates except the C's own
//! `-D`/`-I`/`-U` accumulation and the `--` backend string.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const cpp = @import("cpp.zig");
const patterns = @import("patterns.zig");
const usage_screen = @import("usage.zig");

/// Every flag the option loop can set, with the C's initialisers. Grouped by
/// what the rest of the engine uses the group for.
pub const Options = struct {
    // Language and profile selection (`src/lang/engine_map.zig` reads these).
    ada: bool = false,
    all_headers: bool = false,
    cplusplus: bool = false,
    java: bool = false,
    html: bool = false,
    python: bool = false,
    parse_macros: bool = false,
    textmode: bool = false,
    case_insensitive: bool = false,
    /// `-notypes`, `-noqualifiers`, `-notypedefs` turn tagging off (default on).
    with_type: bool = true,
    with_qual: bool = true,
    handle_typedefs: bool = true,
    // Token and comment output.
    eol: bool = false,
    /// `-eof` omits end-of-file tokens (default: emit them).
    eof: bool = true,
    echo: bool = false,
    no_echo: bool = false,
    no_display: bool = false,
    no_match: bool = false,
    no_headers: bool = false,
    ctok: bool = false,
    tgrep: bool = false,
    tcount: bool = false,
    lcount: bool = false,
    unnumbered: bool = false,
    json_format: c_int = 0,
    json_plus: c_int = 0,
    // What to match: one of these, or none.
    expr: [*c]u8 = null,
    target: [*c]u8 = null,
    commands: [*c]u8 = null,
    across_file_match: bool = false,
    // Preprocessing.
    no_cpp: bool = true,
    no_cpp_sticks: bool = false,
    cpp: [*c]u8 = @constCast("gcc"),
    lang: [*c]u8 = @constCast("c"),
    // File sources.
    file_list: [*c]u8 = null,
    recursive: [*c]u8 = null,
    seedfile: [*c]u8 = null,
    stream: c_int = 0,
    stream_lim: c_int = 100000,
    stream_margin: c_int = 100,
    stream_margin_set: bool = false,
    stream_override: c_int = 0,
    // How to run.
    cores: c_int = 1,
    solo: bool = false,
    preserve: bool = false,
    pruneifzero: bool = false,
    runtimes: c_int = 0,
    scrub: bool = false,
    showprog: bool = false,
    gui: bool = false,
    view: bool = false,
    verbose: c_int = 0,
    p_debug: c_int = 0,
    max_memory: c_ulong = 24000,
    backend: [*c]u8 = @constCast(""),

    /// Writes the options to the engine's globals, which is what the C's
    /// individual assignments did. Called after every parsed option.
    pub fn apply(self: *const Options) void {
        assert(@sizeOf(Options) > 0);
        abi.ada = @intFromBool(self.ada);
        abi.all_headers = @intFromBool(self.all_headers);
        abi.cplusplus = @intFromBool(self.cplusplus);
        abi.java = @intFromBool(self.java);
        abi.html = @intFromBool(self.html);
        abi.python = @intFromBool(self.python);
        abi.parse_macros = @intFromBool(self.parse_macros);
        abi.textmode = @intFromBool(self.textmode);
        abi.case_insensitive = @intFromBool(self.case_insensitive);
        abi.with_type = @intFromBool(self.with_type);
        abi.with_qual = @intFromBool(self.with_qual);
        abi.handle_typedefs = @intFromBool(self.handle_typedefs);
        abi.eol = @intFromBool(self.eol);
        abi.eof = @intFromBool(self.eof);
        abi.echo = @intFromBool(self.echo);
        abi.no_echo = @intFromBool(self.no_echo);
        abi.no_display = @intFromBool(self.no_display);
        abi.no_match = @intFromBool(self.no_match);
        abi.no_headers = @intFromBool(self.no_headers);
        abi.Ctok = @intFromBool(self.ctok);
        abi.tgrep = @intFromBool(self.tgrep);
        abi.tcount = @intFromBool(self.tcount);
        abi.lcount = @intFromBool(self.lcount);
        abi.unnumbered = @intFromBool(self.unnumbered);
        abi.json_format = self.json_format;
        abi.json_plus = self.json_plus;
        abi.cobra_texpr = self.expr;
        abi.cobra_target = self.target;
        abi.cobra_commands = self.commands;
        abi.across_file_match = @intFromBool(self.across_file_match);
        abi.no_cpp = @intFromBool(self.no_cpp);
        abi.no_cpp_sticks = @intFromBool(self.no_cpp_sticks);
        abi.CPP = self.cpp;
        abi.lang = self.lang;
        abi.file_list = self.file_list;
        abi.recursive = self.recursive;
        abi.seedfile = self.seedfile;
        abi.stream = self.stream;
        abi.stream_lim = self.stream_lim;
        abi.stream_margin = self.stream_margin;
        abi.stream_margin_set = @intFromBool(self.stream_margin_set);
        abi.stream_override = self.stream_override;
        abi.Ncore = self.cores;
        abi.solo = @intFromBool(self.solo);
        abi.preserve = @intFromBool(self.preserve);
        abi.pruneifzero = @intFromBool(self.pruneifzero);
        abi.runtimes = self.runtimes;
        abi.scrub = @intFromBool(self.scrub);
        abi.showprog = @intFromBool(self.showprog);
        abi.gui = @intFromBool(self.gui);
        abi.view = @intFromBool(self.view);
        abi.verbose = self.verbose;
        abi.p_debug = self.p_debug;
        abi.MaxMemory = self.max_memory;
        abi.backend = self.backend;
    }
};

/// The C's `argc`/`argv` pair while options are consumed: `argv[1]` is the
/// option under test, and `argc` counts from there.
pub const Cursor = struct {
    argv: [*c][*c]u8,
    argc: c_int,

    /// The option under test.
    pub fn option(self: *const Cursor) [*c]u8 {
        assert(self.argc > 1);
        assert(self.argv != null);
        return self.argv[1];
    }

    /// `argc > n`: true when the option at `argv[1]` is followed by at least
    /// `n` arguments, which is what the C's `check_argc(n, …)` tests.
    pub fn has_arguments(self: *const Cursor, n: c_int) bool {
        assert(n >= 1);
        return self.argc > n;
    }

    /// The C's `argc--; argv++;` inside a case: skips the option's value. The C
    /// does not check that a value exists, and neither does this: `-MaxMem` with
    /// no value decrements to zero and the C dies in `atoi`.
    pub fn skip_value(self: *Cursor) void {
        assert(self.argv != null);
        self.argv += 1;
        self.argc -= 1;
    }

    /// The C's loop tail `argv++; argc--;`. `argc` may reach zero or, for an
    /// option that skipped a value it did not have, below it; the loop test
    /// `argc > 1` then ends the loop, exactly as in the C.
    pub fn next(self: *Cursor) void {
        assert(self.argv != null);
        self.skip_value();
    }

    /// Reads `argv[1]` after `skip_value` without requiring it to exist. The C
    /// dereferenced the slot even when the value was omitted — it holds the
    /// argv array's null terminator — and died in libc. Keeping the raw read
    /// keeps that outcome a signal instead of a panic.
    pub fn raw_argument(self: *const Cursor) [*c]u8 {
        assert(self.argv != null);
        return self.argv[1];
    }
};

/// How the option loop ended.
pub const Result = union(enum) {
    /// Options are done: run the rest of `main`.
    options_done,
    /// The C's `goto cwe_mode`: enter main after the option loop at that label.
    cwe_mode,
    /// Return this status from `main`.
    status: c_int,
};

/// One option's effect, before the loop decides what happens next.
pub const Outcome = union(enum) {
    /// Consumed; advance and test the next argument.
    next,
    /// Print `usage(arg)` and return 1.
    usage: [*c]u8,
    /// Return this status immediately.
    exit: c_int,
    /// Cobra's `goto cwe_mode`.
    cwe,
    /// `-l`: locate the installation, list its checks, return 0.
    list_checkers,
    /// `-configure dir`: record it and return its status.
    configure: [*c]const u8,
};
