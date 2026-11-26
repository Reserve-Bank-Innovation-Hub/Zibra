// SPDX-License-Identifier: Apache-2.0
//! Schema test for the Zibra OpenAI Codex integration package
//! (`integrations/codex/`).
//!
//! The package is configuration plus prompts: one TOML snippet, project
//! instructions, one skill and two custom prompts. This test is the guard for
//! that claim. It parses `config.toml.example` with a small hand-written TOML
//! section/key/value scan (comments, quoted strings and arrays only - no TOML
//! library), asserts that `[mcp_servers.zibra]` launches `zibra mcp`, and checks
//! the Markdown and the file inventory.
//!
//! Front matter, by file kind (the requirement comes from Codex's formats):
//!
//!   | Path                   | Format                      | Required       |
//!   |------------------------|-----------------------------|----------------|
//!   | `skills/*/SKILL.md`    | agent skill,     Codex docs  | `name` (== dir), `description` |
//!   | `prompts/*.md`         | custom prompt,   Codex docs  | `description`; package adds `argument-hint`; no `name` |
//!   | `AGENTS.md`            | plain instructions           | no front matter |
//!   | `README.md`            | plain document               | no front matter |
//!
//! Codex reads `name` and `description` from a skill to decide when to load
//! `SKILL.md`; a custom prompt is named by its file and only documents
//! `description` and `argument-hint`; `AGENTS.md` is concatenated as text, so
//! front matter there would be instructions rather than metadata.
//!
//! Run from the repository root:
//!   /usr/bin/zig run integrations/codex/validate.zig
//!
//! Paths are resolved relative to this file's package, so the test is
//! independent of the working directory.

const std = @import("std");
const assert = std.debug.assert;

const toml_path = "config.toml.example";

/// Files that must exist, independent of how the package grows.
const required_files = [_][]const u8{
    "README.md",
    "AGENTS.md",
    toml_path,
    "prompts/analyze.md",
    "prompts/review.md",
    "skills/zibra-tiger-style/SKILL.md",
};

/// The whole server surface, as documented in `AGENTS.md` and the README.
const tool_names = [_][]const u8{
    "analyze",
    "query",
    "symbols",
    "call_graph",
    "diagnostics",
    "review",
    "list_languages",
};

/// Keys Codex documents for a `[mcp_servers.<id>]` table. A key outside this
/// list in the Zibra table is a typo in the package, not a server option.
const documented_keys = [_][]const u8{
    "command",
    "args",
    "env",
    "env_vars",
    "cwd",
    "url",
    "auth",
    "bearer_token_env_var",
    "http_headers",
    "http_headers_helper",
    "env_http_headers",
    "enabled",
    "required",
    "startup_readiness",
    "startup_timeout_sec",
    "startup_timeout_ms",
    "tool_timeout_sec",
    "enabled_tools",
    "disabled_tools",
    "supports_parallel_tool_calls",
    "tool_input_schema_max_bytes",
    "omit_tools_from",
    "default_tools_approval_mode",
    "environment_id",
    "scopes",
    "oauth_resource",
};

const read_max = 1024 * 1024;

const Context = struct {
    io: std.Io,
    allocator: std.mem.Allocator,
    /// Directory that holds `README.md` and `config.toml.example`.
    root: []const u8 = "",
    failures: usize = 0,

    fn fail(ctx: *Context, comptime format: []const u8, args: anytype) void {
        ctx.failures += 1;
        std.debug.print("FAIL: " ++ format ++ "\n", args);
    }

    /// Reads `rel` under the package root. The buffer is owned by the caller arena.
    fn readFile(ctx: *Context, rel: []const u8) ![]const u8 {
        const path = try std.fs.path.join(ctx.allocator, &.{ ctx.root, rel });
        return std.Io.Dir.cwd().readFileAlloc(ctx.io, path, ctx.allocator, .limited(read_max));
    }
};

fn pass(comptime format: []const u8, args: anytype) void {
    std.debug.print("ok:   " ++ format ++ "\n", args);
}

fn eql(a: []const u8, b: []const u8) bool {
    return std.mem.eql(u8, a, b);
}

