// SPDX-License-Identifier: Apache-2.0

const std = @import("std");
const assert = std.debug.assert;
const paths = @import("paths");
const io = std.testing.io;
const a = std.testing.allocator;

const input = "reference/upstream/src/cobra_sym.c";

/// Result of running one reference/candidate pair with the test launcher.
const Pair = struct {
    original: std.process.RunResult,
    candidate: std.process.RunResult,

    fn deinit(pair: *Pair) void {
        assert(pair.original.stdout.len <= 16 * 1024 * 1024);
        assert(pair.candidate.stdout.len <= 16 * 1024 * 1024);
        a.free(pair.original.stdout);
        a.free(pair.original.stderr);
        a.free(pair.candidate.stdout);
        a.free(pair.candidate.stderr);
    }

    fn same(pair: *const Pair) bool {
        assert(pair.original.stderr.len <= 1024 * 1024);
        assert(pair.candidate.stderr.len <= 1024 * 1024);
        return std.meta.eql(pair.original.term, pair.candidate.term) and
            std.mem.eql(u8, pair.original.stdout, pair.candidate.stdout) and
            std.mem.eql(u8, pair.original.stderr, pair.candidate.stderr);
    }
};

/// Builds the argv used by the launcher: executable, argv[0], then the args.
fn make_argv(args: []const []const u8) ![][]const u8 {
    assert(args.len <= 1024);
    const argv = try a.alloc([]const u8, args.len + 3);
    @memcpy(argv[3..], args);
    argv[0] = paths.launcher;
    assert(argv.len == args.len + 3);
    return argv;
}

/// Runs one program through the launcher with the shared limits and timeout.
fn run_one(
    argv: [][]const u8,
    executable: []const u8,
    argv0: []const u8,
    environment: ?*const std.process.Environ.Map,
) !std.process.RunResult {
    assert(argv.len >= 3);
    assert(executable.len > 0);
    argv[1] = executable;
    argv[2] = argv0;
    return std.process.run(a, io, .{
        .argv = argv,
        .environ_map = environment,
        .stdout_limit = .limited(16 * 1024 * 1024),
        .stderr_limit = .limited(1024 * 1024),
        .timeout = .{ .duration = .{ .raw = .fromSeconds(20), .clock = .awake } },
    });
}

/// Runs the reference and the candidate with identical argv[0]. Cobra uses
/// argv[0] for dispatch and allocation accounting, so both sides must match.
fn run_pair(
    reference: []const u8,
    translated: []const u8,
    args: []const []const u8,
    environment: ?*const std.process.Environ.Map,
) !Pair {
    assert(reference.len > 0);
    assert(translated.len > 0);
    const argv = try make_argv(args);
    defer a.free(argv);
    const argv0 = if (std.mem.eql(u8, reference, paths.reference))
        "cobra"
    else
        std.fs.path.basename(reference);
    const original = try run_one(argv, reference, argv0, environment);
    errdefer {
        a.free(original.stdout);
        a.free(original.stderr);
    }
    const candidate = try run_one(argv, translated, argv0, environment);
    return .{ .original = original, .candidate = candidate };
}

/// Writes the five evidence captures for a comparison under `docs/evidence/diff-`.
fn write_evidence(name: []const u8, status: []const u8, pair: *const Pair) !void {
    assert(name.len > 0);
    const items = [_]struct { suffix: []const u8, bytes: []const u8 }{
        .{ .suffix = "original.stdout", .bytes = pair.original.stdout },
        .{ .suffix = "candidate.stdout", .bytes = pair.candidate.stdout },
        .{ .suffix = "original.stderr", .bytes = pair.original.stderr },
        .{ .suffix = "candidate.stderr", .bytes = pair.candidate.stderr },
        .{ .suffix = "status", .bytes = status },
    };
    assert(items.len == 5);
    for (items) |item| {
        const path = try std.fmt.allocPrint(a, "docs/evidence/diff-{s}.{s}", .{ name, item.suffix });
        defer a.free(path);
        try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = path, .data = item.bytes });
    }
}

/// Formats the original/candidate status line.
fn status_line(
    term_left: std.process.Child.Term,
    term_right: std.process.Child.Term,
    same: bool,
) ![]const u8 {
    const result = try std.fmt.allocPrint(a, "original={f}\ntranslated={f}\nmatch={}\n", .{
        term_left, term_right, same,
    });
    assert(result.len > 0);
    return result;
}

fn check(name: []const u8, args: []const []const u8) !void {
    assert(name.len > 0);
    assert(args.len <= 1024);
    return check_with(paths.reference, paths.candidate, name, args);
}

fn check_with(
    reference: []const u8,
    translated: []const u8,
    name: []const u8,
    args: []const []const u8,
) !void {
    assert(reference.len > 0);
    assert(name.len > 0);
    return check_environment(reference, translated, name, args, null);
}

fn check_environment(
    reference: []const u8,
    translated: []const u8,
    name: []const u8,
    args: []const []const u8,
    environment: ?*const std.process.Environ.Map,
) !void {
    var pair = try run_pair(reference, translated, args, environment);
    defer pair.deinit();
    // The exec launcher supplies identical argv[0]; compare every byte unchanged.
    const same = pair.same();
    if (!same) {
        std.debug.print("DIFFERENCE {s}: original={f}, translated={f}\n", .{
            name, pair.original.term, pair.candidate.term,
        });
    }
    const status = try status_line(pair.original.term, pair.candidate.term, same);
    defer a.free(status);
    try write_evidence(name, status, &pair);
    try std.testing.expect(same);
    // A missing bundled configuration must never pass as a shared failure.
    try std.testing.expect(no_missing_config(pair.original.stderr));
    try std.testing.expect(no_missing_config(pair.candidate.stderr));
    try check_named_outcome(name, pair.candidate.stdout);
}

/// A missing bundled configuration must never pass as a shared failure.
fn no_missing_config(stderr: []const u8) bool {
    assert(stderr.len <= 64 * 1024 * 1024);
    assert(stderr.len <= 1024 * 1024);
    return std.mem.find(u8, stderr, "taint_configs: no file") == null;
}

/// Per-case positive result oracles keyed by case name.
fn check_named_outcome(name: []const u8, candidate_stdout: []const u8) !void {
    if (std.mem.eql(u8, name, "factorial"))
        try std.testing.expect(std.mem.find(u8, candidate_stdout, "10! = 3628800") != null);
    if (std.mem.eql(u8, name, "powers"))
        try std.testing.expectEqualStrings("4\n", candidate_stdout);
}

/// The `ticks` extension adds one documented help entry to the interactive
/// `help` listing. This compares a command session byte for byte after
/// removing that single line from the candidate.
fn check_session_with_ticks_help(
    reference: []const u8,
    translated: []const u8,
    args: []const []const u8,
    environment: ?*const std.process.Environ.Map,
) !void {
    const ticks_help = "     ticks    on|off    lone ticks as tokens (Zibra extension)\n";
    var pair = try run_pair(reference, translated, args, environment);
    defer pair.deinit();
    try std.testing.expect(std.mem.eql(u8, pair.original.stderr, pair.candidate.stderr));
    try std.testing.expect(std.meta.eql(pair.original.term, pair.candidate.term));
    // The extension listing belongs to the candidate only.
    try std.testing.expectEqual(@as(usize, 0), std.mem.count(u8, pair.original.stdout, ticks_help));
    try std.testing.expectEqual(@as(usize, 1), std.mem.count(
        u8,
        pair.candidate.stdout,
        ticks_help,
    ));
    const allowed = try std.mem.replaceOwned(u8, a, pair.candidate.stdout, ticks_help, "");
    defer a.free(allowed);
    try std.testing.expectEqualStrings(pair.original.stdout, allowed);
    // Keep the same evidence captures as check_environment, with match=true.
    const status = try status_line(pair.original.term, pair.candidate.term, true);
    defer a.free(status);
    try write_evidence("command-session", status, &pair);
}

test "version and CLI failures" {
    try check("version", &.{"-V"});
    try check("unknown-option", &.{"--not-a-cobra-option"});
    try check("missing-file", &.{ "-n", "tests/does-not-exist.c" });
    try check("memory-limit", &.{ "-n", "-MaxMem", "1", "-c", "m int; p", input });
    try check("bad-regex", &.{ "-n", "-c", "m /[; p", input });
    try check("bad-program", &.{ "-n", "-c", "%{ if ( %}", input });
}

test "actual zibra executable name preserves ordinary queries and streaming dispatch" {
    const query = [_][]const u8{ "-n", "-json", "-pe", "return NULL ;", input };
    const failure = [_][]const u8{ "-n", "-N2", "-c", "m int; p" };
    for ([_]bool{ false, true }) |dispatch_error| {
        var observations: [2]std.process.RunResult = undefined;
        for ([_][]const u8{ paths.reference, paths.candidate }, 0..) |exe, side| {
            const args = if (dispatch_error) &failure else &query;
            const argv = try a.alloc([]const u8, args.len + 1);
            defer a.free(argv);
            argv[0] = exe;
            @memcpy(argv[1..], args);
            observations[side] = try std.process.run(a, io, .{
                .argv = argv,
                .stdout_limit = .limited(1024 * 1024),
                .stderr_limit = .limited(1024 * 1024),
                .timeout = .{ .duration = .{ .raw = .fromSeconds(20), .clock = .awake } },
            });
        }
        defer {
            for (observations) |result| {
                a.free(result.stdout);
                a.free(result.stderr);
            }
        }
        try std.testing.expectEqualDeep(observations[0].term, observations[1].term);
        try std.testing.expectEqualStrings(observations[0].stdout, observations[1].stdout);
        if (dispatch_error) {
            const expected_term = std.process.Child.Term{ .exited = 1 };
            try std.testing.expectEqual(expected_term, observations[1].term);
            for (observations, [_][]const u8{ paths.reference, paths.candidate }) |result, exe| {
                const expected = try std.fmt.allocPrint(a, //
                    "{s}: error: cannot use Ncore>1 with streaming input\n", //
                    .{exe});
                defer a.free(expected);
                try std.testing.expectEqualStrings(expected, result.stderr);
            }
        } else {
            const expected = std.process.Child.Term{ .exited = 0 };
            try std.testing.expectEqual(expected, observations[1].term);
            try std.testing.expectEqualStrings(observations[0].stderr, observations[1].stderr);
            try std.testing.expect(std.mem.find(u8, //
                observations[1].stdout, "\"line\"\t:\t112") != null);
        }
    }
}

