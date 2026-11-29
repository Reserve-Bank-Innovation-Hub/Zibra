// SPDX-License-Identifier: Apache-2.0

//! The command dispatcher: `one_line` and `one_command`.
//!
//! One input line can hold several commands separated by `;`. `one_line`
//! splits it, strips comments and records history; `one_command` interprets one
//! segment: it resets the per-command flags, captures `def ... end` blocks,
//! offers the segment to the generated `pre_scan`, and then matches it against
//! the answer table. A match calls the handler with the two arguments the table
//! row's parser produced; a miss falls through to the named-script lookup.
//!
//! The C wrote this as two long functions with `goto` for the expression
//! splice. The rewrite splits the splice, the table scan, the match counter and
//! the capture file into helpers; each helper keeps one C block's behaviour.
//! The `scripts`/`stretch` skip is preserved because the C has it, even though
//! the two names can never compare equal for the same prefix length.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const state = @import("state.zig");
const table = @import("table.zig");
const args = @import("args.zig");

/// The open `def` capture file (`static int dfd` in `one_command`).
var capture_fd: c_int = 0;
/// The capture file's temporary name (`static char s[16]`).
var capture_name: [16]u8 = std.mem.zeroes([16]u8);

/// How one answer-table scan ended.
const Outcome = enum { none, ambiguous, call };

/// The scan result: the row index and what the dispatcher should do.
const Found = struct {
    state: Outcome,
    index: usize,
};

/// `one_command`: interprets one command segment in place. Returns 0 only when
/// the segment asked to quit.
pub fn one_command(bc: [*c]u8) callconv(.c) c_int {
    assert(bc != null);
    if (abi.strlen(bc) == 0 and abi.strlen(state.dflt) > 0) {
        _ = abi.strncpy(bc, state.dflt, abi.max_yytext);
    }
    assert(table.commands[table.commands.len - 1].cmd == null);
    if (abi.strcmp(bc, "%{") != 0 and state.prog_fd == null) reset_qualifiers();
    state.prefix = null;
    state.suffix = null;
    state.did_prep = 0;
    state.cnt = 0;
    if (capture_line(bc)) return 1;
    if (begin_definition(bc)) return 1;
    switch (abi.pre_scan(bc)) {
        0 => return 0,
        1 => return 1,
        else => {},
    }
    const first = args.nextarg(bc);
    const second = args.nextarg(first);
    const length = abi.strlen(bc);
    if (first[0] == '(' and second[0] == '(') {
        _ = abi.printf("can have only one expression per command\n");
        return 1;
    }
    const found = find_command(bc, length);
    switch (found.state) {
        .none => if (length > 0) abi.do_script(bc, first, second),
        .ambiguous => report_ambiguous(found.index),
        .call => invoke(found.index, bc, first, second),
    }
    return 1;
}

/// Clears the five qualifier flags after a command, as the C does at entry.
fn reset_qualifiers() void {
    abi.inverse = 0;
    abi.inside_range = 0;
    abi.and_mode = 0;
    abi.top_only = 0;
    abi.top_up = 0;
    assert(abi.inverse == 0);
    assert(abi.top_up == 0);
}

/// Scans the table for the row `bc` abbreviates. `length` is `strlen(bc)`.
fn find_command(bc: [*c]u8, length: usize) Found {
    assert(bc != null);
    assert(length <= abi.max_yytext);
    var index: usize = 0;
    while (length > 0 and index < table.commands.len) : (index += 1) {
        const entry = table.commands[index];
        assert(index + 1 <= table.commands.len);
        if (entry.cmd == null) break;
        if (abi.strncmp(bc, entry.cmd, length) != 0) continue;
        if (length < @as(usize, @intCast(entry.n))) {
            return .{ .state = .ambiguous, .index = index };
        }
        if (abi.strcmp(bc, "scripts") == 0 and abi.strcmp(entry.cmd, "stretch") == 0) {
            continue;
        }
        return .{ .state = .call, .index = index };
    }
    return .{ .state = .none, .index = index };
}

/// The C's ambiguous-abbreviation diagnostic, on stderr.
fn report_ambiguous(index: usize) void {
    assert(index < table.commands.len);
    assert(table.commands[index].cmd != null);
    _ = abi.fprintf(abi.stderr(), "error: ambiguous, need");
    _ = abi.fprintf(abi.stderr(), " at least %d chars\n", table.commands[index].n);
}

