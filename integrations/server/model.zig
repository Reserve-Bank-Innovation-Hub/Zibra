// SPDX-License-Identifier: Apache-2.0
const std = @import("std");
const assert = std.debug.assert;

pub const document_max = 64;
pub const source_bytes_max = 1024 * 1024;
pub const source_lines_max = 65536;
pub const finding_max = 16384;
pub const uri_bytes_max = 8192;
pub const Mode = enum { human, agentic };

/// How a language manages heap memory. The static-allocation rule (reserve memory
/// during initialization) applies only to manual memory management; ownership-
/// managed (Rust) and garbage-collected or reference-counted languages are exempt.
pub const Memory = enum { manual, ownership, garbage_collected };

/// Reviewed languages. Every language is analyzed by the Cobra engine with
/// per-language rules (see rules.zig); only line width is checked outside it.
pub const Language = enum {
    c,
    cpp,
    objective_c,
    objective_cpp,
    zig,
    ada,
    odin,
    rust,
    go,
    d,
    java,
    csharp,
    kotlin,
    swift,
    javascript,
    typescript,
    python,

    /// LSP `languageId` spellings used by VS Code, Neovim (file types), Helix and Zed.
    const ids = [_]struct { []const u8, Language }{
        .{ "c", .c },
        .{ "c++", .cpp },
        .{ "cpp", .cpp },
        .{ "cuda-cpp", .cpp },
        .{ "cuda", .cpp },
        .{ "objective-c", .objective_c },
        .{ "objc", .objective_c },
        .{ "objective-cpp", .objective_cpp },
        .{ "objcpp", .objective_cpp },
        .{ "zig", .zig },
        .{ "ada", .ada },
        .{ "odin", .odin },
        .{ "rust", .rust },
        .{ "go", .go },
        .{ "d", .d },
        .{ "java", .java },
        .{ "csharp", .csharp },
        .{ "cs", .csharp },
        .{ "c-sharp", .csharp },
        .{ "kotlin", .kotlin },
        .{ "swift", .swift },
        .{ "javascript", .javascript },
        .{ "js", .javascript },
        .{ "javascriptreact", .javascript },
        .{ "jsx", .javascript },
        .{ "typescript", .typescript },
        .{ "typescriptreact", .typescript },
        .{ "tsx", .typescript },
        .{ "python", .python },
    };

    /// File extensions for the `--review` CLI.
    const extensions = [_]struct { []const u8, Language }{
        .{ ".zig", .zig },
        .{ ".cpp", .cpp },
        .{ ".cc", .cpp },
        .{ ".cxx", .cpp },
        .{ ".c++", .cpp },
        .{ ".hpp", .cpp },
        .{ ".hh", .cpp },
        .{ ".hxx", .cpp },
        .{ ".h++", .cpp },
        .{ ".cu", .cpp },
        .{ ".cuh", .cpp },
        .{ ".m", .objective_c },
        .{ ".mm", .objective_cpp },
        .{ ".adb", .ada },
        .{ ".ads", .ada },
        .{ ".ada", .ada },
        .{ ".odin", .odin },
        .{ ".rs", .rust },
        .{ ".go", .go },
        .{ ".d", .d },
        .{ ".di", .d },
        .{ ".java", .java },
        .{ ".cs", .csharp },
        .{ ".kt", .kotlin },
        .{ ".kts", .kotlin },
        .{ ".swift", .swift },
        .{ ".js", .javascript },
        .{ ".mjs", .javascript },
        .{ ".cjs", .javascript },
        .{ ".jsx", .javascript },
        .{ ".ts", .typescript },
        .{ ".mts", .typescript },
        .{ ".cts", .typescript },
        .{ ".tsx", .typescript },
        .{ ".py", .python },
        .{ ".pyi", .python },
    };

    pub fn from_id(id: []const u8) ?Language {
        for (ids) |entry| if (std.mem.eql(u8, id, entry[0])) return entry[1];
        return null;
    }

    /// Unknown extensions are C, as before, so existing invocations keep their meaning.
    pub fn from_path(path: []const u8) Language {
        for (extensions) |entry| if (std.mem.endsWith(u8, path, entry[0])) return entry[1];
        return .c;
    }

    pub fn memory(language: Language) Memory {
        return switch (language) {
            .c, .cpp, .objective_c, .objective_cpp, .zig, .ada, .odin => .manual,
            .rust => .ownership,
            .go,
            .d,
            .java,
            .csharp,
            .kotlin,
            .swift,
            .javascript,
            .typescript,
            .python,
            => .garbage_collected,
        };
    }

    /// The engine's token map for the language. Languages without their own map
    /// use the default C map, whose tokens cover C-like syntax.
    pub fn engine_flag(language: Language) ?[]const u8 {
        return switch (language) {
            .cpp, .objective_cpp => "-C++",
            .ada => "-Ada",
            .java => "-Java",
            .python => "-Python",
            else => null,
        };
    }

    comptime {
        @setEvalBranchQuota(10_000);
        // Every language is reachable from an editor and from the CLI.
        for (std.enums.values(Language)) |language| {
            var by_id = false;
            for (ids) |entry| by_id = by_id or entry[1] == language;
            var by_extension = language == .c;
            for (extensions) |entry| by_extension = by_extension or entry[1] == language;
            assert(by_id);
            assert(by_extension);
        }
    }
};
pub const Category = enum { memory, assertions, loop_bounds, explicitness, other };
pub const Rule = enum {
    allocation,
    assertions,
    loop_bound,
    explicit_integer,
    explicit_options,
    recursion,
    function_length,
    line_width,
    snake_case,
    unsafe_call,

    pub fn category(rule: Rule) Category {
        return switch (rule) {
            .allocation, .unsafe_call => .memory,
            .assertions => .assertions,
            .loop_bound => .loop_bounds,
            .explicit_integer, .explicit_options => .explicitness,
            else => .other,
        };
    }

    pub fn message(rule: Rule) []const u8 {
        return switch (rule) {
            .allocation => "Review allocation lifetime: reserve memory during initialization.",
            .assertions => "Review function invariants: fewer than two direct assertions.",
            .loop_bound => "Make the loop's work bound and exhaustion behavior explicit.",
            .explicit_integer => "Review integer width: prefer explicit sizes for stored values.",
            .explicit_options => "Review empty call options: specify settings explicitly.",
            .recursion => "Replace recursion with explicit bounded state.",
            .function_length => "Function exceeds 70 physical lines.",
            .line_width => "Line exceeds 100 columns.",
            .snake_case => "Use snake_case for function names.",
            .unsafe_call => "Review buffer capacity and termination for this memory operation.",
        };
    }
};

