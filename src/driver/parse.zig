// SPDX-License-Identifier: Apache-2.0

//! The option loop: which handler runs for `argv[1]`, and what its outcome does.
//!
//! This is the C's `while (argc > 1 && argv[1][0] == '-')` and its
//! `switch (argv[1][1])`. The two are kept apart from the handlers so that the
//! loop's contract — apply the options, then either advance or stop — is one
//! short function that cannot drift per flag.
//!
//! Stopping has five forms in the C and they keep their order here: a usage
//! screen (status 1), `-version`/`-V` (status 0), `-l` (status 0), a
//! `-configure` result, and the `goto cwe_mode` that re-enters the translated
//! main at its label instead of returning. Everything else advances `argv` and
//! decrements `argc` exactly once, including options whose handler skipped a
//! value, because that skip is the case-local `argc--; argv++;`.
//!
//! The letter dispatch order is the C's `switch`; it is a table of function
//! references, so adding a flag is a row plus its handler, not an `if` chain.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const flags = @import("flags.zig");
const options_mod = @import("options.zig");
const usage_screen = @import("usage.zig");
const values = @import("values.zig");

const Cursor = options_mod.Cursor;
const Options = options_mod.Options;
const Outcome = options_mod.Outcome;
const Result = options_mod.Result;

/// Consumes options from `cursor` until the first non-option argument.
pub fn parse(options: *Options, cursor: *Cursor, hooks: *const abi.Hooks) Result {
    assert(@intFromPtr(options) != 0);
    assert(@intFromPtr(cursor) != 0);
    assert(@intFromPtr(hooks.set_base) != 0);
    assert(@intFromPtr(hooks.continue_main) != 0);
    while (cursor.argc > 1 and cursor.argv[1][0] == '-') {
        const outcome = dispatch(options, cursor, hooks);
        // The C's globals are live at every observable point in the loop, so
        // the typed copy is written back before any action reads them.
        options.apply();
        switch (outcome) {
            .next => cursor.next(),
            .usage => |argument| return .{ .status = usage_screen.usage(argument) },
            .exit => |status| return .{ .status = status },
            .cwe => return .cwe_mode,
            .list_checkers => return .{ .status = flags.run_list_checkers(hooks) },
            .configure => |directory| return .{ .status = hooks.do_configure(directory) },
        }
    }
    return .options_done;
}

/// The C's `switch (argv[1][1])`.
fn dispatch(options: *Options, cursor: *Cursor, hooks: *const abi.Hooks) Outcome {
    assert(cursor.argc > 1);
    assert(cursor.argv != null);
    const letter = cursor.option()[1];
    return switch (letter) {
        'A', 'a' => flags.flag_ada(options, cursor),
        'C', 'c' => values.value_c(options, cursor),
        'd' => flags.flag_debug(options),
        'D', 'I', 'U' => flags.flag_preproc(options, cursor),
        'e' => values.value_e(options, cursor),
        'f' => values.value_target(options, cursor),
        'F' => values.value_file_list(options, cursor),
        'g' => flags.flag_g(options, cursor),
        'H', 'h' => flags.flag_html(options, cursor),
        'i' => flags.flag_case_insensitive(options),
        'J', 'j' => flags.flag_language(options, cursor),
        'l' => flags.flag_list(options, cursor),
        'M' => values.value_max_memory(options, cursor),
        'm' => flags.flag_macros(options),
        'n' => flags.flag_n(options, cursor),
        'N' => values.value_cores(options, cursor),
        'P', 'p' => values.value_p(options, cursor, hooks),
        'q' => flags.flag_quiet(options, cursor),
        'r' => values.value_r(options, cursor),
        's' => values.value_s(options, cursor),
        't' => flags.flag_t(options, cursor),
        'u' => flags.flag_unnumbered(options),
        'v' => values.value_v(options, cursor),
        'V' => values.value_version(),
        'z' => flags.flag_z(options),
        '-' => values.value_backend(options, cursor),
        else => .{ .usage = cursor.option() },
    };
}

/// The C's `check_argc(n, s)`: true when the option is followed by a value.
pub fn has_value(cursor: *const Cursor, count: c_int) bool {
    assert(count >= 1);
    return cursor.has_arguments(count);
}

/// Prints the C's missing-argument diagnostic and returns its usage status.
pub fn missing(cursor: *const Cursor, what: [*c]const u8) Outcome {
    assert(what != null);
    _ = abi.fprintf(abi.stderr, "error: missing argument for '%s'\n", what);
    return .{ .usage = cursor.option() };
}

/// True when `text` starts with `prefix`, the C's `strncmp(text, prefix, n)`.
pub fn has_prefix(text: [*c]const u8, prefix: [*c]const u8, length: usize) bool {
    assert(text != null);
    assert(prefix != null);
    assert(length > 0 and length <= abi.strlen(prefix));
    return abi.strncmp(text, prefix, length) == 0;
}

/// True when `text` equals `word` exactly, the C's `strcmp`.
pub fn is_word(text: [*c]const u8, word: [*c]const u8) bool {
    assert(text != null);
    assert(word != null);
    return abi.strcmp(text, word) == 0;
}
