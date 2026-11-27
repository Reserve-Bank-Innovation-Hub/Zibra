// SPDX-License-Identifier: Apache-2.0

//! Session state for the web parity UI: the open file list (the GUI's f_log),
//! pattern sets (pnm2nr/ptitle/pn2pe), command history (h_log), the last
//! result text (r_log) and the Options.. settings.
//!
//! Everything lives in memory for the lifetime of `zibra-web`; the GUI has the
//! same lifetime model (one icobra process). Files are stored by base name and
//! re-written into the engine work directory on demand, so the engine always
//! analyses exactly what the page shows.

const std = @import("std");
const assert = std.debug.assert;
const engine = @import("engine.zig");
// `lang.registry` / `lang.advisory` are `src/lang/registry.zig` and
// `src/lang/advisory.zig`, reached through the shared `front` module root so
// this file and the core share one `Language` type. There is no language table
// here.
const front = @import("front");
const core = front.core;
const lang = front.lang;

pub const history_max = 1000;

pub const Origin = enum { opened, pasted, uploaded };

/// The registry's descriptor for `path`'s extension, or C when the registry
/// has none (Cobra's default, as before). `src/lang/registry.zig` decides and
/// `src/lang/advisory.zig` answers the caveats, so a language added to the
/// registry appears in the UI's label, detection and advisories without a
/// `web/` change.
pub fn language_for_path(path: []const u8) *const lang.Language {
    assert(path.len > 0);
    const extension = std.fs.path.extension(path);
    return lang.registry.byExtension(extension) orelse &lang.registry.c;
}

pub const File = struct {
    name: []const u8,
    /// Absolute path when the file was opened from disk; null for pasted text.
    path: ?[]const u8,
    source: []const u8,
    language: *const lang.Language,
    origin: Origin,

    /// The caveats this file's language reports; never used to filter results.
    pub fn advisories(file: File) []const core.Advisory {
        assert(file.name.len > 0);
        return file.language.advisories;
    }

    pub fn line_count(file: File) usize {
        assert(file.source.len <= engine.max_stdout);
        if (file.source.len == 0) return 1;
        var lines: usize = 0;
        for (file.source) |byte| {
            if (byte == '\n') lines += 1;
        }
        // A trailing newline terminates the last line instead of starting one.
        if (file.source[file.source.len - 1] != '\n') lines += 1;
        return lines;
    }
};

pub const SetOrigin = enum { defined, file, operation };

pub const SetOp = enum { set_union, set_difference, set_intersection };

pub fn symbol(op: SetOp) []const u8 {
    assert(@backingInt(op) <= @backingInt(SetOp.set_intersection));
    return switch (op) {
        .set_union => "+",
        .set_difference => "-",
        .set_intersection => "&",
    };
}

pub fn parse_op(text: []const u8) ?SetOp {
    assert(text.len <= engine.max_stdout);
    if (std.mem.eql(u8, text, "+") or std.mem.eql(u8, text, "union")) return .set_union;
    if (std.mem.eql(u8, text, "-") or std.mem.eql(u8, text, "difference")) return .set_difference;
    if (std.mem.eql(u8, text, "&") or std.mem.eql(u8, text, "intersection"))
        return .set_intersection;
    return null;
}

pub const Operation = struct {
    lhs: []const u8,
    rhs: []const u8,
    op: SetOp,
};

pub const PatternSet = struct {
    name: []const u8,
    /// Search pattern for a `pe name: pattern` set; empty for a `ps` result.
    pattern: []const u8,
    title: []const u8,
    origin: SetOrigin,
    /// Present when the set is the result of a `ps target = lhs op rhs`.
    operation: ?Operation = null,
};

pub const Theme = enum { light, dark };

pub const Options = struct {
    /// Options.. Show Predefined Checks (the six query buttons).
    predefined_checks: bool = true,
    /// Options.. Display Line Numbers.
    line_numbers: bool = true,
    /// Options.. Invert B/W.
    theme: Theme = .dark,
};

