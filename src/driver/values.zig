// SPDX-License-Identifier: Apache-2.0

//! The options whose meaning is a value or an immediate action.
//!
//! These are the cases of the C's switch that read `argv[2]` (or a suffix of
//! `argv[1]`), or that end the run on the spot: `-c`, `-e`, `-f`, `-F`,
//! `-MaxMem`, `-N`, `-p`/`-pe`, `-r`, `-s`, `-v`, `-V`, `-configure`, `--`.
//! Skipping a value is the C's case-local `argc--; argv++;` — `Cursor.skip_value`
//! — and it is always followed by the loop's own advance, so the value is never
//! seen as an option.
//!
//! Two reads deliberately go through `Cursor.raw_argument` rather than the
//! checked accessor: `-MaxMem`, `-stream`, `-stream_margin`, `-seed` and `-var`
//! dereference `argv[1]` even when the value was omitted, and the pinned C dies
//! there. A checked read would turn that signal into a panic, which is a
//! different observable outcome, so the read stays raw and the crash stays a
//! crash.
//!
//! Allocation is limited to the C's own parse-time calls: `-D`/`-I`/`-U` (in
//! `cpp.zig`), the `--` backend string, `-var` assignments, and the `-N` growth
//! of `Preproc`.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const cpp = @import("cpp.zig");
const options_mod = @import("options.zig");
const parse = @import("parse.zig");
const patterns = @import("patterns.zig");
const usage_screen = @import("usage.zig");

const Cursor = options_mod.Cursor;
const Options = options_mod.Options;
const Outcome = options_mod.Outcome;

/// `'C'`/`'c'`: `-C++`, `-cpp[=…]`, `-comments`, `-configure`, `-cwe`, `-c`.
pub fn value_c(options: *Options, cursor: *Cursor) Outcome {
    assert(@intFromPtr(options) != 0);
    const argument = cursor.option();
    if (parse.is_word(argument, "-c++") or parse.is_word(argument, "-C++")) {
        options.cplusplus = true;
        options.cpp = @constCast("g++");
        options.lang = @constCast("c++");
        return .next;
    }
    if (parse.has_prefix(argument, "-cpp", 4)) {
        options.no_cpp = false;
        if (argument[4] == '=' and abi.strlen(argument) > 6) {
            _ = abi.fprintf(abi.stderr, "setting preprocessor to '%s'\n", argument + 5);
            options.cpp = argument + 5;
        }
        return .next;
    }
    if (parse.is_word(argument, "-comments")) {
        if (options.verbose != 0) {
            _ = abi.fprintf(abi.stderr, "warning: -comments is decprecated (ignored)\n");
        }
        return .next;
    }
    if (parse.is_word(argument, "-configure")) {
        if (!parse.has_value(cursor, 2)) return parse.missing(cursor, "-configure");
        return .{ .configure = cursor.argv[2] };
    }
    if (parse.has_prefix(argument, "-cwe", 4) and abi.strstr(abi.progname, "cwe") != null) {
        // The C's `argv[1]++`: the cwe argument keeps its text, without hyphen.
        cursor.argv[1] += 1;
        return .cwe;
    }
    if (!parse.has_value(cursor, 2)) return parse.missing(cursor, "-c");
    options.commands = cursor.argv[2];
    options.no_match = true;
    cursor.skip_value();
    return .next;
}

/// `-eol`, `-eof`, `-echo`, then the regular-expression forms.
pub fn value_e(options: *Options, cursor: *Cursor) Outcome {
    assert(@intFromPtr(options) != 0);
    const argument = cursor.option();
    if (parse.is_word(argument, "-eol")) {
        options.eol = !options.eol;
        return .next;
    }
    if (parse.is_word(argument, "-eof")) {
        options.eof = !options.eof;
        return .next;
    }
    if (parse.is_word(argument, "-echo")) {
        options.echo = true;
        return .next;
    }
    return expression(options, cursor);
}

/// The C's `RegEx:` label: shared by `-e`, `-re` and `-regex`.
fn expression(options: *Options, cursor: *Cursor) Outcome {
    assert(@intFromPtr(options) != 0);
    options.no_match = true;
    if (!parse.has_value(cursor, 2)) return parse.missing(cursor, "-e -re or -regex");
    options.expr = patterns.check_negations(cursor.argv[2]);
    cursor.skip_value();
    if (options.view) options.p_debug = 5;
    return .next;
}

/// `-f`: the script to execute instead of typing commands.
pub fn value_target(options: *Options, cursor: *Cursor) Outcome {
    assert(@intFromPtr(options) != 0);
    if (!parse.has_value(cursor, 2)) return parse.missing(cursor, "-f");
    options.target = cursor.argv[2];
    cursor.skip_value();
    options.no_match = true;
    if (options.view) options.p_debug = if (options.verbose != 0) 3 else 4;
    return .next;
}

