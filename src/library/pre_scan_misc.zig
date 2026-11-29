// SPDX-License-Identifier: Apache-2.0

//! The remaining `pre_scan` command groups: files, help, context, defaults,
//! repair, the `=` counter, `with`/`eval`, `unmark`, `quiet`, `verbose` and
//! the `json` forms. They share the C's argument splitting and messages.
//!
//! Each group is one function so the table stays readable; the dispatcher in
//! `pre_scan_sets.zig` routes every first letter it does not own here.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const prim = @import("prim.zig");
const state = @import("state.zig");
const args = @import("args.zig");
const select = @import("select.zig");
const misc = @import("misc.zig");
const qualifiers = @import("qualifiers.zig");
const script = @import("script.zig");
const pre_scan = @import("pre_scan.zig");
const pre_sets = @import("pre_scan_sets.zig");

extern fn listfiles(which: c_int, name: [*c]u8) c_int;
extern fn dogrep(expr: [*c]u8) void;
extern fn findset(nm: [*c]const u8, create: c_int) ?*anyopaque;
extern fn patterns_json(nm: [*c]u8) void;

/// Dispatch for the groups this module owns; 2 when `pre_scan` should fall
/// through to the answer table.
pub fn dispatch(bc: [*c]u8) c_int {
    assert(bc != null);
    assert(pre_scan.is_blank('\t'));
    return switch (bc[0]) {
        'B' => browse_command(bc),
        'V' => view_command(bc),
        'F' => files_command(bc),
        'G' => grep_command(bc),
        'h' => help_command(bc),
        'c' => context_commands(bc),
        'd' => default_commands(bc),
        'f' => fix_command(bc),
        'l' => lib_command(bc),
        'm' => map_command(bc),
        'n' => ncore_command(bc),
        '=' => count_command(bc),
        'e', 'w' => with_eval_command(bc),
        'u' => unmark_command(bc),
        'q' => quiet_command(bc),
        'v' => verbose_command(bc),
        'j' => json_command(bc),
        else => 2,
    };
}

/// `B file [line]`: show a file window.
fn browse_command(bc: [*c]u8) c_int {
    assert(bc[0] == 'B');
    assert(bc != null);
    if (abi.strlen(bc) > 1 and !abi.is_space((bc + 1)[0])) return 2;
    const a = args.nextarg(bc);
    const b = args.nextarg(a);
    misc.browse(a, b);
    return 1;
}

/// `V file [line]`: open the tcl/tk window.
fn view_command(bc: [*c]u8) c_int {
    assert(bc[0] == 'V');
    assert(bc != null);
    if (!abi.is_space((bc + 1)[0])) return 2;
    const a = args.nextarg(bc);
    const b = args.nextarg(a);
    qualifiers.popup_window(a, abi.atoi(b));
    return 1;
}

/// `F [name]`: list the open files.
fn files_command(bc: [*c]u8) c_int {
    assert(bc[0] == 'F');
    assert(bc != null);
    if (abi.strlen(bc) > 1 and !abi.is_space((bc + 1)[0])) return 2;
    _ = listfiles(1, args.nextarg(bc));
    return 1;
}

/// `G expr`: grep the source of the open files.
fn grep_command(bc: [*c]u8) c_int {
    assert(bc[0] == 'G');
    assert(bc != null);
    if (!abi.is_space((bc + 1)[0])) return 2;
    dogrep(args.nextarg(bc));
    return 1;
}

/// `help [s]` and `html`.
fn help_command(bc: [*c]u8) c_int {
    assert(bc[0] == 'h');
    assert(bc != null);
    if (abi.strncmp(bc, "help", 4) == 0) {
        const space = abi.strchr(bc, ' ');
        if (space != null) {
            @import("help.zig").help(space + 1, @constCast(""));
        } else {
            @import("help.zig").help(@constCast(""), @constCast(""));
        }
        return 1;
    }
    if (abi.strcmp(bc, "html") == 0) {
        handle_html();
        return 1;
    }
    return 2;
}

/// `comments`, `context`, `cfg` and `cpp`.
fn context_commands(bc: [*c]u8) c_int {
    assert(bc[0] == 'c');
    assert(bc != null);
    if (abi.strncmp(bc, "comments", 8) == 0) {
        abi.comments_or_source(1);
        prim.cur = prim.prim;
        return 1;
    }
    if (abi.strncmp(bc, "context", 7) == 0) {
        context(args.nextarg(bc), @constCast(""));
        return 1;
    }
    if (abi.strncmp(bc, "cfg", 3) == 0 and pre_scan.is_blank(bc[3])) {
        select.clear(@constCast("marks"), null);
        cfg(args.nextarg(bc), @constCast(""));
        return 1;
    }
    if (abi.strncmp(bc, "cpp", 3) == 0 and pre_scan.is_blank(bc[3])) {
        @import("listing.zig").xchange(args.nextarg(bc));
        return 1;
    }
    return 2;
}

