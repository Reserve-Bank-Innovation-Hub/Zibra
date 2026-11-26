// SPDX-License-Identifier: Apache-2.0
const std = @import("std");
const model = @import("model.zig");
const rules = @import("rules.zig");
const protocol = @import("protocol.zig");
const main = @import("main.zig");
const lang = @import("front").lang;

const registry = lang.registry;
const advisory = lang.advisory;

fn fixture() !*model.Store {
    const store = try std.testing.allocator.create(model.Store);
    store.* = .{};
    const index = try store.document_index("file:///project/test.c");
    var buffer: [4096]u8 = undefined;
    var writer = std.Io.Writer.fixed(&buffer);
    for (0..25) |number| try writer.print("allocation_{d}();\n", .{number});
    try store.documents[index].set_text(writer.buffered(), 1);
    return store;
}

test "human batches follow the five categories and agentic exposes all findings" {
    const store = try fixture();
    defer std.testing.allocator.destroy(store);
    for (0..25) |line| {
        const rule: model.Rule = switch (line / 5) {
            0 => .snake_case,
            1 => .explicit_integer,
            2 => .loop_bound,
            3 => .assertions,
            else => .allocation,
        };
        try store.add(0, @intCast(line), rule);
    }
    store.select_batch();
    try std.testing.expectEqual(10, store.batch_len);
    for (store.findings[0..10], 0..) |finding, index| {
        try std.testing.expect(store.visible(finding));
        const expected: model.Rule = if (index < 5) .allocation else .assertions;
        try std.testing.expectEqual(expected, finding.rule);
    }
    try std.testing.expect(!store.visible(store.findings[10]));
    store.mode = .agentic;
    for (store.findings[0..store.count]) |finding| try std.testing.expect(store.visible(finding));
}

test "partial fixes do not refill the batch, final fix advances to the next ten" {
    const store = try fixture();
    defer std.testing.allocator.destroy(store);
    for (0..25) |line| try store.add(0, @intCast(line), .allocation);
    store.select_batch();
    store.clear_document(0);
    for (1..25) |line| try store.add(0, @intCast(line), .allocation);
    store.select_batch();
    try std.testing.expectEqual(9, store.batch_len);
    try std.testing.expect(!store.visible(store.findings[9]));
    store.clear_document(0);
    for (10..25) |line| try store.add(0, @intCast(line), .allocation);
    store.select_batch();
    try std.testing.expectEqual(10, store.batch_len);
    try std.testing.expect(store.visible(store.findings[0]));
    try std.testing.expectEqual(10, store.findings[0].line);
}

test "line insertions preserve active finding identities" {
    const store = try fixture();
    defer std.testing.allocator.destroy(store);
    for (0..25) |line| try store.add(0, @intCast(line), .allocation);
    store.select_batch();
    const identities = store.batch;
    var buffer: [4096]u8 = undefined;
    const changed = try std.fmt.bufPrint(&buffer, "\n{s}", .{store.documents[0].text()});
    try store.documents[0].set_text(changed, 2);
    store.clear_document(0);
    for (1..26) |line| try store.add(0, @intCast(line), .allocation);
    store.select_batch();
    try std.testing.expectEqualSlices(u64, &identities, &store.batch);
}

test "one human budget spans multiple documents" {
    const store = try fixture();
    defer std.testing.allocator.destroy(store);
    const second = try store.document_index("file:///project/second.c");
    try store.documents[second].set_text(store.documents[0].text(), 1);
    for (0..12) |line| {
        try store.add(0, @intCast(line), .assertions);
        try store.add(second, @intCast(line), .allocation);
    }
    store.select_batch();
    var visible: usize = 0;
    for (store.findings[0..store.count]) |finding| {
        if (!store.visible(finding)) continue;
        visible += 1;
        try std.testing.expectEqual(second, finding.document);
    }
    try std.testing.expectEqual(10, visible);
}

test "line width counts tabs as four columns and UTF-8 sequences as one" {
    const store = try fixture();
    defer std.testing.allocator.destroy(store);
    store.count = 0;
    // Lines of 100 and 101 columns made of a tab and ASCII, then 101 emoji.
    var buffer: [1024]u8 = undefined;
    var writer = std.Io.Writer.fixed(&buffer);
    try writer.writeByte('\t');
    try writer.splatByteAll('x', 96);
    try writer.writeAll("\n\t");
    try writer.splatByteAll('x', 97);
    try writer.writeByte('\n');
    for (0..101) |_| try writer.writeAll("😀");
    try store.documents[0].set_text(writer.buffered(), 1);
    try store.review_line_width(0);
    try std.testing.expectEqual(2, store.count);
    try std.testing.expectEqual(1, store.findings[0].line);
    try std.testing.expectEqual(2, store.findings[1].line);
    try std.testing.expectEqual(4, model.utf16_length("a😀b"));
}

