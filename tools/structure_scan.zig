// SPDX-License-Identifier: Apache-2.0

//! Deterministic structure checks for TIGER_STYLE.md §Codebase structure.
//!
//! The token-level gate (`tools/tiger_style_scan.zig`) measures function
//! length, line width, assertion density and input validation. This tool
//! measures the rules about *where code lives*, using only the Zig AST and
//! byte counts, so two runs on the same tree print the same rows in the same
//! order:
//!
//! | check | rule |
//! |---|---|
//! | `file_len` | one concept per file, target <= 400 lines |
//! | `doc` | every module opens with the reason it exists |
//! | `pub_surface` | interfaces are explicit and small |
//! | `dup_type` | types live in one root file (same name, two owners) |
//! | `cycle` | the import graph has no cycles |
//! | `layer` | lower layers never import upper layers |
//! | `spawn` | exactly one non-test file starts a process |
//! | `alloc` | allocator growth outside an initializer is a candidate |
//! | `orphan` | every module is reachable from an entry point or test |
//! | `dup_doc` | two modules whose headers repeat the same paragraph |
//!
//! Every check is a *candidate list*, not proof: a row names a file a reviewer
//! must look at. `--gate` fails only on checks whose current baseline is zero
//! (parse errors and layering); `--baseline FILE` turns every check into a
//! delta gate, and `--write-baseline FILE` records the current rows so new
//! violations fail while old ones stay visible. Import cycles, the second
//! spawn seam and the file-length rows already exist in this tree, so they
//! are candidates until that baseline is recorded.
//!
//! Run: `zig run tools/structure_scan.zig -- src main.zig`
//! Gate: `zig run tools/structure_scan.zig -- --gate src main.zig`
const std = @import("std");
const assert = std.debug.assert;
const Ast = std.zig.Ast;

/// Hard bound on scanned files. The tree has ~400 authored Zig files; hitting
/// this bound means the caller passed the wrong root or the helper is being
/// used as a repository-wide crawler, and failing is safer than growing.
const files_max = 4096;
/// Hard bound on printed rows; each row is a review candidate.
const rows_max = 8192;
/// Hard bound on recorded type declarations and cross-file import edges.
const types_max = 16384;
const edges_max = 16384;
/// Hard bound on one file read; authored Zig files are far below this.
const file_bytes_max = 16 * 1024 * 1024;
/// Target file length from TIGER_STYLE.md §Codebase structure.
const file_lines_max = 400;
/// A module header shorter than this, or without a constraint word, is thin.
const doc_chars_min = 120;
/// Module headers are only searched in the file's first lines; `//!` after a
/// declaration is not a module doc comment.
const doc_lines_scan = 128;
/// One doc comment is cut at this many bytes; longer headers add no signal.
const doc_bytes_max = 16 * 1024;
/// Word shingles per module header. A header above this is reviewed by hand.
const shingles_max = 256;
/// Two headers are a duplicate candidate when they share this many shingles
/// and their integer Jaccard score is at least `dup_doc_percent_min`.
const dup_doc_shared_min = 8;
const dup_doc_percent_min = 50;
/// Public declarations above this count are a surface-size candidate.
const pub_surface_max = 12;

const Kind = enum {
    parse,
    file_len,
    doc_missing,
    doc_thin,
    pub_surface,
    dup_type,
    cycle,
    layering,
    spawn,
    alloc,
    orphan,
    dup_doc,

    fn label(kind: Kind) []const u8 {
        return switch (kind) {
            .parse => "PARSE",
            .file_len => "FILE_LEN",
            .doc_missing => "DOC_MISSING",
            .doc_thin => "DOC_THIN",
            .pub_surface => "PUB_SURFACE",
            .dup_type => "DUP_TYPE",
            .cycle => "CYCLE",
            .layering => "LAYER",
            .spawn => "SPAWN",
            .alloc => "ALLOC",
            .orphan => "ORPHAN",
            .dup_doc => "DUP_DOC",
        };
    }

    /// Checks that must stay at zero today; the other checks already have
    /// known rows and need a recorded baseline before they can gate.
    fn gated_by_default(kind: Kind) bool {
        return switch (kind) {
            .parse, .layering => true,
            else => false,
        };
    }
};

const kind_count = @typeInfo(Kind).@"enum".field_names.len;

const Row = struct {
    kind: Kind,
    text: []const u8,
};

const Edge = struct {
    from: []const u8,
    to: []const u8,
};

const TypeDecl = struct {
    name: []const u8,
    path: []const u8,
};

const FileFacts = struct {
    path: []const u8,
    lines: usize,
    decls: usize,
    pub_decls: usize,
    shingles: []const u64,
};

const Scan = struct {
    allocator: std.mem.Allocator,
    rows: std.ArrayList(Row) = .empty,
    counts: [kind_count]usize = @splat(0),
    facts: std.ArrayList(FileFacts) = .empty,
    types: std.ArrayList(TypeDecl) = .empty,
    edges: std.ArrayList(Edge) = .empty,
    build_roots: std.ArrayList([]const u8) = .empty,
    index: std.StringHashMap(usize),
    baseline: std.StringHashMap(void),
    baseline_loaded: bool = false,

    fn init(allocator: std.mem.Allocator) Scan {
        assert(@sizeOf(@TypeOf(allocator)) > 0);
        return .{
            .allocator = allocator,
            .index = std.StringHashMap(usize).init(allocator),
            .baseline = std.StringHashMap(void).init(allocator),
        };
    }

    fn add_row(scan: *Scan, kind: Kind, comptime fmt: []const u8, args: anytype) !void {
        assert(@backingInt(kind) < kind_count);
        if (scan.rows.items.len == rows_max) return error.TooManyRows;
        const text = try std.fmt.allocPrint(scan.allocator, "{s}\t" ++ fmt, //
            .{kind.label()} ++ args);
        try scan.rows.append(scan.allocator, .{ .kind = kind, .text = text });
        scan.counts[@backingInt(kind)] += 1;
    }
};

fn row_less(_: void, left: Row, right: Row) bool {
    assert(left.text.len > 0);
    assert(right.text.len > 0);
    const order = std.mem.order(u8, left.text, right.text);
    if (order == .eq) return @backingInt(left.kind) < @backingInt(right.kind);
    return order == .lt;
}

/// Returns whether a physical line is a module doc line (`//!`).
fn is_module_doc_line(line: []const u8) bool {
    const text = std.mem.trimStart(u8, line, " \t");
    return std.mem.startsWith(u8, text, "//!");
}