/// Splices a `(expr)` operand and calls the row's handler.
fn invoke(index: usize, bc: [*c]u8, first: [*c]u8, second: [*c]u8) void {
    assert(index < table.commands.len);
    assert(table.commands[index].f != null);
    const merged = expand_expression(first, second);
    table.commands[index].f.?(merged, second);
    print_match_count(bc);
}

/// Joins a pattern and an expression from `first`/`second` when the C does.
fn expand_expression(first: [*c]u8, second: [*c]u8) [*c]u8 {
    assert(first != null);
    assert(second != null);
    const second_length = abi.strlen(second);
    const first_length = abi.strlen(first);
    const both_in_first = second_length == 0 and first_length > 2 and
        first[0] == '(' and first[first_length - 1] == ')';
    if (both_in_first) {
        first[first_length - 1] = 0;
        return splice(first, second);
    }
    const split = second_length > 2 and first[0] == '(' and
        second[second_length - 1] == ')' and first_length + second_length < abi.max_yytext - 2;
    if (split) {
        second[second_length - 1] = ' ';
        return splice(first, second);
    }
    return first;
}

/// Writes `"%s %s)"` into the shared buffer and preprocesses it, exactly as the
/// C's `X:` label does, restoring `b_cmd`/`yytext` afterwards.
fn splice(first: [*c]u8, second: [*c]u8) [*c]u8 {
    assert(first != null);
    assert(second != null);
    _ = abi.snprintf(
        @ptrCast(&state.specialcase),
        abi.max_yytext,
        "%s %s)",
        first,
        second,
    );
    const merged: [*c]u8 = @ptrCast(&state.specialcase);
    second[0] = 0;
    const saved_command = abi.b_cmd;
    const saved_text = abi.yytext;
    abi.b_cmd = merged;
    abi.yytext = merged;
    state.did_prep = if (abi.prep_eval() != null) 1 else -1;
    abi.b_cmd = saved_command;
    abi.yytext = saved_text;
    assert(abi.b_cmd == saved_command);
    return merged;
}

/// Prints `N matches` after a command unless the command prints its own list.
fn print_match_count(bc: [*c]const u8) void {
    assert(bc != null);
    const lead = bc[0];
    const quiet = lead == 'a' or lead == 'd' or lead == 'h' or lead == 'i' or
        lead == 'l' or lead == 'p' or lead == '?' or lead == '>';
    if (quiet) return;
    if (lead == 'r' and (abi.strncmp(bc, "re", 2) != 0 or abi.strncmp(bc, "reset", 5) == 0)) {
        return;
    }
    assert(state.cnt >= 0);
    if (state.inscript != 0 or abi.no_match != 0) return;
    if (state.cnt == 1) {
        _ = abi.printf("%d match%s\n", state.cnt, @as([*c]const u8, ""));
    } else {
        _ = abi.printf("%d match%s\n", state.cnt, @as([*c]const u8, "es"));
    }
}

/// The `def ... end` capture path of `one_command`. True when it handled `bc`.
fn capture_line(bc: [*c]u8) bool {
    assert(bc != null);
    if (capture_fd == 0) return false;
    _ = abi.strcat(bc, "\n");
    if (!write_capture(bc)) {
        abi.perror("write");
        _ = abi.close(capture_fd);
        capture_fd = 0;
        return true;
    }
    if (abi.strncmp(bc, "end", 3) == 0) {
        assert(capture_name[0] == '/');
        _ = abi.close(capture_fd);
        capture_fd = 0;
        _ = abi.try_read(@ptrCast(&capture_name));
        _ = abi.unlink(@ptrCast(&capture_name));
    }
    return true;
}