pub const Finding = struct {
    document: u16,
    line: u32,
    rule: Rule,
    identity: u64,
    base_identity: u64,
};

pub const Document = struct {
    used: bool = false,
    open: bool = false,
    uri: [uri_bytes_max]u8 = undefined,
    uri_len: u16 = 0,
    source: [source_bytes_max + 1]u8 = undefined,
    source_len: u32 = 0,
    line_starts: [source_lines_max]u32 = undefined,
    line_count: u32 = 0,
    version: i64 = 0,
    analyzed_version: i64 = 0,
    analysis_error: ?[]const u8 = null,
    language: Language = .c,

    pub fn uri_slice(document: *const Document) []const u8 {
        return document.uri[0..document.uri_len];
    }

    pub fn text(document: *const Document) [:0]const u8 {
        assert(document.source_len <= source_bytes_max);
        assert(document.source[document.source_len] == 0);
        return document.source[0..document.source_len :0];
    }

    pub fn set_text(document: *Document, source: []const u8, version: i64) !void {
        if (source.len > source_bytes_max) return error.SourceTooLarge;
        if (!std.unicode.utf8ValidateSlice(source)) return error.InvalidUtf8;
        const count = std.mem.count(u8, source, "\n") + 1;
        if (count > source_lines_max) return error.SourceLinesExceeded;
        @memcpy(document.source[0..source.len], source);
        document.source[source.len] = 0;
        document.source_len = @intCast(source.len);
        document.version = version;
        document.line_count = 1;
        document.line_starts[0] = 0;
        for (source, 0..) |byte, offset| {
            if (byte != '\n') continue;
            document.line_starts[document.line_count] = @intCast(offset + 1);
            document.line_count += 1;
        }
        assert(document.line_count == count);
        assert(document.line_count <= source_lines_max);
    }

    /// Zero-based line containing byte `offset`.
    pub fn line_of(document: *const Document, offset: u32) u32 {
        assert(offset <= document.source_len);
        assert(document.line_count > 0);
        var low: u32 = 0;
        var high = document.line_count;
        // At most 65,536 line starts: binary search needs at most 17 iterations.
        for (0..17) |_| {
            if (low == high) return low - 1;
            const middle = low + (high - low) / 2;
            if (document.line_starts[middle] <= offset) low = middle + 1 else high = middle;
        }
        assert(low == high);
        return low - 1;
    }

    pub fn line(document: *const Document, index: u32) []const u8 {
        assert(document.line_count <= source_lines_max);
        if (index >= document.line_count) return "";
        const start = document.line_starts[index];
        const end = if (index + 1 < document.line_count)
            document.line_starts[index + 1] - 1
        else
            document.source_len;
        assert(start <= end);
        return std.mem.trimEnd(u8, document.source[start..end], "\r");
    }
};