test "tokens queries grammar and JSON preserve exact observations" {
    const cases = [_]struct { name: []const u8, args: []const []const u8 }{
        .{ .name = "tokenize", .args = &.{ "-n", "-tok", input } },
        .{ .name = "marked", .args = &.{ "-n", "-c", "m int; p", input } },
        .{ .name = "regex", .args = &.{ "-n", "-c", "m /local; p", input } },
        .{ .name = "expression", .args = &.{ "-n", "-e", "return .* ;", input } },
        .{ .name = "json", .args = &.{ "-n", "-json", "-pattern", "return NULL ;", input } },
        .{ .name = "json-plus", .args = &.{ "-n", "-json+", "-pattern", "r = r -> nxt ;", input } },
        .{ .name = "functions", .args = &.{ "-n", "-c", "fcts; p", input } },
        .{ .name = "declarations", .args = &.{ "-n", "-c", "declarations", input } },
        .{
            .name = "two-files",
            .args = &.{
                "-n", //
                "-c",
                "m return; p",
                input,
                "reference/upstream/src/cobra_stub.c",
            },
        },
        .{
            .name = "two-workers",
            .args = &.{
                "-n", //
                "-N2",
                "-c",
                "m return; p",
                input,
                "reference/upstream/src/cobra_stub.c",
            },
        },
        .{
            .name = "inline-count",
            .args = &.{
                "-n", //
                "-c",  "%{ if (@ident) { n++; } %}; %{ print n \"\\n\"; Stop; %}", //
                input,
            },
        },
        .{ .name = "text", .args = &.{ "-text", "-c", "m /static; p", input } },
        .{ .name = "prune", .args = &.{ "-n", "-prune", "-eol", "-c", "m int; p", input } },
    };
    var failures: usize = 0;
    for (cases) |case| {
        check(case.name, case.args) catch |err| {
            std.debug.print("case {s}: {s}\n", .{ case.name, @errorName(err) });
            failures += 1;
        };
    }
    try std.testing.expectEqual(@as(usize, 0), failures);
}

test "supplied rule programs exercise the translated parser and interpreter" {
    const rules = [_][]const u8{
        "trygsub",      "tryprefix", "longest_identifier", "idents", "idents2", "count2",
        "factorial",    "float",     "powers",             "sieve1", "sieve2",  "shortest_fct",
        "print_format",
    };
    for (rules) |name| {
        const path = try std.fmt.allocPrint(a, "reference/upstream/rules/version5/{s}.cobra", .{name});
        defer a.free(path);
        try check(name, &.{ "-n", "-f", path, input });
    }
}

test "every background checker preserves exact status stdout and stderr" {
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = "docs/evidence/aux-input.txt", .data =
        \\;
        \\int global_count;
        \\void release(void *p) { free(p); }
        \\int compute(int value) {
        \\    int result = 0;
        \\    for (int i = 0; i < value; ++i) { result += i; }
        \\    if (result > 4) { result--; } else if (result == 2) { result++; }
        \\    switch (value) { case 0: return 0; case 1: return 1; }
        \\    return result;
        \\}
        \\int main(void) { return compute(8); }
        \\
    });
    // A second fixture with the shapes the checkers single out: a `switch`
    // with and without `default`, nested `else if`, dereferences beside
    // multiplications, and function definitions with 0/1/2/3 parameters.
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = "docs/evidence/aux-control.txt", .data =
        \\#define LIMIT 4
        \\static int pick(int v) {
        \\    switch (v) { case 0: return 0; default: return -1; }
        \\}
        \\int missing(int v) { switch (v) { case 1: return 1; } return 0; }
        \\int depth(int *p, int a, int b, int c) {
        \\    int x = *p;
        \\    int y = a * b;
        \\    y *= c;
        \\    *p = x;
        \\    if (a) { return 1; }
        \\    else if (b) { return 2; }
        \\    else { return 3; }
        \\}
        \\int none(void) { return pick(1) + missing(2) + depth(&global_count, 1, 2, 3); }
        \\
    });
    var failures: usize = 0;
    inline for (.{
        "abstract", "binop", "cfg", //
        "deref", "fct_param_counts", "find_stats", //
        "flatten", "float", "ident_check", "ident_length", //
        "ifelseif", "igrep", "lf", "misra2004", "nomacros", //
        "nr_cases",       "rule23_rule31", "scope_check", //
        "switch_default", "cwe",           "find_taint",
        "duplicates",
    }) |name| {
        check_with(@field(paths, "reference_" ++ name), //
            @field(paths, "candidate_" ++ name), name, &.{ "-n", "docs/evidence/aux-input.txt" }) catch {
            failures += 1;
        };
        check_with(@field(paths, "reference_" ++ name), //
            @field(paths, "candidate_" ++ name), name ++ "-control", //
            &.{ "-n", "docs/evidence/aux-control.txt" }) catch {
            failures += 1;
        };
    }
    try std.testing.expectEqual(@as(usize, 0), failures);
}

test "known upstream null dereference remains a visible strict differential regression" {
    try check_with(paths.reference_find_stats, paths.candidate_find_stats, //
        "find-stats-cpp-regression", &.{ "-n", input });
}

/// Reads the status evidence file for a case.
fn read_status(name: []const u8) ![]const u8 {
    assert(name.len <= 64 * 1024 * 1024);
    assert(name.len > 0);
    const path = try std.fmt.allocPrint(a, "docs/evidence/diff-{s}.status", .{name});
    defer a.free(path);
    return std.Io.Dir.cwd().readFileAlloc(io, path, a, .limited(4096));
}

/// Reads one candidate stdout/stderr capture for a case.
fn read_capture(name: []const u8, suffix: []const u8) ![]const u8 {
    assert(name.len <= 64 * 1024 * 1024);
    assert(suffix.len <= 64 * 1024 * 1024);
    const path = try std.fmt.allocPrint(a, "docs/evidence/diff-{s}.candidate.{s}", .{ name, suffix });
    defer a.free(path);
    return std.Io.Dir.cwd().readFileAlloc(io, path, a, .limited(1024 * 1024));
}

const exited_status = "original=exited with code 0\ntranslated=exited with code 0\nmatch=true\n";

fn require_observation(
    name: []const u8,
    stdout_parts: []const []const u8,
    stderr_parts: []const []const u8,
) !void {
    const status = try read_status(name);
    defer a.free(status);
    try std.testing.expectEqualStrings(exited_status, status);
    const groups = [_][]const []const u8{ stdout_parts, stderr_parts };
    for ([_][]const u8{ "stdout", "stderr" }, groups) |suffix, parts| {
        const bytes = try read_capture(name, suffix);
        defer a.free(bytes);
        for (parts) |part| try std.testing.expect(std.mem.find(u8, bytes, part) != null);
        try std.testing.expect(std.mem.find(u8, bytes, "usage:") == null);
        try std.testing.expect(std.mem.find(u8, bytes, "error:") == null);
    }
}

fn require_outcome(
    name: []const u8,
    term: std.process.Child.Term,
    stdout: ?[]const u8,
    stderr_contains: ?[]const u8,
) !void {
    assert(name.len <= 64 * 1024 * 1024);
    const status = try read_status(name);
    defer a.free(status);
    const expected = try std.fmt.allocPrint(
        a,
        "original={f}\ntranslated={f}\nmatch=true\n",
        .{ term, term },
    );
    defer a.free(expected);
    try std.testing.expectEqualStrings(expected, status);
    for ([_][]const u8{ "stdout", "stderr" }) |stream| {
        const bytes = try read_capture(name, stream);
        defer a.free(bytes);
        try check_capture(stream, bytes, stdout, stderr_contains);
    }
}

/// Checks one stdout/stderr capture against the case's oracle.
fn check_capture(
    stream: []const u8,
    bytes: []const u8,
    stdout: ?[]const u8,
    stderr_contains: ?[]const u8,
) !void {
    if (std.mem.eql(u8, stream, "stdout")) {
        if (stdout) |exact|
            try std.testing.expectEqualStrings(exact, bytes)
        else
            try std.testing.expect(bytes.len > 0);
    } else if (stderr_contains) |part| {
        try std.testing.expect(std.mem.find(u8, bytes, part) != null);
    } else try std.testing.expectEqualStrings("", bytes);
}

test "auxiliary checkers execute positive graph identifier function and taint analyses" {
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = "docs/evidence/aux-positive.c", .data =
        \\;
        \\int compute(int value) {
        \\    int result = 0;
        \\    for (int i = 0; i < value; ++i) { result += i; }
        \\    if (result > 4) { result--; } else { result++; }
        \\    return result;
        \\}
        \\int main(void) { return compute(8); }
        \\
    });
    const wide_args_1 = &.{ "-n", "-f", "compute", "docs/evidence/aux-positive.c" };
    try check_with(paths.reference_cfg, paths.candidate_cfg, "cfg-positive", wide_args_1);
    // Cobra's required -f option also sets quiet mode, suppressing the DOT
    // text. The exact nonzero graph counts prove this computes the graph.
    const wide_args_2 = &.{"edges 12, nodes 13, cyclomatic complexity 1\n"};
    try require_observation("cfg-positive", &.{}, wide_args_2);
    const wide_args_3 = &.{ "-n", "-e", "result", "-f", "compute", "docs/evidence/aux-positive.c" };
    try check_with(paths.reference_igrep, paths.candidate_igrep, "igrep-positive", wide_args_3);
    try require_observation("igrep-positive", //
        &.{
            "aux-positive.c:3: int result = 0 ;", //
            "return result ;",
        }, //
        &.{});
    const wide_args_5 = &.{ "-n", "-f", "compute", "docs/evidence/aux-positive.c" };
    try check_with(paths.reference_lf, paths.candidate_lf, "lf-positive", wide_args_5);
    try require_observation("lf-positive", //
        &.{ "int compute ( int value ) {", "return result ;" }, //
        //
        &.{});
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = "docs/evidence/taint-positive.c", .data =
        \\int main(int argc, char **argv) {
        \\    char buffer[8];
        \\    gets(buffer);
        \\    strcpy(buffer, argv[1]);
        \\    fopen(argv[1], "r");
        \\    return argc;
        \\}
        \\
    });
    try check_with(paths.reference_find_taint, paths.candidate_find_taint, //
        "taint-positive", &.{ "-n", "docs/evidence/taint-positive.c" });
    try require_observation("taint-positive", //
        &.{
            "contents of 'argv' in fopen() possibly tainted", //
            "in call to 'strcpy' marked arguments:",
            "'buffer' in gets(buffer)",
        }, //
        //
        &.{ "warning: unbounded call to gets()", "4 total warnings" });
    try check("gsub-positive", &.{
        "-n", "-c", //
        "%{ s = gsub(\"p\", \"x\", \"appelbaum\"); print s \"\\n\"; Stop; %}", //
        input,
    });
    try require_observation("gsub-positive", &.{"axxelbaum\n"}, &.{});
}

test "standalone conversion and sorting utilities preserve observations" {
    try check_with(paths.reference_json_convert, paths.candidate_json_convert, //
        "json-convert-usage", &.{"-?"});
    try check_with(paths.reference_stmnt_per_line, paths.candidate_stmnt_per_line, //
        "statements", &.{input});
    try check_with(paths.reference_qsort, paths.candidate_qsort, "qsort", &.{});
    // rand intentionally uses wall-clock time. Its invalid-argument path is
    // deterministic; seeded sequence parity needs a separate controlled-clock test.
    try check_with(paths.reference_rand, paths.candidate_rand, "rand-usage", &.{});
}

