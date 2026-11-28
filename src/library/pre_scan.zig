// SPDX-License-Identifier: Apache-2.0

//! `pre_scan`: the commands `one_command` handles before the answer table.
//!
//! `one_command` first offers every line to `pre_scan`, which implements the
//! commands that are not abbreviations: `import`, `:script`, `!shell`, the
//! `%{ ... %}` inline program with its capture file, `save`/`restore` with
//! their operator prefixes, `track`, `terse`, the pattern-set commands
//! (`pat`/`pe`/`ps`), `requires`, `runtimes`, `re`, `browse`, `view`, file
//! listings, `grep`, `help`/`html`, `context`/`cfg`/`cpp`, `default`,
//! `fix`/`lib`, `map`/`mode`, `ncore`/`nowindow`, the `=` counter, `with`/
//! `eval`, `unmark`, `quiet`/`quit`, `verbose` and the `json` forms.
//!
//! The C's switch relies on three fall-throughs (`i`→`.`, `s`→`>`, `r`→`<`)
//! and two `goto`s (`L` for the capture file, `same` for `pat`/`pe`). The
//! rewrite keeps the fall-throughs as explicit shared helpers and the gotos as
//! a `finish_program` call and a common `pattern_expression` call. Each case
//! group is a function, so no function carries the whole table.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const prim = @import("prim.zig");
const state = @import("state.zig");
const args = @import("args.zig");
const script = @import("script.zig");
const select = @import("select.zig");
const misc = @import("misc.zig");
const qualifiers = @import("qualifiers.zig");
const pre_sets = @import("pre_scan_sets.zig");

/// The C's `is_blank` macro: a space or a tab (not other whitespace).
pub fn is_blank(byte: u8) bool {
    assert(@sizeOf(u8) == 1);
    assert(@sizeOf(u8) == 1);
    return byte == ' ' or byte == '\t';
}

extern var C_BASE: [*c]const u8;
extern var preserve: c_int;
extern var showprog: c_int;
extern fn check_args(text: [*c]u8, base: [*c]const u8) [*c]u8;

/// `pre_scan`: 0 quits, 1 handled, 2 falls through to the answer table.
pub export fn pre_scan(bc: [*c]u8) callconv(.c) c_int {
    assert(bc != null);
    assert(abi.max_yytext == 2048);
    if (state.prog_fd == null and ticks_command(bc) != 0) return 1;
    if (state.prog_fd != null) return capture_line(bc);
    const head = bc[0];
    return switch (head) {
        'i' => import_command(bc),
        '.' => script_command(bc),
        ':' => colon_command(bc),
        '!' => shell_escape(bc),
        '%' => percent_command(bc),
        's' => pre_sets.save_command(bc),
        '>' => pre_sets.store_operator(bc, false),
        'r' => pre_sets.restore_command(bc),
        '<' => pre_sets.store_operator(bc, true),
        else => pre_sets.dispatch(bc),
    };
}

/// The `.` case: read a command file.
fn script_command(bc: [*c]u8) c_int {
    assert(bc[0] == '.');
    assert(bc != null);
    script.addscriptfile(bc + 1);
    return 1;
}

/// The `:` case: run a named script.
fn colon_command(bc: [*c]u8) c_int {
    assert(bc[0] == ':');
    assert(bc != null);
    script.do_script(bc + 1, @constCast(""), @constCast(""));
    return 1;
}

extern var zibra_lex_ticks: c_int;
extern fn zibra_relex_input() void;