/// `-F`: read file names to process from a file.
pub fn value_file_list(options: *Options, cursor: *Cursor) Outcome {
    assert(@intFromPtr(options) != 0);
    if (!parse.has_value(cursor, 2)) return parse.missing(cursor, "-F");
    options.file_list = cursor.argv[2];
    cursor.skip_value();
    return .next;
}

/// `-MaxMem N`: megabytes of memory the engine may use.
pub fn value_max_memory(options: *Options, cursor: *Cursor) Outcome {
    assert(@intFromPtr(options) != 0);
    assert(parse.is_word(cursor.option(), "-MaxMem"));
    cursor.skip_value();
    // The C converts the value with `atoi` and casts through `unsigned long`.
    options.max_memory = @bitCast(@as(c_long, abi.atoi(cursor.raw_argument())));
    return .next;
}

/// `-Nn`: the worker count is the suffix of the option itself.
pub fn value_cores(options: *Options, cursor: *const Cursor) Outcome {
    assert(@intFromPtr(options) != 0);
    nthreads(cursor.option() + 2);
    options.cores = abi.Ncore;
    return .next;
}

/// The C's `Nthreads`: refuse a non-digit suffix, then set the count.
pub fn nthreads(text: [*c]const u8) void {
    assert(text != null);
    if (text[0] < '0' or text[0] > '9') {
        _ = abi.fprintf(abi.stderr, "error: usage -N[0-9]+\n");
        abi.exit(1);
    }
    set_thread_count(abi.atoi(text));
}

/// The C's `Nthreads_set`, also exported for the interactive `ncore` command.
pub fn set_thread_count(count: c_int) void {
    // The table must exist before it can grow: the prologue allocated it.
    assert(abi.N_max > 0);
    assert(abi.Preproc != null);
    if (count < 1) {
        _ = abi.fprintf(abi.stderr, "error: the number of cores must be positive\n");
        return;
    }
    abi.Ncore = count;
    if (abi.Ncore > abi.N_max) cpp.resize_preproc(abi.Ncore);
}

/// `-pre*`, `-prune*`, `-python*`/`-Python*`, `-pat*`, `-pe*`.
pub fn value_p(options: *Options, cursor: *Cursor, hooks: *const abi.Hooks) Outcome {
    assert(@intFromPtr(options) != 0);
    assert(@intFromPtr(hooks.set_base) != 0);
    const argument = cursor.option();
    if (parse.has_prefix(argument, "-pre", 4)) {
        options.preserve = true;
        return .next;
    }
    if (parse.has_prefix(argument, "-prune", 6)) {
        options.pruneifzero = true;
        return .next;
    }
    if (parse.has_prefix(argument, "-python", 7) or
        parse.has_prefix(argument, "-Python", 7))
    {
        options.python = true;
        options.no_cpp = true;
        return .next;
    }
    if (parse.has_prefix(argument, "-pat", 4) or parse.has_prefix(argument, "-pe", 3)) {
        if (!parse.has_value(cursor, 2)) return parse.missing(cursor, "-p");
        options.expr = patterns.pattern(cursor.argv[2]);
        // An unbalanced expression was reported; the C returns 1.
        if (options.expr == null) return .{ .exit = 1 };
        cursor.skip_value();
        if (options.view) {
            options.p_debug = 5;
            _ = hooks.set_base();
        }
        return .next;
    }
    return .{ .usage = argument };
}

/// `-runtimes`, `-regex`/`-re`, `-recursive`.
pub fn value_r(options: *Options, cursor: *Cursor) Outcome {
    assert(@intFromPtr(options) != 0);
    const argument = cursor.option();
    if (parse.is_word(argument, "-runtimes")) {
        options.runtimes += 1;
        return .next;
    }
    if (parse.is_word(argument, "-regex") or parse.is_word(argument, "-re")) return expression(
        options,
        cursor,
    );
    if (!parse.is_word(argument, "-recursive")) return .{ .usage = argument };
    if (!parse.has_value(cursor, 2)) return parse.missing(cursor, "-recursive");
    // A value that starts with `-` is another option; the C rejects it here.
    if (cursor.argv[2][0] == '-') return .{ .usage = argument };
    if (abi.strchr(cursor.argv[2], ';') != null) {
        _ = abi.fprintf(abi.stderr, "error: invalid argument to -recursive\n");
    } else {
        options.recursive = cursor.argv[2];
    }
    cursor.skip_value();
    return .next;
}