pub const Store = struct {
    documents: [document_max]Document = @splat(.{}),
    findings: [finding_max]Finding = undefined,
    count: u32 = 0,
    batch: [10]u64 = undefined,
    batch_len: u8 = 0,
    mode: Mode = .human,

    pub fn find_document(store: *const Store, uri: []const u8) ?u16 {
        for (&store.documents, 0..) |*document, index| {
            if (document.used and std.mem.eql(u8, document.uri_slice(), uri))
                return @intCast(index);
        }
        return null;
    }

    pub fn document_index(store: *Store, uri: []const u8) !u16 {
        if (uri.len == 0 or uri.len > uri_bytes_max) return error.InvalidUri;
        var unused: ?u16 = null;
        for (&store.documents, 0..) |*document, index| {
            if (document.used) {
                if (std.mem.eql(u8, document.uri_slice(), uri)) return @intCast(index);
            } else if (unused == null) unused = @intCast(index);
        }
        const index = unused orelse return error.DocumentCapacityExceeded;
        const document = &store.documents[index];
        @memcpy(document.uri[0..uri.len], uri);
        document.uri_len = @intCast(uri.len);
        document.used = true;
        document.source[0] = 0;
        return index;
    }

    pub fn clear_document(store: *Store, index: u16) void {
        assert(index < document_max);
        assert(store.count <= finding_max);
        var retained: u32 = 0;
        for (store.findings[0..store.count]) |finding| {
            if (finding.document == index) continue;
            store.findings[retained] = finding;
            retained += 1;
        }
        store.count = retained;
    }

    pub fn add(store: *Store, index: u16, line: u32, rule: Rule) !void {
        assert(index < document_max);
        assert(store.documents[index].used);
        for (store.findings[0..store.count]) |finding| {
            if (finding.document == index and finding.line == line and finding.rule == rule) return;
        }
        if (store.count == finding_max) return error.FindingCapacityExceeded;
        const identity = finding_identity(&store.documents[index], line, rule);
        var occurrence: u64 = 0;
        for (store.findings[0..store.count]) |finding| {
            if (finding.document != index or finding.rule != rule) continue;
            if (finding.base_identity == identity)
                occurrence += 1;
        }
        store.findings[store.count] = .{
            .document = index,
            .line = line,
            .rule = rule,
            .identity = std.hash.Wyhash.hash(identity, std.mem.asBytes(&occurrence)),
            .base_identity = identity,
        };
        store.count += 1;
    }

    /// Line width is a property of the text, not of a language, so it is the one
    /// check made outside the engine. A tab counts as four columns and a UTF-8
    /// sequence as one.
    pub fn review_line_width(store: *Store, index: u16) !void {
        assert(index < document_max);
        const document = &store.documents[index];
        assert(document.used);
        assert(document.line_count <= source_lines_max);
        for (0..document.line_count) |line_index| {
            const start = document.line_starts[line_index];
            const end = if (line_index + 1 < document.line_count)
                document.line_starts[line_index + 1] - 1
            else
                document.source_len;
            var columns: u32 = 0;
            for (document.source[start..end]) |byte| {
                columns += if (byte == '\t') 4 else @as(u32, @intFromBool(byte & 0xc0 != 0x80));
            }
            if (columns > 100) try store.add(index, @intCast(line_index), .line_width);
        }
    }

    pub fn select_batch(store: *Store) void {
        assert(store.batch_len <= 10);
        assert(store.count <= finding_max);
        std.mem.sort(Finding, store.findings[0..store.count], store, finding_less);
        if (store.mode == .agentic) return;
        // A partially resolved batch stays fixed. It is never topped up one item at a time.
        var retained: u8 = 0;
        for (store.batch[0..store.batch_len]) |identity| {
            for (store.findings[0..store.count]) |finding| {
                if (identity != finding.identity) continue;
                store.batch[retained] = identity;
                retained += 1;
                break;
            }
        }
        store.batch_len = retained;
        if (retained > 0) return;
        for (store.findings[0..@min(store.count, 10)]) |finding| {
            store.batch[store.batch_len] = finding.identity;
            store.batch_len += 1;
        }
    }

    pub fn visible(store: *const Store, finding: Finding) bool {
        if (store.mode == .agentic) return true;
        for (store.batch[0..store.batch_len]) |identity| {
            if (identity == finding.identity) return true;
        }
        return false;
    }
};