/// `ticks on|off`: the Zibra extension command, handled before everything else
/// (it is not part of Cobra). It re-reads the input with the new setting.
fn ticks_command(bc: [*c]u8) c_int {
    assert(bc != null);
    const text = std.mem.sliceTo(bc, 0);
    const name = "ticks";
    if (!std.mem.startsWith(u8, text, name)) return 0;
    const rest = text[name.len..];
    if (rest.len > 0 and rest[0] != ' ' and rest[0] != '\t') return 0;
    const flag = std.mem.trim(u8, rest, " \t");
    const on = std.mem.eql(u8, flag, "on");
    if (!on and !std.mem.eql(u8, flag, "off")) {
        const problem: [*c]const u8 = if (flag.len > 0) "unrecognized" else "missing";
        const length: c_int = @intCast(flag.len);
        _ = abi.printf("%s flag '%.*s' (expecting on or off)\n", problem, length, flag.ptr);
        return 1;
    }
    const wanted: c_int = @intFromBool(on);
    if (zibra_lex_ticks == wanted) return 1;
    zibra_lex_ticks = wanted;
    if (prim.no_match == 0) {
        const shown: [*c]const u8 = if (wanted == 1) "on" else "off";
        _ = abi.printf("ticks: %s\n", shown);
    }
    relex();
    return 1;
}

/// Re-reads the input on one core, as `cpp on|off` does.
fn relex() void {
    assert(prim.Ncore >= 1);
    const cores = prim.Ncore;
    if (prim.Ncore > 1) misc.set_ncore(1);
    zibra_relex_input();
    if (cores != prim.Ncore) misc.set_ncore(cores);
    prim.cur = prim.prim;
    misc.ctokens(1);
}

/// The `%{ ... %}` capture: one more line into the program file.
fn capture_line(bc: [*c]u8) c_int {
    assert(state.prog_fd != null);
    assert(state.prog_fd != null);
    const close = abi.strstr(bc, "%}");
    if (close == null) {
        _ = abi.fprintf(state.prog_fd, "%s\n", bc);
        return 1;
    }
    close[0] = ' ';
    _ = abi.fprintf(state.prog_fd, "%s\n", bc);
    finish_program();
    return 1;
}

/// The C's `L:` label: close the capture file and run what it holds.
fn finish_program() void {
    assert(state.CobraProg.len == 32);
    assert(state.prog_fd != null);
    _ = abi.fclose(state.prog_fd);
    state.prog_fd = abi.fopen(@ptrCast(&state.CobraProg), "r");
    if (state.prog_fd == null) {
        _ = abi.printf("cannot open %s\n", @as([*c]const u8, @ptrCast(&state.CobraProg)));
        return;
    }
    script.prog(state.prog_fd);
    _ = abi.fclose(state.prog_fd);
    state.prog_fd = null;
    if (preserve != 0 and showprog == 0) {
        _ = abi.printf("wrote: %s\n", @as([*c]const u8, @ptrCast(&state.CobraProg)));
    }
}

/// `import`: the C's `i` case, which falls through to `.` after shifting.
fn import_command(bc: [*c]u8) c_int {
    assert(bc[0] == 'i');
    assert(bc != null);
    if (abi.strncmp(bc, "import", 6) != 0) return pre_sets.dispatch(bc);
    script.addscriptfile(bc + 5);
    return 1;
}

/// `!cmd`: run a shell command with the rules directory as base.
fn shell_escape(bc: [*c]u8) c_int {
    assert(bc[0] == '!');
    assert(bc != null);
    const cmd = check_args(bc + 1, C_BASE);
    if (cmd == null or abi.system(cmd) < 0) _ = abi.printf("error\n");
    return 1;
}

/// `%{ ...`: start (or finish) an inline program capture.
fn percent_command(bc: [*c]u8) c_int {
    assert(bc[0] == '%');
    assert(bc != null);
    if ((bc + 1)[0] != '{') return pre_sets.dispatch(bc);
    state.prog_fd = abi.fopen(@ptrCast(&state.CobraProg), "w");
    if (state.prog_fd == null) {
        _ = abi.printf("cannot create %s\n", @as([*c]const u8, @ptrCast(&state.CobraProg)));
        return 1;
    }
    const close = abi.strstr(bc + 1, "%}");
    if (close == null) {
        _ = abi.fprintf(state.prog_fd, "%s\n", bc + 1);
        return 1;
    }
    close[0] = 0;
    _ = abi.fprintf(state.prog_fd, "%s\n}\n", bc + 1);
    finish_program();
    return 1;
}