const json_valid =
    \\[
    \\ {
    \\  "type": "unsafe call",
    \\  "message": "lines 12..15",
    \\  "file": "sample.c",
    \\  "line": 12,
    \\  "cobra": "1 2 3"
    \\ },
    \\ {
    \\  "type": "unsafe call",
    \\  "message": "lines 22..24",
    \\  "file": "other.c",
    \\  "line": 22,
    \\  "cobra": "4 5 6"
    \\ }
    \\]
    \\
;

const json_minimal =
    \\{
    \\ "file": "minimal.c",
    \\ "line": 3,
    \\ "type": "unused variable"
    \\}
    \\
;

const json_cases = [_]struct { name: []const u8, args: []const []const u8 }{
    .{
        .name = "convert-junit",
        .args = &.{
            "-junit", //
            "-v",
            "-f",
            "docs/evidence/conversion-valid.json",
        },
    },
    .{
        .name = "convert-sarif",
        .args = &.{
            "-sarif", //
            "-f",
            "docs/evidence/conversion-valid.json",
        },
    },
    .{
        .name = "convert-sarif-alternate", //
        .args = &.{
            "-sarif", "-a",                                  "-base=/src/", //
            "-f",     "docs/evidence/conversion-valid.json",
        },
    },
    .{
        .name = "convert-minimal",
        .args = &.{
            "-sarif", //
            "-f",
            "docs/evidence/conversion-minimal.json",
        },
    },
    .{ .name = "convert-malformed", .args = &.{ "-f", "docs/evidence/conversion-malformed.json" } },
    .{ .name = "convert-empty", .args = &.{ "-f", "docs/evidence/conversion-empty.json" } },
    .{ .name = "convert-missing", .args = &.{ "-f", "docs/evidence/conversion-missing.json" } },
    .{ .name = "convert-bad-base", .args = &.{"-base=invalid"} },
};

test "JSON conversion executes JUnit SARIF alternate grouping and malformed input paths" {
    try std.Io.Dir.cwd().writeFile(io, .{
        .sub_path = "docs/evidence/conversion-valid.json", //
        .data = json_valid,
    });
    try std.Io.Dir.cwd().writeFile(io, .{
        .sub_path = "docs/evidence/conversion-minimal.json", //
        .data = json_minimal,
    });
    try std.Io.Dir.cwd().writeFile(io, .{
        .sub_path = "docs/evidence/conversion-malformed.json", //
        .data = "{\n \"type\": \"truncated\",\n \"line\": nope\n",
    });
    try std.Io.Dir.cwd().writeFile(io, .{
        .sub_path = "docs/evidence/conversion-empty.json", //
        .data = "",
    });

    var failures: usize = 0;
    for (json_cases) |case| {
        check_with(paths.reference_json_convert, paths.candidate_json_convert, //
            case.name, case.args) catch |err| {
            std.debug.print("case {s}: {s}\n", .{ case.name, @errorName(err) });
            failures += 1;
        };
    }
    try std.testing.expectEqual(@as(usize, 0), failures);
    const converted = try std.Io.Dir.cwd().readFileAlloc(io, //
        "docs/evidence/diff-convert-sarif.candidate.stdout", a, .limited(16384));
    defer a.free(converted);
    try std.testing.expect(std.mem.find(u8, converted, "\"startLine\": 12") != null);
    try std.testing.expect(std.mem.find(u8, converted, "\"endLine\": 15") != null);
    try std.testing.expect(std.mem.find(u8, converted, "\"uri\": \"other.c\"") != null);
}

test "statement counter covers empty files line buffers and count limits" {
    const maximum: [255]u8 = @splat(';');
    const oversized: [256]u8 = @splat(';');
    const long_line: [4094]u8 = @splat('x');
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = "docs/evidence/statements-empty.c", .data = "" });
    try std.Io.Dir.cwd().writeFile(io, .{
        .sub_path = "docs/evidence/statements-counts.c", //
        .data = "none\n;\n;;\n;;;\n" ++ maximum ++ "\n",
    });
    try std.Io.Dir.cwd().writeFile(io, .{
        .sub_path = "docs/evidence/statements-long.c", //
        .data = long_line ++ ";\n;;",
    });
    try std.Io.Dir.cwd().writeFile(io, .{
        .sub_path = "docs/evidence/statements-overflow.c", //
        .data = oversized ++ "\n",
    });
    try check_with(paths.reference_stmnt_per_line, paths.candidate_stmnt_per_line, //
        "statements-empty", &.{"docs/evidence/statements-empty.c"});
    try check_with(paths.reference_stmnt_per_line, paths.candidate_stmnt_per_line, //
        "statements-counts", &.{
            "docs/evidence/statements-counts.c", //
            "docs/evidence/statements-long.c",
            "docs/evidence/nonexistent.c",
        });
    try check_with(paths.reference_stmnt_per_line, paths.candidate_stmnt_per_line, //
        "statements-overflow", &.{"docs/evidence/statements-overflow.c"});
}

test "random generator executes under the same fixed clock" {
    var failures: usize = 0;
    var environment = try std.testing.environ.createMap(a);
    defer environment.deinit();
    for ([_][]const u8{ "0", "1700000000", "2147483647" }) |epoch| {
        try environment.put("ZIBRA_TEST_EPOCH", epoch);
        for ([_][]const u8{ "0", "1", "10", "128" }) |count| {
            for ([_][]const u8{ "1", "97", "2147483647" }) |modulus| {
                const name = try std.fmt.allocPrint(a, //
                    "rand-fixed-{s}-{s}-{s}", .{ epoch, count, modulus });
                defer a.free(name);
                check_environment(paths.reference_rand_fixed, //
                    paths.candidate_rand_fixed, name, &.{ count, modulus }, //
                    &environment) catch |err| {
                    std.debug.print("case {s}: {s}\n", .{ name, @errorName(err) });
                    failures += 1;
                };
            }
        }
    }
    try environment.put("ZIBRA_TEST_STDOUT_FULL", "1");
    check_environment(paths.reference_rand_fixed, paths.candidate_rand_fixed, //
        "rand-output-failure", &.{ "4096", "97" }, &environment) catch {
        failures += 1;
    };
    try std.testing.expectEqual(@as(usize, 0), failures);
}

test "stdin source streaming text command sessions and external preprocessing" {
    const program = "int alpha(void) { return 1; }\nint beta(void) { return 2; }\n";
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = "docs/evidence/stdin-source.c", .data = program });
    try std.Io.Dir.cwd().writeFile(io, .{
        .sub_path = "docs/evidence/stdin-text.txt", //
        .data = "A word and another word.\nA second paragraph.\n",
    });
    try std.Io.Dir.cwd().writeFile(io, .{
        .sub_path = "docs/evidence/stdin-commands.txt", //
        .data = "m return\np\nhelp\nquit\n",
    });
    try std.Io.Dir.cwd().writeFile(io, .{
        .sub_path = "docs/evidence/preprocessor.c", //
        .data = "#define RESULT(x) return (x)\nint expanded(void) { RESULT(3); }\n",
    });
    var environment = try std.testing.environ.createMap(a);
    defer environment.deinit();
    try environment.put("ZIBRA_TEST_STDIN", "docs/evidence/stdin-source.c");
    try check_environment(paths.reference, paths.candidate, //
        "stdin-no-stream", &.{ "-n", "-nostream", "-c", "m return; p" }, //
        &environment);
    try check_environment(paths.reference, paths.candidate, //
        "stdin-stream", &.{ "-n", "-c", "m return; p" }, &environment);
    try environment.put("ZIBRA_TEST_STDIN", "docs/evidence/stdin-text.txt");
    try check_environment(paths.reference, paths.candidate, //
        "stdin-text", &.{ "-text", "-nostream", "-c", "m /word; p" }, //
        &environment);
    try environment.put("ZIBRA_TEST_STDIN", "docs/evidence/stdin-commands.txt");
    try check_session_with_ticks_help(paths.reference, //
        paths.candidate, &.{ "-n", "docs/evidence/stdin-source.c" }, //
        &environment);
    const cpp_args = &.{ "-cpp", "-c", "m return; p", "docs/evidence/preprocessor.c" };
    try check("external-preprocessor", cpp_args);
    const output = try std.Io.Dir.cwd().readFileAlloc(io, //
        "docs/evidence/diff-external-preprocessor.candidate.stdout", //
        a, .limited(65536));
    defer a.free(output);
    try std.testing.expect(std.mem.find(u8, output, "return ( 3 )") != null);
    const retained = try std.Io.Dir.cwd().readFileAlloc(io, //
        "docs/evidence/stdin-source.c", a, .limited(4096));
    defer a.free(retained);
    try std.testing.expectEqualStrings(program, retained);
}

const boundary_cli_cases = [_]struct { name: []const u8, args: []const []const u8 }{
    .{ .name = "boundary-missing-command", .args = &.{"-c"} },
    .{ .name = "boundary-missing-program", .args = &.{"-f"} },
    .{ .name = "boundary-missing-files-list", .args = &.{"-F"} },
    .{ .name = "boundary-missing-pattern", .args = &.{"-pe"} },
    .{ .name = "boundary-missing-stream", .args = &.{"-stream"} },
    .{ .name = "boundary-missing-margin", .args = &.{"-stream_margin"} },
    .{ .name = "boundary-invalid-cores", .args = &.{"-Nbad"} },
    .{ .name = "boundary-negative-cores", .args = &.{"-N-1"} },
    .{ .name = "boundary-zero-cores", .args = &.{ "-n", "-N0", "-c", "m int; p", input } },
    .{
        .name = "boundary-undefined-variable", //
        .args = &.{ "-n", "-solo", "-c", "%{ print missing \"\\n\"; Stop; %}" },
    },
    .{
        .name = "boundary-negative-modulo", //
        .args = &.{ "-n", "-solo", "-c", "%{ print (-7 % 3) \" \" (7 % -3) \" \" (-7 % -3) " ++
            "\"\\n\"; Stop; %}" },
    },
    .{
        .name = "boundary-integer-shifts", //
        .args = &.{ "-n", "-solo", "-c", "%{ print (-128 >> 3) \" \" (1 << 30) \" \" (-1 & " ++
            "127) \"\\n\"; Stop; %}" },
    },
    .{
        .name = "boundary-zero-divisor", //
        .args = &.{ "-n", "-solo", "-c", "%{ print (7 / 0) \"\\n\"; Stop; %}" },
    },
    .{
        .name = "boundary-zero-modulus", //
        .args = &.{ "-n", "-solo", "-c", "%{ print (7 % 0) \"\\n\"; Stop; %}" },
    },
    .{
        .name = "boundary-short-circuit", //
        .args = &.{ "-n", "-solo", "-c", "%{ print (0 && (7 / 0)) \" \" (1 || (7 / 0)) " ++
            "\"\\n\"; Stop; %}" },
    },
    .{
        .name = "boundary-round-float", //
        .args = &.{ "-n", "-solo", "-c", "%{ print (16777216 + 1) \" \" (16777216 + 2) " ++
            "\"\\n\"; Stop; %}" },
    },
};

