// SPDX-License-Identifier: Apache-2.0

//! The three commands that turn the recorded file list into text.
//!
//! `$ARGS` in a shell command expands to every file the run remembered, `$COBRA`
//! to the rules directory's sibling `bin` directory, and `$FLAGS` to the
//! preprocessing words. `check_args` builds that command line in one arena
//! block whose size `n` it computes first; the C then fills it with `strcat`
//! and asserts the capacity after every step. Those asserts are kept: they are
//! the only thing that stops an undersized block from being written past.
//!
//! `listfiles` prints or measures the same list, and `dogrep` runs `grep` on
//! each file with the engine's own search expression. Both are exported because
//! the command layer calls them by their C names.
//!
//! The arithmetic is the C's, mixed-width and all: `n` is an `int`, the
//! `strlen` terms are `size_t`, and the C's conversions decide how many bytes
//! are reserved when no file has been remembered yet. `abi.add_size` reproduces
//! exactly those conversions, so an undersized reservation still ends in
//! `emalloc`'s loud out-of-memory report rather than a silent overwrite.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const table = @import("table.zig");

/// C `$COBRA`: replaced by the rules directory plus `/../bin`.
const cobra_marker = "$COBRA";
/// C `$ARGS`: replaced by every remembered file, each in double quotes.
const args_marker = "$ARGS";
/// C `$FLAGS`: replaced by the preprocessing words and the two flags.
const flags_marker = "$FLAGS";
/// C `"/../bin_cygwin"`: the longest `bin` subdirectory name the C reserves.
const longest_bin = "/../bin_cygwin";

/// C `listfiles`: print (`verb`) or measure the remembered file names.
///
/// The C returns 0 when it printed, and otherwise the number of bytes the
/// expansion of `$ARGS` needs: each name plus a space and two quotes.
pub export fn listfiles(arg_verb: c_int, arg_s: [*c]const u8) c_int {
    assert(arg_verb == 0 or arg_verb == 1);
    // `s` may be null: the C's first loop tests it, and a null name with
    // `-files` prints every file instead of filtering.
    assert(@sizeOf(c_int) == 4);
    if (arg_verb != 0 and arg_s != null and abi.strlen(arg_s) > 1) {
        for (&table.files) |slot| {
            var entry = slot;
            while (entry) |found| : (entry = found.nxt) {
                if (abi.strstr(found.s, arg_s) != null) {
                    _ = abi.printf("  %s\n", found.s);
                }
            }
        }
        assert(arg_verb != 0);
        return 0;
    }
    var total: c_int = 0;
    for (&table.files) |slot| {
        var entry = slot;
        while (entry) |found| : (entry = found.nxt) {
            if (arg_verb != 0) {
                _ = abi.printf("  %s\n", found.s);
            } else {
                // +1 for the added space, +2 for the quotes `check_args` adds.
                total = abi.add_size(total, abi.strlen(found.s) + 1 + 2);
            }
        }
    }
    return total;
}

/// C `dogrep`: run `grep -q -n` for `pattern` on every remembered file.
pub export fn dogrep(arg_s: [*c]const u8) void {
    assert(arg_s != null);
    assert(abi.command_max == 2048);
    var command: [abi.command_max]u8 = undefined;
    for (&table.files) |slot| {
        var entry = slot;
        while (entry) |found| : (entry = found.nxt) {
            const needed = abi.snprintf(
                null,
                0,
                "grep -q -n -e  \"%s\" %s",
                arg_s,
                found.s,
            ) + 1;
            assert(command.len == abi.command_max);
            if (@as(c_ulong, @bitCast(@as(c_long, needed))) >= command.len) {
                _ = abi.printf(
                    "cobra: error: search pattern too long for file '%s'\n",
                    found.s,
                );
                return;
            }
            _ = abi.snprintf(
                @ptrCast(&command),
                command.len,
                "grep -q -n -e  \"%s\" %s",
                arg_s,
                found.s,
            );
            if (abi.system(@ptrCast(&command)) == 0) _ = abi.printf("%s:\n", found.s);
            // The C blanks the `-q` switch so the second run prints the matches
            // it finds: the same two bytes, at the same offsets.
            command[5] = ' ';
            command[6] = ' ';
            if (abi.system(@ptrCast(&command)) < 0) {
                _ = abi.printf("cmd '%s' failed\n", @as([*c]const u8, @ptrCast(&command)));
            }
        }
    }
    assert(command.len == abi.command_max);
}