/// Extracts the leading `//!` block, or null when the module has none.
/// The result owns its bytes in `allocator`; the block stops at the first
/// non-doc line after it started.
fn module_doc(allocator: std.mem.Allocator, source: []const u8) !?[]const u8 {
    assert(source.len <= file_bytes_max);
    var lines = std.mem.splitScalar(u8, source, '\n');
    var text: std.ArrayList(u8) = .empty;
    var started = false;
    var seen: usize = 0;
    while (lines.next()) |line| : (seen += 1) {
        if (seen == doc_lines_scan) break;
        if (!is_module_doc_line(line)) {
            if (started) break;
            continue;
        }
        started = true;
        const trimmed = std.mem.trimStart(u8, line, " \t");
        const body = std.mem.trimStart(u8, trimmed[3..], " ");
        if (text.items.len != 0) try text.append(allocator, '\n');
        const room = doc_bytes_max -| text.items.len;
        const take = @min(body.len, room);
        try text.appendSlice(allocator, body[0..take]);
        if (take != body.len) break;
    }
    if (!started) return null;
    const result = try text.toOwnedSlice(allocator);
    assert(result.len <= doc_bytes_max);
    return result;
}

/// Constraint words a module header uses to state why its design exists.
/// The list is fixed and lowercase so the check is reproducible; missing one
/// of these words is a review candidate, not a proof the header is wrong.
const constraint_words = [_][]const u8{
    "must",       "never",    "cannot",  "only",  "bound", "limit",
    "because",    "requires", "instead", "avoid", "why",   "trade",
    "constraint", "so that",
};

fn contains_constraint(text: []const u8) bool {
    assert(text.len <= doc_bytes_max);
    var buffer: [doc_bytes_max]u8 = undefined;
    const n = @min(text.len, buffer.len);
    for (text[0..n], 0..) |byte, index| buffer[index] = std.ascii.toLower(byte);
    const lower = buffer[0..n];
    for (constraint_words) |word| {
        if (std.mem.indexOf(u8, lower, word) != null) return true;
    }
    return false;
}

/// A header is thin when it is too short or never states a constraint.
fn doc_is_thin(text: []const u8) bool {
    assert(text.len <= doc_bytes_max);
    if (text.len < doc_chars_min) return true;
    return !contains_constraint(text);
}

fn line_count(source: []const u8) usize {
    assert(source.len <= file_bytes_max);
    return std.mem.count(u8, source, "\n");
}

fn file_too_long(lines: usize) bool {
    assert(lines <= file_bytes_max);
    return lines > file_lines_max;
}

test "file_too_long crosses the 400-line target and not before" {
    try std.testing.expect(!file_too_long(400));
    try std.testing.expect(file_too_long(401));
}

fn is_word_byte(byte: u8) bool {
    return std.ascii.isAlphanumeric(byte) or byte == '_';
}

fn hash_word(word: []const u8) u64 {
    assert(word.len > 0);
    assert(word.len <= 128);
    return std.hash.Wyhash.hash(0x5eed, word);
}

fn hash_window(window: *const [5]u64) u64 {
    var bytes: [5 * 8]u8 = undefined;
    for (window, 0..) |word, index| {
        std.mem.writeInt(u64, bytes[index * 8 ..][0..8], word, .little);
    }
    return std.hash.Wyhash.hash(0x51a7, &bytes);
}

/// 5-word shingle hashes over a header, lowercased, sorted and deduplicated.
/// Words are ASCII alphanumeric runs; punctuation is a boundary.
fn doc_shingles(allocator: std.mem.Allocator, text: []const u8) ![]const u64 {
    assert(text.len <= doc_bytes_max);
    var found: std.ArrayList(u64) = .empty;
    var window: [5]u64 = @splat(0);
    var filled: usize = 0;
    var word: [128]u8 = undefined;
    var word_len: usize = 0;
    var index: usize = 0;
    while (index <= text.len) : (index += 1) {
        const byte = if (index < text.len) text[index] else ' ';
        if (is_word_byte(byte)) {
            if (word_len < word.len) {
                word[word_len] = std.ascii.toLower(byte);
                word_len += 1;
            }
            continue;
        }
        if (word_len == 0) continue;
        const hashed = hash_word(word[0..word_len]);
        word_len = 0;
        if (filled < 5) {
            window[filled] = hashed;
            filled += 1;
        } else {
            std.mem.copyForwards(u64, window[0..4], window[1..5]);
            window[4] = hashed;
        }
        if (filled == 5) {
            if (found.items.len == shingles_max) break;
            try found.append(allocator, hash_window(&window));
        }
    }
    std.mem.sort(u64, found.items, {}, std.sort.asc(u64));
    var unique: usize = 0;
    for (found.items, 0..) |value, at| {
        if (at != 0 and found.items[at - 1] == value) continue;
        found.items[unique] = value;
        unique += 1;
    }
    found.shrinkRetainingCapacity(unique);
    return found.toOwnedSlice(allocator);
}

/// Integer Jaccard percentage of two sorted shingle sets (0..100).
fn jaccard_percent(left: []const u64, right: []const u64) u8 {
    if (left.len == 0 or right.len == 0) return 0;
    var i: usize = 0;
    var j: usize = 0;
    var shared: usize = 0;
    while (i < left.len and j < right.len) {
        if (left[i] == right[j]) {
            shared += 1;
            i += 1;
            j += 1;
        } else if (left[i] < right[j]) {
            i += 1;
        } else {
            j += 1;
        }
    }
    const union_count = left.len + right.len - shared;
    assert(union_count >= shared);
    return @intCast((100 * shared) / union_count);
}

/// Whether the header pair is worth a reviewer's attention.
fn is_duplicate_header(left: []const u64, right: []const u64) bool {
    assert(left.len <= shingles_max);
    assert(right.len <= shingles_max);
    if (left.len < dup_doc_shared_min or right.len < dup_doc_shared_min) return false;
    var shared: usize = 0;
    var i: usize = 0;
    var j: usize = 0;
    while (i < left.len and j < right.len) {
        if (left[i] == right[j]) {
            shared += 1;
            i += 1;
            j += 1;
        } else if (left[i] < right[j]) {
            i += 1;
        } else {
            j += 1;
        }
    }
    return shared >= dup_doc_shared_min and jaccard_percent(left, right) >= //
        dup_doc_percent_min;
}

test "module_doc finds a leading block and stops at a declaration" {
    const a = std.testing.allocator;
    const source =
        \\// SPDX-License-Identifier: Apache-2.0
        \\
        \\//! First line.
        \\//! Second line.
        \\const std = @import("std");
    ;
    const doc = (try module_doc(a, source)).?;
    defer a.free(doc);
    try std.testing.expectEqualStrings("First line.\nSecond line.", doc);
}

test "module_doc returns null without a header" {
    const a = std.testing.allocator;
    try std.testing.expect((try module_doc(a, "const x = 1;\n")) == null);
}