/// `dp`, `declarations` and `default`.
fn default_commands(bc: [*c]u8) c_int {
    assert(bc[0] == 'd');
    assert(bc != null);
    if (abi.strncmp(bc, "dp ", 3) == 0) {
        patterns_display(args.nextarg(bc));
        return 1;
    }
    if (abi.strncmp(bc, "declarations", 12) == 0) {
        declarations();
        return 1;
    }
    if (abi.strncmp(bc, "default", 7) == 0) {
        script.set_default(args.nextarg(bc));
        return 1;
    }
    return 2;
}

/// `fix`: repair brace imbalance.
fn fix_command(bc: [*c]u8) c_int {
    assert(bc[0] == 'f');
    assert(bc != null);
    if (abi.strncmp(bc, "fix", 3) != 0) return 2;
    fix_imbalance();
    return 1;
}

/// `lib`: list the loaded checkers.
fn lib_command(bc: [*c]u8) c_int {
    assert(bc[0] == 'l');
    assert(bc != null);
    if (abi.strncmp(bc, "lib", 3) != 0) return 2;
    list_checkers();
    return 1;
}

/// `map file` and `mode tok|src|pre`.
fn map_command(bc: [*c]u8) c_int {
    assert(bc[0] == 'm');
    assert(bc != null);
    if (abi.strncmp(bc, "map", 3) == 0 and pre_scan.is_blank(bc[3])) {
        @import("map.zig").load_map(args.nextarg(bc));
        if (state.inscript == 0 and prim.no_match == 0) pre_scan_matches();
        return 1;
    }
    if (abi.strncmp(bc, "mode", 4) == 0 and pre_scan.is_blank(bc[4])) {
        set_display_mode(args.nextarg(bc));
        return 1;
    }
    return 2;
}

/// The `map` match line (the C prints `cnt` after `load_map`).
fn pre_scan_matches() void {
    assert(state.cnt >= -1);
    pre_sets.print_matches();
}

/// The `mode` argument: `tok`, `src`, `pre` or the usage error.
fn set_display_mode(name: [*c]u8) void {
    assert(name != null);
    assert(name != null);
    if (abi.strncmp(name, "tok", 3) == 0) {
        abi.display_mode = 1;
    } else if (abi.strncmp(name, "src", 3) == 0) {
        abi.display_mode = 2;
    } else if (abi.strncmp(name, "pre", 3) == 0) {
        abi.display_mode = 3;
    } else {
        _ = abi.fprintf(abi.stderr(), "usage: mode tok|src|pre\n");
    }
}

/// `ncore n` and `nowindow`.
fn ncore_command(bc: [*c]u8) c_int {
    assert(bc[0] == 'n');
    assert(bc != null);
    if (abi.strncmp(bc, "ncore", 5) == 0) {
        const count = args.nextarg(bc);
        if (abi.isdigit(count[0]) != 0) {
            misc.set_ncore(abi.atoi(count));
            return 1;
        }
    }
    if (abi.strncmp(bc, "nowindow", 8) == 0) {
        state.nowindow = 1;
        return 1;
    }
    return 2;
}

/// `=`: count the marks and print `prefix count`.
fn count_command(bc: [*c]u8) c_int {
    assert(bc[0] == '=');
    assert(bc != null);
    if (misc.prep_print(bc) == 0) return 1;
    _ = select.nr_marks(0);
    if (state.cnt == 0) return 1;
    abi.view_mode = 1;
    defer abi.view_mode = 0;
    const suffix = state.suffix;
    if (suffix != null and abi.strlen(suffix) > 0) {
        select.backup(0);
        select.with_eval(suffix);
        if (state.cnt < 0) _ = abi.printf("%s %d\n", state.prefix, -state.cnt - 1);
        select.undo(@constCast(""), @constCast(""));
        return 1;
    }
    const prefix = state.prefix;
    if (prefix != null and prefix[0] == '(') {
        state.suffix = prefix;
        state.prefix = @constCast("value");
        select.backup(0);
        select.with_eval(state.suffix);
        if (state.cnt < 0) _ = abi.printf("%s %d\n", state.prefix, -state.cnt - 1);
        select.undo(@constCast(""), @constCast(""));
        return 1;
    }
    print_count(prefix);
    return 1;
}