const McpTable = struct {
    /// Number of `[mcp_servers.zibra]` headers seen; exactly one is expected.
    headers: usize = 0,
    command: ?[]const u8 = null,
    args: ?[]const []const u8 = null,
    url: bool = false,
    startup_timeout_sec: ?i64 = null,
};

/// Strips a trailing `#` comment, leaving `#` inside a string alone.
fn stripComment(line: []const u8) []const u8 {
    var in_string = false;
    var quote: u8 = 0;
    var escaped = false;
    for (line, 0..) |c, i| {
        if (in_string) {
            if (escaped) {
                escaped = false;
            } else if (c == '\\' and quote == '"') {
                escaped = true;
            } else if (c == quote) {
                in_string = false;
            }
            continue;
        }
        switch (c) {
            '"', '\'' => {
                in_string = true;
                quote = c;
            },
            '#' => return line[0..i],
            else => {},
        }
    }
    return line;
}

/// Returns the contents of a single-line string, `"..."` or `'...'`.
fn unquote(value: []const u8) ?[]const u8 {
    if (value.len < 2) return null;
    const quote = value[0];
    if (quote != '"' and quote != '\'') return null;
    if (value[value.len - 1] != quote) return null;
    return value[1 .. value.len - 1];
}

/// Parses `["a", "b"]` into its string elements. Options are not allowed here:
/// the package's `args` must be literals.
fn parseStringArray(allocator: std.mem.Allocator, value: []const u8) !?[]const []const u8 {
    if (value.len < 2 or value[0] != '[' or value[value.len - 1] != ']') return null;
    const inner = std.mem.trim(u8, value[1 .. value.len - 1], " \t");
    var items: std.ArrayList([]const u8) = .empty;
    // A caller-supplied allocator must not leak the partial list when an
    // element later turns out not to be a string.
    var keep = false;
    defer if (!keep) items.deinit(allocator);
    if (inner.len == 0) {
        const empty: []const []const u8 = try items.toOwnedSlice(allocator);
        keep = true;
        return empty;
    }

    var start: usize = 0;
    var in_string = false;
    var quote: u8 = 0;
    var escaped = false;
    for (inner, 0..) |c, i| {
        if (in_string) {
            if (escaped) {
                escaped = false;
            } else if (c == '\\' and quote == '"') {
                escaped = true;
            } else if (c == quote) {
                in_string = false;
            }
            continue;
        }
        switch (c) {
            '"', '\'' => {
                in_string = true;
                quote = c;
            },
            ',' => {
                const text = unquote(std.mem.trim(u8, inner[start..i], " \t")) orelse return null;
                try items.append(allocator, text);
                start = i + 1;
            },
            else => {},
        }
    }
    if (in_string) return null;
    const text = unquote(std.mem.trim(u8, inner[start..], " \t")) orelse return null;
    try items.append(allocator, text);
    const parsed: []const []const u8 = try items.toOwnedSlice(allocator);
    keep = true;
    return parsed;
}

fn isDocumentedKey(key: []const u8) bool {
    for (documented_keys) |candidate| {
        if (eql(key, candidate)) return true;
    }
    return false;
}