test "boundary CLI numeric and expression probes" {
    var failures: usize = 0;
    for (boundary_cli_cases) |case| {
        check(case.name, case.args) catch |err| {
            std.debug.print("case {s}: {s}\n", .{ case.name, @errorName(err) });
            failures += 1;
        };
    }
    try std.testing.expectEqual(@as(usize, 0), failures);
    for ([_][]const u8{
        "missing-command", //
        "missing-program",
        "missing-files-list",
        "missing-pattern",
    }) |suffix| {
        const name = try std.fmt.allocPrint(a, "boundary-{s}", .{suffix});
        defer a.free(name);
        try require_outcome(name, .{ .exited = 1 }, "", "error: missing argument for");
    }
    for ([_][]const u8{ "boundary-missing-stream", "boundary-missing-margin" }) |name|
        try require_outcome(name, .{ .signal = .SEGV }, "", null);
    for ([_][]const u8{ "boundary-invalid-cores", "boundary-negative-cores" }) |name|
        try require_outcome(name, .{ .exited = 1 }, "", "error: usage -N[0-9]+");
    try require_outcome("boundary-zero-cores", .{ .exited = 0 }, //
        null, "error: the number of cores must be positive");
    try require_outcome("boundary-undefined-variable", .{ .exited = 0 }, "0\n", null);
    try require_outcome("boundary-negative-modulo", .{ .exited = 0 }, "-1 1 -1\n", null);
    try require_outcome("boundary-integer-shifts", .{ .exited = 0 }, "-16 1073741824 127\n", null);
    for ([_][]const u8{ "boundary-zero-divisor", "boundary-zero-modulus" }) |name|
        try require_outcome(name, .{ .exited = 0 }, //
            "", "rbinop2: expected rv->rtyp == VAL && rv->val != 0");
    try require_outcome("boundary-short-circuit", .{ .exited = 0 }, "0 1\n", null);
    try require_outcome("boundary-round-float", .{ .exited = 0 }, "16777216 16777218\n", null);
}

const boundary_cases = [_]struct { name: []const u8, program: []const u8 }{
    .{ .name = "substring", .program = "print substr(\"abcdef\", 0, 0) \"|\" " ++
        "substr(\"abcdef\", 2, 99) \"|\" substr(\"abcdef\", " ++
        "6, 2) \"\\n\";" },
    .{ .name = "gsub-shrink", .program = "print gsub(\"aa\", \"\", \"aaaaab\") \"|\" " ++
        "gsub(\"x\", \"z\", \"abc\") \"\\n\";" },
    .{ .name = "gsub-grow", .program = "print gsub(\"a\", \"xyz\", \"aaba\") \"\\n\";" },
    .{ .name = "split-empty-fields", .program = "n = split(\",a,,b,\", fields); print n \"|\" " ++
        "fields[0] \"|\" fields[1] \"|\" fields[2] \"|\" " ++
        "fields[3] \"\\n\";" },
    .{ .name = "split-reset", .program = "n = split(\"a:b:c\", \":\", fields); print n \"|\" " ++
        "fields[2] \"|\"; n = split(\"\", fields); print n " ++
        "\"\\n\";" },
    .{ .name = "array-unset", .program = "values[\"a\"] = 3; values[\"b\"] = 7; total = 0; for " ++
        "(value in values) { total = total + values[value]; } " ++
        "print total \"|\"; unset values[\"a\"]; print " ++
        "values[\"b\"] \"|\"; unset values; values[2] = 11; " ++
        "print values[2] \"\\n\";" },
    .{ .name = "recursion", .program = "function fib(n) { if (n < 2) { return n; } return " ++
        "fib(n - 1) + fib(n - 2); } print fib(12) \"\\n\";" },
    .{ .name = "loops-goto", .program = "i = 0; total = 0; while (i < 10) { i++; if (i % 2) { " ++
        "continue; } if (i == 8) { break; } total = total + " ++
        "i; } goto finish; total = 999; finish: print total " ++
        "\"\\n\";" },
    .{ .name = "conversion", .program = "print toint(\"-3.9\") \"|\" toint(\"3.9\") \"|\" " ++
        "atoi(\"-17.5\") \"|\" itostr(42) \"|\" " ++
        "strlen(\"a\\tb\") \"\\n\";" },
    .{ .name = "integer-cast-edge", .program = "print (2147483520 & 255) \"|\" " ++
        "(-2147483648 >> 30) " ++
        "\"|\" (-2147483648 % 127) \"\\n\";" },
    .{ .name = "hash-utf8", .program = "print \"%f\\n\" hash(\"é\");" },
    .{ .name = "list", .program = "p = newtok(); p.txt = \"first\"; q = newtok(); q.txt " ++
        "= \"last\"; list_add_top(items, p); " ++
        "list_add_bot(items, q); top = list_top(items); " ++
        "bottom = list_bot(items); print list_len(items) " ++
        "\"|\" top.txt \"|\" bottom.txt \"|\"; " ++
        "list_pop(items); top = list_top(items); print " ++
        "top.txt \"|\"; list_rel(items); print " ++
        "list_len(items) \"\\n\";" },
    .{ .name = "substring-type-error", .program = "print substr(7, 0, 1);" },
    .{ .name = "substring-index-error", .program = "print substr(\"abc\", \"x\", 1);" },
    .{ .name = "split-type-error", .program = "print split(7, fields);" },
    .{ .name = "split-separator-error", .program = "print split(\"abc\", \"::\", fields);" },
    .{ .name = "gsub-empty-error", .program = "print gsub(\"\", \"x\", \"abc\");" },
    .{ .name = "gsub-replacement-error", .program = "print gsub(\"a\", 7, \"abc\");" },
    .{ .name = "undefined-function", .program = "missing_function();" },
    .{ .name = "undefined-label", .program = "goto missing_label;" },
    .{ .name = "break-outside-loop", .program = "break;" },
};

const boundary_positive = [_]struct { name: []const u8, output: []const u8 }{
    .{ .name = "substring", .output = "|cdef|\n" },
    .{ .name = "gsub-shrink", .output = "ab|abc\n" },
    .{ .name = "gsub-grow", .output = "xyzxyzbxyz\n" },
    .{ .name = "split-empty-fields", .output = "4||a||b\n" },
    .{ .name = "split-reset", .output = "3|c|0\n" },
    .{ .name = "array-unset", .output = "10|7|11\n" },
    .{ .name = "recursion", .output = "144\n" },
    .{ .name = "loops-goto", .output = "12\n" },
    .{ .name = "conversion", .output = "-4|4|-17.50|42|4\n" },
    .{ .name = "integer-cast-edge", .output = "128|-2|-8\n" },
    .{ .name = "hash-utf8", .output = "14700177993272131584.000000\n" },
    .{ .name = "list", .output = "2|first|last|last|0\n" },
};

test "boundary interpreter strings arrays recursion loops and diagnostics" {
    var failures: usize = 0;
    for (boundary_cases) |case| {
        const name = try std.fmt.allocPrint(a, "boundary-{s}", .{case.name});
        defer a.free(name);
        const program = try std.fmt.allocPrint(a, "%{{ {s} Stop; %}}", .{case.program});
        defer a.free(program);
        check(name, &.{ "-n", "-solo", "-c", program }) catch |err| {
            std.debug.print("case {s}: {s}\n", .{ name, @errorName(err) });
            failures += 1;
        };
    }
    try std.testing.expectEqual(@as(usize, 0), failures);

    for (boundary_positive) |case| {
        const name = try std.fmt.allocPrint(a, "boundary-{s}", .{case.name});
        defer a.free(name);
        try require_outcome(name, .{ .exited = 0 }, case.output, null);
    }
    try require_outcome("boundary-substring-type-error", //
        .{ .exited = 0 }, "?", "1st arg of substr is not a string");
    try require_outcome("boundary-substring-index-error", //
        .{ .exited = 0 }, "?", "2nd or 3rd arg of substr is not a value");
    for ([_]struct { name: []const u8, diagnostic: []const u8 }{
        .{ .name = "split-type-error", .diagnostic = "1st arg of split is not a string" },
        .{
            .name = "split-separator-error", //
            .diagnostic = "split argument '::' is not a single character",
        },
        .{ .name = "gsub-empty-error", .diagnostic = "1st arg of gsub is not a string, or empty" },
        .{ .name = "gsub-replacement-error", .diagnostic = "2nd arg of gsub is not a string" },
    }) |case| {
        const name = try std.fmt.allocPrint(a, "boundary-{s}", .{case.name});
        defer a.free(name);
        // Upstream print_args passes a null result to %s after these errors.
        // Preserve the observed pinned optimized-C crash as well as its message.
        try require_outcome(name, .{ .signal = .SEGV }, "", case.diagnostic);
    }
    try require_outcome("boundary-undefined-function", //
        .{ .exited = 0 }, "", "no such function 'missing_function'");
    try require_outcome("boundary-undefined-label", //
        .{ .exited = 0 }, "", "label 'missing_label' undefined");
    try require_outcome("boundary-break-outside-loop", //
        .{ .exited = 0 }, "\t0 -  0, 0\n", "break outside while-loop");
}