/// The plain `= prefix` line, honouring `-terse` and `track`.
fn print_count(prefix: [*c]const u8) void {
    assert(prefix != null or state.prefix != null);
    if (prim.no_match == 0 and state.cnt <= 0) return;
    if (abi.scrub != 0) {
        abi.scrub_caption = @ptrCast(@alignCast(abi.emalloc(abi.strlen(prefix) + 1, 65)));
        _ = abi.strcpy(abi.scrub_caption, prefix);
        return;
    }
    if (abi.track_fd != null) {
        _ = abi.fprintf(abi.track_fd, "%s %d\n", prefix, state.cnt);
        return;
    }
    _ = abi.printf("%s %d\n", prefix, state.cnt);
}

/// `with`/`eval`/`window`: evaluate a token expression once.
fn with_eval_command(bc: [*c]u8) c_int {
    assert(bc[0] == 'e' or bc[0] == 'w');
    assert(bc != null);
    if (abi.strncmp(bc, "window", 6) == 0) {
        state.nowindow = 0;
        return 1;
    }
    if (bc[0] != 'w' and abi.strncmp(bc, "eval", 4) != 0) return 2;
    var at = bc;
    while (at[0] != 0 and !abi.is_space(at[0])) at += 1;
    abi.and_mode = 1;
    select.with_eval(at);
    if (state.cnt == -1) reset_int(0);
    if (state.cnt < 0) {
        if (prim.no_match == 0) _ = abi.printf("value: %d\n", -state.cnt - 1);
    } else if (state.inscript == 0 and prim.no_match == 0) {
        pre_sets.print_matches();
    }
    return 1;
}

/// `unmark pattern`: mark the non-matches.
fn unmark_command(bc: [*c]u8) c_int {
    assert(bc[0] == 'u');
    assert(bc != null);
    if (abi.strncmp(bc, "unmark", 6) != 0) return 2;
    const a = args.nextarg(bc);
    const b = args.nextarg(a);
    abi.inverse = 1;
    select.mark(a, b);
    abi.inverse = 0;
    return 1;
}

/// `quiet` and `quit`.
fn quiet_command(bc: [*c]u8) c_int {
    assert(bc[0] == 'q');
    assert(bc != null);
    if (abi.strncmp(bc, "quiet", 5) == 0) {
        pre_sets.toggle(&prim.no_match, bc + 5);
        return 1;
    }
    if (abi.strcmp(bc, "quit") == 0 or abi.strcmp(bc, "q") == 0) return 0;
    return 2;
}

/// `verbose on|off`.
fn verbose_command(bc: [*c]u8) c_int {
    assert(bc[0] == 'v');
    assert(bc != null);
    if (abi.strncmp(bc, "verbose", 7) != 0) return 2;
    if (abi.strstr(bc + 7, "on") != null) {
        abi.verbose += 1;
    } else if (abi.strstr(bc + 7, "off") != null) {
        if (abi.verbose > 0) abi.verbose -= 1;
    } else {
        _ = abi.printf("usage: verbose [on|off]\n");
    }
    return 1;
}

/// `json_format`, `json_plus` and `json [msg]`.
fn json_command(bc: [*c]u8) c_int {
    assert(bc[0] == 'j');
    assert(bc != null);
    if (abi.strncmp(bc, "json_format", 11) == 0) {
        abi.json_format = if (abi.strstr(bc + 11, "off") != null) 0 else 1;
        return 1;
    }
    if (abi.strncmp(bc, "json_plus", 9) == 0) {
        const on: c_int = if (abi.strstr(bc + 11, "off") != null) 0 else 1;
        abi.json_plus = on;
        abi.json_format = on;
        return 1;
    }
    if (abi.strncmp(bc, "json", 4) != 0) return 2;
    _ = select.nr_marks(0);
    abi.json_plus = @intFromBool(bc[4] == '+');
    if (state.cnt > 0) {
        if (abi.strlen(bc) > 5) {
            const extra: usize = @intCast(abi.json_plus);
            const at = bc + 5 + extra;
            if (abi.strchr(at, ' ') == null and findset(at, 0) != null) {
                patterns_json(at);
                return 1;
            }
            json(at);
        } else {
            json(@constCast(" "));
        }
    }
    return 1;
}

extern fn handle_html() void;
extern fn context(fct: [*c]u8, extra: [*c]u8) void;
extern fn cfg(fct: [*c]u8, extra: [*c]u8) void;
extern fn declarations() void;
extern fn fix_imbalance() void;
extern fn list_checkers() void;
extern fn patterns_display(arg: [*c]u8) void;
extern fn reset_int(which: c_int) void;
extern fn json(arg: [*c]u8) void;
