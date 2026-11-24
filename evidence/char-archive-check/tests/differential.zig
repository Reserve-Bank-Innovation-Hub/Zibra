const std = @import("std");
const paths = @import("paths");
const io = std.testing.io;
const a = std.testing.allocator;

const input = "upstream/src/cobra_sym.c";

fn check(name: []const u8, args: []const []const u8) !void {
    return checkWith(paths.reference, paths.candidate, name, args);
}

fn checkWith(reference: []const u8, translated: []const u8, name: []const u8, args: []const []const u8) !void {
    return checkEnvironment(reference, translated, name, args, null);
}

fn checkEnvironment(reference: []const u8, translated: []const u8, name: []const u8, args: []const []const u8, environment: ?*const std.process.Environ.Map) !void {
    const argv = try a.alloc([]const u8, args.len + 3);
    defer a.free(argv);
    @memcpy(argv[3..], args);
    argv[0] = paths.launcher;
    argv[1] = reference;
    argv[2] = if (std.mem.eql(u8, reference, paths.reference)) "cobra" else std.fs.path.basename(reference);
    const original = try std.process.run(a, io, .{
        .argv = argv,
        .environ_map = environment,
        .stdout_limit = .limited(16 * 1024 * 1024),
        .stderr_limit = .limited(1024 * 1024),
        .timeout = .{ .duration = .{
            .raw = .fromSeconds(20),
            .clock = .awake,
        } },
    });
    defer a.free(original.stdout);
    defer a.free(original.stderr);
    argv[1] = translated;
    const candidate = try std.process.run(a, io, .{
        .argv = argv,
        .environ_map = environment,
        .stdout_limit = .limited(16 * 1024 * 1024),
        .stderr_limit = .limited(1024 * 1024),
        .timeout = .{ .duration = .{
            .raw = .fromSeconds(20),
            .clock = .awake,
        } },
    });
    defer a.free(candidate.stdout);
    defer a.free(candidate.stderr);
    // The exec launcher supplies identical argv[0], which Cobra uses for
    // dispatch and memory accounting. Compare every output byte unchanged.
    const left = original.stdout;
    const right = candidate.stdout;
    const le = original.stderr;
    const re = candidate.stderr;
    const same = std.meta.eql(original.term, candidate.term) and
        std.mem.eql(u8, left, right) and std.mem.eql(u8, le, re);
    if (!same) {
        std.debug.print("DIFFERENCE {s}: original={f}, translated={f}\n", .{ name, original.term, candidate.term });
    }
    {
        const status = try std.fmt.allocPrint(a, "original={f}\ntranslated={f}\nmatch={}\n", .{
            original.term, candidate.term, same,
        });
        defer a.free(status);
        const items = [_]struct { suffix: []const u8, bytes: []const u8 }{
            .{ .suffix = "original.stdout", .bytes = left }, .{ .suffix = "candidate.stdout", .bytes = right },
            .{ .suffix = "original.stderr", .bytes = le },   .{ .suffix = "candidate.stderr", .bytes = re },
            .{ .suffix = "status", .bytes = status },
        };
        for (items) |item| {
            const path = try std.fmt.allocPrint(a, "evidence/diff-{s}.{s}", .{ name, item.suffix });
            defer a.free(path);
            try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = path, .data = item.bytes });
        }
    }
    try std.testing.expect(same);
    // A missing bundled configuration must never pass as shared failure.
    try std.testing.expect(std.mem.indexOf(u8, le, "taint_configs: no file") == null);
    try std.testing.expect(std.mem.indexOf(u8, re, "taint_configs: no file") == null);
    if (std.mem.eql(u8, name, "factorial")) try std.testing.expect(std.mem.indexOf(u8, right, "10! = 3628800") != null);
    if (std.mem.eql(u8, name, "powers")) try std.testing.expectEqualStrings("4\n", right);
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
            try std.testing.expectEqual(std.process.Child.Term{ .exited = 1 }, observations[1].term);
            for (observations, [_][]const u8{ paths.reference, paths.candidate }) |result, exe| {
                const expected = try std.fmt.allocPrint(a, "{s}: error: cannot use Ncore>1 with streaming input\n", .{exe});
                defer a.free(expected);
                try std.testing.expectEqualStrings(expected, result.stderr);
            }
        } else {
            try std.testing.expectEqual(std.process.Child.Term{ .exited = 0 }, observations[1].term);
            try std.testing.expectEqualStrings(observations[0].stderr, observations[1].stderr);
            try std.testing.expect(std.mem.indexOf(u8, observations[1].stdout, "\"line\"\t:\t112") != null);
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
        .{ .name = "two-files", .args = &.{ "-n", "-c", "m return; p", input, "upstream/src/cobra_stub.c" } },
        .{ .name = "two-workers", .args = &.{ "-n", "-N2", "-c", "m return; p", input, "upstream/src/cobra_stub.c" } },
        .{ .name = "inline-count", .args = &.{ "-n", "-c", "%{ if (@ident) { n++; } %}; %{ print n \"\\n\"; Stop; %}", input } },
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
        const path = try std.fmt.allocPrint(a, "upstream/rules/version5/{s}.cobra", .{name});
        defer a.free(path);
        try check(name, &.{ "-n", "-f", path, input });
    }
}