test "boundary source lexing language selection and token classification" {
    const cases = [_]struct { name: []const u8, mode: []const u8, bytes: []const u8 }{
        .{
            .name = "cpp",
            .mode = "-C++", //
            .bytes = "namespace demo { template<class T> T answer(T x) { return x; } }\n",
        },
        .{
            .name = "java",
            .mode = "-Java", //
            .bytes = "public class Demo { private final int value = 1; " ++
                "synchronized int get() { return value; } }\n",
        },
        .{
            .name = "ada",
            .mode = "-Ada", //
            .bytes = "procedure Main is\n begin\n null; -- comment\n end Main;\n",
        },
        .{
            .name = "python",
            .mode = "-Python", //
            .bytes = "def answer(value):\n    # comment\n    if value is " ++
                "None:\n        return 0\n    return value\n",
        },
        .{
            .name = "html",
            .mode = "-html", //
            .bytes = "<html><body><a href=\"index.html\">Hello &amp; " ++
                "world</a><!-- comment --></body></html>\n",
        },
        .{ .name = "text", .mode = "-text", .bytes = "alpha,beta... 42 \"quoted\" café\nlast\n" },
        .{ .name = "crlf", .mode = "-n", .bytes = "int alpha;\r\nint beta;\r\n" },
        .{ .name = "no-newline", .mode = "-n", .bytes = "int last_token;" },
        .{ .name = "nul", .mode = "-n", .bytes = "int before;\x00int after;\n" },
        .{ .name = "utf8", .mode = "-n", .bytes = "\xef\xbb\xbfint value; // café\nchar *s = " ++
            "\"café\";\n" },
        .{ .name = "unterminated-string", .mode = "-n", .bytes = "char *s = \"unterminated\n" },
        .{ .name = "unterminated-comment", .mode = "-n", .bytes = "int value; /* unterminated\n" },
        .{ .name = "unbalanced", .mode = "-n", .bytes = "int f( { return value; ]\n" },
        .{
            .name = "macro",
            .mode = "-macros", //
            .bytes = "#define SUM(a,b) ((a)+(b))\n#if 0\nint " ++
                "hidden;\n#endif\nint visible = SUM(1, 2);\n",
        },
    };
    var failures: usize = 0;
    for (cases) |case| {
        const path = try std.fmt.allocPrint(a, "docs/evidence/boundary-source-{s}.txt", .{case.name});
        defer a.free(path);
        try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = path, .data = case.bytes });
        const name = try std.fmt.allocPrint(a, "boundary-lex-{s}", .{case.name});
        defer a.free(name);
        check(name, &.{ "-n", case.mode, "-tok", path }) catch |err| {
            std.debug.print("case {s}: {s}\n", .{ name, @errorName(err) });
            failures += 1;
        };
        try require_outcome(name, .{ .exited = 0 }, null, null);
        try require_observation(name, &.{"cpp\t3\tEOF\n"}, &.{});
        const retained = try std.Io.Dir.cwd().readFileAlloc(io, path, a, .limited(4096));
        defer a.free(retained);
        try std.testing.expectEqualStrings(case.bytes, retained);
    }
    try std.testing.expectEqual(@as(usize, 0), failures);
}

test "boundary lexer EOF pushback signed bytes and read-buffer edges" {
    const padding_8189: [8189]u8 = @splat('x');
    const padding_8190: [8190]u8 = @splat('x');
    const padding_8191: [8191]u8 = @splat('x');
    const cases = [_]struct { name: []const u8, bytes: []const u8 }{
        .{ .name = "empty", .bytes = "" },
        .{ .name = "newline", .bytes = "\n" },
        .{ .name = "spaces-at-eof", .bytes = "def answer():\n    return 1\n    " },
        .{ .name = "no-newline", .bytes = "def answer():\n    return 1" },
        .{ .name = "quoted", .bytes = "value = \"\"\"multi\nline\"\"\"\nother = \"\"\n" },
        .{ .name = "parenthesized", .bytes = "value = (1 +\n    2)\n" },
        .{ .name = "high-bytes", .bytes = "before \x80 \xfe \xff after\n" },
        .{ .name = "boundary-8191", .bytes = "#" ++ padding_8189 ++ "\nend\n" },
        .{ .name = "boundary-8192", .bytes = "#" ++ padding_8190 ++ "\nend\n" },
        .{ .name = "boundary-8193", .bytes = "#" ++ padding_8191 ++ "\nend\n" },
    };
    for (cases) |case| {
        const path = try std.fmt.allocPrint(a, "docs/evidence/boundary-python-{s}.txt", .{case.name});
        defer a.free(path);
        try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = path, .data = case.bytes });
        const name = try std.fmt.allocPrint(a, "boundary-python-{s}", .{case.name});
        defer a.free(name);
        try check(name, &.{ "-n", "-Python", "-tok", path });
        const warning: ?[]const u8 = if (std.mem.startsWith(u8, //
            case.name, "boundary-")) "warning: truncating comment " ++
            "longer than 2048 chars\n" else null;
        try require_outcome(name, .{ .exited = 0 }, null, warning);
        try require_observation(name, &.{ "cpp\t3\tEOL", "cpp\t3\tEOF\n" }, &.{});
        const retained = try std.Io.Dir.cwd().readFileAlloc(io, path, a, .limited(16384));
        defer a.free(retained);
        try std.testing.expectEqualStrings(case.bytes, retained);
    }
}

test "boundary file lists token flags and paths containing spaces" {
    const first = "docs/evidence/boundary path café.c";
    const second = "docs/evidence/boundary-second.c";
    try std.Io.Dir.cwd().writeFile(io, .{
        .sub_path = first, //
        .data = "typedef int Number;\nconst Number first_value = 1;\n",
    });
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = second, .data = "int second_value = 2;\n" });
    try std.Io.Dir.cwd().writeFile(io, .{
        .sub_path = "docs/evidence/boundary-files.txt", //
        .data = second ++ "\n" ++ second ++ "\n",
    });
    try std.Io.Dir.cwd().writeFile(io, .{
        .sub_path = "docs/evidence/boundary-files-empty.txt", //
        .data = "",
    });
    try check("boundary-path-spaces", &.{ "-n", "-tok", first });
    try require_outcome("boundary-path-spaces", .{ .exited = 0 }, null, null);
    try require_observation("boundary-path-spaces", //
        &.{ "first_value", "boundary path café.c" }, &.{});
    const wide_args_16 = &.{ "-n", "-F", "docs/evidence/boundary-files.txt", "-c", "m /value; p" };
    try check("boundary-file-list", wide_args_16);
    try require_outcome("boundary-file-list", .{ .exited = 0 }, null, null);
    try require_observation("boundary-file-list", &.{"second_value"}, &.{});
    const wide_args_17 = &.{ "-n", "-F", "docs/evidence/boundary-files-empty.txt", "-c", "m int; p" };
    try check("boundary-file-list-empty", wide_args_17);
    const wide_args_18 = &.{ "-n", "-F", "docs/evidence/boundary-files-missing.txt", "-c", "m int; p" };
    try check("boundary-file-list-missing", wide_args_18);
    try require_outcome("boundary-file-list-empty", //
        .{ .exited = 1 }, "", "cobra: error reading 'docs/evidence/boundary-files-empty.txt'\n");
    try require_outcome("boundary-file-list-missing", //
        .{ .exited = 1 }, "", "cobra: error reading 'docs/evidence/boundary-files-missing.txt'\n");
    for ([_][]const u8{ "-eof", "-eol", "-notypes", "-notypedefs", "-noqualifiers" }) |flag| {
        const name = try std.fmt.allocPrint(a, "boundary-token{s}", .{flag});
        defer a.free(name);
        try check(name, &.{ "-n", flag, "-tok", first });
        try require_outcome(name, .{ .exited = 0 }, null, null);
        try require_observation(name, &.{"first_value"}, &.{});
    }
}

test "boundary signed diagnostic bytes" {
    for (128..256) |byte| {
        const command = try std.fmt.allocPrint(a, "m int; with ({c}); p", //
            .{@as(u8, @intCast(byte))});
        defer a.free(command);
        const name = try std.fmt.allocPrint(a, "boundary-diagnostic-byte-{d}", .{byte});
        defer a.free(name);
        try check(name, &.{ "-n", "-c", command, input });
        try require_outcome(name, .{ .exited = 0 }, null, null);
        const expected = try std.fmt.allocPrint(a, "<{d}>", .{@as(i32, @intCast(byte)) - 256});
        defer a.free(expected);
        try require_observation(name, &.{expected}, &.{});
    }
}

test "boundary typedef scope byte limits" {
    const opening: [256]u8 = @splat('{');
    const closing: [256]u8 = @splat('}');
    for ([_]usize{ 126, 127, 128, 254, 255 }) |depth| {
        const bytes = try std.mem.concat(a, //
            u8, &.{
                "int scopes(void) {\n", opening[0..depth], //
                "\ntypedef int Nested;\n}\nNested outside;\n", //
                closing[0 .. depth - 1],
                "\nreturn 0;\n}\n",
            });
        defer a.free(bytes);
        const name = try std.fmt.allocPrint(a, "boundary-typedef-depth-{d}", .{depth + 1});
        defer a.free(name);
        const path = try std.fmt.allocPrint(a, "docs/evidence/{s}.c", .{name});
        defer a.free(path);
        try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = path, .data = bytes });
        try check(name, &.{ "-n", "-tok", path });
        try require_outcome(name, .{ .exited = 0 }, null, null);
        try require_observation(name, &.{ "Nested", "outside", "return" }, &.{});
    }
}

const numeric_cases = [_]struct { name: []const u8, expression: []const u8 }{
    .{ .name = "largest-int-float", .expression = "2147483520" },
    .{ .name = "int-max", .expression = "2147483647" },
    .{ .name = "int-min", .expression = "(-2147483647 - 1)" },
    .{ .name = "below-int-min", .expression = "(-2147483647 - 256)" },
    .{ .name = "unsigned-max", .expression = "atoi(\"4294967295\")" },
    .{ .name = "int64-max", .expression = "atoi(\"9223372036854775807\")" },
    .{ .name = "float-max", .expression = "atoi(\"3.402823466e38\")" },
    .{ .name = "float-overflow", .expression = "atoi(\"1e39\")" },
    .{ .name = "float-underflow", .expression = "atoi(\"1e-50\")" },
    .{ .name = "float-subnormal", .expression = "atoi(\"1.401298464e-45\")" },
    .{ .name = "infinity", .expression = "atoi(\"inf\")" },
    .{ .name = "negative-infinity", .expression = "atoi(\"-inf\")" },
    .{ .name = "nan", .expression = "atoi(\"nan\")" },
    .{ .name = "negative-zero", .expression = "atoi(\"-0.0\")" },
    .{ .name = "negative-fraction", .expression = "atoi(\"-0.25\")" },
    .{ .name = "toint-positive-half", .expression = "toint(\"2.5\")" },
    .{ .name = "toint-negative-half", .expression = "toint(\"-2.5\")" },
    .{ .name = "toint-int-max", .expression = "toint(\"2147483647\")" },
    .{ .name = "toint-int-min", .expression = "toint(\"-2147483648\")" },
    .{ .name = "toint-nan", .expression = "toint(\"nan\")" },
    .{ .name = "integer-format-overflow", .expression = "\"%d\" atoi(\"2147483648\")" },
    .{ .name = "integer-format-nan", .expression = "\"%d\" atoi(\"nan\")" },
    .{ .name = "float-format-limit", .expression = "\"%.0f\" atoi(\"2147483648\")" },
    .{ .name = "string-conversion-limit", .expression = "tostr(atoi(\"2147483648\"))" },
    .{ .name = "string-conversion-nan", .expression = "tostr(atoi(\"nan\"))" },
    .{ .name = "power-overflow", .expression = "(2 ** 128)" },
    .{ .name = "power-fraction", .expression = "((-1) ** atoi(\"0.5\"))" },
    .{ .name = "modulus-overflow", .expression = "((-2147483647 - 1) % -1)" },
    .{ .name = "integer-fraction-bits", .expression = "(atoi(\"7.75\") & atoi(\"3.5\"))" },
    .{ .name = "int-max-bits", .expression = "(atoi(\"2147483648\") & 255)" },
    .{ .name = "complement-limit", .expression = "~atoi(\"2147483648\")" },
};

