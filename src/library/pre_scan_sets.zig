// SPDX-License-Identifier: Apache-2.0

//! The command groups of `pre_scan` that follow the first-letter dispatch.
//!
//! `save`/`restore` with their operator prefixes, `track`/`terse`, the
//! pattern-set family (`pat`, `pe`, `ps` and its sub-commands), `requires`,
//! `runtimes`, `re`, `browse`, `view`, `F`, `G`, `help`/`html`,
//! `context`/`cfg`/`cpp`, `default`, `fix`, `lib`, `map`/`mode`,
//! `ncore`/`nowindow`, the `=` counter, `with`/`eval`, `unmark`,
//! `quiet`/`quit`, `verbose` and the `json` forms.
//!
//! The C's fall-throughs are explicit here: `save` rewrites its own pointer and
//! calls the same helper as `>`, and `restore` the same helper as `<`. The
//! `pat`/`pe` `same:` label is one `pattern_expression` call.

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
const pre_misc = @import("pre_scan_misc.zig");
const regex_lib = @import("regex.zig");

/// The version string `requires` parses (`tool_version` in cobra_prim.h).
const tool_version = "Version 5.4 - 13 April 2026";

extern var C_BASE: [*c]const u8;
extern var preserve: c_int;
extern var showprog: c_int;
extern var no_echo: c_int;
extern fn listfiles(which: c_int, name: [*c]u8) c_int;
extern fn dogrep(expr: [*c]u8) void;

/// The second-stage dispatch: every first letter not handled by `pre_scan`.
pub fn dispatch(bc: [*c]u8) c_int {
    assert(bc != null);
    assert(pre_scan.is_blank(' '));
    return switch (bc[0]) {
        't' => track_command(bc),
        'p' => pattern_commands(bc),
        else => pre_misc.dispatch(bc),
    };
}

/// `save ...`: store marks in set `n`; the other `s` commands as well.
pub fn save_command(bc: [*c]u8) c_int {
    assert(bc[0] == 's');
    assert(bc != null);
    var at = bc;
    if (abi.strncmp(at, "save ", 5) == 0) {
        at += 3;
        while (abi.is_space(at[0])) at += 1;
        at -= 1;
        return store_operator(at, false);
    }
    if (abi.strncmp(at, "setlinks", 8) == 0) {
        set_links();
        return 1;
    }
    if (abi.strncmp(at, "seed ", 5) == 0) {
        json_import(args.nextarg(at), 0);
        return 1;
    }
    if (abi.strncmp(at, "source", 6) == 0) {
        abi.comments_or_source(0);
        prim.cur = prim.prim;
        return 1;
    }
    if (abi.strncmp(at, "stream", 6) == 0) return stream_command(at);
    return 2;
}

/// `stream [mode=text] [limit=N] [margin=N]` for stdin sessions.
fn stream_command(bc: [*c]u8) c_int {
    assert(bc[0] == 's');
    assert(bc != null);
    if (prim.read_stdin == 0) {
        _ = abi.printf("stream command ignored in non-streaming mode\n");
        return 1;
    }
    if (abi.strstr(bc, "mode=")) |mode| {
        if (abi.strncmp(mode + 5, "text", 4) != 0) {
            _ = abi.printf("mode: unrecognized setting\n");
        } else {
            set_textmode();
        }
    }
    if (abi.strstr(bc, "limit=")) |limit| {
        stream_lim = abi.atoi(limit + 6);
        _ = abi.printf("stream limit: %d lines\n", stream_lim);
    }
    if (abi.strstr(bc, "margin=")) |margin| {
        stream_margin = abi.atoi(margin + 7);
        _ = abi.printf("stream margin: %d lines\n", stream_margin);
    }
    return 1;
}

/// `restore`/`<n`: apply set `n` to the current marks.
pub fn restore_command(bc: [*c]u8) c_int {
    assert(bc[0] == 'r');
    assert(bc != null);
    var at = bc;
    if (abi.strncmp(at, "requires", 8) == 0) return requires_command(at);
    if (abi.strncmp(at, "runtimes", 8) == 0) {
        toggle(&abi.runtimes, at + 5);
        return 1;
    }
    if (abi.strncmp(at, "restore", 7) == 0) {
        at += 7;
        while (abi.is_space(at[0])) at += 1;
        at -= 1;
        return store_operator(at, true);
    }
    if (abi.strncmp(at, "re ", 3) == 0) {
        const expr = qualifiers.check_qualifiers(at + 3);
        cobra_te(unquoted(expr), abi.and_mode, abi.inverse, abi.top_only);
        return 1;
    }
    return 2;
}

pub extern fn cobra_te(texpr: [*c]u8, and_mode: c_int, inverse: c_int, top_only: c_int) void;
pub extern fn unquoted(text: [*c]u8) [*c]u8;
pub extern fn pattern(text: [*c]u8) [*c]u8;