test "protocol has bounded nesting and handles escaped brackets" {
    try protocol.check_depth("{\"text\":\"\\\"{}[]\"}");
    try std.testing.expectError(error.InvalidJson, protocol.check_depth("{"));
    const too_deep: [65]u8 = @splat('[');
    try std.testing.expectError(error.JsonTooDeep, protocol.check_depth(&too_deep));
}

test "source line index is transactional and handles CRLF and empty final lines" {
    const store = try fixture();
    defer std.testing.allocator.destroy(store);
    const document = &store.documents[0];
    try document.set_text("one\r\n😀\n", 2);
    try std.testing.expectEqual(3, document.line_count);
    try std.testing.expectEqualStrings("one", document.line(0));
    try std.testing.expectEqualStrings("😀", document.line(1));
    try std.testing.expectEqualStrings("", document.line(2));
    const too_many = try std.testing.allocator.alloc(u8, model.source_lines_max);
    defer std.testing.allocator.free(too_many);
    @memset(too_many, '\n');
    try std.testing.expectError(error.SourceLinesExceeded, document.set_text(too_many, 3));
    try std.testing.expectEqual(2, document.version);
    try std.testing.expectEqualStrings("😀", document.line(1));
}

test "the language list is the registry's, name for name and advisory for advisory" {
    const listed = model.languages();
    try std.testing.expectEqual(registry.all.len, listed.len);
    try std.testing.expect(listed.len > 0);
    for (listed, &registry.all) |info, *descriptor| {
        try std.testing.expectEqualStrings(descriptor.name, info.name);
        try std.testing.expectEqual(descriptor.extensions.len, info.extensions.len);
        for (descriptor.extensions, info.extensions) |expected, actual|
            try std.testing.expectEqualStrings(expected, actual);
        try std.testing.expectEqual(descriptor.advisories.len, info.advisories.len);
        for (descriptor.advisories, info.advisories) |expected, actual|
            try std.testing.expectEqualStrings(expected.label, actual.label);
        // The same descriptor the registry hands to every other front end.
        try expect_language(descriptor.name, try model.language_from_id(descriptor.name));
    }
    // `zibra/languages` serialises this table; 18 entries today, but the count
    // is the registry's, never this test's.
    try std.testing.expectEqual(@as(usize, 18), listed.len);
    try std.testing.expectEqualStrings("c", listed[0].name);
}

test "editor languageIds and file extensions resolve through the registry" {
    try expect_language("ada", try model.language_from_id("ada"));
    try expect_language("java", try model.language_from_id("java"));
    try expect_language("python", try model.language_from_id("py"));
    try expect_language("typescript", try model.language_from_id("tsx"));
    try expect_language("c++", model.language_from_path("x.hxx"));
    try expect_language("c++", model.language_from_path("kernel.cu"));
    try expect_language("ada", model.language_from_path("demo.adb"));
    try expect_language("javascript", model.language_from_path("app.jsx"));
    try expect_language("c", model.language_from_path("legacy.h"));
    // Unknown extensions stay C, as before.
    try expect_language("c", model.language_from_path("notes.nowhere"));
}

/// A descriptor is a compile-time constant, so a module may hold its own copy of
/// it; descriptors are compared by name, never by pointer.
fn expect_language(expected: []const u8, actual: *const model.Language) !void {
    try std.testing.expectEqualStrings(expected, actual.name);
}

test "cpp still resolves, through the alias layer, to the C++ script and flag" {
    for ([_][]const u8{ "cpp", "c++", "C++", "cuda", "cuda-cpp" }) |id| {
        try expect_language("c++", try model.language_from_id(id));
    }
    // The registry's canonical name is `c++`; the LSP's wire spelling stays
    // `cpp` and lands on the same descriptor.
    try std.testing.expectEqualStrings("c++", registry.cpp.name);
    try expect_language("c++", advisory.lookup("cpp").?);
    const selected = rules.invocation(&registry.cpp);
    try std.testing.expectEqualStrings("-C++", rules.flag(&registry.cpp, "example.cpp").?);
    const new_delete = "pe allocation: [new delete]";
    try std.testing.expect(std.mem.indexOf(u8, selected.script, new_delete) != null);
}

