// SPDX-License-Identifier: Apache-2.0

//! The rest of `main`: from the end of the options to the command loop.
//!
//! This is the C's body after the option loop, including the `cwe_mode:`
//! label. The label is an `Entry` value, not a second copy of the code: the
//! option loop's `goto cwe_mode` lands at `gather_cwe` with every earlier step
//! (the default `Preproc` copy, the backend help check, `set_base`, the taint
//! check) skipped, exactly as the jump skipped them.
//!
//! What the body does, in the C's order: validate the `-f` suffix and the
//! `-D`-without-cpp case, enable `EOL`/`EOF` markers an expression needs,
//! initialise the engine, seed the file queue (`-solo`, `-recursive`, `-F`,
//! or `argv`), fall back to stdin, reject streaming combinations that cannot
//! work, read stdin, run the post-read passes, and enter `cobra_main`.
//!
//! `goto skip_files` from the `-solo` setup is a call to `finish`: the C skips
//! only the file reads, not the passes that follow them.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const addfile = @import("addfile.zig");
const comments = @import("comments.zig");
const config = @import("config.zig");
const cpp = @import("cpp.zig");
const files = @import("files.zig");
const html_pass = @import("html.zig");
const lex = @import("zibra_lex");
const prune_pass = @import("prune.zig");
const rulesets = @import("rulesets.zig");
const python_pass = @import("python.zig");
const typedefs = @import("typedefs.zig");
const pattern = @import("zibra_pattern").abi;

/// A source token: `struct Prim` from cobra_prim.h.
const Prim = pattern.prim;

/// Where the body starts: after the options, or at the C's `cwe_mode:` label.
pub const Entry = enum { options_done, cwe_mode };

/// The token list's head/tail and their counter, `cobra_prim.c`'s globals.
pub extern var prim: ?*Prim;
pub extern var plst: ?*Prim;
pub extern var count: c_int;

/// `main`'s post-option body; `argc`/`argv` are the option loop's remainder.
pub fn run(argc_in: c_int, argv_in: [*c][*c]u8, entry: Entry) c_int {
    assert(argv_in != null);
    assert(argc_in >= 1);
    if (entry == .options_done) {
        cpp.preproc_setdefault();
        if (abi.strstr(abi.backend, "help") != null) {
            abi.cobra_main();
            return 0;
        }
        if (config.set_base() == 0) {
            _ = abi.fprintf(
                abi.stderr(),
                "error: cannot open ~/.cobra : check tool configuration\n",
            );
        }
        if (abi.strstr(abi.progname, "taint") != null) abi.handle_typedefs = 0;
    }
    var argc = argc_in;
    var argv = argv_in;
    if (entry == .cwe_mode or abi.strstr(abi.progname, "cwe") != null) {
        gather_cwe(&argc, &argv);
    }
    check_target();
    select_language_target(argc, argv);
    check_cpp_words();
    enable_markers();
    _ = abi.umask(0o022);
    abi.prep_pre();
    abi.ini_timers();
    abi.ini_lock();
    if (abi.solo != 0) {
        solo_streams();
        return finish();
    }
    if (abi.recursive != null and !recursive_list()) return 1;
    if (abi.file_list != null) {
        if (argc > 1) {
            _ = abi.fprintf(
                abi.stderr(),
                "%s: error, %d redundant args, starting with '%s'\n",
                abi.progname,
                argc - 1,
                argv[1],
            );
            return 1;
        }
        argv = files.prep_args(abi.file_list, &argc);
        if (argv == null or argc <= 1) {
            _ = abi.fprintf(
                abi.stderr(),
                "%s: error reading '%s'\n",
                abi.progname,
                abi.file_list,
            );
            return 1;
        }
    }
    scan_files(argc, argv);
    if (argc == 1 and abi.gui == 0) {
        abi.read_stdin = 1;
        if (abi.stream == 0) abi.stream = 1;
    }
    if (streaming_rejected()) return 1;
    if (abi.read_stdin != 0 and abi.view == 0 and !read_stdin_files()) return 1;
    if (abi.Ctok != 0) return 0;
    abi.post_process(1);
    comments.strip_comments_and_renumber(1);
    return finish();
}

