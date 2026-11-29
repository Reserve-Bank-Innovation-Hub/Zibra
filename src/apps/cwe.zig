// SPDX-License-Identifier: Apache-2.0

//! Module root for `zibra-cwe`: the ten CWE rules behind one command line.
//!
//! `src_app/cwe.c` (188 lines) owns no analysis of its own. It parses the
//! `--cwe…` options the driver collected in `backend`, decides which of the
//! fourteen entry points to call and in which order, and prints the `-v`
//! progress lines. The rules themselves are `cwe_119.c` … `cwe_805.c`, each
//! one a worker over the per-core token windows, and `c_util.c`'s shared list
//! operations and function marks, which this port keeps in `src/apps/cwe/`.
//!
//! The option language is Cobra's, not the driver's: `--cwe119_2` reaches this
//! file as the word `cwe119_2 ` in `backend`, and the C matched prefixes of it
//! against a table of patterns that end in a space. Two quirks are therefore
//! part of the interface and are reproduced: `--jsonx` is accepted as `--json`
//! (the C stepped five bytes over any four-character `json` prefix), and a
//! subset of `--cwe…` options disables every rule that was not named.
//!
//! Order matters and is the C's: the report of each rule walks the token list
//! and prints, so rules cannot be reordered or run concurrently with each
//! other. `run` exits the process at the end, as `cobra_main` did, because the
//! C's exit status is part of the interface and its stdout buffer is flushed by
//! `exit`, not by returning into the driver.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("cwe/abi.zig");
const pool = @import("cwe/pool.zig");
const ranges = @import("cwe/ranges.zig");
const c134 = @import("cwe/c134.zig");
const c197 = @import("cwe/c197.zig");
const c416 = @import("cwe/c416.zig");
const c457 = @import("cwe/c457.zig");
const c120 = @import("cwe/c120.zig");
const c119 = @import("cwe/c119.zig");
const c805 = @import("cwe/c805.zig");
const c170 = @import("cwe/c170.zig");
const c131 = @import("cwe/c131.zig");
const c468 = @import("cwe/c468.zig");

/// The translated rules, behind the one shape the table takes.
extern fn ini_timers() void;
extern fn fflush(stream: ?*anyopaque) c_int;
extern fn strncmp(left: [*c]const u8, right: [*c]const u8, n: usize) c_int;

/// `A`, `B`, `C`: the three sub-checks of 119 and 120.
const a: c_int = 1;
const b: c_int = 2;
const c: c_int = 4;

/// The flag words the C kept as ten globals, in the order `cwe.h` lists them.
const Flag = enum { c119, c120, c131, c134, c170, c197, c468, c416, c457, c805 };
var flags: [10]c_int = @splat(0);

/// One row of the C's `options[]`: a `backend` prefix and the bits it sets.
const Option = struct {
    pattern: []const u8,
    flag: Flag,
    orcode: c_int,
};

/// The C's `options[]`, in its order (the prefixes include the trailing space).
const options = [_]Option{
    .{ .pattern = "119 ", .flag = .c119, .orcode = a | b | c },
    .{ .pattern = "119_1 ", .flag = .c119, .orcode = a },
    .{ .pattern = "119_2 ", .flag = .c119, .orcode = b },
    .{ .pattern = "119_3 ", .flag = .c119, .orcode = c },
    .{ .pattern = "120 ", .flag = .c120, .orcode = a | b | c },
    .{ .pattern = "120_1 ", .flag = .c120, .orcode = a },
    .{ .pattern = "120_2 ", .flag = .c120, .orcode = b },
    .{ .pattern = "120_3 ", .flag = .c120, .orcode = c },
    .{ .pattern = "131 ", .flag = .c131, .orcode = a },
    .{ .pattern = "134 ", .flag = .c134, .orcode = a },
    .{ .pattern = "170 ", .flag = .c170, .orcode = a },
    .{ .pattern = "197 ", .flag = .c197, .orcode = a },
    .{ .pattern = "468 ", .flag = .c468, .orcode = a },
    .{ .pattern = "805 ", .flag = .c805, .orcode = a },
    .{ .pattern = "416 ", .flag = .c416, .orcode = a },
    .{ .pattern = "457 ", .flag = .c457, .orcode = a },
};