test "doc_is_thin separates a short header from a reasoned one" {
    try std.testing.expect(doc_is_thin("Small."));
    const good = "Every buffer is fixed because capacity is known at startup; " ++
        "the module never grows after init, so a full pool is a handled error.";
    try std.testing.expect(!doc_is_thin(good));
    // Long but never states a constraint: still a candidate.
    try std.testing.expect(doc_is_thin("aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa" ++
        "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"));
}

test "jaccard_percent is an integer and duplicate headers are ordered" {
    const left = [_]u64{ 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 };
    const right = [_]u64{ 1, 2, 3, 4, 5, 6, 7, 8, 11, 12 };
    try std.testing.expectEqual(@as(u8, 66), jaccard_percent(&left, &right));
    try std.testing.expect(is_duplicate_header(&left, &right));
    const far = [_]u64{ 20, 21, 22, 23, 24, 25, 26, 27, 28, 29 };
    try std.testing.expect(!is_duplicate_header(&left, &far));
}

test "doc_shingles ignores case and punctuation but not word order" {
    const a = std.testing.allocator;
    const one = try doc_shingles(a, "allocation MUST happen at startup, before work.");
    defer a.free(one);
    const two = try doc_shingles(a, "Allocation must happen at STARTUP before work");
    defer a.free(two);
    try std.testing.expectEqualSlices(u64, one, two);
    const reversed = try doc_shingles(a, "work before startup at happen must allocation");
    defer a.free(reversed);
    try std.testing.expect(!std.mem.eql(u64, one, reversed));
}

fn is_pub_decl(tree: Ast, decl: Ast.Node.Index) bool {
    const first = tree.firstToken(decl);
    return tree.tokenTag(first) == .keyword_pub;
}

fn is_container_init(tree: Ast, init: Ast.Node.Index) bool {
    return switch (tree.nodeTag(init)) {
        .container_decl,
        .container_decl_trailing,
        .container_decl_two,
        .container_decl_two_trailing,
        .container_decl_arg,
        .container_decl_arg_trailing,
        => true,
        else => false,
    };
}

/// Records a top-level `const Name = struct/enum/union/opaque` declaration.
fn record_type_decl(scan: *Scan, tree: Ast, decl: Ast.Node.Index, path: []const u8) !void {
    const var_decl = tree.fullVarDecl(decl) orelse return;
    const init = var_decl.ast.init_node.unwrap() orelse return;
    if (!is_container_init(tree, init)) return;
    const name_token = var_decl.ast.mut_token + 1;
    if (tree.tokenTag(name_token) != .identifier) return;
    if (scan.types.items.len == types_max) return error.TooManyTypes;
    const name = try scan.allocator.dupe(u8, tree.tokenSlice(name_token));
    try scan.types.append(scan.allocator, .{ .name = name, .path = path });
}

test "record_type_decl sees one container and ignores a scalar" {
    const a = std.testing.allocator;
    const source: [:0]const u8 =
        \\pub const Thing = struct { x: u8 };
        \\const answer = 42;
    ;
    var tree = try Ast.parse(a, source, .{});
    defer tree.deinit(a);
    var scan = Scan.init(a);
    defer scan.types.deinit(a);
    try record_type_decl(&scan, tree, tree.rootDecls()[0], "src/a.zig");
    try record_type_decl(&scan, tree, tree.rootDecls()[1], "src/a.zig");
    try std.testing.expectEqual(@as(usize, 1), scan.types.items.len);
    defer a.free(scan.types.items[0].name);
    try std.testing.expectEqualStrings("Thing", scan.types.items[0].name);
}

test "pub_surface counts only declarations with the pub token" {
    const a = std.testing.allocator;
    const source: [:0]const u8 =
        \\pub const A = 1;
        \\const B = 2;
        \\pub const C = 3;
    ;
    var tree = try Ast.parse(a, source, .{});
    defer tree.deinit(a);
    var count: usize = 0;
    for (tree.rootDecls()) |decl| if (is_pub_decl(tree, decl)) {
        count += 1;
    };
    try std.testing.expectEqual(@as(usize, 2), count);
}

/// Removes the quotes from a Zig string-literal token, or null when the token
/// is not a plain literal (imports never need escapes in this tree).
fn unquote(raw: []const u8) ?[]const u8 {
    assert(raw.len >= 2);
    if (raw.len < 3) return null;
    if (raw[0] != '"' or raw[raw.len - 1] != '"') return null;
    const body = raw[1 .. raw.len - 1];
    if (std.mem.indexOfScalar(u8, body, '\\') != null) return null;
    return body;
}

/// Joins `base/relative` and removes `.` and `..` segments. Returned bytes are
/// owned by `allocator`; null means the path exceeded the segment bound.
fn normalize_path(
    allocator: std.mem.Allocator,
    base: []const u8,
    relative: []const u8,
) !?[]const u8 {
    assert(base.len <= 4096);
    assert(relative.len <= 4096);
    var joined: std.ArrayList(u8) = .empty;
    defer joined.deinit(allocator);
    if (base.len != 0) {
        try joined.appendSlice(allocator, base);
        try joined.append(allocator, '/');
    }
    try joined.appendSlice(allocator, relative);

    var segments: [64][]const u8 = undefined;
    var depth: usize = 0;
    var parts = std.mem.splitScalar(u8, joined.items, '/');
    while (parts.next()) |part| {
        if (part.len == 0 or std.mem.eql(u8, part, ".")) continue;
        if (std.mem.eql(u8, part, "..")) {
            if (depth == 0) return null;
            depth -= 1;
            continue;
        }
        if (depth == segments.len) return null;
        segments[depth] = part;
        depth += 1;
    }
    if (depth == 0) return null;
    var out: std.ArrayList(u8) = .empty;
    for (segments[0..depth], 0..) |segment, index| {
        if (index != 0) try out.append(allocator, '/');
        try out.appendSlice(allocator, segment);
    }
    return try out.toOwnedSlice(allocator);
}

/// Resolves a local `@import("...zig")` against the importing file. Module
/// names (`@import("std")`, `@import("zibra_pattern")`) return null.
fn resolve_import(
    allocator: std.mem.Allocator,
    importer: []const u8,
    raw: []const u8,
) !?[]const u8 {
    assert(importer.len > 0);
    assert(raw.len <= 4096);
    if (!std.mem.endsWith(u8, raw, ".zig")) return null;
    // A root-relative import (`src/lang/registry.zig`) is already a repo path.
    if (std.mem.startsWith(u8, raw, "src/")) {
        return try normalize_path(allocator, "", raw);
    }
    const dir = std.fs.path.dirname(importer) orelse "";
    return try normalize_path(allocator, dir, raw);
}