/// The C's `cwe_mode:` block: gather the non-filename arguments for `cwe`.
fn gather_cwe(argc: *c_int, argv: *[*c][*c]u8) void {
    assert(argc.* > 0);
    assert(argv.* != null);
    abi.no_match = 1;
    if (abi.cobra_target != null) {
        const size = abi.strlen(abi.cobra_target) + 2;
        abi.cwe_args = @ptrCast(@alignCast(abi.emalloc(size, 34).?));
        _ = abi.snprintf(abi.cwe_args, size, "%s ", abi.cobra_target);
    }
    while (argc.* > 1 and abi.strchr(argv.*[1], '.') == null) {
        var size = abi.strlen(argv.*[1]) + 2;
        if (abi.cwe_args == null) {
            abi.cwe_args = @ptrCast(@alignCast(abi.emalloc(size, 35).?));
            _ = abi.snprintf(abi.cwe_args, size, "%s ", argv.*[1]);
        } else {
            size += abi.strlen(abi.cwe_args) + 1;
            const previous = abi.cwe_args;
            const joined: [*c]u8 = @ptrCast(@alignCast(abi.emalloc(size, 36).?));
            _ = abi.snprintf(joined, size, "%s%s ", previous, argv.*[1]);
            abi.cwe_args = joined;
        }
        argc.* -= 1;
        argv.* += 1;
    }
}

/// The C's `-f` suffix check: a C source or header cannot name a script.
fn check_target() void {
    const target = abi.cobra_target orelse return;
    if ((abi.strstr(target, ".c") != null and abi.strstr(target, ".cobra") == null) or
        abi.strstr(target, ".h") != null)
    {
        _ = abi.fprintf(abi.stderr(), "error: bad filename suffix for: -f %s\n", target);
        abi.cobra_target = null;
    }
}

/// `-f` picks the rule set for the language of the sources.
///
/// Zibra extension, off when the named file is a language-specific set or any
/// other script: only the generic `tiger_style.zibra` has variants. The
/// language comes from the first argument with an extension the table knows,
/// so `zibra -f main/tiger_style.zibra src/lib.rs` runs the Rust patterns
/// instead of the C ones. A run that names no known extension keeps the file
/// as written, which is the Cobra behaviour.
fn select_language_target(argc: c_int, argv: [*c][*c]u8) void {
    assert(argc >= 1);
    assert(argv != null);
    const target = abi.cobra_target orelse return;
    const target_text = std.mem.span(@as([*:0]const u8, @ptrCast(target)));
    if (!rulesets.isGenericRule(target_text)) return;
    var index: usize = 1;
    while (index < @as(usize, @intCast(argc))) : (index += 1) {
        const argument = argv[index];
        if (argument == null or argument[0] == '-') continue;
        const path = std.mem.span(@as([*:0]const u8, @ptrCast(argument)));
        const rule = rulesets.forPath(path) orelse continue;
        if (std.mem.eql(u8, rule, rulesets.generic)) return;
        // A variant sits beside the generic set's directory (`main/` next to
        // `tiger/`), so the named file's parent-of-parent resolves the table's
        // relative path. A bare name with no directory is left relative and
        // resolved through `C_BASE`, like any other `-f` argument.
        const selected = if (std.fs.path.dirname(target_text)) |directory|
            sibling_path(directory, rule) orelse return
        else
            rule;
        abi.cobra_target = @ptrCast(@constCast(selected.ptr));
        if (abi.verbose != 0) {
            _ = abi.printf(
                "cobra: -f %s: selecting %s for %s\n",
                target,
                selected.ptr,
                argument,
            );
        }
        return;
    }
}