/// One row of `cobra_main`: the flag word, the bit, the `-v` label, the rule.
const Rule = struct {
    flag: Flag,
    mask: c_int,
    label: []const u8,
    run: *const fn () void,
};

/// The rules in `cobra_main`'s order, which is the order of the report.
const rules = [_]Rule{
    .{ .flag = .c119, .mask = a, .label = "119_1", .run = c119.cwe119_1 },
    .{ .flag = .c119, .mask = b, .label = "119_2", .run = c119.cwe119_2 },
    .{ .flag = .c119, .mask = c, .label = "119_3", .run = c119.cwe119_3 },
    .{ .flag = .c120, .mask = a, .label = "120_1", .run = c120.cwe120_1 },
    .{ .flag = .c120, .mask = b, .label = "120_2", .run = c120.cwe120_2 },
    .{ .flag = .c120, .mask = c, .label = "120_3", .run = c120.cwe120_3 },
    .{ .flag = .c131, .mask = a, .label = "131", .run = c131.cwe131_0 },
    .{ .flag = .c134, .mask = a, .label = "134", .run = c134.cwe134_0 },
    .{ .flag = .c170, .mask = a, .label = "170", .run = c170.cwe170_0 },
    .{ .flag = .c197, .mask = a, .label = "197", .run = c197.cwe197_0 },
    .{ .flag = .c468, .mask = a, .label = "468", .run = c468.cwe468_0 },
    .{ .flag = .c416, .mask = a, .label = "416", .run = c416.cwe416_0 },
    .{ .flag = .c457, .mask = a, .label = "457", .run = c457.cwe457_0 },
    .{ .flag = .c805, .mask = a, .label = "805", .run = c805.cwe805_0 },
};

/// The bit word of one rule family.
fn word(which: Flag) *c_int {
    assert(@sizeOf(c_int) == 4);
    assert(@backingInt(which) < flags.len);
    return &flags[@backingInt(which)];
}

/// `cobra_main`: parse the options, divide the tokens, run every enabled rule.
pub fn run() void {
    assert(@sizeOf(c_int) == 4);
    assert(rules.len == 14);
    handle_args();
    if (abi.prim == null) return;
    ranges.set_multi();
    if (abi.runtimes != 0) {
        ini_timers();
        abi.start_timer(0);
        abi.start_timer(1);
    }
    if (abi.json_format != 0 and abi.no_display != 0) {
        _ = abi.fprintf(abi.stderr(), "cwe: note: json format disabled by -terse option\n");
    }
    if (!pool.reserve()) @panic("cwe: cannot reserve the list pools");
    for (rules) |rule| {
        const bits = word(rule.flag).* & rule.mask;
        if (bits == 0) continue;
        note(rule.label);
        rule.run();
    }
    note("done");
    if (abi.runtimes != 0) abi.stop_timer(1, 1, "CWE");
    abi.exit(0);
}

/// The C's `note`: timer tick under `-runtimes`, `cwe <rule>` under `-v`.
fn note(what: []const u8) void {
    assert(what.len > 0);
    assert(what.len < 32);
    if (abi.runtimes != 0) {
        abi.stop_timer(0, 1, "CWE");
        abi.start_timer(0);
    }
    if (abi.verbose != 0) _ = abi.fprintf(abi.stderr(), "cwe %s\n", what.ptr);
    _ = fflush(abi.stdout());
    _ = fflush(abi.stderr());
}

/// `set_default`: every rule family on, every sub-check of 119 and 120 on.
fn set_default() void {
    assert(@intFromPtr(word(.c119)) != 0);
    assert(flags.len == 10);
    word(.c119).* = a | b | c;
    word(.c120).* = a | b | c;
    word(.c131).* = a;
    word(.c134).* = a;
    word(.c170).* = a;
    word(.c197).* = a;
    word(.c468).* = a;
    word(.c416).* = a;
    word(.c457).* = a;
    word(.c805).* = a;
}