const numeric_outputs = [_][]const u8{
    "2147483520\n",
    "2147483648.00\n",
    "-2147483648\n",
    "-2147483904.00\n",
    "4294967296.00\n",
    "9223372036854775808.00\n",
    "340282346638528859811704183484516925440.00\n",
    "inf\n",
    "0\n",
    "0.00\n",
    "inf\n",
    "-inf\n",
    "nan\n",
    "0\n",
    "-0.25\n",
    "3\n",
    "-3\n",
    "-2147483648\n",
    "-2147483648\n",
    "-2147483648\n",
    "-2147483648",
    "-2147483648",
    "2147483648.000000",
    "2147483648.000000\n",
    "nan\n",
    "inf\n",
    "-nan\n",
    "",
    "3\n",
    "0\n",
    "2147483648.00\n",
};

test "numeric-extension conversions formatting and shift limits" {
    var failures: usize = 0;
    for (numeric_cases) |case| {
        const name = try std.fmt.allocPrint(a, "numeric-{s}", .{case.name});
        defer a.free(name);
        const program = try std.fmt.allocPrint(a, "%{{ print {s}{s}; Stop; %}}", //
            .{
                case.expression,
                if (std.mem.startsWith(u8, //
                    case.expression, "\"%")) "" else " \"\\n\"",
            });
        defer a.free(program);
        check(name, &.{ "-n", "-solo", "-c", program }) catch {
            failures += 1;
        };
    }
    for ([_]i32{ -1, 0, 1, 30, 31, 32, 33, 63, 127 }) |shift| {
        const name = try std.fmt.allocPrint(a, "numeric-shift-{d}", .{shift});
        defer a.free(name);
        const program = try std.fmt.allocPrint(a, //
            "%{{ print (1 << {d}) \"|\" (-128 >> {d}) \"\\n\"; Stop; %}}", //
            //
            .{ shift, shift });
        defer a.free(program);
        check(name, &.{ "-n", "-solo", "-c", program }) catch {
            failures += 1;
        };
    }
    try std.testing.expectEqual(@as(usize, 0), failures);

    // These explicit observations pin the selected C compiler/libc and CPU.
    // Overflow and invalid shifts do not have portable C-language guarantees.
    for (numeric_cases, numeric_outputs) |case, output| {
        const name = try std.fmt.allocPrint(a, "numeric-{s}", .{case.name});
        defer a.free(name);
        try require_outcome(name, if (std.mem.eql(u8, //
            case.name, "modulus-overflow")) .{ .signal = .FPE } else .{ .exited = 0 }, //
            //
            output, null);
    }
    for ([_]i32{ -1, 0, 1, 30, 31, 32, 33, 63, 127 }) |count| {
        const name = try std.fmt.allocPrint(a, "numeric-shift-{d}", .{count});
        defer a.free(name);
        const shift: u5 = @truncate(@as(u32, @bitCast(count)));
        const expected = try std.fmt.allocPrint(a, "{d}|{d}\n", //
            .{ @as(i32, 1) << shift, @as(i32, -128) >> shift });
        defer a.free(expected);
        try require_outcome(name, .{ .exited = 0 }, expected, null);
    }
}

const numeric_state_cases = [_]struct { name: []const u8, program: []const u8 }{
    .{ .name = "globals", .program = "global counter; counter=2; function bump(n) { " ++
        "counter=counter+n; return counter; } print bump(3) " ++
        "\"|\" bump(4) \"|\" counter \"\\n\";" },
    .{ .name = "parameters", .program = "value=5; function modify(parameter) { " ++
        "parameter=parameter+7; return parameter; } print " ++
        "modify(value) \"|\" value \"|\" modify(10) \"\\n\";" },
    .{ .name = "early-return", .program = "function find(n) { total=0; while(n>0) { n--; " ++
        "if(n==3) { return total; } total++; } return -1; } " ++
        "print find(8) \"|\" find(2) \"\\n\";" },
    .{ .name = "array-types", .program = "x[\"one\"]=1; x[\"two\"]=\"2.5\"; x[3]=7; print " ++
        "sum(x) \"|\" size(x) \"|\" x[\"two\"] \"\\n\";" },
    .{
        .name = "array-fraction-keys", //
        .program = "x[1]=2; x[atoi(\"1.5\")]=3; x[-1]=4; print x[1] " ++
            "\"|\" x[atoi(\"1.5\")] \"|\" x[-1] \"|\" size(x) " ++
            "\"\\n\";",
    },
    .{ .name = "array-large-key", .program = "x[atoi(\"2147483648\")]=7; print " ++
        "x[atoi(\"2147483648\")] \"|\" size(x) \"\\n\";" },
    .{ .name = "array-increments", .program = "x[\"count\"]=9; " ++
        "x[\"count\"]++; " ++
        "x[\"count\"]--; " ++
        "x[\"count\"]++; print x[\"count\"] \"\\n\";" },
    .{ .name = "array-large-value", .program = "x[\"big\"]=atoi(\"2147483648\"" ++
        "); print x[\"big\"] " ++
        "\"|\" sum(x[\"big\"]) \"\\n\";" },
    .{
        .name = "array-increment-overflow", //
        .program = "x[\"big\"]=2147483520; i=0; while(i<256) { " ++
            "x[\"big\"]++; i++; } print x[\"big\"] \"\\n\";",
    },
    .{
        .name = "array-decrement-underflow", //
        .program = "x[\"big\"]=-2147483647-1; x[\"big\"]--; print x[\"big\"] \"\\n\";",
    },
    .{ .name = "string-search", .program = "print strstr(\"abcabc\",\"bc\") \"|\" " ++
        "strstr(\"abc\",\"x\") \"|\" strrstr(\"abc\",\"x\") " ++
        "\"|\" strcmp(\"abc\",\"abc\") \"\\n\";" },
    .{ .name = "string-utf8", .program = "print strlen(\"café\") \"|\" " ++
        "gsub(\"é\",\"E\",\"café " ++
        "café\") \"\\n\";" },
    .{ .name = "string-format", .program = "print \"%08d|%.3f|%s\\n\" 17 atoi(\"1.23456\") " ++
        "\"ab\";" },
    .{ .name = "regex-anchor", .program = "s=\"aaab42\"; print " ++
        "match(s,\"/^a+b[0-9]+$\") " ++
        "\"|\" " ++
        "match(s,\"/^b\") \"\\n\";" },
    .{ .name = "regex-empty", .program = "s=\"\"; print match(s,\"/^$\") \"|\" " ++
        "match(s,\"/a+\") \"\\n\";" },
    .{ .name = "regex-repeat", .program = "s=\"abcabc\"; print match(s,\"/(abc){2}\") \"|\" " ++
        "match(s,\"/[[:digit:]]\") \"\\n\";" },
    .{ .name = "regex-cache", .program = "s=\"abc123\"; total=0; i=0; while(i<20) { " ++
        "total=total+match(s,\"/[0-9]+\"); i++; } print total " ++
        "\"|\" match(s,\"/^abc\") \"\\n\";" },
    .{ .name = "regex-invalid", .program = "s=\"abc\"; print match(s,\"/[\") \"\\n\";" },
    .{ .name = "regex-type-error", .program = "s=3; print match(s,\"abc\") \"\\n\";" },
};

const numeric_state_outputs = [_][]const u8{
    "5|9|9\n",
    "12|5|17\n",
    "4|-1\n",
    "0|3|2\n",
    "2|3|4|3\n",
    "7|1\n",
    "10\n",
    "-2147483648|-2147483648\n",
    "-2147483520\n",
    "2147483648.00\n",
    "2|0|0|0\n",
    "5|cafE cafE\n",
    "      17|1.235|ab\n",
    "1|0\n",
    "1|0\n",
    "1|0\n",
    "20|1\n",
    "Missing ']'\n0\n",
    "",
};

test "numeric-extension interpreter state and string regex operations" {
    var failures: usize = 0;
    for (numeric_state_cases) |case| {
        const name = try std.fmt.allocPrint(a, "numeric-{s}", .{case.name});
        defer a.free(name);
        const program = try std.fmt.allocPrint(a, "%{{ {s} Stop; %}}", .{case.program});
        defer a.free(program);
        check(name, &.{ "-n", "-solo", "-c", program }) catch {
            failures += 1;
        };
    }
    try std.testing.expectEqual(@as(usize, 0), failures);

    for (numeric_state_cases, numeric_state_outputs) |case, output| {
        const name = try std.fmt.allocPrint(a, "numeric-{s}", .{case.name});
        defer a.free(name);
        const assertion = std.mem.eql(u8, case.name, "regex-type-error");
        try require_outcome(name, if (assertion) .{ .signal = .ABRT } else .{ .exited = 0 }, //
            output, if (assertion) "Assertion failed: tmp.rtyp == STR" else null);
    }
}

test "numeric-extension deterministic integer operations preserve exact values" {
    // Exercise many independent parser and evaluator paths in one invocation.
    // All operands stay within defined signed arithmetic and shift ranges.
    for (0..4) |batch| {
        var program: std.Io.Writer.Allocating = .init(a);
        defer program.deinit();
        var expected: std.Io.Writer.Allocating = .init(a);
        defer expected.deinit();
        try program.writer.writeAll("%{ ");
        for (0..24) |item| {
            const index = batch * 24 + item;
            const signed: i32 = @intCast((index * 73 + 19) % 201);
            const left = signed - 100;
            const right: i32 = @intCast((index * 17 + 3) % 13 + 1);
            const nonnegative: i32 = @intCast((index * 37 + 1) % 128);
            const shift: u5 = @intCast(index % 7);
            switch (index % 6) {
                0 => {
                    try program.writer.print("print ({d} + {d}) \"\\n\"; ", .{ left, right });
                    try expected.writer.print("{d}\n", .{left + right});
                },
                1 => {
                    try program.writer.print("print ({d} - {d}) \"\\n\"; ", .{ left, right });
                    try expected.writer.print("{d}\n", .{left - right});
                },
                2 => {
                    try program.writer.print("print ({d} * {d}) \"\\n\"; ", .{ left, right });
                    try expected.writer.print("{d}\n", .{left * right});
                },
                3 => {
                    try program.writer.print("print ({d} % {d}) \"\\n\"; ", .{ left, right });
                    try expected.writer.print("{d}\n", .{@rem(left, right)});
                },
                4 => {
                    try program.writer.print("print ({d} << {d}) \"\\n\"; ", //
                        .{ nonnegative, shift });
                    try expected.writer.print("{d}\n", .{nonnegative << shift});
                },
                else => {
                    try program.writer.print("print ({d} >> {d}) \"\\n\"; ", //
                        .{ nonnegative, shift });
                    try expected.writer.print("{d}\n", .{nonnegative >> shift});
                },
            }
        }
        try program.writer.writeAll("Stop; %}");
        const name = try std.fmt.allocPrint(a, "numeric-integer-batch-{d}", .{batch});
        defer a.free(name);
        try check(name, &.{ "-n", "-solo", "-c", program.written() });
        try require_outcome(name, .{ .exited = 0 }, expected.written(), null);
    }
}