test "every background checker preserves exact status stdout and stderr" {
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = "evidence/aux-input.txt", .data =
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
    var failures: usize = 0;
    inline for (.{ "abstract", "binop", "cfg", "deref", "fct_param_counts", "find_stats", "flatten", "float", "ident_check", "ident_length", "ifelseif", "igrep", "lf", "misra2004", "nomacros", "nr_cases", "rule23_rule31", "scope_check", "switch_default", "cwe", "find_taint", "duplicates" }) |name| {
        checkWith(@field(paths, "reference_" ++ name), @field(paths, "candidate_" ++ name), name, &.{ "-n", "evidence/aux-input.txt" }) catch {
            failures += 1;
        };
    }
    try std.testing.expectEqual(@as(usize, 0), failures);
}

test "known upstream null dereference remains a visible strict differential regression" {
    try checkWith(paths.reference_find_stats, paths.candidate_find_stats, "find-stats-cpp-regression", &.{ "-n", input });
}

fn requireObservation(name: []const u8, stdout_parts: []const []const u8, stderr_parts: []const []const u8) !void {
    const status_path = try std.fmt.allocPrint(a, "evidence/diff-{s}.status", .{name});
    defer a.free(status_path);
    const status = try std.Io.Dir.cwd().readFileAlloc(io, status_path, a, .limited(4096));
    defer a.free(status);
    try std.testing.expectEqualStrings("original=exited with code 0\ntranslated=exited with code 0\nmatch=true\n", status);
    for ([_][]const u8{ "stdout", "stderr" }, [_][]const []const u8{ stdout_parts, stderr_parts }) |suffix, parts| {
        const path = try std.fmt.allocPrint(a, "evidence/diff-{s}.candidate.{s}", .{ name, suffix });
        defer a.free(path);
        const bytes = try std.Io.Dir.cwd().readFileAlloc(io, path, a, .limited(1024 * 1024));
        defer a.free(bytes);
        for (parts) |part| try std.testing.expect(std.mem.indexOf(u8, bytes, part) != null);
        try std.testing.expect(std.mem.indexOf(u8, bytes, "usage:") == null);
        try std.testing.expect(std.mem.indexOf(u8, bytes, "error:") == null);
    }
}

fn requireOutcome(name: []const u8, term: std.process.Child.Term, stdout: ?[]const u8, stderr_contains: ?[]const u8) !void {
    const status_path = try std.fmt.allocPrint(a, "evidence/diff-{s}.status", .{name});
    defer a.free(status_path);
    const status = try std.Io.Dir.cwd().readFileAlloc(io, status_path, a, .limited(4096));
    defer a.free(status);
    const expected = try std.fmt.allocPrint(a, "original={f}\ntranslated={f}\nmatch=true\n", .{ term, term });
    defer a.free(expected);
    try std.testing.expectEqualStrings(expected, status);
    for ([_][]const u8{ "stdout", "stderr" }) |stream| {
        const path = try std.fmt.allocPrint(a, "evidence/diff-{s}.candidate.{s}", .{ name, stream });
        defer a.free(path);
        const bytes = try std.Io.Dir.cwd().readFileAlloc(io, path, a, .limited(1024 * 1024));
        defer a.free(bytes);
        if (std.mem.eql(u8, stream, "stdout")) {
            if (stdout) |exact| try std.testing.expectEqualStrings(exact, bytes) else try std.testing.expect(bytes.len > 0);
        } else if (stderr_contains) |part| {
            try std.testing.expect(std.mem.indexOf(u8, bytes, part) != null);
        } else try std.testing.expectEqualStrings("", bytes);
    }
}