test "a Java review carries the GC advisory, and its findings are not suppressed" {
    const java = try model.language_from_id("java");
    try std.testing.expectEqual(@as(usize, 1), java.advisories.len);
    var buffer: [512]u8 = undefined;
    const message = main.advisory_message(&buffer, java, java.advisories[0]);
    try std.testing.expect(std.mem.indexOf(u8, message, "zibra advisory (java)") != null);
    try std.testing.expect(std.mem.indexOf(u8, message, "gc-memory-rules") != null);

    // The review output carries it beside the findings, which are unchanged.
    const store = try fixture();
    defer std.testing.allocator.destroy(store);
    store.documents[0].language = java;
    try store.add(0, 0, .loop_bound);
    var items: [model.document_max * model.advisories_max]main.AdvisoryItem = undefined;
    const reported = main.collect_advisories(store, &items);
    try std.testing.expectEqual(@as(usize, 1), reported.len);
    try std.testing.expectEqualStrings("java", reported[0].language);
    try std.testing.expectEqualStrings("gc-memory-rules", reported[0].label);
    try std.testing.expectEqual(@as(u32, 1), store.count);
    // The advisory did not change how Java is reviewed.
    try std.testing.expectEqualStrings("-Java", rules.flag(java, "Main.java").?);
    try std.testing.expect(!rules.reports(rules.text(java), .allocation));
}

test "the engine flag follows the document's extension" {
    const objective_c = registry.byName("objective-c").?;
    const cpp = registry.byName("c++").?;
    const c = registry.byName("c").?;
    // Objective-C++ is one registry language with two token maps.
    try std.testing.expectEqualStrings("-C++", rules.flag(objective_c, "file:///p/view.mm").?);
    try std.testing.expectEqual(
        @as(?[]const u8, null),
        rules.flag(objective_c, "file:///p/view.m"),
    );
    try std.testing.expectEqualStrings("-C++", rules.flag(cpp, "file:///p/view.cpp").?);
    try std.testing.expectEqual(@as(?[]const u8, null), rules.flag(c, "file:///p/view.c"));
    // An extensionless document keeps the language default, never a guess.
    try std.testing.expectEqualStrings("-C++", rules.flag(cpp, "file:///p/view").?);
    try std.testing.expectEqual(@as(?[]const u8, null), rules.flag(objective_c, "file:///p/view"));
    // The review script is the descriptor's, unchanged by the extension: `.mm`
    // still runs Objective-C's script, as it did before the flag was known.
    const selected = rules.invocation(objective_c);
    try std.testing.expectEqualStrings(rules.text(objective_c), selected.script);
    try std.testing.expect(rules.reports(rules.text(objective_c), .allocation));
    try std.testing.expect(std.mem.indexOf(u8, rules.text(objective_c), "[new delete]") == null);
}

test "a C review carries its own manual-memory advisory" {
    const c_descriptor = try model.language_from_id("c");
    try std.testing.expectEqual(@as(usize, 1), c_descriptor.advisories.len);
    try std.testing.expectEqualStrings("manual-memory", c_descriptor.advisories[0].label);
    var buffer: [512]u8 = undefined;
    const message = main.advisory_message(&buffer, c_descriptor, c_descriptor.advisories[0]);
    try std.testing.expect(std.mem.indexOf(u8, message, "manual-memory") != null);
    // The C script reports the static-allocation rule the caveat talks about.
    try std.testing.expect(rules.reports(rules.text(c_descriptor), .allocation));
    try std.testing.expect(rules.invocation(c_descriptor).allocation);
}

test "a language the registry does not describe is an error, not a panic" {
    try std.testing.expectError(error.UnsupportedLanguage, model.language_from_id("cobol"));
    try std.testing.expectError(error.UnsupportedLanguage, model.language_from_id(""));
    try std.testing.expectError(error.UnsupportedLanguage, model.language_from_id("plain text"));
    try std.testing.expectError(error.UnsupportedLanguage, model.language_from_id("fortran"));
}

