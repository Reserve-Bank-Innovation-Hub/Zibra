// SPDX-License-Identifier: Apache-2.0

//! Contract tests for the core. They need no engine binary and no I/O: a fake
//! backend calls the real `engine_backend.argv` mapping, records the command
//! line and returns canned output, so the documented argv table, the advisory
//! lookup, error handling and exit-status propagation are asserted directly.
//!
//! Gate: `zig test src/core/core_tests.zig` (must report no leaks).

const std = @import("std");
const assert = std.debug.assert;
const core = @import("core.zig");
const engine = @import("engine_backend.zig");
// Same file as `src/lang/advisory.zig`, reached through the core's symlink so
// the test root stays inside this directory (see README.md).
const advisory = @import("../lang/advisory.zig");

const testing = std.testing;

/// A front end that never spawns: it records the argv the engine backend would
/// run and replays fixed output.
const Fake = struct {
    gpa: std.mem.Allocator,
    calls: std.ArrayList([]const u8) = .empty,
    stdout: []const u8 = "",
    stderr: []const u8 = "",
    exit_status: u8 = 0,
    /// When set, every call fails with this error before recording argv.
    failure: ?core.BackendError = null,

    fn backend(fake: *Fake) core.Backend {
        return .{ .context = fake, .run = run };
    }

    fn run(
        raw: *anyopaque,
        gpa: std.mem.Allocator,
        config: *const core.Config,
        request: core.Request,
    ) core.BackendError!core.Outcome {
        const fake: *Fake = @ptrCast(@alignCast(raw));
        if (fake.failure) |failure| return failure;
        const invocation = try engine.argv(gpa, config, request);
        defer invocation.deinit(gpa);
        assert(invocation.arguments.len > 0);
        const joined = try std.mem.join(fake.gpa, " ", invocation.arguments);
        errdefer fake.gpa.free(joined);
        try fake.calls.append(fake.gpa, joined);
        return .{
            .stdout = fake.stdout,
            .stderr = fake.stderr,
            .exit_status = fake.exit_status,
        };
    }

    fn deinit(fake: *Fake) void {
        for (fake.calls.items) |call| fake.gpa.free(call);
        fake.calls.deinit(fake.gpa);
    }
};

const test_config: core.Config = .{
    .engine_path = "zibra",
    .review_script = "reference/rules/main/tiger_style.zibra",
};

fn setup(fake: *Fake) core.Core {
    return core.Core.init_with_backend(testing.allocator, &test_config, fake.backend());
}

/// Runs one request through a fresh fake backend and asserts the command line.
fn expect_argv(request: core.Request, expected: []const u8) !void {
    var fake: Fake = .{ .gpa = testing.allocator };
    defer fake.deinit();
    var core_value = setup(&fake);
    defer core_value.deinit();
    const response = try core_value.handle(request);
    defer response.deinit(testing.allocator);
    try testing.expectEqual(@as(usize, 1), fake.calls.items.len);
    try testing.expectEqualStrings(expected, fake.calls.items[0]);
    try testing.expectEqual(@as(u8, 0), response.exit_status);
    try testing.expectEqual(@as(usize, 0), response.items.len);
}