fn checkToml(ctx: *Context) void {
    const bytes = ctx.readFile(toml_path) catch |err| {
        ctx.fail("{s}: cannot read ({s})", .{ toml_path, @errorName(err) });
        return;
    };

    // The file must say where Codex reads it, in its own comments.
    for ([_][]const u8{ "~/.codex/config.toml", ".codex/config.toml" }) |location| {
        if (std.mem.indexOf(u8, bytes, location) == null) {
            ctx.fail("{s}: comments do not mention {s}", .{ toml_path, location });
        }
    }

    var table = McpTable{};
    var section: []const u8 = "";
    var syntax_errors: usize = 0;
    var unknown_key: ?[]const u8 = null;

    var lines = std.mem.splitScalar(u8, bytes, '\n');
    var line_no: usize = 0;
    while (lines.next()) |raw| {
        line_no += 1;
        const line = std.mem.trim(u8, stripComment(raw), " \t\r");
        if (line.len == 0) continue;

        if (line[0] == '[') {
            if (line.len < 2 or line[line.len - 1] != ']') {
                syntax_errors += 1;
                ctx.fail("{s}:{d}: unterminated table header", .{ toml_path, line_no });
                continue;
            }
            const name = std.mem.trim(u8, line[1 .. line.len - 1], " \t");
            if (name.len == 0) {
                syntax_errors += 1;
                ctx.fail("{s}:{d}: empty table header", .{ toml_path, line_no });
                continue;
            }
            if (eql(name, "mcp_servers.zibra")) table.headers += 1;
            section = name;
            continue;
        }

        const equals = std.mem.indexOfScalar(u8, line, '=') orelse {
            syntax_errors += 1;
            ctx.fail("{s}:{d}: line is neither a table header nor a key/value pair", .{ toml_path, line_no });
            continue;
        };
        const key = std.mem.trim(u8, line[0..equals], " \t");
        const value = std.mem.trim(u8, line[equals + 1 ..], " \t");
        if (key.len == 0 or value.len == 0) {
            syntax_errors += 1;
            ctx.fail("{s}:{d}: empty key or value", .{ toml_path, line_no });
            continue;
        }
        if (!eql(section, "mcp_servers.zibra")) continue;

        if (!isDocumentedKey(key) and unknown_key == null) unknown_key = key;

        if (eql(key, "command")) {
            table.command = unquote(value);
            if (table.command == null) {
                syntax_errors += 1;
                ctx.fail("{s}:{d}: command is not a quoted string", .{ toml_path, line_no });
            }
        } else if (eql(key, "args")) {
            table.args = parseStringArray(ctx.allocator, value) catch null;
            if (table.args == null) {
                syntax_errors += 1;
                ctx.fail("{s}:{d}: args is not an array of quoted strings", .{ toml_path, line_no });
            }
        } else if (eql(key, "url")) {
            table.url = true;
        } else if (eql(key, "startup_timeout_sec")) {
            table.startup_timeout_sec = std.fmt.parseInt(i64, value, 10) catch blk: {
                syntax_errors += 1;
                ctx.fail("{s}:{d}: startup_timeout_sec is not an integer", .{ toml_path, line_no });
                break :blk null;
            };
        }
    }

    if (table.headers == 1) {
        pass("{s}: declares exactly one [mcp_servers.zibra] table", .{toml_path});
    } else {
        ctx.fail("{s}: {d} [mcp_servers.zibra] tables, expected exactly 1", .{ toml_path, table.headers });
    }

    if (table.command) |command| {
        if (eql(command, "zibra")) {
            pass("{s}: command == \"zibra\"", .{toml_path});
        } else {
            ctx.fail("{s}: command is \"{s}\", expected \"zibra\"", .{ toml_path, command });
        }
    } else {
        ctx.fail("{s}: no command in [mcp_servers.zibra]", .{toml_path});
    }

    if (table.args) |args| {
        var found = false;
        for (args) |arg| {
            if (arg.len == 0) ctx.fail("{s}: args contains an empty string", .{toml_path});
            if (eql(arg, "mcp")) found = true;
        }
        if (found) {
            pass("{s}: args contain \"mcp\"", .{toml_path});
        } else {
            ctx.fail("{s}: args lack \"mcp\"", .{toml_path});
        }
    } else {
        ctx.fail("{s}: no args in [mcp_servers.zibra]", .{toml_path});
    }

    if (table.url) {
        ctx.fail("{s}: declares a url; the package is stdio only", .{toml_path});
    }

    if (unknown_key) |key| {
        ctx.fail("{s}: \"{s}\" is not a documented [mcp_servers.<id>] key", .{ toml_path, key });
    }

    if (table.startup_timeout_sec) |timeout| {
        if (timeout <= 0) {
            ctx.fail("{s}: startup_timeout_sec is {d}; it must be positive", .{ toml_path, timeout });
        }
    }

    if (syntax_errors == 0) {
        pass("{s}: every line is a table header or a key/value pair", .{toml_path});
    }
}