test "auxiliary checkers execute positive graph identifier function and taint analyses" {
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = "evidence/aux-positive.c", .data =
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
    try checkWith(paths.reference_cfg, paths.candidate_cfg, "cfg-positive", &.{ "-n", "-f", "compute", "evidence/aux-positive.c" });
    // Cobra's required -f option also sets quiet mode, suppressing the DOT
    // text. The exact nonzero graph counts prove this computes the graph.
    try requireObservation("cfg-positive", &.{}, &.{"edges 12, nodes 13, cyclomatic complexity 1\n"});
    try checkWith(paths.reference_igrep, paths.candidate_igrep, "igrep-positive", &.{ "-n", "-e", "result", "-f", "compute", "evidence/aux-positive.c" });
    try requireObservation("igrep-positive", &.{ "aux-positive.c:3: int result = 0 ;", "return result ;" }, &.{});
    try checkWith(paths.reference_lf, paths.candidate_lf, "lf-positive", &.{ "-n", "-f", "compute", "evidence/aux-positive.c" });
    try requireObservation("lf-positive", &.{ "int compute ( int value ) {", "return result ;" }, &.{});
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = "evidence/taint-positive.c", .data =
        \\int main(int argc, char **argv) {
        \\    char buffer[8];
        \\    gets(buffer);
        \\    strcpy(buffer, argv[1]);
        \\    fopen(argv[1], "r");
        \\    return argc;
        \\}
        \\
    });
    try checkWith(paths.reference_find_taint, paths.candidate_find_taint, "taint-positive", &.{ "-n", "evidence/taint-positive.c" });
    try requireObservation("taint-positive", &.{ "contents of 'argv' in fopen() possibly tainted", "in call to 'strcpy' marked arguments:", "'buffer' in gets(buffer)" }, &.{ "warning: unbounded call to gets()", "4 total warnings" });
    try check("gsub-positive", &.{ "-n", "-c", "%{ s = gsub(\"p\", \"x\", \"appelbaum\"); print s \"\\n\"; Stop; %}", input });
    try requireObservation("gsub-positive", &.{"axxelbaum\n"}, &.{});
}

test "standalone conversion and sorting utilities preserve observations" {
    try checkWith(paths.reference_json_convert, paths.candidate_json_convert, "json-convert-usage", &.{"-?"});
    try checkWith(paths.reference_stmnt_per_line, paths.candidate_stmnt_per_line, "statements", &.{input});
    try checkWith(paths.reference_qsort, paths.candidate_qsort, "qsort", &.{});
    // rand intentionally uses wall-clock time. Its invalid-argument path is
    // deterministic; seeded sequence parity needs a separate controlled-clock test.
    try checkWith(paths.reference_rand, paths.candidate_rand, "rand-usage", &.{});
}

test "JSON conversion executes JUnit SARIF alternate grouping and malformed input paths" {
    const valid =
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
    const minimal =
        \\{
        \\ "file": "minimal.c",
        \\ "line": 3,
        \\ "type": "unused variable"
        \\}
        \\
    ;
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = "evidence/conversion-valid.json", .data = valid });
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = "evidence/conversion-minimal.json", .data = minimal });
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = "evidence/conversion-malformed.json", .data = "{\n \"type\": \"truncated\",\n \"line\": nope\n" });
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = "evidence/conversion-empty.json", .data = "" });
    const cases = [_]struct { name: []const u8, args: []const []const u8 }{
        .{ .name = "convert-junit", .args = &.{ "-junit", "-v", "-f", "evidence/conversion-valid.json" } },
        .{ .name = "convert-sarif", .args = &.{ "-sarif", "-f", "evidence/conversion-valid.json" } },
        .{ .name = "convert-sarif-alternate", .args = &.{ "-sarif", "-a", "-base=/src/", "-f", "evidence/conversion-valid.json" } },
        .{ .name = "convert-minimal", .args = &.{ "-sarif", "-f", "evidence/conversion-minimal.json" } },
        .{ .name = "convert-malformed", .args = &.{ "-f", "evidence/conversion-malformed.json" } },
        .{ .name = "convert-empty", .args = &.{ "-f", "evidence/conversion-empty.json" } },
        .{ .name = "convert-missing", .args = &.{ "-f", "evidence/conversion-missing.json" } },
        .{ .name = "convert-bad-base", .args = &.{"-base=invalid"} },
    };
    var failures: usize = 0;
    for (cases) |case| {
        checkWith(paths.reference_json_convert, paths.candidate_json_convert, case.name, case.args) catch |err| {
            std.debug.print("case {s}: {s}\n", .{ case.name, @errorName(err) });
            failures += 1;
        };
    }
    try std.testing.expectEqual(@as(usize, 0), failures);
    const converted = try std.Io.Dir.cwd().readFileAlloc(io, "evidence/diff-convert-sarif.candidate.stdout", a, .limited(16384));
    defer a.free(converted);
    try std.testing.expect(std.mem.indexOf(u8, converted, "\"startLine\": 12") != null);
    try std.testing.expect(std.mem.indexOf(u8, converted, "\"endLine\": 15") != null);
    try std.testing.expect(std.mem.indexOf(u8, converted, "\"uri\": \"other.c\"") != null);
}