test "every request variant maps to the documented argv" {
    // analyze: `-N1 -json -f <rule> [<language flag>] <path>`
    try expect_argv(
        .{ .analyze = .{ .path = "a.c", .rules = &.{"c_memory.cobra"} } },
        "zibra -N1 -json -f c_memory.cobra a.c",
    );
    try expect_argv(
        .{ .analyze = .{
            .path = "Main.java",
            .language = "java",
            .rules = &.{"c_memory.cobra"},
        } },
        "zibra -N1 -json -f c_memory.cobra -Java Main.java",
    );
    try expect_argv(
        .{ .analyze = .{
            .path = "main.adb",
            .language = "Ada",
            .rules = &.{"c_memory.cobra"},
        } },
        "zibra -N1 -json -f c_memory.cobra -Ada main.adb",
    );
    // query: `-json -pe <expression> <path>...`
    try expect_argv(
        .{ .query = .{ .expression = "key:main", .paths = &.{ "a.c", "b.c" } } },
        "zibra -json -pe key:main a.c b.c",
    );
    // symbols: `-N1 -c symbols <path>`
    try expect_argv(
        .{ .symbols = .{ .path = "a.c" } },
        "zibra -N1 -c symbols a.c",
    );
    // call_graph: `-N1 -c fcg <root|.>`
    try expect_argv(
        .{ .call_graph = .{ .root = "src/main.c" } },
        "zibra -N1 -c fcg src/main.c",
    );
    try expect_argv(
        .{ .call_graph = .{} },
        "zibra -N1 -c fcg .",
    );
    // diagnostics: `-N1 -tok <path>`
    try expect_argv(
        .{ .diagnostics = .{ .path = "a.c" } },
        "zibra -N1 -tok a.c",
    );
    // review: `-N1 -json -f <review script> <path>...`
    try expect_argv(
        .{ .review = .{ .paths = &.{ "a.c", "b.c" } } },
        "zibra -N1 -json -f reference/rules/main/tiger_style.zibra a.c b.c",
    );
    // command: `-n -N1 [<language flag>] -c <script> <path>`
    try expect_argv(
        .{ .command = .{ .path = "a.c", .script = "pe int main" } },
        "zibra -n -N1 -c quiet off; pe int main a.c",
    );
    try expect_argv(
        .{ .command = .{
            .path = "Main.java",
            .script = "pe int main",
            .view = .context,
            .language = "java",
        } },
        "zibra -n -N1 -Java -c quiet off; pe int main; json_format off; mode src; d Main.java",
    );
    // command: `-n -N1 [<language flag>] -c <script> <path>`
    try expect_argv(
        .{ .command = .{ .path = "a.c", .script = "pe int main" } },
        "zibra -n -N1 -c quiet off; pe int main a.c",
    );
    try expect_argv(
        .{ .command = .{
            .path = "Main.java",
            .script = "pe int main",
            .view = .context,
            .language = "java",
        } },
        "zibra -n -N1 -Java -c quiet off; pe int main; json_format off; mode src; d Main.java",
    );
}

test "review mode does not change the invocation" {
    const expected = "zibra -N1 -json -f reference/rules/main/tiger_style.zibra a.c";
    try expect_argv(
        .{ .review = .{ .paths = &.{"a.c"}, .mode = .human } },
        expected,
    );
    try expect_argv(
        .{ .review = .{ .paths = &.{"a.c"}, .mode = .agentic } },
        expected,
    );
    // Both modes carry the same request shape; only presentation differs.
    const human: core.Request = .{ .review = .{ .paths = &.{"a.c"}, .mode = .human } };
    const agentic: core.Request = .{ .review = .{ .paths = &.{"a.c"}, .mode = .agentic } };
    try testing.expectEqual(@as(?[]const u8, null), human.language());
    try testing.expect(human.review.mode != agentic.review.mode);
}

test "view commands mirror changeformat" {
    try testing.expectEqualStrings("mode tok; l", core.viewCommands(.tokens));
    try testing.expectEqualStrings("json_format off; mode src; d", core.viewCommands(.context));
    try testing.expectEqualStrings("mode pre; p", core.viewCommands(.marked));
    try testing.expectEqualStrings("json", core.viewCommands(.json));
    try testing.expectEqualStrings("", core.viewCommands(.none));
    // The API spellings the web query parameter accepts; `raw` is the old
    // script-side name for "no view command" and `none` was never accepted.
    try testing.expectEqual(core.View.tokens, core.View.parse("tokens").?);
    try testing.expectEqual(core.View.none, core.View.parse("raw").?);
    try testing.expectEqual(@as(?core.View, null), core.View.parse("none"));
    try testing.expectEqual(@as(?core.View, null), core.View.parse("nonsense"));
    // Like `analyze`, `command` names the language whose advisories apply.
    const command: core.Request = .{ .command = .{
        .path = "a.c",
        .script = "pe int main",
        .language = "java",
    } };
    try testing.expectEqualStrings("java", command.language().?);
}