/// Returns the front-matter body (between the opening and closing `---` lines)
/// when the file starts with a front-matter block.
fn frontMatter(bytes: []const u8) ?[]const u8 {
    if (!std.mem.startsWith(u8, bytes, "---")) return null;
    const first_end = std.mem.indexOfScalar(u8, bytes, '\n') orelse return null;
    if (!eql(std.mem.trimEnd(u8, bytes[0..first_end], "\r"), "---")) return null;
    const rest = bytes[first_end + 1 ..];
    const close = std.mem.indexOf(u8, rest, "\n---") orelse return null;
    return rest[0..close];
}

/// Returns the trimmed value of `key:` in a front-matter body.
fn frontMatterValue(body: []const u8, comptime key: []const u8) ?[]const u8 {
    var lines = std.mem.splitScalar(u8, body, '\n');
    while (lines.next()) |raw| {
        const line = std.mem.trimStart(u8, raw, " \t\r");
        if (!std.mem.startsWith(u8, line, key ++ ":")) continue;
        return std.mem.trim(u8, line[key.len + 1 ..], " \t\r");
    }
    return null;
}

fn requireKey(ctx: *Context, rel: []const u8, body: []const u8, comptime key: []const u8) bool {
    const value = frontMatterValue(body, key) orelse {
        ctx.fail("{s}: front matter has no \"{s}:\"", .{ rel, key });
        return false;
    };
    if (value.len == 0) {
        ctx.fail("{s}: front matter \"{s}:\" is empty", .{ rel, key });
        return false;
    }
    return true;
}

fn checkSkill(ctx: *Context, rel: []const u8, bytes: []const u8) void {
    const body = frontMatter(bytes) orelse {
        ctx.fail("{s}: does not start with a \"---\" front-matter block", .{rel});
        return;
    };
    const has_description = requireKey(ctx, rel, body, "description");
    if (!requireKey(ctx, rel, body, "name")) return;

    // Codex matches skills by `name`; keep it equal to the folder that holds
    // SKILL.md so a copy into .agents/skills/ keeps its identity.
    const prefix = "skills/";
    const suffix = "/SKILL.md";
    assert(std.mem.startsWith(u8, rel, prefix) and std.mem.endsWith(u8, rel, suffix));
    const dir = rel[prefix.len .. rel.len - suffix.len];
    const name = frontMatterValue(body, "name").?;
    const unquoted = unquote(name) orelse name;
    if (!eql(unquoted, dir)) {
        ctx.fail("{s}: name is \"{s}\", expected the directory name \"{s}\"", .{ rel, unquoted, dir });
        return;
    }
    if (has_description) {
        pass("{s}: skill front matter has name (== {s}) and description", .{ rel, dir });
    }
}

fn checkPrompt(ctx: *Context, rel: []const u8, bytes: []const u8) void {
    const body = frontMatter(bytes) orelse {
        ctx.fail("{s}: does not start with a \"---\" front-matter block", .{rel});
        return;
    };
    // Codex's custom-prompt format: `description` (shown in the slash menu) and
    // `argument-hint` (the placeholder line). The command name is the file name.
    const has_description = requireKey(ctx, rel, body, "description");
    const has_hint = requireKey(ctx, rel, body, "argument-hint");
    if (frontMatterValue(body, "name") != null) {
        ctx.fail("{s}: custom prompts have no \"name:\"; the file name is the command", .{rel});
        return;
    }
    if (has_description and has_hint) {
        pass("{s}: prompt front matter has description and argument-hint", .{rel});
    }
}

fn checkDocument(ctx: *Context, rel: []const u8, bytes: []const u8) void {
    if (std.mem.startsWith(u8, bytes, "---")) {
        ctx.fail("{s}: document must not start with front matter; Codex injects it as text", .{rel});
        return;
    }
    if (!std.mem.startsWith(u8, bytes, "# ")) {
        ctx.fail("{s}: document does not start with a \"# \" heading", .{rel});
        return;
    }
    pass("{s}: plain Markdown document", .{rel});
}