test "statement counter covers empty files line buffers and count limits" {
    const maximum: [255]u8 = @splat(';');
    const oversized: [256]u8 = @splat(';');
    const long_line: [4094]u8 = @splat('x');
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = "evidence/statements-empty.c", .data = "" });
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = "evidence/statements-counts.c", .data = "none\n;\n;;\n;;;\n" ++ maximum ++ "\n" });
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = "evidence/statements-long.c", .data = long_line ++ ";\n;;" });
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = "evidence/statements-overflow.c", .data = oversized ++ "\n" });
    try checkWith(paths.reference_stmnt_per_line, paths.candidate_stmnt_per_line, "statements-empty", &.{"evidence/statements-empty.c"});
    try checkWith(paths.reference_stmnt_per_line, paths.candidate_stmnt_per_line, "statements-counts", &.{ "evidence/statements-counts.c", "evidence/statements-long.c", "evidence/nonexistent.c" });
    try checkWith(paths.reference_stmnt_per_line, paths.candidate_stmnt_per_line, "statements-overflow", &.{"evidence/statements-overflow.c"});
}

test "random generator executes under the same fixed clock" {
    var failures: usize = 0;
    var environment = try std.testing.environ.createMap(a);
    defer environment.deinit();
    for ([_][]const u8{ "0", "1700000000", "2147483647" }) |epoch| {
        try environment.put("ZIBRA_TEST_EPOCH", epoch);
        for ([_][]const u8{ "0", "1", "10", "128" }) |count| {
            for ([_][]const u8{ "1", "97", "2147483647" }) |modulus| {
                const name = try std.fmt.allocPrint(a, "rand-fixed-{s}-{s}-{s}", .{ epoch, count, modulus });
                defer a.free(name);
                checkEnvironment(paths.reference_rand_fixed, paths.candidate_rand_fixed, name, &.{ count, modulus }, &environment) catch |err| {
                    std.debug.print("case {s}: {s}\n", .{ name, @errorName(err) });
                    failures += 1;
                };
            }
        }
    }
    try environment.put("ZIBRA_TEST_STDOUT_FULL", "1");
    checkEnvironment(paths.reference_rand_fixed, paths.candidate_rand_fixed, "rand-output-failure", &.{ "4096", "97" }, &environment) catch {
        failures += 1;
    };
    try std.testing.expectEqual(@as(usize, 0), failures);
}