const mode_cases = [_]struct {
    name: []const u8,
    args: []const []const u8,
    term: std.process.Child.Term,
    stdout: ?[]const u8 = null,
    stderr: ?[]const u8 = null,
    fragments: []const []const u8 = &.{},
}{
    .{
        .name = "mode-pattern",
        .args = &.{ "-n", "-pe", "alpha", "docs/evidence/cli-mode-source.c" }, //
        .term = .{ .exited = 0 },
        .fragments = &.{ "2 patterns matched", "2 of 2 patterns printed" },
    },
    .{
        .name = "mode-insensitive",
        .args = &.{ "-n", "-i", "-pe", "alpha", "docs/evidence/cli-mode-source.c" }, //
        .term = .{ .exited = 0 },
        .fragments = &.{ "4 patterns matched", "4 of 4 patterns printed" },
    },
    .{
        .name = "mode-grep-hit",
        .args = &.{ "-n", "-tgrep", "-pe", "alpha", "docs/evidence/cli-mode-source.c" }, //
        .term = .{ .exited = 0 },
        .fragments = &.{ "2 patterns matched", "2 of 2 patterns printed" },
    },
    .{
        .name = "mode-grep-miss",
        .args = &.{ "-n", "-tgrep", "-pe", "missing", "docs/evidence/cli-mode-source.c" }, //
        .term = .{ .exited = 1 },
        .stdout = "0 patterns matched\n",
    },
    .{
        .name = "mode-grep-insensitive",
        .args = &.{ "-n", "-tgrep", "-i", "-pe", "alpha", "docs/evidence/cli-mode-source.c" }, //
        .term = .{ .exited = 0 },
        .fragments = &.{ "4 patterns matched", "4 of 4 patterns printed" },
    },
    .{
        .name = "mode-quiet",
        .args = &.{ "-n", "-quiet", "-pe", "alpha", "docs/evidence/cli-mode-source.c" }, //
        .term = .{ .exited = 0 },
        .fragments = &.{"2 of 2 patterns printed"},
    },
    .{
        .name = "mode-terse",
        .args = &.{ "-n", "-terse", "-pe", "alpha", "docs/evidence/cli-mode-source.c" }, //
        .term = .{ .exited = 0 },
        .fragments = &.{ "2 of 2 patterns printed", "int ALPHA = 2;" },
    },
    .{
        .name = "mode-unnumbered",
        .args = &.{ "-n", "-u", "-pe", "alpha", "docs/evidence/cli-mode-source.c" }, //
        .term = .{ .exited = 0 },
        .fragments = &.{ "2 patterns matched", "int alpha = 1;" },
    },
    .{
        .name = "mode-scrub",
        .args = &.{ "-n", "-scrub", "-pe", "alpha", "docs/evidence/cli-mode-source.c" }, //
        .term = .{ .exited = 0 },
        .fragments = &.{ "2 patterns matched", "cobra00001 <Med>", "cobra00002 <Med>" },
    },
    .{
        .name = "mode-var",
        .args = &.{
            "-n", "-var",                        "TARGET=alpha", //
            "-f", "docs/evidence/cli-var.cobra", "docs/evidence/cli-mode-source.c",
        }, //
        .term = .{ .exited = 0 },
        .fragments = &.{ "alpha = 1", "return alpha + ALPHA" },
    },
    .{
        .name = "mode-var-override-hit",
        .args = &.{
            "-n", "-var", "TARGET=missing", //
            "-var",                            "TARGET=alpha", "-f", "docs/evidence/cli-var.cobra", //
            "docs/evidence/cli-mode-source.c",
        }, //
        .term = .{ .exited = 0 },
        .fragments = &.{ "alpha = 1", "return alpha + ALPHA" },
    },
    .{
        .name = "mode-var-override-miss",
        .args = &.{
            "-n", "-var", "TARGET=alpha", //
            "-var",                            "TARGET=missing", "-f", "docs/evidence/cli-var.cobra", //
            "docs/evidence/cli-mode-source.c",
        }, //
        .term = .{ .exited = 0 },
        .stdout = "",
    },
    .{
        .name = "mode-var-empty",
        .args = &.{
            "-n", "-var",                        "TARGET=", //
            "-f", "docs/evidence/cli-var.cobra", "docs/evidence/cli-mode-source.c",
        }, //
        .term = .{ .exited = 0 },
        .stdout = "",
        .stderr = "invalid query - mark '' - ''",
    },
    .{
        .name = "mode-var-malformed",
        .args = &.{
            "-n", "-var",                        "TARGET", //
            "-f", "docs/evidence/cli-var.cobra", "docs/evidence/cli-mode-source.c",
        }, //
        .term = .{ .exited = 1 },
        .stdout = "",
        .stderr = "unrecognized option -'TARGET'",
    },
};

test "mode-extension option combinations preserve parser substitution and grep status" {
    const source = "int alpha = 1;\nint ALPHA = 2;\nint beta = 3;\nint " ++
        "main(void) { return alpha + ALPHA; }\n";
    const rule = "requires 5.0\n\ndef ShowToken()\n  m TARGET;\n  p;\nend\n\nShowToken()\n";
    const source_path = "docs/evidence/cli-mode-source.c";
    const rule_path = "docs/evidence/cli-var.cobra";
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = source_path, .data = source });
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = rule_path, .data = rule });
    var failures: usize = 0;
    for (mode_cases) |case| {
        check(case.name, case.args) catch |err| {
            std.debug.print("case {s}: {s}\n", .{ case.name, @errorName(err) });
            failures += 1;
            continue;
        };
        try require_outcome(case.name, case.term, case.stdout, case.stderr);
        if (case.fragments.len != 0) try require_observation(case.name, case.fragments, &.{});
    }
    try std.testing.expectEqual(@as(usize, 0), failures);
}

test "mode-extension streaming input preserves exact limits" {
    var stream_source: std.Io.Writer.Allocating = .init(a);
    defer stream_source.deinit();
    for (0..128) |index|
        try stream_source.writer.print("int alpha_{d} = {d};\n", .{ index, index });
    const stream_path = "docs/evidence/cli-stream-source.c";
    try std.Io.Dir.cwd().writeFile(io, .{
        .sub_path = stream_path, //
        .data = stream_source.written(),
    });
    var environment = try std.testing.environ.createMap(a);
    defer environment.deinit();
    try environment.put("ZIBRA_TEST_STDIN", stream_path);
    try check_environment(paths.reference, paths.candidate, //
        "mode-stream-command", &.{
            "-n",          "-stream", //
            "1024",        "-stream_margin",
            "1",           "-c",
            "m /alpha; p",
        }, //
        &environment);
    try require_outcome("mode-stream-command", .{ .exited = 0 }, null, "reading stdin");
    try require_observation("mode-stream-command", //
        &.{
            "cobra: stream limit: 1024 lines", "cobra: stream margin: 1 lines", //
            "alpha_0",                         "alpha_54",
        }, //
        &.{"reading stdin"});
    try check_environment(paths.reference, paths.candidate, //
        "mode-stream-pattern", &.{
            "-n",     "-stream", //
            "1024",   "-stream_margin",
            "1",      "-pe",
            "/alpha",
        }, //
        &environment);
    try require_outcome("mode-stream-pattern", .{ .exited = 0 }, null, "reading stdin");
    try require_observation("mode-stream-pattern", //
        &.{
            "cobra: stream limit: 1024 lines", "cobra: stream margin: 1 lines", //
            "alpha_0",                         "128 patterns matched",
        }, //
        &.{"reading stdin"});
    const stream_after = try std.Io.Dir.cwd().readFileAlloc(io, stream_path, a, .limited(4096));
    defer a.free(stream_after);
    try std.testing.expectEqualStrings(stream_source.written(), stream_after);
}

test "mode-extension cross-block and cross-global preserve exact observations" {
    const left_path = "docs/evidence/cli-cross-left.c";
    const right_path = "docs/evidence/cli-cross-right.c";
    const left_source = "int alpha\n";
    const right_source = "beta;\n";
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = left_path, .data = left_source });
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = right_path, .data = right_source });
    try check("mode-cross-blocked", &.{ "-n", "-eof", "-pe", "alpha beta", left_path, right_path });
    try require_outcome("mode-cross-blocked", .{ .exited = 0 }, "0 patterns matched\n", null);
    const crossing = "1 pattern " ++
        "matched\ndocs/evidence/cli-cross-left.c:1..docs/evidence/cli-c" ++
        "ross-right.c:1\n     1  int alpha\n1 of 1 patterns " ++
        "printed\n";
    try check("mode-cross-global", &.{
        "-n", //
        "-eof",     "-global", "-pe", "alpha beta", left_path, //
        right_path,
    });
    try require_outcome("mode-cross-global", .{ .exited = 0 }, crossing, null);
    try check("mode-cross-eof-token", &.{
        "-n", //
        "-global",  "-pe", "alpha EOF beta", left_path, //
        right_path,
    });
    try require_outcome("mode-cross-eof-token", .{ .exited = 0 }, crossing, null);
    const left_after = try std.Io.Dir.cwd().readFileAlloc(io, left_path, a, .limited(4096));
    defer a.free(left_after);
    const right_after = try std.Io.Dir.cwd().readFileAlloc(io, right_path, a, .limited(4096));
    defer a.free(right_after);
    try std.testing.expectEqualStrings(left_source, left_after);
    try std.testing.expectEqualStrings(right_source, right_after);
}

