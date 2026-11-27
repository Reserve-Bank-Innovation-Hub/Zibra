// SPDX-License-Identifier: Apache-2.0

//! Native Windows application comparisons. Run from the Zibra source directory;
//! executables are found relative to this installed test, without baked-in paths.
const std = @import("std");
const assert = std.debug.assert;
const io = std.testing.io;
const a = std.testing.allocator;
const root = "docs/evidence/platforms/windows-native";
const source = "reference/upstream/src/cobra_sym.c";
const fixture = root ++ "/fixture.c";
extern "kernel32" fn GetModuleFileNameW(?*anyopaque, [*]u16, u32) callconv(.c) u32;
extern "c" fn _putenv([*:0]const u8) c_int;

/// Returns the install prefix two directories above this test executable.
fn prefix() ![]const u8 {
    assert(@sizeOf(usize) >= 4);
    var path: [32768]u16 = undefined;
    const length = GetModuleFileNameW(null, &path, path.len);
    if (length == 0 or length >= path.len) return error.ExecutablePathUnavailable;
    const utf8 = try std.unicode.utf16LeToUtf8Alloc(a, path[0..length]);
    defer a.free(utf8);
    const worktree = std.fs.path.dirname(utf8) orelse return error.MissingTestDirectory;
    const install = std.fs.path.dirname(worktree) orelse return error.MissingPackageDirectory;
    return a.dupe(u8, install);
}

/// Builds the reference/candidate executable paths for one tool.
const Paths = struct { original: []const u8, candidate: []const u8 };

fn tool_paths(directory: []const u8, tool: []const u8) !Paths {
    assert(directory.len > 0);
    assert(tool.len > 0);
    if (std.mem.eql(u8, tool, "rand-fixed")) return .{
        .original = try std.fmt.allocPrint(a, "{s}/tests/original-rand-fixed.exe", .{directory}),
        .candidate = try std.fmt.allocPrint(a, "{s}/tests/candidate-rand-fixed.exe", .{directory}),
    };
    const original = try std.fmt.allocPrint(a, "{s}/reference/{s}.exe", .{ directory, tool });
    const candidate = if (std.mem.eql(u8, tool, "cobra"))
        try std.fmt.allocPrint(a, "{s}/bin/zibra.exe", .{directory})
    else
        try std.fmt.allocPrint(a, "{s}/bin/zibra-{s}.exe", .{ directory, tool });
    return .{ .original = original, .candidate = candidate };
}

/// Runs one program through the Windows launcher with the fixed arguments.
fn run_launch(
    launch: []const u8,
    executable: []const u8,
    tool: []const u8,
    args: []const []const u8,
) !std.process.RunResult {
    const argv = try a.alloc([]const u8, args.len + 3);
    defer a.free(argv);
    argv[0] = launch;
    argv[1] = executable;
    argv[2] = tool;
    @memcpy(argv[3..], args);
    return std.process.run(a, io, .{
        .argv = argv,
        .stdout_limit = .limited(16 * 1024 * 1024),
        .stderr_limit = .limited(1024 * 1024),
        .timeout = .{ .duration = .{ .raw = .fromSeconds(25), .clock = .awake } },
    });
}

/// Writes the stdout/stderr evidence captures for one side of a comparison.
fn write_captures(name: []const u8, side: []const u8, result: std.process.RunResult) !void {
    const items = [_]struct { suffix: []const u8, bytes: []const u8 }{
        .{ .suffix = "stdout", .bytes = result.stdout },
        .{ .suffix = "stderr", .bytes = result.stderr },
    };
    for (items) |item| {
        const capture = try std.fmt.allocPrint(
            a,
            root ++ "/{s}-{s}.{s}",
            .{ name, side, item.suffix },
        );
        defer a.free(capture);
        try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = capture, .data = item.bytes });
    }
}

/// Frees a run result's captured streams.
fn free_result(result: *const std.process.RunResult) void {
    assert(result.stdout.len <= 16 * 1024 * 1024);
    assert(result.stderr.len <= 16 * 1024 * 1024);
    a.free(result.stdout);
    a.free(result.stderr);
}