test "stdin source streaming text command sessions and external preprocessing" {
    const program = "int alpha(void) { return 1; }\nint beta(void) { return 2; }\n";
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = "evidence/stdin-source.c", .data = program });
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = "evidence/stdin-text.txt", .data = "A word and another word.\nA second paragraph.\n" });
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = "evidence/stdin-commands.txt", .data = "m return\np\nhelp\nquit\n" });
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = "evidence/preprocessor.c", .data = "#define RESULT(x) return (x)\nint expanded(void) { RESULT(3); }\n" });
    var environment = try std.testing.environ.createMap(a);
    defer environment.deinit();
    try environment.put("ZIBRA_TEST_STDIN", "evidence/stdin-source.c");
    try checkEnvironment(paths.reference, paths.candidate, "stdin-no-stream", &.{ "-n", "-nostream", "-c", "m return; p" }, &environment);
    try checkEnvironment(paths.reference, paths.candidate, "stdin-stream", &.{ "-n", "-c", "m return; p" }, &environment);
    try environment.put("ZIBRA_TEST_STDIN", "evidence/stdin-text.txt");
    try checkEnvironment(paths.reference, paths.candidate, "stdin-text", &.{ "-text", "-nostream", "-c", "m /word; p" }, &environment);
    try environment.put("ZIBRA_TEST_STDIN", "evidence/stdin-commands.txt");
    try checkEnvironment(paths.reference, paths.candidate, "command-session", &.{ "-n", "evidence/stdin-source.c" }, &environment);
    try check("external-preprocessor", &.{ "-cpp", "-c", "m return; p", "evidence/preprocessor.c" });
    const output = try std.Io.Dir.cwd().readFileAlloc(io, "evidence/diff-external-preprocessor.candidate.stdout", a, .limited(65536));
    defer a.free(output);
    try std.testing.expect(std.mem.indexOf(u8, output, "return ( 3 )") != null);
    const retained = try std.Io.Dir.cwd().readFileAlloc(io, "evidence/stdin-source.c", a, .limited(4096));
    defer a.free(retained);
    try std.testing.expectEqualStrings(program, retained);
}

test "boundary CLI numeric and expression probes" {
    const cases = [_]struct { name: []const u8, args: []const []const u8 }{
        .{ .name = "boundary-missing-command", .args = &.{"-c"} },
        .{ .name = "boundary-missing-program", .args = &.{"-f"} },
        .{ .name = "boundary-missing-files-list", .args = &.{"-F"} },
        .{ .name = "boundary-missing-pattern", .args = &.{"-pe"} },
        .{ .name = "boundary-missing-stream", .args = &.{"-stream"} },
        .{ .name = "boundary-missing-margin", .args = &.{"-stream_margin"} },
        .{ .name = "boundary-invalid-cores", .args = &.{"-Nbad"} },
        .{ .name = "boundary-negative-cores", .args = &.{"-N-1"} },
        .{ .name = "boundary-zero-cores", .args = &.{ "-n", "-N0", "-c", "m int; p", input } },
        .{ .name = "boundary-undefined-variable", .args = &.{ "-n", "-solo", "-c", "%{ print missing \"\\n\"; Stop; %}" } },
        .{ .name = "boundary-negative-modulo", .args = &.{ "-n", "-solo", "-c", "%{ print (-7 % 3) \" \" (7 % -3) \" \" (-7 % -3) \"\\n\"; Stop; %}" } },
        .{ .name = "boundary-integer-shifts", .args = &.{ "-n", "-solo", "-c", "%{ print (-128 >> 3) \" \" (1 << 30) \" \" (-1 & 127) \"\\n\"; Stop; %}" } },
        .{ .name = "boundary-zero-divisor", .args = &.{ "-n", "-solo", "-c", "%{ print (7 / 0) \"\\n\"; Stop; %}" } },
        .{ .name = "boundary-zero-modulus", .args = &.{ "-n", "-solo", "-c", "%{ print (7 % 0) \"\\n\"; Stop; %}" } },
        .{ .name = "boundary-short-circuit", .args = &.{ "-n", "-solo", "-c", "%{ print (0 && (7 / 0)) \" \" (1 || (7 / 0)) \"\\n\"; Stop; %}" } },
        .{ .name = "boundary-round-float", .args = &.{ "-n", "-solo", "-c", "%{ print (16777216 + 1) \" \" (16777216 + 2) \"\\n\"; Stop; %}" } },
    };
    var failures: usize = 0;
    for (cases) |case| {
        check(case.name, case.args) catch |err| {
            std.debug.print("case {s}: {s}\n", .{ case.name, @errorName(err) });
            failures += 1;
        };
    }
    try std.testing.expectEqual(@as(usize, 0), failures);
    for ([_][]const u8{ "missing-command", "missing-program", "missing-files-list", "missing-pattern" }) |suffix| {
        const name = try std.fmt.allocPrint(a, "boundary-{s}", .{suffix});
        defer a.free(name);
        try requireOutcome(name, .{ .exited = 1 }, "", "error: missing argument for");
    }
    for ([_][]const u8{ "boundary-missing-stream", "boundary-missing-margin" }) |name|
        try requireOutcome(name, .{ .signal = .SEGV }, "", null);
    for ([_][]const u8{ "boundary-invalid-cores", "boundary-negative-cores" }) |name|
        try requireOutcome(name, .{ .exited = 1 }, "", "error: usage -N[0-9]+");
    try requireOutcome("boundary-zero-cores", .{ .exited = 0 }, null, "error: the number of cores must be positive");
    try requireOutcome("boundary-undefined-variable", .{ .exited = 0 }, "0\n", null);
    try requireOutcome("boundary-negative-modulo", .{ .exited = 0 }, "-1 1 -1\n", null);
    try requireOutcome("boundary-integer-shifts", .{ .exited = 0 }, "-16 1073741824 127\n", null);
    for ([_][]const u8{ "boundary-zero-divisor", "boundary-zero-modulus" }) |name|
        try requireOutcome(name, .{ .exited = 0 }, "", "rbinop2: expected rv->rtyp == VAL && rv->val != 0");
    try requireOutcome("boundary-short-circuit", .{ .exited = 0 }, "0 1\n", null);
    try requireOutcome("boundary-round-float", .{ .exited = 0 }, "16777216 16777218\n", null);
}

