// SPDX-License-Identifier: Apache-2.0

//! Module root for `zibra-json_convert`: Cobra JSON reports to JUnit or SARIF.
//!
//! This utility is the one auxiliary program that never touches the engine:
//! its C (`src_app/json_convert.c`, 484 lines) has its own `main`, reads one
//! JSON file with `fgets`, and prints a document. So the port has no engine
//! imports either — `nm` on the old binary shows no generated and no
//! hand-written engine symbol, and that is unchanged here.
//!
//! The C allocates every report with `malloc` as it parses. The port counts the
//! fields first (one extra read of the file, which the C's own two-phase parser
//! already does), reserves one record array, one set array and one string area
//! from the page allocator at start-up, and then uses bump allocation only. The
//! bounds it reserves are upper bounds: every report comes from one of the four
//! field events, and each copied string is one field buffer at most.
//!
//! `goto again` is the two-phase loop in `import.zig`; the option loop, the
//! usage text and the `-V` line are the C's.

const std = @import("std");
const assert = std.debug.assert;
const report = @import("json_convert/report.zig");
const importer = @import("json_convert/import.zig");
const write = @import("json_convert/write.zig");
const c_stdio = @import("zibra_compat").stdio;

/// `Version`, printed by `-V` after `argv[0]`.
const version = "Version 1.4 - 23 December 2022";
/// The C's two output modes.
const junit: c_int = 0;
const sarif: c_int = 1;

extern fn printf(format: [*c]const u8, ...) c_int;
extern fn fprintf(stream: ?*anyopaque, format: [*c]const u8, ...) c_int;
extern fn strcmp(left: [*c]const u8, right: [*c]const u8) c_int;
extern fn strncmp(left: [*c]const u8, right: [*c]const u8, n: usize) c_int;
extern fn strlen(text: [*c]const u8) usize;
extern fn strchr(text: [*c]const u8, byte: c_int) [*c]u8;
extern fn exit(status: c_int) noreturn;

/// The process entry: the C's option loop, then one file, then the document.
pub fn main(init: std.process.Init.Minimal) !void {
    assert(version.len > 0);
    const argv = process_argv(init.args);
    assert(argv[0] != null);
    const argc = init.args.vector.len;
    var mode: c_int = junit;
    var verbose: c_int = 0;
    var ntp: c_int = 0;
    var reserved = false;
    var index: usize = 1;
    // `while (argc > 1 && argv[1][0] == '-')` with the C's pointer advance.
    while (index < argc and argv[index][0] == '-') {
        const word: [*c]const u8 = argv[index];
        index += 1;
        switch (word[1]) {
            'a' => write.alternate = 1 - write.alternate,
            's' => mode = option(word, "-sarif", sarif),
            'b' => write.base_id = base_option(word) orelse usage(),
            'j' => mode = option(word, "-junit", junit),
            'f' => {
                // The C reads the file here, so a missing file is reported
                // before a later `-V` exits. With no argument left it hands
                // `fopen` the null terminator: `fopen` refuses it, and the
                // message names `(null)`.
                if (index >= argc) {
                    _ = fprintf(c_stdio.stderr(), "cobra: cannot find file '(null)'\n");
                    index += 1;
                    continue;
                }
                const counts = importer.count_fields(argv[index]) orelse blk: {
                    _ = fprintf(c_stdio.stderr(), "cobra: cannot find file '%s'\n", argv[index]);
                    break :blk null;
                };
                if (!reserved and counts != null) {
                    reserve(counts.?);
                    reserved = true;
                }
                ntp = importer.json_import(argv[index], counts);
                index += 1;
            },
            'v' => verbose += 1,
            'V' => {
                _ = printf("%s %s\n", argv[0], version);
                exit(0);
            },
            else => {},
        }
    }
    if (ntp > 0) {
        if (verbose != 0) _ = fprintf(c_stdio.stderr(), "%d records\n", ntp);
        reformat(mode);
        return;
    }
    usage();
}

/// Reserves the tables from the counting pass's bounds.
fn reserve(counts: [4]c_int) void {
    assert(counts[0] >= 0);
    assert(version.len > 0);
    const reports_bound: usize = @intCast(counts[0] + counts[1] + counts[2] + counts[3] + 1);
    const sets_bound: usize = @intCast(counts[0] + 1);
    report.reserve(reports_bound, sets_bound) catch
        @panic("json_convert: cannot reserve the report tables");
}

/// `reformat(mode)`: the two writers, and the C's unrecognized-mode line.
fn reformat(mode: c_int) void {
    assert(mode == junit or mode == sarif);
    assert(write.alternate == 0 or write.alternate == 1);
    if (mode == junit) {
        write.junit();
    } else if (mode == sarif) {
        write.sarif();
    } else {
        _ = fprintf(c_stdio.stderr(), "mode %d not recognized\n", mode);
    }
}

/// `-s`/`-j`: the exact word selects the mode, anything else is a usage error.
fn option(word: [*c]const u8, exact: [*:0]const u8, wanted: c_int) c_int {
    assert(@intFromPtr(word) != 0);
    assert(std.mem.len(exact) > 2);
    if (strcmp(word, exact) == 0) return wanted;
    usage();
}

/// `-base=pathname`: the value when it has a `/` and no `"`, else a usage error.
fn base_option(word: [*c]const u8) ?[*:0]const u8 {
    assert(@intFromPtr(word) != 0);
    assert(strlen(word) >= 2);
    if (strncmp(word, "-base=", 6) != 0) return null;
    if (strlen(word) <= 6) return null;
    if (strchr(word, '/') == null) return null;
    if (strchr(word, '"') != null) return null;
    return @ptrCast(word + 6);
}

/// The C's usage block: eight lines on stderr, then exit 1.
fn usage() noreturn {
    assert(c_stdio.stderr() != null);
    assert(version.len > 0);
    _ = fprintf(c_stdio.stderr(), "usage: json_convert [options] -f filename.json\n");
    _ = fprintf(c_stdio.stderr(), "  -V -- print version number and exit\n");
    _ = fprintf(c_stdio.stderr(), //
        "  -v -- prints the nr of valid records read on standard output\n");
    _ = fprintf(c_stdio.stderr(), "  -a -- use an alternate output format for SARIF\n");
    _ = fprintf(c_stdio.stderr(), "  -junit -- produce output in JUNIT format (default)\n");
    _ = fprintf(c_stdio.stderr(), "  -sarif -- produce output in SARIF format\n");
    _ = fprintf(c_stdio.stderr(), "  -base=pathname -- add a uriBaseId field set to pathname " ++
        "(SARIF format)\n");
    _ = fprintf(c_stdio.stderr(), "   pathname must contain at least one / and no \" " ++
        "characters\n");
    _ = fprintf(c_stdio.stderr(), "  -f filename -- read JSON input from filename\n");
    exit(1);
}

/// The process's own `argv`; see `apps_entry.zig` for why it is not copied.
fn process_argv(args: std.process.Args) [*c][*c]u8 {
    const vector = args.vector;
    if (@TypeOf(vector) != []const [*:0]const u8) {
        @compileError("json_convert needs a POSIX argv; Windows runs the translated unit");
    }
    assert(vector.len >= 1);
    const raw: [*]const ?[*:0]const u8 = @ptrCast(vector.ptr);
    assert(raw[vector.len] == null);
    return @ptrCast(@constCast(vector.ptr));
}