/// C `check_args`: expand `$COBRA`, `$ARGS` and `$FLAGS` in `s`.
///
/// `s` is modified in place (each marker becomes a NUL) and the expansion
/// comes from `emalloc` in caller 69. A null result means `$ARGS` was used with
/// no file remembered: the C reports that on stderr after reserving the block,
/// and the message quotes the line as it stands by then, marker already cut.
pub export fn check_args(arg_s: [*c]u8, arg_c_base: [*c]const u8) [*c]u8 {
    assert(arg_s != null);
    assert(arg_c_base != null);
    const cobra = abi.strstr(arg_s, cobra_marker);
    const args = abi.strstr(arg_s, args_marker);
    const flags = abi.strstr(arg_s, flags_marker);
    if (cobra == null and args == null and flags == null) return arg_s;
    assert(arg_s != null and arg_c_base != null);
    const n = reserve_length(arg_s, cobra, args, flags, arg_c_base);
    const bytes = @as(usize, @bitCast(@as(isize, n + 2))) * abi.char_bytes;
    const buffer: [*c]u8 = @ptrCast(@alignCast(abi.emalloc(bytes, 69)));
    assert(buffer != null);
    var rest: [*c]u8 = arg_s;
    if (cobra != null) {
        cobra.?.* = 0;
        _ = abi.strncpy(buffer, arg_s, @bitCast(@as(c_long, n)));
        _ = abi.strcat(buffer, arg_c_base);
        _ = abi.strcat(buffer, "/../bin");
        rest = cobra.? + abi.strlen(cobra_marker);
    }
    if (flags != null) flags.?.* = 0;
    if (args != null) {
        args.?.* = 0;
        abi.c_assert(
            abi.strlen(buffer) + abi.strlen(rest) < abi.as_ulong(n),
            "strlen(c)+strlen(p) < (ulong) n",
            213,
            "check_args",
        );
        _ = abi.strcat(buffer, rest);
        if (flags != null) add_flags(buffer, n);
        if (abi.Nfiles == 0) {
            _ = abi.fprintf(abi.stderr, "error: no $ARGS for '%s'\n", arg_s);
            return null;
        }
        add_files(buffer, n);
        rest = args.? + abi.strlen(args_marker);
    }
    abi.c_assert(
        abi.strlen(buffer) + abi.strlen(rest) <= abi.as_ulong(n),
        "strlen(c)+strlen(p) <= (ulong) n",
        241,
        "check_args",
    );
    _ = abi.strcat(buffer, rest);
    if (args == null and flags != null) {
        if (abi.no_cpp == 0) _ = abi.strcat(buffer, " -cpp ");
        if (abi.no_display != 0) _ = abi.strcat(buffer, " -terse ");
    }
    assert(abi.strlen(buffer) <= abi.strlen(arg_s) + abi.strlen(arg_c_base) + 64);
    return buffer;
}

/// The C's first half: how many bytes `check_args` must reserve.
fn reserve_length(
    line: [*c]u8,
    cobra: [*c]u8,
    args: [*c]u8,
    flags: [*c]u8,
    base: [*c]const u8,
) c_int {
    assert(line != null);
    assert(base != null);
    var n: c_int = @bitCast(@as(c_uint, @truncate(abi.strlen(line))));
    if (cobra != null) {
        const longer = abi.strlen(base) + abi.strlen(longest_bin);
        n = abi.add_size(n, longer - abi.strlen(cobra_marker));
    }
    if (args != null) {
        const listed: c_int = listfiles(0, "");
        // C's `int - size_t`: the `int` becomes a `size_t`, so `-1` is all ones
        // (64 bits on LP64, 32 on LLP64) before the subtraction wraps.
        const listed_size: usize = @bitCast(@as(isize, listed));
        const expanded = listed_size -% abi.strlen(args_marker);
        n = abi.add_size(n, expanded);
        abi.c_assert(
            cobra == null or @intFromPtr(args.?) > @intFromPtr(cobra.?),
            "a > p",
            182,
            "check_args",
        );
    }
    if (flags != null) {
        if (abi.no_cpp == 0) n = abi.add_size(n, abi.strlen(" -cpp "));
        if (abi.no_display != 0) n = abi.add_size(n, abi.strlen(" -terse "));
        n = abi.add_size(n, abi.strlen(abi.get_preproc(0)));
    }
    assert(cobra != null or args != null or flags != null);
    return n;
}

/// The flag words `$FLAGS` contributes inside `$ARGS`: `-cpp`, the worker's
/// preprocessing words, then `-terse`.
fn add_flags(buffer: [*c]u8, n: c_int) void {
    assert(buffer != null);
    assert(n >= 0);
    if (abi.no_cpp == 0) {
        const words = abi.get_preproc(0);
        _ = abi.strcat(buffer, " -cpp ");
        abi.c_assert(
            abi.strlen(buffer) + abi.strlen(words) < abi.as_ulong(n),
            "strlen(c)+strlen(x) < (ulong) n",
            220,
            "check_args",
        );
        _ = abi.strcat(buffer, words);
    }
    if (abi.no_display != 0) _ = abi.strcat(buffer, " -terse ");
    assert(buffer != null);
}

/// Every remembered file name, quoted, with the capacity asserted per name.
fn add_files(buffer: [*c]u8, n: c_int) void {
    assert(buffer != null);
    assert(abi.Nfiles > 0);
    var added: c_int = 0;
    for (&table.files) |slot| {
        var entry = slot;
        while (entry) |found| : (entry = found.nxt) {
            abi.c_assert(
                abi.strlen(buffer) + abi.strlen(found.s) + 2 <= abi.as_ulong(n),
                "strlen(c)+strlen(f->s)+2 <= (ulong) n",
                234,
                "check_args",
            );
            _ = abi.strcat(buffer, " \"");
            _ = abi.strcat(buffer, found.s);
            _ = abi.strcat(buffer, "\"");
            added += 1;
        }
    }
    assert(added > 0);
}