test "boundary interpreter strings arrays recursion loops and diagnostics" {
    const cases = [_]struct { name: []const u8, program: []const u8 }{
        .{ .name = "substring", .program = "print substr(\"abcdef\", 0, 0) \"|\" substr(\"abcdef\", 2, 99) \"|\" substr(\"abcdef\", 6, 2) \"\\n\";" },
        .{ .name = "gsub-shrink", .program = "print gsub(\"aa\", \"\", \"aaaaab\") \"|\" gsub(\"x\", \"z\", \"abc\") \"\\n\";" },
        .{ .name = "gsub-grow", .program = "print gsub(\"a\", \"xyz\", \"aaba\") \"\\n\";" },
        .{ .name = "split-empty-fields", .program = "n = split(\",a,,b,\", fields); print n \"|\" fields[0] \"|\" fields[1] \"|\" fields[2] \"|\" fields[3] \"\\n\";" },
        .{ .name = "split-reset", .program = "n = split(\"a:b:c\", \":\", fields); print n \"|\" fields[2] \"|\"; n = split(\"\", fields); print n \"\\n\";" },
        .{ .name = "array-unset", .program = "values[\"a\"] = 3; values[\"b\"] = 7; total = 0; for (value in values) { total = total + values[value]; } print total \"|\"; unset values[\"a\"]; print values[\"b\"] \"|\"; unset values; values[2] = 11; print values[2] \"\\n\";" },
        .{ .name = "recursion", .program = "function fib(n) { if (n < 2) { return n; } return fib(n - 1) + fib(n - 2); } print fib(12) \"\\n\";" },
        .{ .name = "loops-goto", .program = "i = 0; total = 0; while (i < 10) { i++; if (i % 2) { continue; } if (i == 8) { break; } total = total + i; } goto finish; total = 999; finish: print total \"\\n\";" },
        .{ .name = "conversion", .program = "print toint(\"-3.9\") \"|\" toint(\"3.9\") \"|\" atoi(\"-17.5\") \"|\" itostr(42) \"|\" strlen(\"a\\tb\") \"\\n\";" },
        .{ .name = "integer-cast-edge", .program = "print (2147483520 & 255) \"|\" (-2147483648 >> 30) \"|\" (-2147483648 % 127) \"\\n\";" },
        .{ .name = "hash-utf8", .program = "print \"%f\\n\" hash(\"é\");" },
        .{ .name = "list", .program = "p = newtok(); p.txt = \"first\"; q = newtok(); q.txt = \"last\"; list_add_top(items, p); list_add_bot(items, q); top = list_top(items); bottom = list_bot(items); print list_len(items) \"|\" top.txt \"|\" bottom.txt \"|\"; list_pop(items); top = list_top(items); print top.txt \"|\"; list_rel(items); print list_len(items) \"\\n\";" },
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
    var failures: usize = 0;
    for (cases) |case| {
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
    const positive = [_]struct { name: []const u8, output: []const u8 }{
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
    for (positive) |case| {
        const name = try std.fmt.allocPrint(a, "boundary-{s}", .{case.name});
        defer a.free(name);
        try requireOutcome(name, .{ .exited = 0 }, case.output, null);
    }
    try requireOutcome("boundary-substring-type-error", .{ .exited = 0 }, "?", "1st arg of substr is not a string");
    try requireOutcome("boundary-substring-index-error", .{ .exited = 0 }, "?", "2nd or 3rd arg of substr is not a value");
    for ([_]struct { name: []const u8, diagnostic: []const u8 }{
        .{ .name = "split-type-error", .diagnostic = "1st arg of split is not a string" },
        .{ .name = "split-separator-error", .diagnostic = "split argument '::' is not a single character" },
        .{ .name = "gsub-empty-error", .diagnostic = "1st arg of gsub is not a string, or empty" },
        .{ .name = "gsub-replacement-error", .diagnostic = "2nd arg of gsub is not a string" },
    }) |case| {
        const name = try std.fmt.allocPrint(a, "boundary-{s}", .{case.name});
        defer a.free(name);
        // Upstream print_args passes a null result to %s after these errors.
        // Preserve the observed pinned optimized-C crash as well as its message.
        try requireOutcome(name, .{ .signal = .SEGV }, "", case.diagnostic);
    }
    try requireOutcome("boundary-undefined-function", .{ .exited = 0 }, "", "no such function 'missing_function'");
    try requireOutcome("boundary-undefined-label", .{ .exited = 0 }, "", "label 'missing_label' undefined");
    try requireOutcome("boundary-break-outside-loop", .{ .exited = 0 }, "\t0 -  0, 0\n", "break outside while-loop");
}

test "boundary source lexing language selection and token classification" {
    const cases = [_]struct { name: []const u8, mode: []const u8, bytes: []const u8 }{
        .{ .name = "cpp", .mode = "-C++", .bytes = "namespace demo { template<class T> T answer(T x) { return x; } }\n" },
        .{ .name = "java", .mode = "-Java", .bytes = "public class Demo { private final int value = 1; synchronized int get() { return value; } }\n" },
        .{ .name = "ada", .mode = "-Ada", .bytes = "procedure Main is\n begin\n null; -- comment\n end Main;\n" },
        .{ .name = "python", .mode = "-Python", .bytes = "def answer(value):\n    # comment\n    if value is None:\n        return 0\n    return value\n" },
        .{ .name = "html", .mode = "-html", .bytes = "<html><body><a href=\"index.html\">Hello &amp; world</a><!-- comment --></body></html>\n" },
        .{ .name = "text", .mode = "-text", .bytes = "alpha,beta... 42 \"quoted\" café\nlast\n" },
        .{ .name = "crlf", .mode = "-n", .bytes = "int alpha;\r\nint beta;\r\n" },
        .{ .name = "no-newline", .mode = "-n", .bytes = "int last_token;" },
        .{ .name = "nul", .mode = "-n", .bytes = "int before;\x00int after;\n" },
        .{ .name = "utf8", .mode = "-n", .bytes = "\xef\xbb\xbfint value; // café\nchar *s = \"café\";\n" },
        .{ .name = "unterminated-string", .mode = "-n", .bytes = "char *s = \"unterminated\n" },
        .{ .name = "unterminated-comment", .mode = "-n", .bytes = "int value; /* unterminated\n" },
        .{ .name = "unbalanced", .mode = "-n", .bytes = "int f( { return value; ]\n" },
        .{ .name = "macro", .mode = "-macros", .bytes = "#define SUM(a,b) ((a)+(b))\n#if 0\nint hidden;\n#endif\nint visible = SUM(1, 2);\n" },
    };
    var failures: usize = 0;
    for (cases) |case| {
        const path = try std.fmt.allocPrint(a, "evidence/boundary-source-{s}.txt", .{case.name});
        defer a.free(path);
        try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = path, .data = case.bytes });
        const name = try std.fmt.allocPrint(a, "boundary-lex-{s}", .{case.name});
        defer a.free(name);
        check(name, &.{ "-n", case.mode, "-tok", path }) catch |err| {
            std.debug.print("case {s}: {s}\n", .{ name, @errorName(err) });
            failures += 1;
        };
        try requireOutcome(name, .{ .exited = 0 }, null, null);
        try requireObservation(name, &.{"cpp\t3\tEOF\n"}, &.{});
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
        const path = try std.fmt.allocPrint(a, "evidence/boundary-python-{s}.txt", .{case.name});
        defer a.free(path);
        try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = path, .data = case.bytes });
        const name = try std.fmt.allocPrint(a, "boundary-python-{s}", .{case.name});
        defer a.free(name);
        try check(name, &.{ "-n", "-Python", "-tok", path });
        const warning: ?[]const u8 = if (std.mem.startsWith(u8, case.name, "boundary-")) "warning: truncating comment longer than 2048 chars\n" else null;
        try requireOutcome(name, .{ .exited = 0 }, null, warning);
        try requireObservation(name, &.{ "cpp\t3\tEOL", "cpp\t3\tEOF\n" }, &.{});
        const retained = try std.Io.Dir.cwd().readFileAlloc(io, path, a, .limited(16384));
        defer a.free(retained);
        try std.testing.expectEqualStrings(case.bytes, retained);
    }
}