fn checkMarkdown(ctx: *Context, rel: []const u8, bytes: []const u8) void {
    if (bytes.len == 0) {
        ctx.fail("{s}: empty file", .{rel});
        return;
    }
    if (eql(rel, "README.md") or eql(rel, "AGENTS.md")) {
        checkDocument(ctx, rel, bytes);
    } else if (std.mem.startsWith(u8, rel, "prompts/") and
        std.mem.endsWith(u8, rel, ".md") and std.mem.count(u8, rel, "/") == 1)
    {
        checkPrompt(ctx, rel, bytes);
    } else if (std.mem.startsWith(u8, rel, "skills/") and
        std.mem.endsWith(u8, rel, "/SKILL.md"))
    {
        checkSkill(ctx, rel, bytes);
    } else {
        ctx.fail("{s}: unclassified Markdown; expected README.md, AGENTS.md, " ++
            "prompts/<name>.md or skills/<name>/SKILL.md", .{rel});
    }
}

/// `AGENTS.md` is the only place that names the tools for Codex; require the
/// full documented surface there so the instructions cannot drift silently.
fn checkAgentsTools(ctx: *Context) void {
    const bytes = ctx.readFile("AGENTS.md") catch |err| {
        ctx.fail("AGENTS.md: cannot read ({s})", .{@errorName(err)});
        return;
    };
    var missing: usize = 0;
    for (tool_names) |name| {
        const quoted = std.fmt.allocPrint(ctx.allocator, "`{s}`", .{name}) catch {
            ctx.fail("allocator failure while checking AGENTS.md", .{});
            return;
        };
        if (std.mem.indexOf(u8, bytes, quoted) == null) {
            ctx.fail("AGENTS.md: does not name the tool {s}", .{quoted});
            missing += 1;
        }
    }
    if (missing == 0) {
        pass("AGENTS.md: names all {d} MCP tools", .{tool_names.len});
    }
}

fn checkNoExecutables(ctx: *Context) void {
    // The package is logic-free: every file is Markdown, the TOML example, or
    // this test itself. Content is checked for a shebang, the mode for any
    // execute bit; `validate.zig` is exempt from the mode rule only.
    var dir = std.Io.Dir.cwd().openDir(ctx.io, ctx.root, .{ .iterate = true }) catch |err| {
        ctx.fail("{s}: cannot open package root ({s})", .{ ctx.root, @errorName(err) });
        return;
    };
    defer dir.close(ctx.io);

    var walker = dir.walk(ctx.allocator) catch |err| {
        ctx.fail("{s}: cannot walk package root ({s})", .{ ctx.root, @errorName(err) });
        return;
    };
    defer walker.deinit();

    var clean = true;
    var markdown_seen: usize = 0;
    while (walker.next(ctx.io) catch null) |entry| {
        if (entry.kind != .file) continue;
        const rel = displayPath(entry.path);
        const basename = entry.basename;
        const is_test = eql(basename, "validate.zig");
        const is_markdown = std.mem.endsWith(u8, basename, ".md");
        const is_toml_example = std.mem.endsWith(u8, basename, ".toml.example");
        if (!is_test and !is_markdown and !is_toml_example) {
            clean = false;
            ctx.fail("{s}: not Markdown or the TOML example; " ++
                "the package must hold no executable logic", .{pkgPath(ctx, rel)});
            continue;
        }

        const bytes = dir.readFileAlloc(ctx.io, entry.path, ctx.allocator, .limited(read_max)) catch |err| {
            clean = false;
            ctx.fail("{s}: cannot read ({s})", .{ pkgPath(ctx, rel), @errorName(err) });
            continue;
        };
        // A shebang would make the file an executable script; even the test
        // does not carry one.
        if (std.mem.startsWith(u8, bytes, "#!")) {
            clean = false;
            ctx.fail("{s}: starts with a shebang", .{pkgPath(ctx, rel)});
        }

        const stat = dir.statFile(ctx.io, entry.path, .{}) catch |err| {
            clean = false;
            ctx.fail("{s}: cannot stat ({s})", .{ pkgPath(ctx, rel), @errorName(err) });
            continue;
        };
        if (!is_test and hasExecutableBit(stat)) {
            clean = false;
            ctx.fail("{s}: has an executable mode bit", .{pkgPath(ctx, rel)});
        }

        if (is_markdown) {
            markdown_seen += 1;
            checkMarkdown(ctx, rel, bytes);
        }
    }

    for (required_files) |rel| {
        const path = std.fs.path.join(ctx.allocator, &.{ ctx.root, rel }) catch continue;
        std.Io.Dir.cwd().access(ctx.io, path, .{}) catch {
            clean = false;
            ctx.fail("{s}: required file is missing", .{rel});
        };
    }

    if (markdown_seen < required_files.len - 2) {
        clean = false;
        ctx.fail("{s}: walked {d} Markdown files, expected at least {d}", .{
            ctx.root, markdown_seen, required_files.len - 2,
        });
    }
    if (clean) {
        pass("{s}: every file is Markdown or the TOML example, with no shebang " ++
            "and no executable mode", .{ctx.root});
    }
}