test "mode-extension seed files preserve exact import and absence behavior" {
    const source_path = "docs/evidence/cli-mode-source.c";
    const seed_path = "docs/evidence/cli-seed.json";
    const seed = "[\n  { \"type\": \"Seed\",\n    \"file\": " ++
        "\"docs/evidence/cli-mode-source.c\",\n    \"line\": 1,\n  " ++
        "  \"cobra\": \"1 1 1\" }\n]\n";
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = seed_path, .data = seed });
    try check("mode-seed-absent", &.{ "-n", "-c", "ps list Seed", source_path });
    try require_outcome("mode-seed-absent", .{ .exited = 0 }, "", null);
    try check("mode-seed-valid", &.{ "-n", "-seed", seed_path, "-c", "ps list Seed", source_path });
    try require_outcome("mode-seed-valid", .{ .exited = 0 }, "Seed, 1 patterns\n", null);
    try check("mode-seed-missing", &.{
        "-n", //
        "-seed",     "docs/evidence/cli-seed-missing.json", //
        "-c",        "ps list Seed",
        source_path,
    });
    try require_outcome("mode-seed-missing", .{ .exited = 0 }, //
        "", "cannot find file 'docs/evidence/cli-seed-missing.json'");
    const seed_after = try std.Io.Dir.cwd().readFileAlloc(io, seed_path, a, .limited(4096));
    defer a.free(seed_after);
    try std.testing.expectEqualStrings(seed, seed_after);
    const include_dir = "docs/evidence/cli-includes";
    const header_path = include_dir ++ "/selected.h";
    const preproc_path = "docs/evidence/cli-preproc.c";
    const header = "#if FEATURE\n#define SELECTED " ++
        "enabled\n#else\n#define SELECTED disabled\n#endif\n";
    const preproc_source = "#include \"selected.h\"\nint SELECTED(void) { return 7; }\n";
    try std.Io.Dir.cwd().createDirPath(io, include_dir);
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = header_path, .data = header });
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = preproc_path, .data = preproc_source });
    try check("mode-preproc-defined", &.{
        "-cpp=clang", //
        "-Idocs/evidence/cli-includes", "-DFEATURE=1", //
        "-c",                           "m enabled; p",
        preproc_path,
    });
    try require_outcome("mode-preproc-defined", .{ .exited = 0 }, //
        null, "setting preprocessor to 'clang'");
    try require_observation("mode-preproc-defined", //
        &.{ "enabled ( void )", "return 7" }, &.{"setting preprocessor to 'clang'"});
    try check("mode-preproc-undefined", &.{
        "-cpp=clang", //
        "-Idocs/evidence/cli-includes", "-DFEATURE=1", //
        "-UFEATURE",                    "-c",
        "m disabled; p",                preproc_path,
    });
    try require_outcome("mode-preproc-undefined", .{ .exited = 0 }, //
        null, "setting preprocessor to 'clang'");
    try require_observation("mode-preproc-undefined", //
        &.{ "disabled ( void )", "return 7" }, &.{"setting preprocessor to 'clang'"});
    try check("mode-preproc-undefined-miss", //
        &.{
            "-cpp=clang", "-Idocs/evidence/cli-includes", //
            "-DFEATURE=1", "-UFEATURE", "-c", "m enabled; p", //
            preproc_path,
        });
    try require_outcome("mode-preproc-undefined-miss", //
        .{ .exited = 0 }, "", "setting preprocessor to 'clang'");
    const header_after = try std.Io.Dir.cwd().readFileAlloc(io, header_path, a, .limited(4096));
    defer a.free(header_after);
    const preproc_after = try std.Io.Dir.cwd().readFileAlloc(io, preproc_path, a, .limited(4096));
    defer a.free(preproc_after);
    try std.testing.expectEqualStrings(header, header_after);
    try std.testing.expectEqualStrings(preproc_source, preproc_after);
}

test "mode-extension recursive matching and sources remain unchanged" {
    const source_path = "docs/evidence/cli-mode-source.c";
    const rule_path = "docs/evidence/cli-var.cobra";
    const source = "int alpha = 1;\nint ALPHA = 2;\nint beta = 3;\nint " ++
        "main(void) { return alpha + ALPHA; }\n";
    const rule = "requires 5.0\n\ndef ShowToken()\n  m TARGET;\n  p;\nend\n\nShowToken()\n";
    const recursive_path = "docs/evidence/cli-recursive-fixture.c";
    const recursive_source = "int recurse_fixture(void) { return 7; }\n";
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = recursive_path, .data = recursive_source });
    const wide_args_29 = &.{ "-n", "-recursive", "cli-recursive-fixture.c", "-pe", "return" };
    try check("mode-recursive", wide_args_29);
    try require_outcome("mode-recursive", .{ .exited = 0 }, //
        "1 pattern " ++
            "matched\n./docs/evidence/cli-recursive-fixture.c:1..1\n   " ++
            "  1  int recurse_fixture(void) { return 7; }\n1 of 1 " ++
            "patterns printed\n", //
        null);
    const recursive_after = try std.Io.Dir.cwd().readFileAlloc(io, //
        recursive_path, a, .limited(4096));
    defer a.free(recursive_after);
    try std.testing.expectEqualStrings(recursive_source, recursive_after);
    try require_unchanged(source_path, source);
    try require_unchanged(rule_path, rule);
}

fn require_unchanged(path: []const u8, expected: []const u8) !void {
    const actual = try std.Io.Dir.cwd().readFileAlloc(io, path, a, .limited(4096));
    defer a.free(actual);
    assert(path.len > 0);
    try std.testing.expectEqualStrings(expected, actual);
}

// Zibra extensions: behavior the pinned Cobra lacks, enabled only by a rule-script
// command (tools/extend.zig). Without the command, every differential test above
// is the oracle; these tests state the extension's own expected outcomes.

const extension_tokens =
    \\%{
    \\    if (.fnm != "") { print .lnr ":" .typ "=" .txt " "; }
    \\%}
    \\
;

fn run_extension(binary: []const u8, args: []const []const u8) !std.process.RunResult {
    assert(binary.len <= 64 * 1024 * 1024);
    assert(binary.len > 0);
    const argv = try a.alloc([]const u8, args.len + 3);
    defer a.free(argv);
    argv[0] = paths.launcher;
    argv[1] = binary;
    argv[2] = if (std.mem.eql(u8, binary, paths.reference))
        "cobra"
    else
        std.fs.path.basename(binary);
    @memcpy(argv[3..], args);
    return std.process.run(a, io, .{
        .argv = argv,
        .stdout_limit = .limited(16 * 1024 * 1024),
        .stderr_limit = .limited(1024 * 1024),
        .timeout = .{ .duration = .{ .raw = .fromSeconds(20), .clock = .awake } },
    });
}

fn write_evidence_file(name: []const u8, data: []const u8) !void {
    assert(name.len <= 64 * 1024 * 1024);
    assert(data.len <= 64 * 1024 * 1024);
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = name, .data = data });
}

test "zibra-extension ticks on and off leave input without lone ticks unchanged" {
    const queries = "pe hit: @ident ( .* ) {\nps json hit\n" ++ extension_tokens;
    try write_evidence_file("docs/evidence/extension-plain.cobra", queries);
    try write_evidence_file("docs/evidence/extension-on.cobra", "ticks on\n" ++ queries);
    try write_evidence_file("docs/evidence/extension-off.cobra", "ticks off\n" ++ queries);
    try write_evidence_file("docs/evidence/extension-chars.c",
        \\int f(char c) { return c == '\'' || c == '\\' || c == 'x' || c == '"'; }
        \\
    );
    for ([_][]const u8{ input, "docs/evidence/extension-chars.c" }) |source| {
        const original = try run_extension(paths.reference, //
            &.{ "-n", "-f", "docs/evidence/extension-plain.cobra", source });
        defer a.free(original.stdout);
        defer a.free(original.stderr);
        try std.testing.expect(original.stdout.len > 0);
        for ([_][]const u8{
            "docs/evidence/extension-on.cobra", //
            "docs/evidence/extension-off.cobra",
        }) |script| {
            const candidate = try run_extension(paths.candidate, &.{ "-n", "-f", script, source });
            defer a.free(candidate.stdout);
            defer a.free(candidate.stderr);
            try std.testing.expect(std.meta.eql(original.term, candidate.term));
            try std.testing.expectEqualStrings(original.stdout, candidate.stdout);
            try std.testing.expectEqualStrings(original.stderr, candidate.stderr);
        }
    }
}

test "zibra-extension ticks on reads Rust lifetimes and Ada attributes as tick tokens" {
    try write_evidence_file("docs/evidence/extension-ticks.cobra", "ticks on\n" ++ extension_tokens);
    try write_evidence_file("docs/evidence/extension-lifetimes.rs",
        \\fn f<'a>(x: &'a str) -> char { 'outer: loop { break 'outer; } 'x' }
        \\
    );
    try write_evidence_file("docs/evidence/extension-attributes.adb",
        \\X := A'Length + Character'Pos ('''); -- 'comment
        \\
    );
    const rust = try run_extension(paths.candidate, //
        &.{ "-n", "-f", "docs/evidence/extension-ticks.cobra", "docs/evidence/extension-lifetimes.rs" });
    defer a.free(rust.stdout);
    defer a.free(rust.stderr);
    try std.testing.expectEqualStrings("", rust.stderr);
    try std.testing.expectEqualStrings("1:ident=fn 1:ident=f 1:oper=< 1:oper=' 1:ident=a " ++
        "1:oper=> " ++
        "1:=( 1:ident=x 1:oper=: 1:oper=& 1:oper=' 1:ident=a 1:ident=str 1:=) 1:oper=-> " ++
        "1:type=char 1:={ 1:oper=' 1:ident=outer 1:oper=: 1:ident=loop 1:={ 1:key=break " ++
        "1:oper=' 1:ident=outer 1:=; 1:=} 1:chr='x' 1:=} 2:cpp=EOF ", rust.stdout);
    const ada = try run_extension(paths.candidate, //
        &.{
            "-n",                                     "-Ada", "-f", "docs/evidence/extension-ticks.cobra", //
            "docs/evidence/extension-attributes.adb",
        });
    defer a.free(ada.stdout);
    defer a.free(ada.stderr);
    try std.testing.expectEqualStrings("", ada.stderr);
    try std.testing.expectEqualStrings("1:ident=X 1:oper=: 1:oper== 1:ident=A 1:oper=' " ++
        "1:ident=Length 1:oper=+ 1:ident=Character 1:oper=' 1:ident=Pos 1:=( 1:chr=''' 1:=) " ++
        "1:=; 2:cpp=EOF ", ada.stdout);
    // The pinned Cobra has no such command and reads the lifetime as a literal.
    const original = try run_extension(paths.reference, //
        &.{ "-n", "-f", "docs/evidence/extension-ticks.cobra", "docs/evidence/extension-lifetimes.rs" });
    defer a.free(original.stdout);
    defer a.free(original.stderr);
    const hint = "no such command: 'ticks'";
    try std.testing.expect(std.mem.find(u8, original.stdout, hint) != null);
    try std.testing.expect(std.mem.find(u8, original.stdout, "1:chr='a>(x: &' ") != null);
}

test "zibra-extension ticks reports missing and unrecognized flags" {
    const cases = [_]struct { script: []const u8, stdout: []const u8 }{
        .{ .script = "ticks\n", .stdout = "missing flag '' (expecting on or off)\n" },
        .{ .script = "ticks maybe\n", .stdout = "unrecognized flag 'maybe' " ++
            "(expecting on or off)\n" },
        .{
            .script = "quiet off\nticks on\nticks on\nticks off\n", //
            .stdout = "ticks: on\nticks: off\n",
        },
    };
    for (cases) |case| {
        try write_evidence_file("docs/evidence/extension-flags.cobra", case.script);
        const result = try run_extension(paths.candidate, //
            &.{ "-n", "-f", "docs/evidence/extension-flags.cobra", "docs/evidence/extension-chars.c" });
        defer a.free(result.stdout);
        defer a.free(result.stderr);
        try std.testing.expectEqual(std.process.Child.Term{ .exited = 0 }, result.term);
        try std.testing.expectEqualStrings(case.stdout, result.stdout);
        try std.testing.expectEqualStrings("", result.stderr);
    }
}