test "boundary file lists token flags and paths containing spaces" {
    const first = "evidence/boundary path café.c";
    const second = "evidence/boundary-second.c";
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = first, .data = "typedef int Number;\nconst Number first_value = 1;\n" });
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = second, .data = "int second_value = 2;\n" });
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = "evidence/boundary-files.txt", .data = second ++ "\n" ++ second ++ "\n" });
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = "evidence/boundary-files-empty.txt", .data = "" });
    try check("boundary-path-spaces", &.{ "-n", "-tok", first });
    try requireOutcome("boundary-path-spaces", .{ .exited = 0 }, null, null);
    try requireObservation("boundary-path-spaces", &.{ "first_value", "boundary path café.c" }, &.{});
    try check("boundary-file-list", &.{ "-n", "-F", "evidence/boundary-files.txt", "-c", "m /value; p" });
    try requireOutcome("boundary-file-list", .{ .exited = 0 }, null, null);
    try requireObservation("boundary-file-list", &.{"second_value"}, &.{});
    try check("boundary-file-list-empty", &.{ "-n", "-F", "evidence/boundary-files-empty.txt", "-c", "m int; p" });
    try check("boundary-file-list-missing", &.{ "-n", "-F", "evidence/boundary-files-missing.txt", "-c", "m int; p" });
    try requireOutcome("boundary-file-list-empty", .{ .exited = 1 }, "", "cobra: error reading 'evidence/boundary-files-empty.txt'\n");
    try requireOutcome("boundary-file-list-missing", .{ .exited = 1 }, "", "cobra: error reading 'evidence/boundary-files-missing.txt'\n");
    for ([_][]const u8{ "-eof", "-eol", "-notypes", "-notypedefs", "-noqualifiers" }) |flag| {
        const name = try std.fmt.allocPrint(a, "boundary-token{s}", .{flag});
        defer a.free(name);
        try check(name, &.{ "-n", flag, "-tok", first });
        try requireOutcome(name, .{ .exited = 0 }, null, null);
        try requireObservation(name, &.{"first_value"}, &.{});
    }
}