/// The shared body of `save`/`restore`: the operator prefix and the number.
pub fn store_operator(bc: [*c]u8, restoring: bool) c_int {
    assert(bc[0] == '>' or bc[0] == '<' or bc[0] == 'e' or bc[0] == 'v');
    assert(bc != null);
    var at = bc + 1;
    var op: [*c]const u8 = "=";
    switch (at[0]) {
        '*', '&' => {
            op = "&";
            at += 1;
        },
        '+', '|' => {
            op = "|";
            at += 1;
        },
        '-', '^' => {
            op = "^";
            at += 1;
        },
        '=' => at += 1,
        else => {},
    }
    const value: [*c]const u8 = if (abi.isdigit(at[0]) != 0) at else args.nextarg(at);
    if (restoring) {
        _ = select.restore(value, op);
        if (state.inscript == 0 and prim.no_match == 0) print_matches();
        return 1;
    }
    _ = select.save(value, op);
    return 1;
}

/// The shared `N match(es)` line of `restore`, `map` and `eval`.
pub fn print_matches() void {
    assert(state.cnt >= -1);
    if (state.cnt == 1) {
        _ = abi.printf("%d match%s\n", state.cnt, @as([*c]const u8, ""));
    } else {
        _ = abi.printf("%d match%s\n", state.cnt, @as([*c]const u8, "es"));
    }
}

/// `requires a.b`: refuse to run when the engine is older than asked.
fn requires_command(bc: [*c]u8) c_int {
    assert(bc[0] == 'r');
    assert(bc != null);
    var major: c_int = 0;
    var minor: c_int = 0;
    var want_major: c_int = 0;
    var want_minor: c_int = 0;
    const have = abi.sscanf(tool_version, "Version %d.%d", &major, &minor);
    const want = abi.sscanf(bc, "requires %d.%d", &want_major, &want_minor);
    if (have != 2 or want != 2) {
        _ = abi.fprintf(abi.stderr(), "error, usage, e.g.: 'requires 3.8'\n");
        return 1;
    }
    if (major < want_major or (major == want_major and minor < want_minor)) {
        _ = abi.fprintf(
            abi.stderr(),
            "error: requires Cobra Version %d.%d -- have %d.%d\n",
            want_major,
            want_minor,
            major,
            minor,
        );
        return 0;
    }
    return 1;
}

/// The `on`/`off`/toggle form of `runtimes`, `quiet` and `verbose`.
pub fn toggle(flag: *c_int, rest: [*c]const u8) void {
    assert(@intFromPtr(flag) != 0);
    assert(rest != null);
    if (abi.strstr(rest, "on") != null) {
        flag.* = 1;
    } else if (abi.strstr(rest, "off") != null) {
        flag.* = 0;
    } else {
        flag.* = 1 - flag.*;
    }
}

/// `terse`/`track`: display suppression and output diversion.
fn track_command(bc: [*c]u8) c_int {
    assert(bc[0] == 't');
    assert(bc != null);
    if (abi.strncmp(bc, "terse", 5) == 0) {
        if (abi.strstr(bc + 5, "on") != null) {
            abi.no_display = 1;
        } else if (abi.strstr(bc + 5, "off") != null) {
            abi.no_display = 0;
        } else {
            abi.no_display = 1 - abi.no_display;
        }
        return 1;
    }
    if (!abi.is_space((bc + 1)[0]) and abi.strncmp(bc, "track", 5) != 0) return 2;
    return track_start_stop(bc);
}

/// The `track start|stop` body.
fn track_start_stop(bc: [*c]u8) c_int {
    assert(bc != null);
    if (abi.strstr(bc, "stop") != null) {
        if (abi.track_fd != null) {
            _ = abi.fflush(abi.track_fd);
            _ = abi.fclose(abi.track_fd);
            abi.track_fd = null;
        }
        return 1;
    }
    const start = abi.strstr(bc, "start");
    if (start == null) {
        _ = abi.printf("usage: t[rack] start filename\n");
        _ = abi.printf("   or: t[rack] stop\n");
        return 1;
    }
    const name: [*c]u8 = @constCast(args.skipwhite(start + 5));
    if (name[0] == 0) {
        _ = abi.printf("usage: t[rack] start filename\n");
        return 1;
    }
    if (abi.strchr(name, ' ')) |space| space[0] = 0;
    if (abi.strchr(name, '\t')) |tab| tab[0] = 0;
    if (abi.track_fd != null) _ = abi.fclose(abi.track_fd);
    abi.track_fd = abi.fopen(name, "r");
    if (abi.track_fd != null) {
        _ = abi.fclose(abi.track_fd);
        abi.track_fd = null;
        _ = abi.fprintf(abi.stderr(), "warning: '%s' exists\n", name);
        _ = abi.fprintf(abi.stderr(), "first do:  !rm %s\n", name);
        return 1;
    }
    abi.track_fd = abi.fopen(name, "w");
    if (abi.track_fd == null) _ = abi.fprintf(abi.stderr(), "cannot create '%s'\n", name);
    return 1;
}