test "normalize_path joins and removes parent segments" {
    const a = std.testing.allocator;
    const one = (try normalize_path(a, "src/lang", "../stdx/./json.zig")).?;
    defer a.free(one);
    try std.testing.expectEqualStrings("src/stdx/json.zig", one);
    const two = (try normalize_path(a, "", "src/core/core.zig")).?;
    defer a.free(two);
    try std.testing.expectEqualStrings("src/core/core.zig", two);
    try std.testing.expect((try normalize_path(a, "", "../../x.zig")) == null);
}

test "resolve_import accepts a module name only for local .zig paths" {
    const a = std.testing.allocator;
    try std.testing.expect((try resolve_import(a, "src/a.zig", "std")) == null);
    const local = (try resolve_import(a, "src/a.zig", "b.zig")).?;
    defer a.free(local);
    try std.testing.expectEqualStrings("src/b.zig", local);
}

/// Records every local import of one parsed file as an edge.
fn collect_imports(scan: *Scan, tree: Ast, path: []const u8) !void {
    assert(scan.edges.items.len <= edges_max);
    const tags = tree.tokens.items(.tag);
    var index: usize = 0;
    while (index + 2 < tags.len) : (index += 1) {
        if (tags[index] != .builtin) continue;
        if (!std.mem.eql(u8, tree.tokenSlice(@intCast(index)), "@import")) continue;
        if (tags[index + 1] != .l_paren) continue;
        if (tags[index + 2] != .string_literal) continue;
        const body = unquote(tree.tokenSlice(@intCast(index + 2))) orelse continue;
        const target = (try resolve_import(scan.allocator, path, body)) orelse continue;
        if (scan.edges.items.len == edges_max) return error.TooManyEdges;
        try scan.edges.append(scan.allocator, .{ .from = path, .to = target });
    }
}

/// One layering rule: files under `importer` may not import files under
/// `imported`. Prefixes are repository paths, so matching is exact.
const LayeringRule = struct {
    importer: []const u8,
    imported: []const u8,
    why: []const u8,
};

const layering_rules = [_]LayeringRule{
    .{
        .importer = "src/lang/",
        .imported = "src/build/",
        .why = "language facts do not know the build",
    },
    .{
        .importer = "src/lang/",
        .imported = "src/mcp/",
        .why = "transport consumes language facts",
    },
    .{
        .importer = "src/memory/",
        .imported = "src/mcp/",
        .why = "storage does not know the transport",
    },
    .{
        .importer = "src/core/",
        .imported = "src/build/",
        .why = "engine does not know its build",
    },
    .{
        .importer = "src/core/",
        .imported = "src/mcp/",
        .why = "the core is below every front end",
    },
    .{
        .importer = "src/lang/",
        .imported = "src/apps/",
        .why = "checkers consume facts, not the reverse",
    },
    .{
        .importer = "src/testing/",
        .imported = "src/build/",
        .why = "tests bind outputs through options",
    },
};

/// Returns the rule an edge violates, or null.
fn forbidden_edge(importer: []const u8, imported: []const u8) ?*const LayeringRule {
    assert(importer.len > 0);
    assert(imported.len > 0);
    for (&layering_rules) |*rule| {
        if (std.mem.startsWith(u8, importer, rule.importer) and
            std.mem.startsWith(u8, imported, rule.imported))
        {
            return rule;
        }
    }
    return null;
}

test "forbidden_edge names a violation and allows the reverse" {
    try std.testing.expect(forbidden_edge("src/lang/x.zig", "src/build/y.zig") != null);
    try std.testing.expect(forbidden_edge("src/build/y.zig", "src/lang/x.zig") == null);
    try std.testing.expect(forbidden_edge("src/lang/x.zig", "src/lang/y.zig") == null);
}

fn is_spawn_site(source: []const u8) bool {
    assert(source.len <= file_bytes_max);
    const needles = [_][]const u8{
        "std.process.Child",
        "std.process.run",
        "std.posix.execv",
        "std.posix.execve",
    };
    for (needles) |needle| {
        if (std.mem.indexOf(u8, source, needle) != null) return true;
    }
    return false;
}

/// The single spawn seam named by TIGER_STYLE.md, plus test infrastructure.
fn spawn_exempt(path: []const u8) bool {
    if (std.mem.eql(u8, path, "src/core/engine_backend.zig")) return true;
    if (std.mem.startsWith(u8, path, "src/testing/")) return true;
    if (std.mem.endsWith(u8, path, "_tests.zig")) return true;
    if (std.mem.endsWith(u8, path, "_test.zig")) return true;
    return false;
}

test "is_spawn_site sees a runtime spawn and not a comment-only mention" {
    try std.testing.expect(is_spawn_site("const result = std.process.run(gpa, io, .{});"));
    try std.testing.expect(!is_spawn_site("const Child = struct { pid: u32 };"));
}

/// Allocator-growth call names. Only method calls (`.alloc(`) and the
/// `std.fmt.allocPrint` family are counted; declarations have `fn` before the
/// name and are not calls.
const growth_calls = [_][]const u8{
    "alloc", "alignedAlloc", "allocPrint", "allocPrintZ", "create",
    "dupe",  "dupeZ",        "realloc",    "remap",
};

fn growth_call_count(tree: Ast, first: Ast.TokenIndex, last: Ast.TokenIndex) usize {
    assert(first <= last);
    var count: usize = 0;
    var index: usize = first;
    while (index + 1 < last) : (index += 1) {
        const tag = tree.tokenTag(@intCast(index));
        if (tag != .identifier) continue;
        const text = tree.tokenSlice(@intCast(index));
        var matched = false;
        for (growth_calls) |name| {
            if (std.mem.eql(u8, text, name)) matched = true;
        }
        if (!matched) continue;
        if (tree.tokenTag(@intCast(index - 1)) != .period) continue;
        if (tree.tokenTag(@intCast(index + 1)) == .l_paren) count += 1;
    }
    return count;
}

/// An initializer may grow memory; a processing function may not.
fn is_initializer(name: []const u8) bool {
    assert(name.len > 0);
    const prefixes = [_][]const u8{ "init", "deinit", "setup", "start", "open" };
    for (prefixes) |prefix| {
        if (std.mem.startsWith(u8, name, prefix)) return true;
    }
    return std.mem.eql(u8, name, "main");
}

/// Areas whose job is host adaptation (build graph, MCP/LSP transports, tests)
/// allocate per request by design; they are outside the engine's rule.
fn alloc_exempt(path: []const u8) bool {
    const prefixes = [_][]const u8{ "src/build/", "src/testing/", "src/mcp/", "src/lsp/" };
    for (prefixes) |prefix| {
        if (std.mem.startsWith(u8, path, prefix)) return true;
    }
    if (std.mem.endsWith(u8, path, "_tests.zig")) return true;
    if (std.mem.endsWith(u8, path, "_test.zig")) return true;
    return std.mem.indexOf(u8, path, "fixtures") != null;
}