/// `def <name> ...`: opens a temporary file and starts appending lines to it.
fn begin_definition(bc: [*c]u8) bool {
    assert(bc != null);
    if (abi.strncmp(bc, "def", 3) != 0) return false;
    if (bc[3] != ' ' and bc[3] != '\t') return false;
    assert(abi.strlen("/tmp/_c_XXXXXX") < capture_name.len);
    _ = abi.strcpy(@ptrCast(&capture_name), "/tmp/_c_XXXXXX");
    capture_fd = abi.mkstemp(@ptrCast(&capture_name));
    if (capture_fd < 0) {
        _ = abi.fprintf(abi.stderr(), "error: cannot create tmp file for script definition\n");
        return true;
    }
    _ = abi.strcat(bc, "\n");
    if (!write_capture(bc)) {
        abi.perror("write");
        _ = abi.close(capture_fd);
        capture_fd = 0;
    }
    return true;
}

/// Writes one captured line; false when the write was short or failed.
fn write_capture(bytes: [*c]const u8) bool {
    assert(bytes != null);
    const length = abi.strlen(bytes);
    assert(length < abi.max_yytext);
    const written = abi.write(capture_fd, bytes, length);
    return @as(usize, @bitCast(written)) == length;
}

/// `one_line`: strips the comment, records history, and runs each `;`-separated
/// command. Returns 0 when a command asked to quit.
pub export fn one_line(buffer: [*c]u8) callconv(.c) c_int {
    assert(buffer != null);
    if (abi.verbose > 1) _ = abi.printf("one_line: '%s'\n", buffer);
    const newline = abi.strchr(buffer, '\n');
    if (newline != null) newline[0] = 0;
    abi.b_cmd = @constCast(args.skipwhite(buffer));
    if (state.prog_fd == null) strip_comment();
    var segment: [*c]u8 = abi.b_cmd;
    while (true) {
        var rest: [*c]u8 = segment;
        if (rest[0] == '!' or state.prog_fd != null) {
            rest = null;
        } else {
            rest = next_segment(rest);
        }
        if (abi.verbose > 1) {
            _ = abi.printf(
                "one_command: '%s' -- '%s'\n",
                abi.b_cmd,
                if (rest != null) rest else @as([*c]u8, @constCast("")),
            );
        }
        if (one_command(abi.b_cmd) == 0) return 0;
        _ = abi.fflush(abi.stdout());
        abi.b_cmd = rest;
        if (rest == null or abi.strlen(rest) == 0) break;
        segment = rest;
    }
    return 1;
}

/// The comment strip of `one_line`: a `#` after whitespace ends the line
/// unless the line starts with `!` or sits inside a `%{ ... %}` program. The
/// line is recorded in the history whichever branch runs, as the C does.
fn strip_comment() void {
    assert(abi.b_cmd != null);
    const hash = abi.strchr(abi.b_cmd, '#');
    const at_start = hash != null and hash == abi.b_cmd;
    const unescaped = hash != null and (at_start or (hash - 1)[0] != '\\');
    if (hash != null and abi.b_cmd[0] != '!' and unescaped) {
        const program = abi.strstr(abi.b_cmd, "%{");
        if (program == null or abi.order(program, hash) > 0) hash[0] = 0;
    }
    if (abi.strcmp(abi.b_cmd, "%{") != 0) @import("history.zig").add_history(abi.b_cmd);
    assert(abi.b_cmd != null);
}

/// Runs the C's inner `;`-splitting loop from `start`. Returns the text after
/// the separator, or null when this is the last segment.
fn next_segment(start: [*c]u8) [*c]u8 {
    // The line may be empty: a comment-only line reduces to "". The C then
    // calls `strchr("", ';')`, which finds nothing, so an empty segment is a
    // valid input, not a precondition violation.
    assert(start != null);
    const program = abi.strstr(start, "%{");
    const program_end: [*c]u8 = if (program != null) abi.strstr(program, "%}") else null;
    var at = start;
    while (true) {
        at = abi.strchr(at, ';');
        if (at == null) return null;
        if (program != null and abi.order(at, program) > 0 and
            (program_end == null or abi.order(at, program_end) < 0))
        {
            at += 1;
            continue;
        }
        if (abi.order(at, start) > 0 and (at - 1)[0] == '\\') {
            var scan = at - 1;
            while (scan[0] != 0) : (scan += 1) scan[0] = (scan + 1)[0];
            continue;
        }
        at[0] = 0;
        const rest: [*c]u8 = @constCast(args.skipwhite(at + 1));
        assert(@intFromPtr(rest) >= @intFromPtr(start));
        return rest;
    }
}