test "advisories for java and python, none for an unknown language" {
    var fake: Fake = .{ .gpa = testing.allocator };
    defer fake.deinit();
    var core_value = setup(&fake);
    defer core_value.deinit();

    const java = core_value.advisories("java");
    try testing.expect(label_present(java, "gc-memory-rules"));
    try testing.expectEqual(java.len, advisory.for_language("Java").len);

    const python = core_value.advisories("python");
    try testing.expect(label_present(python, "dynamic-no-preprocessor"));
    try testing.expect(!label_present(python, "gc-memory-rules"));

    const unknown = core_value.advisories("cobol");
    try testing.expectEqual(@as(usize, 0), unknown.len);
}

test "advisories follow the ruleset a caveat modifies" {
    const java_tiger = advisory.for_ruleset("java", "tiger_style");
    try testing.expect(label_present(java_tiger, "gc-memory-rules"));
    // Java's GC caveat names tiger_style and cwe; misra is left untouched.
    const java_misra = advisory.for_ruleset("java", "misra");
    try testing.expectEqual(@as(usize, 0), java_misra.len);
    // An unknown ruleset is not filtered, so a caveat is never hidden.
    try testing.expectEqual(
        advisory.for_language("java").len,
        advisory.for_ruleset("java", "unknown-ruleset").len,
    );
    try testing.expectEqual(@as(usize, 0), advisory.for_ruleset("cobol", "cwe").len);
}

test "a missing input file is a handled error, not a panic" {
    var fake: Fake = .{ .gpa = testing.allocator, .failure = error.FileNotFound };
    defer fake.deinit();
    var core_value = setup(&fake);
    defer core_value.deinit();
    const request: core.Request = .{ .analyze = .{
        .path = "does-not-exist.c",
        .rules = &.{"c_memory.cobra"},
    } };
    try testing.expectError(error.FileNotFound, core_value.handle(request));
    try testing.expectEqual(@as(usize, 0), fake.calls.items.len);
    // The core stays usable after a failed request.
    fake.failure = null;
    const response = try core_value.handle(request);
    defer response.deinit(testing.allocator);
    try testing.expectEqual(@as(usize, 1), fake.calls.items.len);
}

test "malformed requests are rejected before the backend runs" {
    var fake: Fake = .{ .gpa = testing.allocator };
    defer fake.deinit();
    var core_value = setup(&fake);
    defer core_value.deinit();

    try testing.expectError(
        error.MissingPath,
        core_value.handle(.{ .symbols = .{ .path = "" } }),
    );
    try testing.expectError(
        error.InvalidPath,
        core_value.handle(.{ .diagnostics = .{ .path = "a\x00.c" } }),
    );
    try testing.expectError(
        error.MissingRules,
        core_value.handle(.{ .analyze = .{ .path = "a.c", .rules = &.{} } }),
    );
    try testing.expectError(
        error.MultipleRules,
        core_value.handle(.{
            .analyze = .{ .path = "a.c", .rules = &.{ "one.cobra", "two.cobra" } },
        }),
    );
    try testing.expectError(
        error.MissingExpression,
        core_value.handle(.{ .query = .{ .expression = "", .paths = &.{"a.c"} } }),
    );
    try testing.expectError(
        error.MissingPaths,
        core_value.handle(.{ .review = .{ .paths = &.{} } }),
    );
    try testing.expectError(
        error.MissingScript,
        core_value.handle(.{ .command = .{ .path = "a.c", .script = "" } }),
    );
    try testing.expectError(
        error.InvalidScript,
        core_value.handle(.{ .command = .{ .path = "a.c", .script = "pe a\x00b" } }),
    );
    // One argv word cannot exceed `script_bytes_max`; the composed view is
    // included in the bytes the engine is asked to run.
    const oversized = try testing.allocator.alloc(u8, core.script_bytes_max + 1);
    defer testing.allocator.free(oversized);
    @memset(oversized, 'x');
    try testing.expectError(
        error.InvalidScript,
        core_value.handle(.{ .command = .{ .path = "a.c", .script = oversized } }),
    );
    try testing.expectEqual(@as(usize, 0), fake.calls.items.len);
}