/// Checks the exact expected outcome for one side of a comparison.
fn check_outcome(
    result: std.process.RunResult,
    fixed_rand: bool,
    args: []const []const u8,
    positive: ?[]const u8,
) !void {
    try std.testing.expect(std.mem.find(u8, result.stderr, "taint_configs: no file") == null);
    if (fixed_rand) {
        try std.testing.expectEqualStrings("", result.stderr);
        try std.testing.expectEqual(
            try std.fmt.parseInt(usize, args[0], 10),
            std.mem.count(u8, result.stdout, "\n"),
        );
    }
    if (positive) |text| {
        try std.testing.expectEqual(std.process.Child.Term{ .exited = 0 }, result.term);
        try std.testing.expect(
            std.mem.find(u8, result.stdout, text) != null or
                std.mem.find(u8, result.stderr, text) != null,
        );
    }
}

fn check(
    name: []const u8,
    tool: []const u8,
    args: []const []const u8,
    positive: ?[]const u8,
) !void {
    const directory = try prefix();
    defer a.free(directory);
    const launch = try std.fs.path.join(a, &.{ directory, "tests", "zibra-windows-launch.exe" });
    defer a.free(launch);
    const tools = try tool_paths(directory, tool);
    defer {
        a.free(tools.original);
        a.free(tools.candidate);
    }
    const fixed_rand = std.mem.eql(u8, tool, "rand-fixed");

    var observations: [2]std.process.RunResult = undefined;
    var completed: usize = 0;
    defer for (observations[0..completed]) |*result| free_result(result);
    for ([_][]const u8{ tools.original, tools.candidate }, 0..) |executable, side| {
        observations[side] = try run_launch(launch, executable, tool, args);
        completed += 1;
        try write_captures(name, if (side == 0) "original" else "candidate", observations[side]);
    }

    const status = try std.fmt.allocPrint(
        a,
        "original={f}\ncandidate={f}\n",
        .{ observations[0].term, observations[1].term },
    );
    defer a.free(status);
    const path = try std.fmt.allocPrint(a, root ++ "/{s}.status", .{name});
    defer a.free(path);
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = path, .data = status });

    try std.testing.expectEqualDeep(observations[0].term, observations[1].term);
    try std.testing.expectEqualStrings(observations[0].stdout, observations[1].stdout);
    try std.testing.expectEqualStrings(observations[0].stderr, observations[1].stderr);
    for (observations) |result| try check_outcome(result, fixed_rand, args, positive);
}

test "native actual random-generator CLI compares raw status and seeded output" {
    try prepare();
    defer _ = _putenv("ZIBRA_TEST_EPOCH=");
    for ([_][]const u8{ "0", "1700000000", "2147483647" }) |epoch| {
        const setting = try std.fmt.allocPrintSentinel(a, "ZIBRA_TEST_EPOCH={s}", .{epoch}, 0);
        defer a.free(setting);
        try std.testing.expectEqual(@as(c_int, 0), _putenv(setting));
        for ([_][]const u8{
            "0",   "1", "10", //
            "128",
        }) |count| for ([_][]const u8{
            "1", //
            "97",
            "2147483647",
        }) |modulus| {
            const name = try std.fmt.allocPrint(a, "rand-fixed-{s}-{s}-{s}", //
                .{ epoch, count, modulus });
            defer a.free(name);
            try check(name, "rand-fixed", &.{ count, modulus }, null);
        };
    }
}

fn prepare() !void {
    try std.Io.Dir.cwd().createDirPath(io, root);
    try std.testing.expectEqual(@as(c_int, 0), _putenv("C_BASE=reference/upstream/rules"));
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = fixture, .data =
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
}