pub const App = struct {
    allocator: std.mem.Allocator,
    engine: engine.Engine,
    files: std.ArrayListUnmanaged(File) = .empty,
    patterns: std.ArrayListUnmanaged(PatternSet) = .empty,
    history: std.ArrayListUnmanaged([]const u8) = .empty,
    options: Options = .{},
    results: ?[]const u8 = null,
    /// Base name of the file the page last worked on.
    current: ?[]const u8 = null,

    pub fn init(context: std.process.Init, engine_override: ?[]const u8) !App {
        if (engine_override) |path| assert(path.len > 0);
        return .{
            .allocator = context.gpa,
            .engine = try engine.Engine.init(context, engine_override),
        };
    }

    pub fn deinit(app: *App) void {
        assert(app.files.items.len <= app.files.capacity);
        assert(app.patterns.items.len <= app.patterns.capacity);
        assert(app.history.items.len <= app.history.capacity);
        app.engine.deinit();
        app.files.deinit(app.allocator);
        app.patterns.deinit(app.allocator);
        app.history.deinit(app.allocator);
    }

    pub fn find_file(app: *App, name: []const u8) ?*File {
        assert(name.len <= engine.max_stdout);
        for (app.files.items) |*file| {
            if (std.mem.eql(u8, file.name, name)) return file;
        }
        return null;
    }

    /// Adds or replaces an entry, exactly like opening the same name twice in
    /// the GUI's file log.
    pub fn add_file(
        app: *App,
        name: []const u8,
        path: ?[]const u8,
        source: []const u8,
        origin: Origin,
    ) !*File {
        assert(name.len > 0);
        const owned_name = try app.allocator.dupe(u8, name);
        const owned_path = if (path) |value| try app.allocator.dupe(u8, value) else null;
        const owned_source = try app.allocator.dupe(u8, source);
        const language = language_for_path(name);
        if (app.find_file(name)) |file| {
            file.path = owned_path;
            file.source = owned_source;
            file.language = language;
            file.origin = origin;
            app.current = file.name;
            return file;
        }
        try app.files.append(app.allocator, .{
            .name = owned_name,
            .path = owned_path,
            .source = owned_source,
            .language = language,
            .origin = origin,
        });
        app.current = app.files.items[app.files.items.len - 1].name;
        return &app.files.items[app.files.items.len - 1];
    }

    pub fn record(app: *App, command: []const u8) !void {
        assert(app.history.items.len <= history_max);
        assert(command.len <= engine.max_stdout);
        if (command.len == 0) return;
        if (app.history.items.len == history_max) {
            _ = app.history.orderedRemove(0);
        }
        try app.history.append(app.allocator, try app.allocator.dupe(u8, command));
    }

    pub fn set_results(app: *App, text: []const u8) !void {
        assert(text.len <= engine.max_stdout);
        app.results = try app.allocator.dupe(u8, text);
    }

    pub fn find_pattern(app: *App, name: []const u8) ?*PatternSet {
        assert(name.len <= engine.max_stdout);
        for (app.patterns.items) |*set| {
            if (std.mem.eql(u8, set.name, name)) return set;
        }
        return null;
    }

    pub fn define_pattern(
        app: *App,
        name: []const u8,
        pattern: []const u8,
        title: []const u8,
        origin: SetOrigin,
    ) !*PatternSet {
        assert(engine.valid_set_name(name));
        assert(engine.valid_pattern(pattern));
        const owned_pattern = try app.allocator.dupe(u8, pattern);
        const owned_title = try app.allocator.dupe(u8, if (title.len > 0) title else name);
        if (app.find_pattern(name)) |set| {
            set.pattern = owned_pattern;
            set.title = owned_title;
            set.origin = origin;
            set.operation = null;
            return set;
        }
        try app.patterns.append(app.allocator, .{
            .name = try app.allocator.dupe(u8, name),
            .pattern = owned_pattern,
            .title = owned_title,
            .origin = origin,
        });
        return &app.patterns.items[app.patterns.items.len - 1];
    }

    /// `ps <target> = <lhs> <op> <rhs>`: the GUI's do_setop, kept as an
    /// operation so the set can be replayed without the engine's process.
    pub fn define_operation(
        app: *App,
        target: []const u8,
        lhs: []const u8,
        rhs: []const u8,
        op: SetOp,
        title: []const u8,
    ) !*PatternSet {
        assert(engine.valid_set_name(target));
        const operation: Operation = .{
            .lhs = try app.allocator.dupe(u8, lhs),
            .rhs = try app.allocator.dupe(u8, rhs),
            .op = op,
        };
        const owned_title = try app.allocator.dupe(u8, if (title.len > 0) title else target);
        if (app.find_pattern(target)) |set| {
            set.operation = operation;
            set.title = owned_title;
            set.origin = .operation;
            set.pattern = "";
            return set;
        }
        try app.patterns.append(app.allocator, .{
            .name = try app.allocator.dupe(u8, target),
            .pattern = "",
            .title = owned_title,
            .origin = .operation,
            .operation = operation,
        });
        return &app.patterns.items[app.patterns.items.len - 1];
    }

    pub fn restore(app: *App, name: []const u8, saved: ?PatternSet) void {
        assert(name.len <= engine.max_stdout);
        if (saved) |set| assert(engine.valid_set_name(set.name));
        _ = app.delete_pattern(name);
        if (saved) |set| app.patterns.append(app.allocator, set) catch {};
    }

    pub fn retitle(app: *App, name: []const u8, title: []const u8) !void {
        assert(name.len <= engine.max_stdout);
        assert(title.len <= engine.max_stdout);
        const set = app.find_pattern(name) orelse return error.UnknownSet;
        set.title = try app.allocator.dupe(u8, if (title.len > 0) title else name);
    }

    pub fn delete_pattern(app: *App, name: []const u8) bool {
        assert(name.len <= engine.max_stdout);
        for (app.patterns.items, 0..) |set, index| {
            if (!std.mem.eql(u8, set.name, name)) continue;
            _ = app.patterns.orderedRemove(index);
            return true;
        }
        return false;
    }

    /// Replays every set definition in creation order up to `name`, then shows
    /// it with `dp` (Context/Tokens/Marked) or `ps json` (JSON view).
    pub fn pattern_commands(
        app: *App,
        allocator: std.mem.Allocator,
        name: []const u8,
        view: engine.View,
    ) ![]const u8 {
        assert(name.len <= engine.max_stdout);
        if (app.find_pattern(name) == null) return error.UnknownSet;
        var list: std.ArrayListUnmanaged(u8) = .empty;
        errdefer list.deinit(allocator);
        for (app.patterns.items) |set| {
            try append_set(&list, set, allocator);
            if (std.mem.eql(u8, set.name, name)) break;
        }
        if (view == .json) {
            try list.print(allocator, "ps json {s}", .{name});
        } else {
            try list.print(allocator, "dp {s}", .{name});
        }
        return list.toOwnedSlice(allocator);
    }

    pub fn export_patterns(app: *App, allocator: std.mem.Allocator) ![]const u8 {
        assert(app.patterns.items.len <= app.patterns.capacity);
        var list: std.ArrayListUnmanaged(u8) = .empty;
        errdefer list.deinit(allocator);
        for (app.patterns.items) |set| {
            if (set.operation) |operation| {
                try list.print(allocator, "ps {s} = {s} {s} {s}\n", .{
                    set.name, operation.lhs, symbol(operation.op), operation.rhs,
                });
            } else {
                try list.print(allocator, "pe {s}: {s}\n", .{ set.name, set.pattern });
            }
            try list.print(allocator, "ps caption {s} {s}\n", .{ set.name, set.title });
        }
        return list.toOwnedSlice(allocator);
    }

    pub fn export_history(app: *App, allocator: std.mem.Allocator) ![]const u8 {
        assert(app.history.items.len <= history_max);
        var list: std.ArrayListUnmanaged(u8) = .empty;
        errdefer list.deinit(allocator);
        for (app.history.items) |command| {
            try list.print(allocator, "{s}\n", .{command});
        }
        return list.toOwnedSlice(allocator);
    }
};

