// SPDX-License-Identifier: Apache-2.0

//! The qualifier and pattern-set parsing of `pre_scan`, plus the popup and the
//! `append` command.
//!
//! `pre_scan` decides which qualifiers (`no`, `ir`, `and`, `&`, `top`, `up`)
//! apply to a pattern command, and which set name a `Name: pattern` prefix
//! assigns. Both use the qualifier table `args.zig` already owns, so the flag
//! pointers are the same ones `nextarg` writes. `check_qualifiers` rejects the
//! combinations the C rejects, with the C's messages.
//!
//! `readf` is the `append` command: it loads a file into the token list and
//! rebinds sets and function tables, exactly as `cobra_prep.c`'s loader does.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const prim = @import("prim.zig");
const args = @import("args.zig");

/// `popup_window`'s one-time failure warning.
var popup_warned: c_int = 0;
/// `check_for_setname`'s generated set counter and buffer (C statics).
var set_number: c_int = 1;
var set_name_buf: [16]u8 = std.mem.zeroes([16]u8);

extern fn setname(nm: [*c]const u8) void;
extern fn ini_pre(which: c_int) void;
extern fn add_file(path: [*c]u8, cid: c_int, check: c_int) c_int;
extern fn do_typedefs(which: c_int) void;
extern fn post_process(which: c_int) void;
extern fn strip_comments_and_renumber(which: c_int) void;
extern fn handle_html() void;
extern var html: c_int;
extern var gui: c_int;

/// `starts_with_qualifier`: does `s` begin with a qualifier word?
pub fn starts_with_qualifier(s: [*c]const u8) c_int {
    assert(abi.max_re == 16);
    assert(abi.max_re == 16);
    if (s == null) return 0;
    for (&args.qualifiers) |*qualifier| {
        assert(qualifier.text.len > 0);
        const width = qualifier.text.len;
        if (abi.strncmp(s, qualifier.text.ptr, width) == 0 and abi.is_space(s[width])) {
            return 1;
        }
    }
    return 0;
}

/// `check_for_setname`: consumes a `Name:` prefix and names the set.
pub fn check_for_setname(s: [*c]u8) [*c]u8 {
    assert(s != null);
    assert(s != null);
    assert(set_number >= 1);
    var t = s;
    if (abi.isalpha(s[0]) != 0) {
        while (abi.isalnum(t[0]) != 0 or t[0] == '_') t += 1;
        if (t[0] == ':') {
            if ((t + 1)[0] == ' ' or (t + 1)[0] == '\t') {
                t[0] = 0;
                t += 1;
                setname(s);
                return t;
            }
        }
    }
    if (abi.cobra_commands == null) {
        _ = abi.snprintf(@ptrCast(&set_name_buf), set_name_buf.len, "SN%d", set_number);
        set_number += 1;
        setname(@ptrCast(&set_name_buf));
    } else {
        setname("");
    }
    return s;
}

/// `check_qualifiers`: strips a leading qualifier run and rejects `ir`/`top`
/// in contexts that do not support them.
pub export fn check_qualifiers(s: [*c]u8) callconv(.c) [*c]u8 {
    assert(abi.max_re == 16);
    if (s == null or s[0] == 0) return s;
    var text: [*c]u8 = @constCast(args.skipwhite(s));
    if (text[0] == '\\') {
        if (starts_with_qualifier(text + 1) != 0) return text + 1;
        return text;
    }
    text = check_for_setname(text);
    for (&args.qualifiers) |*qualifier| {
        const width = qualifier.text.len;
        if (abi.strncmp(text, qualifier.text.ptr, width) != 0) continue;
        if (!abi.is_space(text[width])) continue;
        qualifier.flag.* = 1;
        text = check_qualifiers(text + width);
    }
    if (abi.inside_range != 0 or abi.top_up != 0) {
        _ = abi.fprintf(abi.stderr(), "error: no support for ir or top in this context\n");
        return null;
    }
    if (abi.and_mode != 0 and abi.inverse != 0) {
        _ = abi.fprintf(abi.stderr(), "error: cannot combine & and no\n");
        return null;
    }
    return text;
}

/// `popup_window`: the `V` command; shows one line in a tcl/tk window.
pub export fn popup_window(fnm: [*c]const u8, lnr: c_int) callconv(.c) void {
    assert(fnm != null);
    assert(abi.max_yytext >= 64);
    var buf: [1024]u8 = undefined;
    const needed = abi.strlen("window.tcl") + abi.strlen(fnm) + 8 + 6;
    if (needed >= buf.len) {
        _ = abi.fprintf(abi.stderr(), "error: filename '%s' too long\n", fnm);
        return;
    }
    _ = abi.snprintf(@ptrCast(&buf), buf.len, "window.tcl %s %d &", fnm, lnr);
    if (abi.system(@ptrCast(&buf)) != 0 and popup_warned == 0) {
        _ = abi.printf("command '%s' failed\n", @as([*c]const u8, @ptrCast(&buf)));
        popup_warned += 1;
    }
}

/// `readf`: the `append` command; adds one file and rebinds everything.
pub export fn readf(s: [*c]u8, t: [*c]u8) callconv(.c) void {
    assert(s != null and t != null);
    assert(abi.max_yytext > 0);
    if (s[0] == 0 or t[0] != 0) {
        _ = abi.printf("invalid command - append f.c\n");
        return;
    }
    ini_pre(0);
    const copy: [*c]u8 = @ptrCast(@alignCast(abi.emalloc(abi.strlen(s) + 1, 66)));
    assert(copy != null);
    _ = abi.strcpy(copy, s);
    if (add_file(copy, 0, 1) == 0) return;
    do_typedefs(0);
    if (gui != 0 and prim.prim == null) {
        post_process(1);
    } else {
        post_process(0);
    }
    strip_comments_and_renumber(0);
    if (html != 0) handle_html();
    @import("misc.zig").ctokens(1);
    if (gui != 0) _ = abi.printf("opened file %s\n", s);
    assert(copy[0] != 0);
}