fn finding_less(store: *Store, left: Finding, right: Finding) bool {
    const left_category = @backingInt(left.rule.category());
    const right_category = @backingInt(right.rule.category());
    if (left_category != right_category) return left_category < right_category;
    const path_order = std.mem.order(
        u8,
        store.documents[left.document].uri_slice(),
        store.documents[right.document].uri_slice(),
    );
    if (path_order != .eq) return path_order == .lt;
    if (left.line != right.line) return left.line < right.line;
    return @backingInt(left.rule) < @backingInt(right.rule);
}

fn finding_identity(document: *const Document, line: u32, rule: Rule) u64 {
    var hash = std.hash.Wyhash.init(@backingInt(rule));
    hash.update(document.uri_slice());
    // Ignore whitespace so inserting lines and reformatting do not churn the active batch.
    for (document.line(line)) |byte| {
        if (!std.ascii.isWhitespace(byte)) hash.update(&.{byte});
    }
    return hash.final();
}

pub fn source_line(source: []const u8, wanted: u32) []const u8 {
    var lines = std.mem.splitScalar(u8, source, '\n');
    for (0..source.len + 1) |index| {
        const line = lines.next() orelse return "";
        if (index == wanted) return std.mem.trimEnd(u8, line, "\r");
    }
    unreachable;
}

pub fn utf16_length(source: []const u8) u32 {
    var view = std.unicode.Utf8View.init(source) catch return 0;
    var iterator = view.iterator();
    var length: u32 = 0;
    for (0..source.len) |_| {
        const codepoint = iterator.nextCodepoint() orelse break;
        length += if (codepoint > 0xffff) @as(u32, 2) else 1;
    }
    return length;
}