fn append_set(
    list: *std.ArrayListUnmanaged(u8),
    set: PatternSet,
    allocator: std.mem.Allocator,
) !void {
    if (set.operation) |operation| {
        try list.print(allocator, "ps {s} = {s} {s} {s}; ps caption {s} {s}; ", .{
            set.name, operation.lhs, symbol(operation.op), operation.rhs,
            set.name, set.title,
        });
    } else {
        try list.print(allocator, "pe {s}: {s}; ps caption {s} {s}; ", .{
            set.name, set.pattern, set.name, set.title,
        });
    }
}

pub const ParsedPattern = struct {
    name: []const u8,
    pattern: []const u8 = "",
    title: []const u8 = "",
    lhs: []const u8 = "",
    rhs: []const u8 = "",
    op: ?SetOp = null,
    /// `pe` lines are applied before `ps caption` lines, like load_pats.
    is_caption: bool = false,
};

/// Parses the line forms written by the GUI's save_pats:
/// `pe <name>: <pattern>`, `ps caption <name> <title>` and the set operation
/// form `ps <target> = <lhs> <op> <rhs>`.
pub fn parse_pattern_line(line: []const u8) ?ParsedPattern {
    assert(line.len <= engine.max_stdout);
    const text = std.mem.trim(u8, line, " \t\r");
    if (text.len == 0 or text[0] == '#') return null;
    if (std.mem.startsWith(u8, text, "pe ")) return parse_definition(text["pe ".len..]);
    if (std.mem.startsWith(u8, text, "ps caption "))
        return parse_caption(text["ps caption ".len..]);
    if (std.mem.startsWith(u8, text, "ps ")) return parse_operation(text["ps ".len..]);
    return null;
}