/// `pat`, `pe` and the `ps` family.
fn pattern_commands(bc: [*c]u8) c_int {
    assert(bc[0] == 'p');
    assert(bc != null);
    if (abi.strncmp(bc, "pat ", 4) == 0) {
        pattern_expression(qualifiers.check_qualifiers(bc + 3));
        return 1;
    }
    if (abi.strncmp(bc, "pe ", 3) == 0) {
        pattern_expression(qualifiers.check_qualifiers(bc + 2));
        return 1;
    }
    if (abi.strncmp(bc, "ps ", 3) == 0) return pattern_set(bc);
    return 2;
}

/// The C's `same:` label: compile the expression and run the engine on it.
fn pattern_expression(expr: [*c]u8) void {
    if (expr == null) return;
    regex_lib.regstop();
    cobra_te(pattern(expr), abi.and_mode, abi.inverse, abi.top_only);
}

/// The `ps` sub-commands.
fn pattern_set(bc: [*c]u8) c_int {
    assert(bc[0] == 'p' or bc[0] == ' ');
    assert(bc != null);
    const sub = args.nextarg(bc);
    if (abi.strncmp(sub, "create", 6) == 0) return named_create(sub);
    if (abi.strncmp(sub, "delete", 6) == 0) return named_delete(sub);
    if (abi.strncmp(sub, "help", 4) == 0 or abi.strcmp(sub, "?") == 0) {
        @import("help_ps.zig").ps_help();
        return 1;
    }
    if (abi.strncmp(sub, "caption", 7) == 0) {
        misc.patterns_caption(args.nextarg(sub));
        return 1;
    }
    if (abi.strncmp(sub, "json", 4) == 0) {
        patterns_json(args.nextarg(sub));
        return 1;
    }
    if (abi.strncmp(sub, "list", 4) == 0) {
        patterns_list(args.nextarg(sub));
        return 1;
    }
    if (abi.strncmp(sub, "convert", 7) == 0) {
        state.cnt = json_convert(args.nextarg(sub));
        return 1;
    }
    if (abi.strncmp(sub, "rename", 6) == 0) {
        patterns_rename(args.nextarg(sub));
        return 1;
    }
    if (abi.strncmp(sub, "exists", 6) == 0) return named_exists(args.nextarg(sub));
    if (sub[0] != 0) return set_expression(sub);
    _ = abi.printf("usage: ps [create delete list exists [name]]\n");
    return 2;
}

/// `ps create name` / `ps delete name`.
fn named_create(sub: [*c]u8) c_int {
    assert(sub[0] != 0);
    assert(sub != null);
    const name = args.nextarg(sub);
    if (name[0] == 0) {
        _ = abi.printf("usage: ps create name\n");
        return 2;
    }
    setname(name);
    patterns_create();
    setname("");
    return 1;
}

/// `ps delete name`.
fn named_delete(sub: [*c]u8) c_int {
    assert(sub != null);
    const name = args.nextarg(sub);
    if (name[0] == 0) {
        _ = abi.printf("usage: ps delete name\n");
        return 2;
    }
    setname(name);
    patterns_delete();
    setname("");
    return 1;
}

/// `ps exists name`.
fn named_exists(name: [*c]u8) c_int {
    assert(name != null);
    if (setexists(name) != 0) return 1;
    _ = abi.fprintf(abi.stderr(), "Stop: set '%s' does not exist or is empty\n", name);
    return 0;
}

/// `ps name = ...`: run a named set operation.
fn set_expression(sub: [*c]u8) c_int {
    assert(sub != null);
    var at = sub;
    while (!abi.is_space(at[0])) at += 1;
    at[0] = 0;
    at += 1;
    while (abi.is_space(at[0])) at += 1;
    if (at[0] != '=') {
        _ = abi.printf("usage: ps name = name [& + - * m < >] name\n");
        return 1;
    }
    setname(sub);
    set_operation(args.nextarg(at));
    setname("");
    return 1;
}

extern var runtimes: c_int;
extern var stream_lim: c_int;
extern var stream_margin: c_int;
extern fn set_links() void;
extern fn json_import(path: [*c]const u8, which: c_int) void;
extern fn set_textmode() void;

extern fn setname(nm: [*c]const u8) void;
extern fn set_operation(text: [*c]u8) void;
extern fn setexists(nm: [*c]u8) c_int;
extern fn json_convert(nm: [*c]u8) c_int;
extern fn patterns_create() void;
extern fn patterns_delete() void;

extern fn patterns_list(nm: [*c]u8) void;
extern fn patterns_rename(nm: [*c]u8) void;
extern fn findset(nm: [*c]const u8, create: c_int) ?*anyopaque;
extern fn patterns_json(nm: [*c]u8) void;