fn fn_name(tree: Ast, node: Ast.Node.Index) []const u8 {
    var buffer: [1]Ast.Node.Index = undefined;
    const proto = tree.fullFnProto(&buffer, node).?;
    return tree.tokenSlice(proto.name_token.?);
}

test "growth_call_count counts method allocations, including in a loop body" {
    const a = std.testing.allocator;
    const source: [:0]const u8 =
        \\fn init(a: std.mem.Allocator) !void {
        \\    _ = try a.alloc(u8, 4);
        \\}
        \\fn process(a: std.mem.Allocator) !void {
        \\    for (0..2) |_| _ = try a.create(u8);
        \\}
    ;
    var tree = try Ast.parse(a, source, .{});
    defer tree.deinit(a);
    const decls = tree.rootDecls();
    try std.testing.expectEqual(@as(usize, 1), growth_call_count(tree, //
        tree.firstToken(decls[0]), tree.lastToken(decls[0])));
    try std.testing.expectEqual(@as(usize, 1), growth_call_count(tree, //
        tree.firstToken(decls[1]), tree.lastToken(decls[1])));
    try std.testing.expect(is_initializer("init_pool"));
    try std.testing.expect(!is_initializer("process"));
}

/// Finds import cycles by iterative depth-first search; returns back edges as
/// (from, to) index pairs. Recursion is avoided by an explicit frame stack.
fn detect_cycles(
    allocator: std.mem.Allocator,
    node_count: usize,
    edges: []const [2]usize,
) ![][2]usize {
    assert(node_count <= files_max);
    assert(edges.len <= edges_max);
    var adjacency = try allocator.alloc(std.ArrayList(usize), node_count);
    defer {
        for (adjacency) |*list| list.deinit(allocator);
        allocator.free(adjacency);
    }
    for (adjacency) |*list| list.* = .empty;
    for (edges) |edge| {
        assert(edge[0] < node_count);
        assert(edge[1] < node_count);
        try adjacency[edge[0]].append(allocator, edge[1]);
    }
    const white: u8 = 0;
    const grey: u8 = 1;
    const black: u8 = 2;
    var color = try allocator.alloc(u8, node_count);
    defer allocator.free(color);
    @memset(color, white);
    const Frame = struct { node: usize, next: usize };
    var stack: std.ArrayList(Frame) = .empty;
    defer stack.deinit(allocator);
    var cycles: std.ArrayList([2]usize) = .empty;
    defer cycles.deinit(allocator);
    for (0..node_count) |root| {
        if (color[root] != white) continue;
        color[root] = grey;
        try stack.append(allocator, .{ .node = root, .next = 0 });
        while (stack.items.len != 0) {
            const top = &stack.items[stack.items.len - 1];
            const node = top.node;
            if (top.next < adjacency[node].items.len) {
                const child = adjacency[node].items[top.next];
                top.next += 1;
                if (color[child] == grey) {
                    if (cycles.items.len == edges_max) return error.TooManyCycles;
                    try cycles.append(allocator, .{ node, child });
                } else if (color[child] == white) {
                    color[child] = grey;
                    try stack.append(allocator, .{ .node = child, .next = 0 });
                }
            } else {
                color[node] = black;
                _ = stack.pop();
            }
        }
    }
    return cycles.toOwnedSlice(allocator);
}

test "detect_cycles separates a cycle from a DAG and a self-loop" {
    const a = std.testing.allocator;
    const dag = [_][2]usize{ .{ 0, 1 }, .{ 1, 2 } };
    const dag_found = try detect_cycles(a, 3, &dag);
    defer a.free(dag_found);
    try std.testing.expectEqual(@as(usize, 0), dag_found.len);
    const cycle = [_][2]usize{ .{ 0, 1 }, .{ 1, 0 } };
    const cycle_found = try detect_cycles(a, 2, &cycle);
    defer a.free(cycle_found);
    try std.testing.expectEqual(@as(usize, 1), cycle_found.len);
    const self_loop = [_][2]usize{.{ 0, 0 }};
    const self_found = try detect_cycles(a, 1, &self_loop);
    defer a.free(self_found);
    try std.testing.expectEqual(@as(usize, 1), self_found.len);
}

/// Files whose public surface is a deliberate table, ABI mirror or entry
/// point. Counting their `pub` rows would report the rule's own examples.
fn pub_surface_exempt(path: []const u8) bool {
    const suffixes = [_][]const u8{
        "abi.zig", "externs.zig", "state.zig", "_entry.zig", "_tests.zig",
    };
    for (suffixes) |suffix| {
        if (std.mem.endsWith(u8, path, suffix)) return true;
    }
    const exact = [_][]const u8{
        "src/constants.zig",        "src/lang/registry.zig",
        "src/lang/cobra_table.zig", "src/apps/scope_check/tables.zig",
    };
    for (exact) |name| {
        if (std.mem.eql(u8, path, name)) return true;
    }
    return false;
}

/// Build modules name their roots with string literals rather than imports.
/// Recording those literals lets the orphan check see every artifact root.
fn collect_build_roots(scan: *Scan, tree: Ast) !void {
    for (tree.tokens.items(.tag), 0..) |tag, index| {
        if (tag != .string_literal) continue;
        const body = unquote(tree.tokenSlice(@intCast(index))) orelse continue;
        if (!std.mem.endsWith(u8, body, ".zig")) continue;
        if (std.mem.startsWith(u8, body, "reference/")) continue;
        const resolved = (try normalize_path(scan.allocator, "", body)) orelse continue;
        if (scan.build_roots.items.len == 512) return error.TooManyBuildRoots;
        try scan.build_roots.append(scan.allocator, resolved);
    }
}

/// Counts top-level `pub` declarations and records type declarations. Kept
/// separate from `scan_file` so each function stays inside the length rule.
fn scan_top_decls(scan: *Scan, tree: Ast, path: []const u8) !usize {
    var pub_decls: usize = 0;
    for (tree.rootDecls()) |decl| {
        if (is_pub_decl(tree, decl)) pub_decls += 1;
        if (tree.nodeTag(decl) == .simple_var_decl) {
            try record_type_decl(scan, tree, decl, path);
        }
    }
    return pub_decls;
}

