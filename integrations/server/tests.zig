// SPDX-License-Identifier: Apache-2.0
const std = @import("std");
const model = @import("model.zig");
const rules = @import("rules.zig");
const protocol = @import("protocol.zig");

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

test "language identifiers and file extensions select the language" {
    const Language = model.Language;
    try std.testing.expectEqual(Language.zig, Language.from_id("zig").?);
    try std.testing.expectEqual(Language.cpp, Language.from_id("cpp").?);
    try std.testing.expectEqual(Language.objective_c, Language.from_id("objc").?);
    try std.testing.expectEqual(Language.csharp, Language.from_id("cs").?);
    try std.testing.expectEqual(Language.python, Language.from_id("python").?);
    try std.testing.expectEqual(null, Language.from_id("plaintext"));
    try std.testing.expectEqual(Language.zig, Language.from_path("src/main.zig"));
    try std.testing.expectEqual(Language.cpp, Language.from_path("x.hxx"));
    try std.testing.expectEqual(Language.ada, Language.from_path("demo.adb"));
    try std.testing.expectEqual(Language.odin, Language.from_path("main.odin"));
    try std.testing.expectEqual(Language.rust, Language.from_path("lib.rs"));
    try std.testing.expectEqual(Language.objective_cpp, Language.from_path("view.mm"));
    try std.testing.expectEqual(Language.c, Language.from_path("legacy.h"));
}

test "static-allocation rules apply only to manual memory management" {
    const Language = model.Language;
    for (std.enums.values(Language)) |language| {
        const manual = language.memory() == .manual;
        try std.testing.expectEqual(manual, rules.reports(rules.text(language), .allocation));
    }
    try std.testing.expectEqual(model.Memory.ownership, Language.rust.memory());
    for ([_]Language{ .go, .java, .csharp, .python, .javascript, .kotlin, .swift, .d }) |language| {
        try std.testing.expectEqual(model.Memory.garbage_collected, language.memory());
    }
    for ([_]Language{ .c, .cpp, .objective_c, .zig, .ada, .odin }) |language| {
        try std.testing.expectEqual(model.Memory.manual, language.memory());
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
        try std.testing.expect(std.mem.indexOf(u8, rules.text(.c), line) != null);
    }
    try std.testing.expect(std.mem.indexOf(u8, rules.text(.c), "[new delete]") == null);
    const cpp_rule = "pe allocation: [new delete]";
    try std.testing.expect(std.mem.indexOf(u8, rules.text(.cpp), cpp_rule) != null);
}