test "native original and translated main preserve raw queries and programs" {
    try prepare();
    const Case = struct {
        name: []const u8,
        args: []const []const u8,
        positive: ?[]const u8 = null,
    };
    const cases = [_]Case{
        .{ .name = "version", .args = &.{"-V"}, .positive = "Version" },
        .{ .name = "unknown-option", .args = &.{"--not-a-cobra-option"} },
        .{ .name = "missing-file", .args = &.{ "-n", "tests/does-not-exist.c" } },
        .{ .name = "memory-limit", .args = &.{ "-n", "-MaxMem", "1", "-c", "m int; p", source } },
        .{ .name = "bad-regex", .args = &.{ "-n", "-c", "m /[; p", source } },
        .{ .name = "tokenize", .args = &.{ "-n", "-tok", fixture }, .positive = "compute" },
        .{ .name = "marked", .args = &.{ "-n", "-c", "m int; p", fixture }, .positive = "int" },
        .{
            .name = "regex",
            .args = &.{ "-n", "-c", "m /result; p", fixture }, //
            .positive = "result",
        },
        .{
            .name = "expression",
            .args = &.{ "-n", "-e", "return .* ;", fixture }, //
            .positive = "return",
        },
        .{
            .name = "json",
            .args = &.{ "-n", "-json", "-pattern", "return NULL ;", source }, //
            .positive = "\"line\"",
        },
        .{
            .name = "functions",
            .args = &.{ "-n", "-c", "fcts; p", fixture }, //
            .positive = "compute",
        },
        .{
            .name = "two-files",
            .args = &.{ "-n", "-c", "m return; p", fixture, source }, //
            .positive = "return",
        },
        .{
            .name = "two-workers",
            .args = &.{ "-n", "-N2", "-c", "m return; p", fixture, source }, //
            .positive = "return",
        },
        .{
            .name = "gsub",
            .args = &.{
                "-n", "-c",
                "%{ s = gsub(\"p\", \"x\", \"appelbaum\"); print s " ++
                    "\"\\n\"; Stop; %}", //
                fixture,
            }, //
            .positive = "axxelbaum",
        },
        .{
            .name = "factorial",
            .args = &.{ "-n", "-f", "reference/upstream/rules/version5/factorial.cobra", fixture }, //
            .positive = "10! = 3628800",
        },
        .{
            .name = "powers",
            .args = &.{ "-n", "-f", "reference/upstream/rules/version5/powers.cobra", fixture }, //
            .positive = "4",
        },
    };
    for (cases) |case| try check(case.name, "cobra", case.args, case.positive);
}

test "native CLI modes preserve substitution seed import and cross-file matching" {
    try prepare();
    try check("mode-insensitive", "cobra", &.{ "-n", "-i", "-pe", "COMPUTE", fixture }, "compute");
    try check("mode-scrub", "cobra", &.{ "-n", "-scrub", "-pe", "compute", fixture }, "cobra00001");

    const rule_path = root ++ "/mode.cobra";
    try std.Io.Dir.cwd().writeFile(io, .{
        .sub_path = rule_path, //
        .data = "requires 5.0\n\ndef ShowToken()\n  m TARGET;\n  p;\nend\n\nShowToken()\n",
    });
    try check("mode-var", "cobra", &.{
        "-n", //
        "-var",  "TARGET=compute", "-f", rule_path, //
        fixture,
    }, //
        "compute");

    const seed_path = root ++ "/seed.json";
    const seed = "[\n  { \"type\": \"Seed\",\n" ++
        "    \"file\": \"" ++ fixture ++ "\",\n" ++
        "    \"line\": 2,\n" ++
        "    \"cobra\": \"1 1 1\" }\n]\n";
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = seed_path, .data = seed });
    try check("mode-seed", "cobra", &.{
        "-n", //
        "-seed", seed_path, "-c", "ps list Seed", //
        fixture,
    }, //
        "Seed, 1 patterns");

    const left = root ++ "/cross-left.c";
    const right = root ++ "/cross-right.c";
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = left, .data = "int alpha\n" });
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = right, .data = "beta;\n" });
    try check("mode-cross-global", "cobra", //
        &.{
            "-n", "-eof", "-global", "-pe", "alpha beta", //
            left, right,
        }, //
        "1 pattern matched");
}

test "native original and translated auxiliary tools compare with successful control cases" {
    try prepare();
    for ([_][]const u8{
        "abstract", "binop", //
        "cfg", "deref", "fct_param_counts", "find_stats", //
        "flatten", "float", "ident_check", "ident_length", //
        "ifelseif", "igrep", "lf", "misra2004", "nomacros", //
        "nr_cases",       "rule23_rule31", "scope_check", //
        "switch_default", "cwe",           "find_taint",
        "duplicates",
    }) |name|
        try check(name, name, &.{ "-n", fixture }, null);
    try check("cfg-positive", "cfg", &.{ "-n", "-f", "compute", fixture }, //
        "edges 12, nodes 13, cyclomatic complexity 1");
    try check("igrep-positive", "igrep", &.{ "-n", "-e", "result", "-f", "compute", fixture }, //
        "return result ;");
    try check("lf-positive", "lf", &.{ "-n", "-f", "compute", fixture }, //
        "int compute ( int value ) {");
    try std.Io.Dir.cwd().writeFile(io, .{
        .sub_path = root ++ "/taint.c", //
        .data = "int main(int argc, char **argv) {\nchar " ++
            "buffer[8];\ngets(buffer);\nstrcpy(buffer, " ++
            "argv[1]);\nfopen(argv[1], \"r\");\nreturn argc;\n}\n",
    });
    try check("taint-positive", "find_taint", &.{ "-n", root ++ "/taint.c" }, "4 total warnings");
    try check("json-usage", "json_convert", &.{"-?"}, null);
    try check("statements", "stmnt_per_line", &.{fixture}, "1\t4\t" ++ fixture ++ ":1");
    try check("sort", "qsort", &.{}, null);
    try check("rand-usage", "rand", &.{}, null);
    try std.Io.Dir.cwd().writeFile(io, .{
        .sub_path = root ++ "/convert.json", //
        .data = "[\n{\n \"type\": \"unsafe call\",\n \"message\": " ++
            "\"lines 12..15\",\n \"file\": \"sample.c\",\n " ++
            "\"line\": 12,\n \"cobra\": \"1 2 3\"\n}\n]\n",
    });
    const sarif_args = &.{ "-sarif", "-f", root ++ "/convert.json" };
    try check("json-sarif", "json_convert", sarif_args, "schema");
    try check("json-junit", "json_convert", &.{ "-junit", "-f", root ++ "/convert.json" }, //
        "testsuite");
}