fn parse_definition(rest: []const u8) ?ParsedPattern {
    const colon = std.mem.indexOfScalar(u8, rest, ':') orelse return null;
    const name = std.mem.trim(u8, rest[0..colon], " \t");
    const pattern = std.mem.trim(u8, rest[colon + 1 ..], " \t");
    if (name.len == 0 or pattern.len == 0) return null;
    return .{ .name = name, .pattern = pattern };
}

fn parse_caption(rest: []const u8) ?ParsedPattern {
    const trimmed = std.mem.trim(u8, rest, " \t");
    const space = std.mem.indexOfAny(u8, trimmed, " \t") orelse
        return .{ .name = trimmed, .title = trimmed, .is_caption = true };
    const name = trimmed[0..space];
    const title = std.mem.trim(u8, trimmed[space + 1 ..], " \t");
    if (name.len == 0) return null;
    return .{
        .name = name,
        .title = if (title.len > 0) title else name,
        .is_caption = true,
    };
}

fn parse_operation(rest: []const u8) ?ParsedPattern {
    var fields = std.mem.tokenizeAny(u8, rest, " \t");
    const target = fields.next() orelse return null;
    const equals = fields.next() orelse return null;
    const lhs = fields.next() orelse return null;
    const operator = fields.next() orelse return null;
    const rhs = fields.next() orelse return null;
    if (!std.mem.eql(u8, equals, "=")) return null;
    if (fields.next() != null) return null;
    return .{
        .name = target,
        .lhs = lhs,
        .rhs = rhs,
        .op = parse_op(operator) orelse return null,
    };
}

test "pattern file lines round-trip" {
    const parsed = parse_pattern_line("pe calls: add ( .* ) \\;").?;
    try std.testing.expectEqualStrings("calls", parsed.name);
    try std.testing.expectEqualStrings("add ( .* ) \\;", parsed.pattern);
    try std.testing.expect(!parsed.is_caption);
    const title = parse_pattern_line("ps caption calls Call sites").?;
    try std.testing.expect(title.is_caption);
    try std.testing.expectEqualStrings("Call sites", title.title);
    const op = parse_pattern_line("ps both = calls & defs").?;
    try std.testing.expectEqualStrings("both", op.name);
    try std.testing.expectEqualStrings("calls", op.lhs);
    try std.testing.expectEqual(@as(?SetOp, .set_intersection), op.op);
    try std.testing.expect(parse_pattern_line("q") == null);
}