/// Records allocator-growth candidates for every function in one file.
fn scan_alloc_calls(scan: *Scan, tree: Ast, path: []const u8) !void {
    if (alloc_exempt(path)) return;
    for (tree.nodes.items(.tag), 0..) |tag, index| {
        if (tag != .fn_decl) continue;
        const node: Ast.Node.Index = @fromBackingInt(@intCast(index));
        const name = fn_name(tree, node);
        if (is_initializer(name)) continue;
        const calls = growth_call_count(tree, tree.firstToken(node), tree.lastToken(node));
        if (calls == 0) continue;
        try scan.add_row(.alloc, "{s}\t{s}\tcalls={d}", .{ path, name, calls });
    }
}

/// Scans one file into the report. The AST lives in a per-file arena so memory
/// stays bounded by the largest file; reported strings are copied into the
/// scan's long-lived allocator.
fn scan_file(scan: *Scan, io: std.Io, path: []const u8) !void {
    assert(path.len > 0);
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    const source = try std.Io.Dir.cwd().readFileAllocOptions(
        io,
        path,
        arena.allocator(),
        .limited(file_bytes_max),
        .@"1",
        0,
    );
    var tree = try Ast.parse(arena.allocator(), source, .{});
    defer tree.deinit(arena.allocator());
    if (tree.errors.len != 0) {
        try scan.add_row(.parse, "{s}\terrors={d}", .{ path, tree.errors.len });
        return;
    }
    if (std.mem.startsWith(u8, path, "src/build/") or
        std.mem.eql(u8, std.fs.path.basename(path), "build.zig"))
    {
        try collect_build_roots(scan, tree);
    }
    const lines = line_count(source);
    if (file_too_long(lines)) {
        try scan.add_row(.file_len, "{s}\tlines={d}", .{ path, lines });
    }
    const doc = try module_doc(scan.allocator, source);
    var shingles: []const u64 = &.{};
    if (doc) |text| {
        if (doc_is_thin(text)) {
            try scan.add_row(.doc_thin, "{s}\tchars={d}", .{ path, text.len });
        }
        shingles = try doc_shingles(scan.allocator, text);
    } else {
        try scan.add_row(.doc_missing, "{s}\tchars=0", .{path});
    }
    const pub_decls = try scan_top_decls(scan, tree, path);
    if (pub_decls > pub_surface_max and !pub_surface_exempt(path)) {
        try scan.add_row(.pub_surface, "{s}\tpub={d}", .{ path, pub_decls });
    }
    try collect_imports(scan, tree, path);
    if (is_spawn_site(source) and !spawn_exempt(path)) {
        try scan.add_row(.spawn, "{s}\tprocess_api", .{path});
    }
    try scan_alloc_calls(scan, tree, path);
    if (scan.facts.items.len == files_max) return error.TooManyFiles;
    const stored = try scan.allocator.dupe(u8, path);
    try scan.index.put(stored, scan.facts.items.len);
    try scan.facts.append(scan.allocator, .{
        .path = stored,
        .lines = lines,
        .decls = tree.rootDecls().len,
        .pub_decls = pub_decls,
        .shingles = shingles,
    });
}

fn type_less(_: void, left: TypeDecl, right: TypeDecl) bool {
    const order = std.mem.order(u8, left.name, right.name);
    if (order != .eq) return order == .lt;
    return std.mem.order(u8, left.path, right.path) == .lt;
}

/// Reports each type name defined by more than one file. A second declaration
/// of the same concept is the defect; the row lists every owner.
fn report_duplicate_types(scan: *Scan) !void {
    std.mem.sort(TypeDecl, scan.types.items, {}, type_less);
    var start: usize = 0;
    var rows: usize = 0;
    while (start < scan.types.items.len and rows < 64) {
        var end = start + 1;
        while (end < scan.types.items.len and
            std.mem.eql(u8, scan.types.items[end].name, scan.types.items[start].name))
        {
            end += 1;
        }
        var paths: std.ArrayList(u8) = .empty;
        defer paths.deinit(scan.allocator);
        var count: usize = 0;
        var previous: ?[]const u8 = null;
        for (scan.types.items[start..end]) |decl| {
            if (previous != null and std.mem.eql(u8, previous.?, decl.path)) continue;
            if (count != 0) try paths.append(scan.allocator, ',');
            try paths.appendSlice(scan.allocator, decl.path);
            previous = decl.path;
            count += 1;
        }
        if (count > 1) {
            try scan.add_row(.dup_type, "{s}\tname={s}\tpaths={s}", .{
                scan.types.items[start].path,
                scan.types.items[start].name,
                paths.items,
            });
            rows += 1;
        }
        start = end;
    }
}

/// Reports import cycles as `from -> to` rows. Paths are repository-relative.
fn report_cycles(scan: *Scan) !void {
    if (scan.facts.items.len == 0) return;
    var index_edges: std.ArrayList([2]usize) = .empty;
    defer index_edges.deinit(scan.allocator);
    for (scan.edges.items) |edge| {
        const from = scan.index.get(edge.from) orelse continue;
        const to = scan.index.get(edge.to) orelse continue;
        try index_edges.append(scan.allocator, .{ from, to });
    }
    const cycles = try detect_cycles(scan.allocator, scan.facts.items.len, index_edges.items);
    defer scan.allocator.free(cycles);
    for (cycles) |cycle| {
        try scan.add_row(.cycle, "{s}\t{s}\timport_cycle", .{
            scan.facts.items[cycle[0]].path,
            scan.facts.items[cycle[1]].path,
        });
    }
}

fn report_layering(scan: *Scan) !void {
    for (scan.edges.items) |edge| {
        const rule = forbidden_edge(edge.from, edge.to) orelse continue;
        try scan.add_row(.layering, "{s}\t{s}\t{s}", .{ edge.from, edge.to, rule.why });
    }
}

fn is_root(path: []const u8) bool {
    assert(path.len > 0);
    if (std.mem.endsWith(u8, path, "_entry.zig")) return true;
    if (std.mem.endsWith(u8, path, "_tests.zig")) return true;
    if (std.mem.endsWith(u8, path, "_test.zig")) return true;
    if (std.mem.startsWith(u8, path, "src/build/")) return true;
    if (std.mem.startsWith(u8, path, "src/testing/")) return true;
    return std.mem.eql(u8, path, "main.zig") or
        std.mem.eql(u8, path, "apps_entry.zig") or
        std.mem.eql(u8, path, "build.zig") or
        std.mem.eql(u8, path, "front.zig") or
        std.mem.eql(u8, path, "src/zibra.zig");
}

/// Files a build step names by path rather than by `@import`, so the import
/// graph cannot see them. They are entry points of their own artifacts.
fn orphan_exempt(path: []const u8) bool {
    const prefixes = [_][]const u8{ "src/examples/", "src/lsp/fixtures/" };
    for (prefixes) |prefix| {
        if (std.mem.startsWith(u8, path, prefix)) return true;
    }
    return false;
}