test "native installed zibra exe name executes main query and streaming validation" {
    try prepare();
    const directory = try prefix();
    defer a.free(directory);
    const exe = try std.fmt.allocPrint(a, "{s}/bin/zibra.exe", .{directory});
    defer a.free(exe);
    const query = try std.process.run(a, io, //
        .{
            .argv = &.{
                exe,             "-n",   "-json", "-pattern", //
                "return NULL ;", source,
            },
            .stdout_limit = .limited(1024 * 1024), //
            .stderr_limit = .limited(1024 * 1024),
        });
    defer a.free(query.stdout);
    defer a.free(query.stderr);
    try std.testing.expectEqual(std.process.Child.Term{ .exited = 0 }, query.term);
    try std.testing.expectEqualStrings("", query.stderr);
    try std.testing.expect(std.mem.find(u8, query.stdout, "\"line\"\t:\t112") != null);
    const invalid_stream = try std.process.run(a, io, //
        .{
            .argv = &.{
                exe,        "-n", "-N2", "-c", //
                "m int; p",
            },
            .stdout_limit = .limited(1024 * 1024), //
            .stderr_limit = .limited(1024 * 1024),
        });
    defer a.free(invalid_stream.stdout);
    defer a.free(invalid_stream.stderr);
    try std.testing.expectEqual(std.process.Child.Term{ .exited = 1 }, invalid_stream.term);
    try std.testing.expectEqualStrings("", invalid_stream.stdout);
    try std.testing.expect(std.mem.find(u8, //
        invalid_stream.stderr, "error: cannot use Ncore>1 with streaming input") != null);
}

test "native stdin streaming text and command sessions compare unchanged observations" {
    try prepare();
    defer _ = _putenv("ZIBRA_TEST_STDIN=");
    const program = "int alpha(void) { return 1; }\nint beta(void) { return 2; }\n";
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = root ++ "/stdin.c", .data = program });
    try std.testing.expectEqual(@as(c_int, 0), _putenv("ZIBRA_TEST_STDIN=" ++ root ++ "/stdin.c"));
    try check("stdin-no-stream", "cobra", &.{ "-n", "-nostream", "-c", "m return; p" }, "return");
    try check("stdin-stream", "cobra", &.{ "-n", "-c", "m return; p" }, "return");
    try std.Io.Dir.cwd().writeFile(io, .{
        .sub_path = root ++ "/stdin.txt", //
        .data = "A word and another word.\nA second paragraph.\n",
    });
    const stdin_setting = "ZIBRA_TEST_STDIN=" ++ root ++ "/stdin.txt";
    try std.testing.expectEqual(@as(c_int, 0), _putenv(stdin_setting));
    try check("stdin-text", "cobra", &.{ "-text", "-nostream", "-c", "m /word; p" }, "word");
    try std.Io.Dir.cwd().writeFile(io, .{
        .sub_path = root ++ "/commands.txt", //
        .data = "m return\np\nhelp\nquit\n",
    });
    try std.testing.expectEqual(@as(c_int, //
        0), _putenv("ZIBRA_TEST_STDIN=" ++ root ++ "/commands.txt"));
    try check("command-session", "cobra", &.{ "-n", root ++ "/stdin.c" }, "return");
    const retained = try std.Io.Dir.cwd().readFileAlloc(io, root ++ "/stdin.c", a, .limited(4096));
    defer a.free(retained);
    try std.testing.expectEqualStrings(program, retained);
}
