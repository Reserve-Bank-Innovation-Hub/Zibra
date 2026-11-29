// SPDX-License-Identifier: Apache-2.0

//! The `dp` display interpreter: `dp_help`, `patterns_display` and `dp_all`.
//!
//! The C's `patterns_display` is a chain of `if`/`switch` tests over the
//! command text. It is kept here rather than in `commands.zig` so both modules
//! stay under the Tiger Style line limit.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const patterns = @import("patterns.zig");
const report = @import("report.zig");
const matched = @import("matched.zig");

/// The C's `dp_help`.
pub export fn dp_help() void {
    _ = abi.printf("dp *\t\t\t# display all results from all current pattern sets\n");
    _ = abi.printf("dp setname\t\t# display all results of one specific pattern set\n");
    _ = abi.printf("dp [setname *] n\t\t# display only the n-th match\n");
    _ = abi.printf("dp [setname *] N M\t# display only matches from N to M lines long\n");
    _ = abi.printf("dp [setname *] N M\t# display only matches " ++
        "from N to M lines long\n");
    _ = abi.printf("dp filter file.c\t# restrict output of dp commands to matches in file.c\n");
    _ = abi.printf("dp filter off\t\t# remove filter from dp output\n");
    _ = abi.printf("dp help\t\t\t# print this message\n");
    _ = abi.printf("dp [setname *] n N M\t# display only the n-th match " ++
        "within the given length range\n");
}

/// The C's `patterns_display`: the `dp` command interpreter.
pub export fn patterns_display(text: [*c]const u8) void {
    assert(text != null);
    var j: usize = 0;
    while (text[j] == ' ' or text[j] == '\t') j += 1;
    if (abi.strncmp(text, abi.cstr("help"), 4) == 0 or abi.streq(text, abi.cstr("?"))) {
        dp_help();
        return;
    }
    if (abi.strncmp(text, abi.cstr("filter"), 6) == 0) {
        dp_filter(text, j);
        return;
    }
    if (abi.isalpha(text[j]) != 0 or text[j] == '*' or text[j] == '_') {
        dp_named(text, j);
        return;
    }
    if (abi.isdigit(text[j]) != 0) {
        dp_numbered(text, j);
        return;
    }
    if (text[j] == 0) {
        matched.pattern_full(0, -1, -1);
    } else {
        patterns.dp_usage(text + j, 0);
    }
}

/// The `dp filter` subcommand.
fn dp_filter(text: [*c]const u8, j: usize) void {
    var name: [512]u8 = undefined;
    const k = j + "filter".len;
    const nr = abi.sscanf(text + k, abi.cstr("%s"), &name);
    if (nr != 1) {
        _ = abi.fprintf(abi.stderr(), "usage: dp filter filename.c\n");
        return;
    }
    const name_ptr: [*c]const u8 = @ptrCast(&name);
    if (abi.streq(name_ptr, abi.cstr("off"))) {
        abi.pattern_filter = null;
        return;
    }
    const fd = abi.fopen(name_ptr, abi.cstr("r"));
    if (fd == null) {
        _ = abi.fprintf(abi.stderr(), "error: no such file '%s'\n", name_ptr);
        return;
    }
    _ = abi.fclose(fd);
    abi.pattern_filter = @ptrCast(abi.emalloc(abi.strlen(name_ptr) + 1, 143).?);
    _ = abi.strcpy(abi.pattern_filter, name_ptr);
}

/// The `dp name [n [N [M]]]` subcommand.
fn dp_named(text: [*c]const u8, j: usize) void {
    var name: [512]u8 = undefined;
    var a: c_int = 0;
    var b: c_int = 0;
    var c: c_int = 0;
    const nr = abi.sscanf(text + j, abi.cstr("%s %d %d %d"), &name, &a, &b, &c);
    switch (nr) {
        1 => {
            a = 0;
            b = -1;
            c = -1;
        },
        2 => {
            b = -1;
            c = -1;
        },
        3 => {
            c = -1;
        },
        4 => {},
        else => {
            patterns.dp_usage(text + j, nr);
            return;
        },
    }
    if (text[j] == '*') {
        dp_all(a, b, c);
        return;
    }
    const ns = abi.findset(@ptrCast(&name), 1);
    if (ns != null and ns.*.m != null) {
        const saved = abi.matches;
        abi.matches = ns.*.m;
        matched.pattern_matched(ns, a, b, c);
        abi.matches = saved;
    }
}

/// The `dp N [M [K]]` subcommand.
fn dp_numbered(text: [*c]const u8, j: usize) void {
    var a: c_int = 0;
    var b: c_int = 0;
    var c: c_int = 0;
    const nr = abi.sscanf(text + j, abi.cstr("%d %d %d"), &a, &b, &c);
    switch (nr) {
        1 => {
            b = -1;
            c = -1;
        },
        2 => {
            c = -1;
        },
        3 => {},
        else => {
            patterns.dp_usage(text + j, nr);
            return;
        },
    }
    matched.pattern_full(a, b, c);
}

/// The C's `dp_all`: report every non-empty named set. The saved `matches`
/// pointer is restored even when a set's list is empty.
pub fn dp_all(a: c_int, b: c_int, c: c_int) void {
    assert(abi.namedset == null or @intFromPtr(abi.namedset) != 0);
    const saved = abi.matches;
    var x = patterns.namedp(abi.namedset);
    while (x != null) : (x = patterns.namedp(x.*.nxt)) {
        abi.matches = patterns.matchp(x.*.m);
        if (abi.matches != null) matched.pattern_matched(x, a, b, c);
    }
    abi.matches = saved;
}