/// `usage`: the option list, then exit 1. An unknown word is named first.
fn usage() noreturn {
    assert(@sizeOf(c_int) == 4);
    assert(abi.backend != null);
    if (strncmp(abi.backend, "help", 4) != 0) {
        _ = abi.fprintf(abi.stderr(), "cwe: unrecognized argument '%s'\n", abi.backend);
    }
    _ = abi.fprintf(abi.stderr(), "cwe: valid options include:\n");
    _ = abi.fprintf(abi.stderr(), "           --json  produce basic output in JSON format\n");
    _ = abi.fprintf(abi.stderr(), //
        "           --json+ produce more verbose output in JSON format\n");
    _ = abi.fprintf(abi.stderr(), "cwe: options to enable specific cwe checks are:\n");
    _ = abi.fprintf(abi.stderr(), "\t    --cwe119\t(enables 119_1, 119_2, and 119_3)\n");
    _ = abi.fprintf(abi.stderr(), "\t    --cwe119_1\n");
    _ = abi.fprintf(abi.stderr(), "\t    --cwe119_2\n");
    _ = abi.fprintf(abi.stderr(), "\t    --cwe119_3\n");
    _ = abi.fprintf(abi.stderr(), "\t    --cwe120\t(enables 120_1, 120_2, and 120_3)\n");
    _ = abi.fprintf(abi.stderr(), "\t    --cwe120_1\n");
    _ = abi.fprintf(abi.stderr(), "\t    --cwe120_2\n");
    _ = abi.fprintf(abi.stderr(), "\t    --cwe120_3\n");
    _ = abi.fprintf(abi.stderr(), "\t    --cwe131\n");
    _ = abi.fprintf(abi.stderr(), "\t    --cwe134\n");
    _ = abi.fprintf(abi.stderr(), "\t    --cwe170\n");
    _ = abi.fprintf(abi.stderr(), "\t    --cwe197\n");
    _ = abi.fprintf(abi.stderr(), "\t    --cwe416\n");
    _ = abi.fprintf(abi.stderr(), "\t    --cwe457\n");
    _ = abi.fprintf(abi.stderr(), "\t    --cwe468\n");
    _ = abi.fprintf(abi.stderr(), "\t    --cwe805\n");
    _ = abi.fprintf(abi.stderr(), "cwe: if no -- options are specified, all checks are enabled\n");
    _ = abi.fprintf(abi.stderr(), "note: warnings and error output is always written to stderr\n");
    abi.exit(1);
}

/// `handle_args`: walk `backend` word by word, as the C walked it byte by byte.
fn handle_args() void {
    assert(abi.backend != null);
    assert(options.len == 16);
    var text: [*:0]const u8 = @ptrCast(abi.backend.?);
    var subset: c_int = 0;
    while (abi.strlen(text) > 0) {
        if (prefixed(text, "json")) {
            abi.json_format = 1;
            // `--json+` is one byte longer, and the C stepped over both with
            // the same five-byte move by rewinding first.
            if (text[4] == '+') {
                abi.json_plus = 1;
                text += 1;
            }
            text += 5;
        } else if (!prefixed(text, "cwe")) {
            usage();
        } else {
            text += 3;
            if (text[0] == '_') text += 1;
            var found = false;
            for (options) |option| {
                if (!prefixed(text, option.pattern)) continue;
                word(option.flag).* |= option.orcode;
                found = true;
                text += option.pattern.len;
                subset += 1;
                break;
            }
            if (!found) usage();
        }
    }
    if (subset == 0) set_default();
}

/// `strncmp(text, prefix, strlen(prefix)) == 0`, for a prefix with no NUL.
fn prefixed(text: [*:0]const u8, prefix: []const u8) bool {
    assert(prefix.len > 0);
    assert(prefix[prefix.len - 1] != 0);
    var index: usize = 0;
    while (index < prefix.len) : (index += 1) {
        // A short `text` ends on its NUL and differs from the prefix byte.
        if (text[index] != prefix[index]) return false;
    }
    return true;
}