/// `reference/rules/main/tiger_style.zibra` plus `tiger/x.zibra` becomes
/// `reference/rules/tiger/x.zibra`. Returns null when there is no room.
fn sibling_path(directory: []const u8, rule: []const u8) ?[]const u8 {
    assert(directory.len > 0);
    assert(rule.len > 0);
    const root = std.fs.path.dirname(directory) orelse "";
    if (root.len == 0) return rule;
    const size = root.len + 1 + rule.len + 1;
    if (size > 4096) return null;
    const raw = abi.emalloc(size, 68) orelse return null;
    const buffer: [*]u8 = @ptrCast(raw);
    const written = std.fmt.bufPrintSentinel(buffer[0..size], "{s}/{s}", .{ root, rule }, 0) catch
        return null;
    return written;
}

/// The C's warning for `-D`/`-I`/`-U` words with preprocessing off.
fn check_cpp_words() void {
    assert(abi.Preproc != null);
    if (abi.strlen(abi.Preproc[0]) > 0 and abi.no_cpp != 0) {
        _ = abi.fprintf(
            abi.stderr(),
            "warning: cpp is off, ignoring '%s'\n",
            abi.Preproc[0],
        );
    }
}

/// `-e`/`-pe` text containing `EOL`/`EOF` turns the markers on, verbosely.
fn enable_markers() void {
    const expression = abi.cobra_texpr orelse return;
    if (abi.strstr(expression, "EOL") != null and abi.eol == 0) {
        if (abi.verbose != 0) {
            _ = abi.fprintf(abi.stderr(), "%s: enabling -eol\n", abi.progname);
        }
        abi.eol = 1;
    }
    if (abi.strstr(expression, "EOF") != null and abi.eof == 0) {
        if (abi.verbose != 0) {
            _ = abi.fprintf(abi.stderr(), "%s: enabling -eof\n", abi.progname);
        }
        abi.eof = 1;
    }
}

/// The C's `-solo` setup: `Ncore` empty tokens, then `goto skip_files`.
fn solo_streams() void {
    assert(abi.Ncore >= 1);
    const first: *Prim = @ptrCast(@alignCast(abi.hmalloc(@sizeOf(Prim), 0, 0).?));
    clear_token(first);
    first.seq = 0;
    var current = first;
    var worker: c_int = 1;
    while (worker < abi.Ncore) : (worker += 1) {
        const next: *Prim = @ptrCast(@alignCast(abi.hmalloc(@sizeOf(Prim), 0, 0).?));
        clear_token(next);
        next.seq = worker;
        next.prv = current;
        current.nxt = next;
        current = next;
    }
    prim = first;
    plst = current;
    count = abi.Ncore;
}

/// One empty `-solo` token: empty text, type and file name.
fn clear_token(token: *Prim) void {
    assert(@intFromPtr(token) != 0);
    const empty: [*c]u8 = @constCast("");
    token.txt = @ptrCast(empty);
    token.typ = @ptrCast(empty);
    token.fnm = @ptrCast(empty);
}

/// `-recursive`: `find` the matching files into the temporary list file.
fn recursive_list() bool {
    assert(abi.recursive != null);
    _ = abi.strcpy(&abi.tmpf, "/tmp/_f_XXXXXX");
    const descriptor = abi.mkstemp(&abi.tmpf);
    if (descriptor < 0) {
        _ = abi.fprintf(
            abi.stderr(),
            "error: cannot create tmp file for -recursive option\n",
        );
        return false;
    }
    _ = abi.close(descriptor);
    const size = abi.strlen(abi.recursive) + abi.strlen("find . -type f -name ''") + 1;
    const command: [*c]u8 = @ptrCast(@alignCast(abi.emalloc(size, 113).?));
    _ = abi.sprintf(command, "find . -type f -name '%s' > %s 2>&1", abi.recursive, &abi.tmpf);
    if (abi.verbose != 0) _ = abi.printf("writing file_list to %s\n", &abi.tmpf);
    if (abi.system(command) != 0) {
        _ = abi.fprintf(abi.stderr(), "error: find command (-recursive option) failed\n");
        return false;
    }
    abi.file_list = &abi.tmpf;
    return true;
}