test "exit status and output are propagated from the backend" {
    var fake: Fake = .{
        .gpa = testing.allocator,
        .stdout = "{\"type\":\"allocation\",\"line\":3}\n\n{\"type\":\"recursion\",\"line\":9}\n",
        .stderr = "error: cannot open b.c\nwarning: cpp is off\nnote: context\n",
        .exit_status = 3,
    };
    defer fake.deinit();
    var core_value = setup(&fake);
    defer core_value.deinit();
    const response = try core_value.handle(.{ .diagnostics = .{ .path = "a.c" } });
    defer response.deinit(testing.allocator);

    try testing.expectEqual(@as(u8, 3), response.exit_status);
    try testing.expectEqual(@as(usize, 2), response.items.len);
    try testing.expectEqualStrings(
        "{\"type\":\"allocation\",\"line\":3}",
        response.items[0].text,
    );
    // The verbatim bytes survive record splitting, blank lines included.
    try testing.expectEqualStrings(
        "{\"type\":\"allocation\",\"line\":3}\n\n{\"type\":\"recursion\",\"line\":9}\n",
        response.stdout,
    );
    try testing.expectEqualStrings(
        "error: cannot open b.c\nwarning: cpp is off\nnote: context\n",
        response.stderr,
    );
    try testing.expectEqual(@as(usize, 3), response.diagnostics.len);
    try testing.expectEqual(core.Severity.err, response.diagnostics[0].severity);
    try testing.expectEqual(core.Severity.warning, response.diagnostics[1].severity);
    try testing.expectEqual(core.Severity.note, response.diagnostics[2].severity);
}

test "output beyond the item ceiling is a handled error" {
    var fake: Fake = .{ .gpa = testing.allocator, .stdout = "one\ntwo\nthree\n" };
    defer fake.deinit();
    var config = test_config;
    config.item_max = 2;
    var core_value = core.Core.init_with_backend(testing.allocator, &config, fake.backend());
    defer core_value.deinit();
    try testing.expectError(
        error.ItemLimitExceeded,
        core_value.handle(.{ .symbols = .{ .path = "a.c" } }),
    );
    // All duped lines were released with the failed response.
    try testing.expectEqual(@as(usize, 1), fake.calls.items.len);
}

test "stderr_bytes reports stderr the diagnostics list cannot show" {
    // A whitespace-only stderr is output without a diagnostic line; an adapter
    // that treats any stderr as a failure reads the byte count.
    var fake: Fake = .{ .gpa = testing.allocator, .stderr = " \n" };
    defer fake.deinit();
    var core_value = setup(&fake);
    defer core_value.deinit();
    const response = try core_value.handle(.{ .diagnostics = .{ .path = "a.c" } });
    defer response.deinit(testing.allocator);
    try testing.expectEqual(@as(usize, 2), response.stderr_bytes);
    try testing.expectEqual(@as(usize, 0), response.diagnostics.len);
}

test "a -json request yields one item per record, not one per line" {
    // Cobra prints each record over several lines, separated by commas.
    var fake: Fake = .{
        .gpa = testing.allocator,
        .stdout = "  { \"type\"\t:\t\"allocation\",\n    \"line\"\t:\t3\n  }\n,\n" ++
            "  { \"type\"\t:\t\"loop_bound\",\n    \"line\"\t:\t4\n  }\n",
    };
    defer fake.deinit();
    var core_value = setup(&fake);
    defer core_value.deinit();
    const response = try core_value.handle(.{ .review = .{ .paths = &.{"a.c"} } });
    defer response.deinit(testing.allocator);
    try testing.expectEqual(@as(usize, 2), response.items.len);
    try testing.expectEqualStrings(
        "{ \"type\"\t:\t\"allocation\",\n    \"line\"\t:\t3\n  }",
        response.items[0].text,
    );
    // The record stays parseable JSON; a line split would have broken it.
    const parsed = try std.json.parseFromSlice(
        std.json.Value,
        testing.allocator,
        response.items[1].text,
        .{},
    );
    defer parsed.deinit();
    try testing.expectEqual(@as(i64, 4), parsed.value.object.get("line").?.integer);
    // A brace inside a quoted string does not open or close a record.
    fake.stdout = "{\"message\":\"a } { b\"}\n";
    const second = try core_value.handle(.{ .analyze = .{
        .path = "a.c",
        .rules = &.{"one.zibra"},
    } });
    defer second.deinit(testing.allocator);
    try testing.expectEqual(@as(usize, 1), second.items.len);
    try testing.expectEqualStrings("{\"message\":\"a } { b\"}", second.items[0].text);
}