fn is_build_root(scan: *const Scan, path: []const u8) bool {
    for (scan.build_roots.items) |root| {
        if (std.mem.eql(u8, root, path)) return true;
    }
    return false;
}

/// Marks every file reachable from an entry point, test companion or build
/// module and reports the rest. Breadth-first, no recursion, bounded queue.
fn report_orphans(scan: *Scan) !void {
    const count = scan.facts.items.len;
    if (count == 0) return;
    var seen = try scan.allocator.alloc(bool, count);
    defer scan.allocator.free(seen);
    @memset(seen, false);
    var queue: std.ArrayList(usize) = .empty;
    defer queue.deinit(scan.allocator);
    for (scan.facts.items, 0..) |facts, index| {
        if (!is_root(facts.path) and !is_build_root(scan, facts.path)) continue;
        seen[index] = true;
        try queue.append(scan.allocator, index);
    }
    var head: usize = 0;
    while (head < queue.items.len) : (head += 1) {
        const node = queue.items[head];
        for (scan.edges.items) |edge| {
            if (!std.mem.eql(u8, edge.from, scan.facts.items[node].path)) continue;
            const target = scan.index.get(edge.to) orelse continue;
            if (seen[target]) continue;
            seen[target] = true;
            try queue.append(scan.allocator, target);
        }
    }
    for (scan.facts.items, 0..) |facts, index| {
        if (seen[index] or orphan_exempt(facts.path)) continue;
        try scan.add_row(.orphan, "{s}\tunreachable", .{facts.path});
    }
}

/// Reports header pairs with at least `dup_doc_shared_min` shared shingles and
/// `dup_doc_percent_min` integer Jaccard. Rows are capped so a pathological
/// tree cannot produce a quadratic report.
fn report_duplicate_headers(scan: *Scan) !void {
    var pairs: usize = 0;
    var left: usize = 0;
    while (left < scan.facts.items.len and pairs < 32) : (left += 1) {
        var right = left + 1;
        while (right < scan.facts.items.len and pairs < 32) : (right += 1) {
            const a = scan.facts.items[left];
            const b = scan.facts.items[right];
            if (!is_duplicate_header(a.shingles, b.shingles)) continue;
            try scan.add_row(.dup_doc, "{s}\t{s}\tpercent={d}", .{
                a.path, b.path, jaccard_percent(a.shingles, b.shingles),
            });
            pairs += 1;
        }
    }
}

fn finalize(scan: *Scan) !void {
    try report_cycles(scan);
    try report_layering(scan);
    try report_orphans(scan);
    try report_duplicate_types(scan);
    try report_duplicate_headers(scan);
    std.mem.sort(Row, scan.rows.items, {}, row_less);
    var unique: usize = 0;
    for (scan.rows.items, 0..) |row, index| {
        if (index != 0 and std.mem.eql(u8, scan.rows.items[unique - 1].text, row.text)) {
            continue;
        }
        scan.rows.items[unique] = row;
        unique += 1;
    }
    scan.rows.shrinkRetainingCapacity(unique);
    // Duplicate rows were merged; recount so the SUMMARY matches the report.
    scan.counts = @splat(0);
    for (scan.rows.items) |row| scan.counts[@backingInt(row.kind)] += 1;
}

/// Appends one path to the scan, rejecting duplicates and the bound.
fn add_path(
    allocator: std.mem.Allocator,
    paths: *std.ArrayList([]const u8),
    seen: *std.StringHashMap(void),
    path: []const u8,
) !void {
    assert(path.len > 0);
    if (seen.contains(path)) return;
    if (paths.items.len == files_max) return error.TooManyFiles;
    const stored = try allocator.dupe(u8, path);
    try seen.put(stored, {});
    try paths.append(allocator, stored);
}

/// Expands each root into every `.zig` file below it, or the file itself.
fn collect_paths(
    io: std.Io,
    allocator: std.mem.Allocator,
    roots: []const []const u8,
    paths: *std.ArrayList([]const u8),
    seen: *std.StringHashMap(void),
) !void {
    for (roots) |root| {
        const opened = std.Io.Dir.cwd().openDir(io, root, .{ .iterate = true });
        const dir = opened catch |err| switch (err) {
            error.NotDir => {
                try add_path(allocator, paths, seen, root);
                continue;
            },
            else => return err,
        };
        defer dir.close(io);
        var walker = try dir.walk(allocator);
        defer walker.deinit();
        while (try walker.next(io)) |entry| {
            if (entry.kind != .file) continue;
            if (!std.mem.endsWith(u8, entry.basename, ".zig")) continue;
            if (std.mem.indexOf(u8, entry.path, "generated") != null) continue;
            const full = try std.fmt.allocPrint(allocator, "{s}/{s}", .{ root, entry.path });
            try add_path(allocator, paths, seen, full);
        }
    }
    std.mem.sort([]const u8, paths.items, {}, path_less);
}

fn path_less(_: void, left: []const u8, right: []const u8) bool {
    return std.mem.order(u8, left, right) == .lt;
}

test "pub_surface_exempt keeps tables and ABI mirrors out of the count" {
    try std.testing.expect(pub_surface_exempt("src/constants.zig"));
    try std.testing.expect(pub_surface_exempt("src/te/abi.zig"));
    try std.testing.expect(!pub_surface_exempt("src/core/core.zig"));
}

test "report_duplicate_types groups one name across paths" {
    const a = std.testing.allocator;
    var scan = Scan.init(a);
    defer {
        for (scan.rows.items) |row| a.free(row.text);
        scan.rows.deinit(a);
        scan.types.deinit(a);
        scan.index.deinit();
        scan.baseline.deinit();
    }
    try scan.types.append(a, .{ .name = "Request", .path = "src/a.zig" });
    try scan.types.append(a, .{ .name = "Request", .path = "src/b.zig" });
    try scan.types.append(a, .{ .name = "Alone", .path = "src/c.zig" });
    try report_duplicate_types(&scan);
    try std.testing.expectEqual(@as(usize, 1), scan.rows.items.len);
    try std.testing.expect(std.mem.indexOf(u8, scan.rows.items[0].text, "Request") != null);
    try std.testing.expect(std.mem.indexOf(u8, scan.rows.items[0].text, "Alone") == null);
}