/// `-scrub`, `-seed`, `-showprog`, `-stream`, `-stream_margin`,
/// `-stream_override`, `-solo`.
pub fn value_s(options: *Options, cursor: *Cursor) Outcome {
    assert(@intFromPtr(options) != 0);
    const argument = cursor.option();
    if (parse.is_word(argument, "-scrub")) {
        options.scrub = true;
        return .next;
    }
    if (parse.is_word(argument, "-seed")) {
        cursor.skip_value();
        options.seedfile = cursor.raw_argument();
        return .next;
    }
    if (parse.is_word(argument, "-showprog")) {
        options.showprog = true;
        return .next;
    }
    if (parse.is_word(argument, "-stream")) {
        cursor.skip_value();
        return stream_limit(options, cursor);
    }
    if (parse.is_word(argument, "-stream_margin")) {
        cursor.skip_value();
        return stream_margin(options, cursor);
    }
    if (parse.is_word(argument, "-stream_override")) {
        options.stream_override += 1;
        return .next;
    }
    if (parse.is_word(argument, "-solo")) {
        options.solo = true;
        return .next;
    }
    return .{ .usage = argument };
}

/// `-stream N`, after its value has been skipped.
fn stream_limit(options: *Options, cursor: *const Cursor) Outcome {
    assert(@intFromPtr(options) != 0);
    const value = cursor.raw_argument();
    if (!is_digit_byte(value)) return .{ .usage = value };
    options.stream_lim = abi.atoi(value);
    _ = abi.printf("cobra: stream limit: %d lines\n", options.stream_lim);
    return .next;
}

/// `-stream_margin N`, after its value has been skipped.
fn stream_margin(options: *Options, cursor: *const Cursor) Outcome {
    assert(@intFromPtr(options) != 0);
    const value = cursor.raw_argument();
    if (!is_digit_byte(value)) return .{ .usage = value };
    options.stream_margin = abi.atoi(value);
    options.stream_margin_set = true;
    _ = abi.printf("cobra: stream margin: %d lines\n", options.stream_margin);
    return .next;
}

/// True when the first byte of `value` is a decimal digit, the C's
/// `isdigit((uchar) argv[1][0])`. `value` may be null when the option had no
/// value: this reads it anyway, exactly where the C read it.
fn is_digit_byte(value: [*c]const u8) bool {
    const first = value[0];
    return first >= '0' and first <= '9';
}

/// `-version`, `-var`, `-view`, or a repeat of `-v`.
pub fn value_v(options: *Options, cursor: *Cursor) Outcome {
    assert(@intFromPtr(options) != 0);
    const argument = cursor.option();
    if (parse.is_word(argument, "-version")) {
        _ = abi.fprintf(abi.stderr, "%s\n", usage_screen.version);
        return .{ .exit = 0 };
    }
    if (parse.is_word(argument, "-var")) {
        cursor.skip_value();
        const text = cursor.raw_argument();
        const equals = abi.strchr(text, '=');
        if (equals == null) return .{ .usage = text };
        equals[0] = 0;
        set_par(text, equals + 1);
        return .next;
    }
    if (parse.is_word(argument, "-view")) {
        options.view = true;
        options.preserve = true;
        return .next;
    }
    options.verbose += 1;
    return .next;
}

/// The C's `-var name=value`: replace or prepend one def-script assignment.
pub fn set_par(name: [*c]const u8, value: [*c]const u8) void {
    assert(name != null);
    assert(value != null);
    var entry = abi.cl_var;
    while (entry != null) : (entry = entry.*.nxt) {
        if (abi.strcmp(entry.*.nm, name) == 0) {
            entry.*.s = copy_string(value, 22);
            return;
        }
    }
    const added: [*c]abi.ArgList = @ptrCast(@alignCast(abi.emalloc(
        @sizeOf(abi.ArgList),
        20,
    ).?));
    assert(added != null);
    added.*.nm = copy_string(name, 21);
    added.*.s = copy_string(value, 22);
    added.*.nxt = abi.cl_var;
    abi.cl_var = added;
}

/// Copies `text` into a fresh `emalloc` block with the C's caller id.
fn copy_string(text: [*c]const u8, caller: c_int) [*c]u8 {
    assert(text != null);
    assert(caller > 0);
    const copy: [*c]u8 = @ptrCast(@alignCast(abi.emalloc(abi.strlen(text) + 1, caller).?));
    assert(copy != null);
    _ = abi.strcpy(copy, text);
    return copy;
}

/// `-V`: the version on stdout, then stop.
pub fn value_version() Outcome {
    _ = abi.printf("%s\n", usage_screen.version);
    return .{ .exit = 0 };
}

/// `--…`: one more word for a standalone backend, which this binary is not.
pub fn value_backend(options: *Options, cursor: *const Cursor) Outcome {
    assert(@intFromPtr(options) != 0);
    const argument = cursor.option();
    if (abi.strlen(argument) <= 2) return .{ .usage = argument };
    if (abi.strcmp(abi.progname, "cobra") == 0) return .{ .usage = argument };
    const text = argument + 2;
    const size = abi.strlen(options.backend) + abi.strlen(text) + 2;
    assert(size >= 2);
    const joined: [*c]u8 = @ptrCast(@alignCast(abi.emalloc(size, 33).?));
    assert(joined != null);
    _ = abi.sprintf(joined, "%s%s ", options.backend, text);
    options.backend = joined;
    return .next;
}