test "a -json stream that is not records is rejected, never fragmented" {
    var fake: Fake = .{ .gpa = testing.allocator, .stdout = "{}\n" };
    defer fake.deinit();
    var core_value = setup(&fake);
    defer core_value.deinit();
    const request: core.Request = .{ .analyze = .{ .path = "a.c", .rules = &.{"one.zibra"} } };
    for ([_][]const u8{
        "text before",
        "{} trailing",
        "{ \"a\": { } }",
        "{ \"a\": 1", // unbalanced
        "{ \"a\": \"1", // unterminated string
        "}", // close without open
    }) |bad| {
        fake.stdout = bad;
        try testing.expectError(error.InvalidOutput, core_value.handle(request));
    }
    // The text requests keep their line split; JSON-looking lines are lines.
    fake.stdout = "{}\n";
    const diagnostics = try core_value.handle(.{ .diagnostics = .{ .path = "a.c" } });
    defer diagnostics.deinit(testing.allocator);
    try testing.expectEqual(@as(usize, 1), diagnostics.items.len);
}

test "an injected backend keeps the documented engine flag table" {
    try testing.expectEqualStrings("-Java", engine.language_flag("java", "A.java").?);
    try testing.expectEqualStrings("-Python", engine.language_flag("python", "a.py").?);
    try testing.expectEqualStrings("-C++", engine.language_flag("c++", "a.cpp").?);
    try testing.expectEqual(@as(?[]const u8, null), engine.language_flag("rust", "a.rs"));
    try testing.expectEqual(@as(?[]const u8, null), engine.language_flag("cobol", "a.x"));
    // The registry's aliases and case-insensitive names reach the same flag;
    // no table is duplicated here.
    try testing.expectEqualStrings("-C++", engine.language_flag("cpp", "a.cpp").?);
    try testing.expectEqualStrings("-Java", engine.language_flag("JAVA", "A.java").?);
    try testing.expectEqualStrings("-Ada", engine.language_flag("Ada", "a.adb").?);
    // One descriptor, two token maps: `.mm` is Objective-C++ (`-C++`) while
    // `.m` keeps the engine's default C map.
    try testing.expectEqualStrings(
        "-C++",
        engine.language_flag("objective-c", "a.mm").?,
    );
    try testing.expectEqual(@as(?[]const u8, null), engine.language_flag("objective-c", "a.m"));
}

test "a core without io reports IoUnavailable instead of spawning" {
    var no_io_config = test_config;
    no_io_config.io = null;
    var core_value = try core.Core.init(testing.allocator, &no_io_config);
    defer core_value.deinit();
    try testing.expectError(
        error.IoUnavailable,
        core_value.handle(.{ .symbols = .{ .path = "a.c" } }),
    );
    // No engine named in the config is a configuration error, not a crash.
    var nameless = test_config;
    nameless.engine_path = "";
    try testing.expectError(error.InvalidConfig, core.Core.init(testing.allocator, &nameless));
}

test "the engine adapter rejects a missing file before spawning" {
    // The real adapter with a real I/O implementation: the file check runs
    // before `std.process.run`, so no engine binary is needed for this test.
    var threaded: std.Io.Threaded = .init(testing.allocator, .{});
    defer threaded.deinit();
    var real_config = test_config;
    real_config.io = threaded.io();
    var core_value = try core.Core.init(testing.allocator, &real_config);
    defer core_value.deinit();
    try testing.expectError(
        error.FileNotFound,
        core_value.handle(.{ .diagnostics = .{ .path = "zibra-absent-input.c" } }),
    );
    try testing.expectError(
        error.FileNotFound,
        core_value.handle(.{ .review = .{ .paths = &.{ "a.c", "zibra-absent.c" } } }),
    );
}

fn label_present(list: []const core.Advisory, label: []const u8) bool {
    for (list) |entry| {
        if (std.mem.eql(u8, entry.label, label)) return true;
    }
    return false;
}