test "report_orphans keeps a reachable module and reports the rest" {
    const a = std.testing.allocator;
    var scan = Scan.init(a);
    defer {
        for (scan.rows.items) |row| a.free(row.text);
        scan.rows.deinit(a);
        scan.facts.deinit(a);
        scan.edges.deinit(a);
        scan.index.deinit();
        scan.baseline.deinit();
    }
    const facts = [_]FileFacts{
        .{ .path = "main.zig", .lines = 1, .decls = 1, .pub_decls = 0, .shingles = &.{} },
        .{ .path = "src/used.zig", .lines = 1, .decls = 1, .pub_decls = 0, .shingles = &.{} },
        .{ .path = "src/orphan.zig", .lines = 1, .decls = 1, .pub_decls = 0, .shingles = &.{} },
    };
    for (facts, 0..) |item, index| {
        try scan.facts.append(a, item);
        try scan.index.put(item.path, index);
    }
    try scan.edges.append(a, .{ .from = "main.zig", .to = "src/used.zig" });
    try report_orphans(&scan);
    try std.testing.expectEqual(@as(usize, 1), scan.rows.items.len);
    try std.testing.expect(std.mem.indexOf(u8, scan.rows.items[0].text, "orphan") != null);
}

const Options = struct {
    gate: bool = false,
    stats: bool = false,
    baseline: ?[]const u8 = null,
    write_baseline: ?[]const u8 = null,
    roots: std.ArrayList([]const u8) = .empty,
};

fn parse_args(allocator: std.mem.Allocator, args: []const []const u8) !Options {
    assert(args.len > 0);
    var options = Options{};
    var index: usize = 1;
    while (index < args.len) : (index += 1) {
        const arg = args[index];
        if (std.mem.eql(u8, arg, "--gate")) {
            options.gate = true;
            continue;
        }
        if (std.mem.eql(u8, arg, "--stats")) {
            options.stats = true;
            continue;
        }
        if (std.mem.eql(u8, arg, "--baseline") or std.mem.eql(u8, arg, "--write-baseline")) {
            index += 1;
            if (index == args.len) return error.MissingOptionValue;
            if (arg[2] == 'b') options.baseline = args[index] //
            else options.write_baseline = args[index];
            continue;
        }
        if (std.mem.startsWith(u8, arg, "--")) return error.UnknownOption;
        if (options.roots.items.len == 16) return error.TooManyRoots;
        try options.roots.append(allocator, arg);
    }
    if (options.roots.items.len == 0) return error.NoRoots;
    return options;
}

test "parse_args requires a root and keeps the flags separate" {
    const a = std.testing.allocator;
    const argv = [_][]const u8{ "scan", "--gate", "src" };
    var options = try parse_args(a, &argv);
    defer options.roots.deinit(a);
    try std.testing.expect(options.gate);
    try std.testing.expectEqual(@as(usize, 1), options.roots.items.len);
    const bad = [_][]const u8{ "scan", "--gate" };
    try std.testing.expectError(error.NoRoots, parse_args(a, &bad));
}

fn load_baseline(scan: *Scan, io: std.Io, path: []const u8) !void {
    assert(path.len > 0);
    const data = try std.Io.Dir.cwd().readFileAllocOptions(
        io,
        path,
        scan.allocator,
        .limited(4 * 1024 * 1024),
        .@"1",
        0,
    );
    var lines = std.mem.splitScalar(u8, data, '\n');
    while (lines.next()) |line| {
        if (line.len == 0) continue;
        const copy = try scan.allocator.dupe(u8, line);
        try scan.baseline.put(copy, {});
    }
    scan.baseline_loaded = true;
}

fn write_baseline(scan: *const Scan, io: std.Io, path: []const u8) !void {
    assert(path.len > 0);
    var data: std.ArrayList(u8) = .empty;
    defer data.deinit(scan.allocator);
    for (scan.rows.items) |row| {
        if (data.items.len > 16 * 1024 * 1024) return error.BaselineTooLarge;
        try data.appendSlice(scan.allocator, row.text);
        try data.append(scan.allocator, '\n');
    }
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = path, .data = data.items });
}

fn report_gate(scan: *const Scan, io: std.Io) !usize {
    var failures: usize = 0;
    for (scan.rows.items) |row| {
        const gated = if (scan.baseline_loaded)
            !scan.baseline.contains(row.text)
        else
            row.kind.gated_by_default();
        if (!gated) continue;
        failures += 1;
        try std.Io.File.stderr().writeStreamingAll(io, row.text);
        try std.Io.File.stderr().writeStreamingAll(io, "\n");
    }
    return failures;
}

fn print_summary(out: *std.Io.Writer, scan: *const Scan) !void {
    try out.print(
        "SUMMARY\tfiles={d}\tfile_len={d}\tdoc_missing={d}\tdoc_thin={d}" ++
            "\tpub_surface={d}\tdup_type={d}\tcycles={d}\tlayering={d}" ++
            "\tspawn={d}\talloc={d}\torphan={d}\tdup_doc={d}\tparse={d}\n",
        .{
            scan.facts.items.len,
            scan.counts[@backingInt(Kind.file_len)],
            scan.counts[@backingInt(Kind.doc_missing)],
            scan.counts[@backingInt(Kind.doc_thin)],
            scan.counts[@backingInt(Kind.pub_surface)],
            scan.counts[@backingInt(Kind.dup_type)],
            scan.counts[@backingInt(Kind.cycle)],
            scan.counts[@backingInt(Kind.layering)],
            scan.counts[@backingInt(Kind.spawn)],
            scan.counts[@backingInt(Kind.alloc)],
            scan.counts[@backingInt(Kind.orphan)],
            scan.counts[@backingInt(Kind.dup_doc)],
            scan.counts[@backingInt(Kind.parse)],
        },
    );
}

pub fn main(init: std.process.Init) !void {
    const allocator = init.arena.allocator();
    const args = try init.minimal.args.toSlice(allocator);
    assert(args.len > 0);
    var buffer: [0x2000]u8 = undefined;
    var stdout_writer = std.Io.File.stdout().writer(init.io, &buffer);
    const out = &stdout_writer.interface;

    const options = try parse_args(allocator, args);
    var scan = Scan.init(allocator);
    if (options.baseline) |path| try load_baseline(&scan, init.io, path);

    var paths: std.ArrayList([]const u8) = .empty;
    var seen = std.StringHashMap(void).init(allocator);
    try collect_paths(init.io, allocator, options.roots.items, &paths, &seen);
    for (paths.items) |path| try scan_file(&scan, init.io, path);
    try finalize(&scan);

    try out.print("check\tpath\tdetail\n", .{});
    for (scan.rows.items) |row| try out.print("{s}\n", .{row.text});
    try print_summary(out, &scan);
    if (options.stats) {
        for (scan.facts.items) |facts| {
            try out.print("STATS\t{s}\tlines={d}\tdecls={d}\tpub={d}\n", .{
                facts.path, facts.lines, facts.decls, facts.pub_decls,
            });
        }
    }
    try stdout_writer.flush();

    if (options.write_baseline) |path| {
        try write_baseline(&scan, init.io, path);
        return;
    }
    if (options.gate and try report_gate(&scan, init.io) != 0) {
        return error.StructureGate;
    }
}