/// Walker paths are relative to the package root; drop the `./` a walk from
/// the current directory adds, so messages match the documented file names.
fn displayPath(path: []const u8) []const u8 {
    return if (std.mem.startsWith(u8, path, "./")) path[2..] else path;
}

/// `rel` as a path a reader recognises: no `./` prefix when the package is the
/// current directory.
fn pkgPath(ctx: *Context, rel: []const u8) []const u8 {
    if (eql(ctx.root, ".")) return rel;
    return std.fmt.allocPrint(ctx.allocator, "{s}/{s}", .{ ctx.root, rel }) catch rel;
}

fn hasExecutableBit(stat: std.Io.File.Stat) bool {
    const Permissions = std.Io.File.Permissions;
    if (comptime Permissions.has_executable_bit) {
        return stat.permissions.toMode() & 0o111 != 0;
    }
    return false;
}

/// `@src().file` is only the basename for a root source file under `zig run`, so
/// the package directory is found by probing the documented locations instead.
fn resolveRoot(ctx: *Context) ?[]const u8 {
    const candidates = [_][]const u8{
        "integrations/codex", // repository root, as documented above
        ".", // run from inside the package
    };
    for (candidates) |candidate| {
        const path = std.fs.path.join(ctx.allocator, &.{ candidate, toml_path }) catch continue;
        std.Io.Dir.cwd().access(ctx.io, path, .{}) catch continue;
        return candidate;
    }
    return null;
}

pub fn main(init: std.process.Init) !void {
    const allocator = init.arena.allocator();

    var ctx = Context{ .io = init.io, .allocator = allocator };
    ctx.root = resolveRoot(&ctx) orelse {
        std.debug.print("FAIL: cannot find the Codex package; run this from the " ++
            "repository root or from integrations/codex\n", .{});
        std.process.exit(1);
    };

    std.debug.print("Zibra OpenAI Codex integration schema test ({s})\n", .{ctx.root});

    checkToml(&ctx);
    checkNoExecutables(&ctx);
    checkAgentsTools(&ctx);

    if (ctx.failures != 0) {
        std.debug.print("\n{d} check(s) failed\n", .{ctx.failures});
        std.process.exit(1);
    }
    std.debug.print("\nall checks passed\n", .{});
}

test "stripComment leaves # inside strings and drops trailing comments" {
    try std.testing.expectEqualStrings(
        "command = \"zibra\" ",
        stripComment("command = \"zibra\" # the binary"),
    );
    try std.testing.expectEqualStrings(
        "args = [\"a#b\"]",
        stripComment("args = [\"a#b\"]"),
    );
    try std.testing.expectEqualStrings("", stripComment("# whole line"));
}

test "parseStringArray accepts only quoted string elements" {
    const allocator = std.testing.allocator;

    const one = (try parseStringArray(allocator, "[\"mcp\"]")).?;
    defer allocator.free(one);
    try std.testing.expectEqual(@as(usize, 1), one.len);
    try std.testing.expectEqualStrings("mcp", one[0]);

    const two = (try parseStringArray(allocator, "[ 'mcp' , \"--quiet\" ]")).?;
    defer allocator.free(two);
    try std.testing.expectEqual(@as(usize, 2), two.len);
    try std.testing.expectEqualStrings("--quiet", two[1]);

    try std.testing.expectEqual(@as(?[]const []const u8, null), try parseStringArray(allocator, "[mcp]"));
    try std.testing.expectEqual(@as(?[]const []const u8, null), try parseStringArray(allocator, "[\"mcp\",]"));
    try std.testing.expectEqual(@as(?[]const []const u8, null), try parseStringArray(allocator, "\"mcp\""));
}