test "the seven languages the LSP restored resolve and keep reviewing" {
    // Editor spellings seen in VS Code, Neovim, Helix and Zed.
    const ids = [_]struct { id: []const u8, name: []const u8 }{
        .{ .id = "objective-c", .name = "objective-c" },
        .{ .id = "objc", .name = "objective-c" },
        .{ .id = "objective-cpp", .name = "objective-c" },
        .{ .id = "zig", .name = "zig" },
        .{ .id = "odin", .name = "odin" },
        .{ .id = "d", .name = "d" },
        .{ .id = "csharp", .name = "csharp" },
        .{ .id = "cs", .name = "csharp" },
        .{ .id = "kotlin", .name = "kotlin" },
        .{ .id = "kt", .name = "kotlin" },
        .{ .id = "swift", .name = "swift" },
    };
    for (ids) |entry| try expect_language(entry.name, try model.language_from_id(entry.id));
    // File extensions resolve to the same descriptors, `.m`/`.mm` included.
    const paths = [_]struct { path: []const u8, name: []const u8 }{
        .{ .path = "objc.m", .name = "objective-c" },
        .{ .path = "objcpp.mm", .name = "objective-c" },
        .{ .path = "main.zig", .name = "zig" },
        .{ .path = "demo.odin", .name = "odin" },
        .{ .path = "app.d", .name = "d" },
        .{ .path = "iface.di", .name = "d" },
        .{ .path = "Program.cs", .name = "csharp" },
        .{ .path = "Main.kt", .name = "kotlin" },
        .{ .path = "App.swift", .name = "swift" },
    };
    for (paths) |entry| try expect_language(entry.name, model.language_from_path(entry.path));
    // Objective-C and the six others keep the C token map, as before; only
    // Objective-C++ (`.mm`) differs, and that is a path question.
    for ([_][]const u8{ "objective-c", "zig", "odin", "d", "csharp", "kotlin", "swift" }) |name| {
        const descriptor = registry.byName(name).?;
        // Its primary extension: `.m` for Objective-C, `.zig`, `.odin`, …
        var buffer: [64]u8 = undefined;
        const path = try std.fmt.bufPrint(&buffer, "file.{s}", .{descriptor.extensions[0]});
        try std.testing.expectEqual(@as(?[]const u8, null), rules.flag(descriptor, path));
        try std.testing.expect(descriptor.advisories.len > 0);
    }
}

test "the restored languages keep their pre-refactor review scripts" {
    const manual = [_][]const u8{ "objective-c", "zig", "odin" };
    for (manual) |name| {
        const selected = rules.invocation(registry.byName(name).?);
        try std.testing.expect(selected.allocation);
        try std.testing.expect(rules.reports(selected.script, .allocation));
    }
    // Objective-C adds its method rules to the C memory rules.
    const objective_c = registry.byName("objective-c").?;
    try std.testing.expect(rules.reports(rules.text(objective_c), .unsafe_call));
    // The garbage-collected or ARC languages carry no allocation rule.
    for ([_][]const u8{ "d", "csharp", "kotlin", "swift" }) |name| {
        const selected = rules.invocation(registry.byName(name).?);
        try std.testing.expect(!selected.allocation);
        try std.testing.expect(!rules.reports(selected.script, .allocation));
    }
    // D and C# keep their explicit-integer rule, Swift its own, Kotlin loops.
    for ([_][]const u8{ "d", "csharp", "swift" }) |name| {
        const script = rules.text(registry.byName(name).?);
        try std.testing.expect(rules.reports(script, .explicit_integer));
    }
    try std.testing.expect(rules.reports(rules.text(registry.byName("kotlin").?), .loop_bound));
}

test "static-allocation rules apply only to manual memory management" {
    for (model.languages()) |info| {
        const descriptor = registry.byName(info.name).?;
        const selected = rules.invocation(descriptor);
        const reports = rules.reports(selected.script, .allocation);
        try std.testing.expectEqual(selected.allocation, reports);
        // Every registry language resolves, with or without a row of its own.
        try std.testing.expect(selected.script.len > 0);
        try std.testing.expect(!rules.reports(selected.script, .line_width));
    }
    try std.testing.expect(!rules.invocation(&registry.rust).allocation);
    try std.testing.expect(!rules.invocation(&registry.go).allocation);
    for ([_][]const u8{ "c", "c++", "ada" }) |name| {
        try std.testing.expect(rules.invocation(registry.byName(name).?).allocation);
    }
    for ([_][]const u8{ "java", "python", "rust", "go", "javascript", "typescript" }) |name| {
        try std.testing.expect(!rules.invocation(registry.byName(name).?).allocation);
    }
}

test "C and C++ rule scripts keep the previous engine rules" {
    // The C script is the previous built-in script's rules in fragment order; C++
    // appends the same `new`/`delete` rule as before.
    for ([_][]const u8{
        "pe allocation: [malloc calloc realloc free] (",
        "pe unsafe_call: [gets strcpy strcat sprintf] (",
        "pe assertions: @ident ( .* ) { ^assert* }",
        "pe assertions: @ident ( .* ) { ^assert* assert ^assert* }",
        "pe loop_bound: while ( [1 true] )",
        "pe loop_bound: for ( \\; \\; )",
        "pe explicit_integer: [int long short]",
        "pe recursion: x:@ident ( .* ) { .* :x ( .* ) .* }",
        "pe function_length: @ident ( .* ) { .* } @6 (.range >= 70)",
    }) |line| {
        try std.testing.expect(std.mem.indexOf(u8, rules.text(&registry.c), line) != null);
    }
    try std.testing.expect(std.mem.indexOf(u8, rules.text(&registry.c), "[new delete]") == null);
    const cpp_rule = "pe allocation: [new delete]";
    try std.testing.expect(std.mem.indexOf(u8, rules.text(&registry.cpp), cpp_rule) != null);
}
