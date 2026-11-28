// SPDX-License-Identifier: Apache-2.0

//! The options that only switch a flag on or off.
//!
//! Each function is one letter of the C's `switch (argv[1][1])`, with the same
//! `strcmp` order and the same first match. They touch `Options` only; the loop
//! in `parse.zig` writes the engine's globals afterwards, so a flag can never
//! be half-applied.
//!
//! The one group that is not a plain flag is `-l`/`-lcount`: `-l` calls out to
//! the installation (`set_base`, `list_checkers`) and always returns 0, so it
//! is an `Outcome` action rather than a field. `-t`'s `-terse` sets two flags at
//! once, as the C's two assignments did.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const cpp = @import("cpp.zig");
const options_mod = @import("options.zig");
const parse = @import("parse.zig");

const Cursor = options_mod.Cursor;
const Options = options_mod.Options;
const Outcome = options_mod.Outcome;

/// `-ada`, `-allheaderfiles`.
pub fn flag_ada(options: *Options, cursor: *const Cursor) Outcome {
    assert(@intFromPtr(options) != 0);
    const argument = cursor.option();
    if (parse.is_word(argument, "-ada") or parse.is_word(argument, "-Ada")) {
        options.ada = true;
        options.no_cpp = true;
        return .next;
    }
    if (parse.is_word(argument, "-allheaderfiles")) {
        options.all_headers = true;
        options.no_cpp = false;
        return .next;
    }
    return .{ .usage = argument };
}

/// `-d`: the debug level depends on whether `-v` came first, as in the C.
pub fn flag_debug(options: *Options) Outcome {
    assert(@intFromPtr(options) != 0);
    options.p_debug = if (options.verbose != 0) 2 else 1;
    return .next;
}

/// `-D`, `-I`, `-U`: one preprocessor word, taken verbatim. The first word also
/// switches preprocessing on, so the option's own `no_cpp` follows the C's
/// side effect (and the later "cpp is off, ignoring" warning stays away).
pub fn flag_preproc(options: *Options, cursor: *const Cursor) Outcome {
    assert(@intFromPtr(options) != 0);
    assert(cursor.argc > 1);
    cpp.add_preproc(cursor.option());
    options.no_cpp = abi.no_cpp != 0;
    return .next;
}

/// `-global`, or `-g` for the GUI (which this build does not start).
pub fn flag_g(options: *Options, cursor: *const Cursor) Outcome {
    assert(@intFromPtr(options) != 0);
    if (parse.is_word(cursor.option(), "-global")) {
        options.across_file_match = true;
    } else {
        options.gui = true;
    }
    return .next;
}

/// `-html`/`-HTML`: document mode, with typedef handling off.
pub fn flag_html(options: *Options, cursor: *const Cursor) Outcome {
    assert(@intFromPtr(options) != 0);
    const argument = cursor.option();
    if (parse.is_word(argument, "-html") or parse.is_word(argument, "-HTML")) {
        options.html = true;
        options.handle_typedefs = false;
        return .next;
    }
    return .{ .usage = argument };
}

/// `-i`: case-insensitive matching.
pub fn flag_case_insensitive(options: *Options) Outcome {
    assert(@intFromPtr(options) != 0);
    options.case_insensitive = true;
    return .next;
}

/// `-java`/`-Java`, `-json`, `-json+`.
pub fn flag_language(options: *Options, cursor: *const Cursor) Outcome {
    assert(@intFromPtr(options) != 0);
    const argument = cursor.option();
    if (parse.is_word(argument, "-java") or parse.is_word(argument, "-Java")) {
        options.java = true;
        return .next;
    }
    if (parse.is_word(argument, "-json")) {
        options.json_format = 1;
        return .next;
    }
    if (parse.is_word(argument, "-json+")) {
        options.json_format = 1;
        options.json_plus = 1;
        return .next;
    }
    return .{ .usage = argument };
}

/// `-lcount`, or `-l` for the checker list.
pub fn flag_list(options: *Options, cursor: *const Cursor) Outcome {
    assert(@intFromPtr(options) != 0);
    if (parse.is_word(cursor.option(), "-lcount")) {
        options.lcount = true;
        return .next;
    }
    return .list_checkers;
}

/// `-l`'s body: locate the installation, then list its checks. Returns 0
/// either way, as the C does.
pub fn run_list_checkers(hooks: *const abi.Hooks) c_int {
    assert(@intFromPtr(hooks.set_base) != 0);
    assert(@intFromPtr(hooks.list_checkers) != 0);
    if (hooks.set_base() != 0) {
        hooks.list_checkers();
    } else {
        _ = abi.fprintf(abi.stderr, "error: check tool configuration\n");
    }
    return 0;
}

/// `-m`: parse macro text instead of preprocessing.
pub fn flag_macros(options: *Options) Outcome {
    assert(@intFromPtr(options) != 0);
    options.parse_macros = true;
    options.no_cpp = true;
    return .next;
}

/// `-notypes`, `-noqualifiers`, `-noheaderfiles`, `-nostream`, `-notypedefs`,
/// `-noecho`, and finally `-nocpp` (the C's fall-through).
pub fn flag_n(options: *Options, cursor: *const Cursor) Outcome {
    assert(@intFromPtr(options) != 0);
    const argument = cursor.option();
    if (parse.is_word(argument, "-notypes")) {
        options.with_type = false;
        return .next;
    }
    if (parse.is_word(argument, "-noqualifiers")) {
        options.with_qual = false;
        return .next;
    }
    if (parse.is_word(argument, "-noheaderfiles")) {
        options.no_headers = true;
        return .next;
    }
    if (parse.is_word(argument, "-nostream")) {
        options.stream = -1;
        return .next;
    }
    if (parse.is_word(argument, "-notypedefs")) {
        options.handle_typedefs = false;
        return .next;
    }
    if (parse.is_word(argument, "-noecho")) {
        options.no_echo = true;
        return .next;
    }
    options.no_cpp = true;
    options.no_cpp_sticks = true;
    return .next;
}

/// `-quiet`.
pub fn flag_quiet(options: *Options, cursor: *const Cursor) Outcome {
    assert(@intFromPtr(options) != 0);
    const argument = cursor.option();
    if (parse.is_word(argument, "-quiet")) {
        options.no_match = true;
        return .next;
    }
    return .{ .usage = argument };
}

/// `-tok`, `-terse`, `-text`, `-tgrep`, `-tcount`.
pub fn flag_t(options: *Options, cursor: *const Cursor) Outcome {
    assert(@intFromPtr(options) != 0);
    const argument = cursor.option();
    if (parse.is_word(argument, "-tok")) {
        options.ctok = true;
        return .next;
    }
    if (parse.is_word(argument, "-terse")) {
        options.no_display = true;
        options.no_match = true;
        return .next;
    }
    if (parse.is_word(argument, "-text")) {
        options.textmode = true;
        options.handle_typedefs = false;
        return .next;
    }
    if (parse.is_word(argument, "-tgrep")) {
        options.tgrep = true;
        return .next;
    }
    if (parse.is_word(argument, "-tcount")) {
        options.tcount = true;
        return .next;
    }
    return .{ .usage = argument };
}

/// `-u`: reserved for tgrep, but it does suppress line numbers.
pub fn flag_unnumbered(options: *Options) Outcome {
    assert(@intFromPtr(options) != 0);
    options.unnumbered = true;
    return .next;
}

/// `-z`: an old spelling of `-noheaderfiles`.
pub fn flag_z(options: *Options) Outcome {
    assert(@intFromPtr(options) != 0);
    options.no_headers = true;
    return .next;
}