/// The two file-loop choices: workers for `-N` with several files, else seq.
fn scan_files(argc: c_int, argv: [*c][*c]u8) void {
    assert(argv != null);
    if (abi.Ncore > 1 and argc > 2) {
        files.ini_files(argc, argv);
        files.par_scan();
        abi.clr_files();
        return;
    }
    files.seq_scan(argc, argv);
    if (abi.handle_typedefs == 0) return;
    if (abi.verbose > 1) _ = abi.printf("typedefs\n");
    abi.start_timer(0);
    typedefs.typedefs(0);
    abi.stop_timer(0, 0, "H");
}

/// The streaming combinations the C rejects before reading anything.
fn streaming_rejected() bool {
    const simple = abi.cobra_texpr == null and abi.cobra_target == null and
        abi.cobra_commands == null and abi.Ctok == 0;
    const reject = simple or abi.Ncore != 1 or abi.no_cpp == 0;
    if (abi.stream != 1 or !reject) return false;
    if (main_name(abi.progname) == null) return false;
    if (abi.no_cpp == 0) {
        _ = abi.fprintf(
            abi.stderr(),
            "%s: error: cannot use -cpp with streaming input\n",
            abi.progname,
        );
    }
    if (abi.Ncore != 1) {
        _ = abi.fprintf(
            abi.stderr(),
            "%s: error: cannot use Ncore>1 with streaming input\n",
            abi.progname,
        );
    }
    if (abi.no_cpp != 0 and abi.Ncore == 1) {
        _ = abi.fprintf(abi.stderr(), "%s: error: streaming input\n", abi.progname);
        _ = abi.fprintf(abi.stderr(), "    requires -e, -pe or -f\n");
    }
    return true;
}

/// The C's `strstr(progname, "cobra")`, with the Zibra extension the generator
/// injects: a binary whose basename is `zibra` counts as the main program.
fn main_name(name: [*c]const u8) [*c]u8 {
    assert(name != null);
    var base = name;
    if (abi.strrchr(name, '/')) |slash| base = slash + 1;
    if (abi.strcmp(base, "zibra") == 0) return @constCast(base);
    return abi.strstr(name, "cobra");
}

/// Reads stdin into the stream, refilling `-stream -tok` windows while the
/// previous window is full. Returns false only for the `-cpp` rejection.
fn read_stdin_files() bool {
    assert(abi.read_stdin != 0);
    if (abi.no_cpp == 0) {
        _ = abi.fprintf(
            abi.stderr(),
            "%s: error: cannot use -cpp when reading stdin\n",
            abi.progname,
        );
        return false;
    }
    if (abi.tgrep == 0) _ = abi.fprintf(abi.stderr(), "%s: reading stdin\n", abi.progname);
    _ = addfile.add_file(@constCast(""), 0, 1);
    while (abi.stream == 1 and abi.Ctok != 0) {
        const previous = plst;
        const line = lex.engine.at(0).lex_lineno;
        if (addfile.add_file(@constCast(""), 0, line) == 0) break;
        // While the first window is still unconnected, `plst` is null and the
        // C keeps refilling (`!rp`); once connected it compares tail seqs. A
        // null `plst` with a non-null `rp` is a C null dereference, kept here.
        if (previous) |old| {
            const tail: *Prim = @ptrCast(plst);
            if (tail.seq <= old.seq) break;
        }
    }
    return true;
}

/// The C's `skip_files:` tail: the per-language passes and the command loop.
fn finish() c_int {
    if (abi.html != 0) {
        html_pass.handle_html();
    } else if (abi.python != 0) {
        python_pass.handle_python();
    }
    if (abi.pruneifzero != 0) prune_pass.prune_if_zero();
    if (abi.seedfile != null) abi.json_import(abi.seedfile, 0);
    abi.cobra_main();
    if (abi.tgrep != 0 and abi.p_matched == 0) return 1;
    return 0;
}