test "boundary signed diagnostic bytes" {
    for (128..256) |byte| {
        const command = try std.fmt.allocPrint(a, "m int; with ({c}); p", .{@as(u8, @intCast(byte))});
        defer a.free(command);
        const name = try std.fmt.allocPrint(a, "boundary-diagnostic-byte-{d}", .{byte});
        defer a.free(name);
        try check(name, &.{ "-n", "-c", command, input });
        try requireOutcome(name, .{ .exited = 0 }, null, null);
        const expected = try std.fmt.allocPrint(a, "<{d}>", .{@as(i32, @intCast(byte)) - 256});
        defer a.free(expected);
        try requireObservation(name, &.{expected}, &.{});
    }
}

test "boundary typedef scope byte limits" {
    const opening: [256]u8 = @splat('{');
    const closing: [256]u8 = @splat('}');
    for ([_]usize{ 126, 127, 128, 254, 255 }) |depth| {
        const bytes = try std.mem.concat(a, u8, &.{ "int scopes(void) {\n", opening[0..depth], "\ntypedef int Nested;\n}\nNested outside;\n", closing[0 .. depth - 1], "\nreturn 0;\n}\n" });
        defer a.free(bytes);
        const name = try std.fmt.allocPrint(a, "boundary-typedef-depth-{d}", .{depth + 1});
        defer a.free(name);
        const path = try std.fmt.allocPrint(a, "evidence/{s}.c", .{name});
        defer a.free(path);
        try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = path, .data = bytes });
        try check(name, &.{ "-n", "-tok", path });
        try requireOutcome(name, .{ .exited = 0 }, null, null);
        try requireObservation(name, &.{ "Nested", "outside", "return" }, &.{});
    }
}
