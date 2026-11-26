// SPDX-License-Identifier: Apache-2.0
//! Schema test for the Zibra OpenCode package (`integrations/opencode/`).
//!
//! The package is configuration plus prompts only. This test is the guard for
//! that claim: it strips the comments from `opencode.jsonc`, parses the result
//! with `std.json`, checks that exactly one enabled local MCP server named
//! `zibra` launches `zibra mcp`, checks the front matter OpenCode requires for
//! the agent, commands and skills, and rejects any executable file in the tree.
//!
//! Run from the repository root:
//!   /usr/bin/zig run integrations/opencode/validate.zig
//!
//! Paths are resolved relative to this file, so the test is independent of the
//! working directory.
//!
//! On `enabled`: OpenCode V2 writes local servers as `mcp.servers.<name>` and
//! expresses "enabled" as the absence of `disabled` (default `false`). The
//! `enabled` key belongs to the deprecated flat `mcp.<name>` form; inside
//! `mcp.servers.<name>` the published schema rejects it (`additionalProperties:
//! false`) and the V2 loader silently drops it, leaving a config that looks
//! switched on but carries no switch. So this test requires `disabled` to be
//! absent or `false` and requires `enabled` to be absent, and it says why.

const std = @import("std");

const config_path = "opencode.jsonc";
const readme_path = "README.md";
const agent_path = "agents/zibra-reviewer.md";

const commands = [_]struct { path: []const u8, tool: []const u8 }{
    .{ .path = "commands/zibra-analyze.md", .tool = "query" },
    .{ .path = "commands/zibra-review.md", .tool = "review" },
};

const skills = [_]struct { path: []const u8, name: []const u8 }{
    .{ .path = "skills/zibra-tiger-style/SKILL.md", .name = "zibra-tiger-style" },
    .{ .path = "skills/zibra-languages/SKILL.md", .name = "zibra-languages" },
};

const tool_names = [_][]const u8{
    "analyze",
    "query",
    "symbols",
    "call_graph",
    "diagnostics",
    "review",
    "list_languages",
};

/// Every local-server key OpenCode documents for the `mcp.servers` shape.
const allowed_server_keys = [_][]const u8{
    "type",
    "command",
    "cwd",
    "environment",
    "disabled",
    "codemode",
    "timeout",
    "protocol",
    "pool",
};

const doc_urls = [_][]const u8{
    "https://opencode.ai/docs/config/",
    "https://opencode.ai/docs/mcp-servers/",
    "https://opencode.ai/docs/agents/",
    "https://opencode.ai/docs/commands/",
    "https://opencode.ai/docs/skills/",
    "https://opencode.ai/docs/plugins/",
    "https://opencode.ai/config.json",
};

const executable_extensions = [_][]const u8{
    ".ts",   ".tsx", ".js",   ".jsx", ".mjs", ".cjs", ".sh",
    ".bash", ".zsh", ".fish", ".ps1", ".py",  ".rb",  ".lua",
    ".pl",   ".php", ".bat",  ".cmd",
};

const read_max = 1024 * 1024;

const Context = struct {
    io: std.Io,
    allocator: std.mem.Allocator,
    /// Directory that holds `opencode.jsonc`.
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

const FrontMatter = struct {
    /// Lines between the opening and closing `---`, without the delimiters.
    block: []const u8,
    /// Everything after the closing `---` line: the Markdown body.
    rest: []const u8,
};

fn pass(comptime format: []const u8, args: anytype) void {
    std.debug.print("ok:   " ++ format ++ "\n", args);
}

fn asObject(value: std.json.Value) ?std.json.ObjectMap {
    return switch (value) {
        .object => |object| object,
        else => null,
    };
}

/// Replaces `//` line comments and `/* */` block comments with spaces,
/// preserving newlines and every character inside a string literal. JSONC
/// trailing commas are not rewritten: the shipped file has none, and a stray
/// one fails the JSON parse below.
fn stripJsonc(allocator: std.mem.Allocator, input: []const u8) ![]u8 {
    const out = try allocator.alloc(u8, input.len);
    var i: usize = 0;
    var in_string = false;
    var escaped = false;

    while (i < input.len) {
        const c = input[i];
        if (in_string) {
            out[i] = c;
            i += 1;
            if (escaped) {
                escaped = false;
            } else if (c == '\\') {
                escaped = true;
            } else if (c == '"') {
                in_string = false;
            }
            continue;
        }
        switch (c) {
            '"' => {
                in_string = true;
                out[i] = c;
                i += 1;
            },
            '/' => {
                if (i + 1 >= input.len) {
                    out[i] = c;
                    i += 1;
                    continue;
                }
                if (input[i + 1] == '/') {
                    while (i < input.len and input[i] != '\n') : (i += 1) out[i] = ' ';
                } else if (input[i + 1] == '*') {
                    out[i] = ' ';
                    out[i + 1] = ' ';
                    i += 2;
                    var closed = false;
                    while (i < input.len) {
                        if (input[i] == '*' and i + 1 < input.len and input[i + 1] == '/') {
                            out[i] = ' ';
                            out[i + 1] = ' ';
                            i += 2;
                            closed = true;
                            break;
                        }
                        out[i] = if (input[i] == '\n') '\n' else ' ';
                        i += 1;
                    }
                    if (!closed) return error.UnterminatedBlockComment;
                } else {
                    out[i] = c;
                    i += 1;
                }
            },
            else => {
                out[i] = c;
                i += 1;
            },
        }
    }
    if (in_string) return error.UnterminatedString;
    return out;
}

fn checkConfig(ctx: *Context) void {
    const raw = ctx.readFile(config_path) catch |err| {
        ctx.fail("{s}: cannot read ({s})", .{ config_path, @errorName(err) });
        return;
    };

    const stripped = stripJsonc(ctx.allocator, raw) catch |err| {
        ctx.fail("{s}: cannot strip comments ({s})", .{ config_path, @errorName(err) });
        return;
    };

    var parsed = std.json.parseFromSlice(std.json.Value, ctx.allocator, stripped, .{
        .allocate = .alloc_always,
    }) catch |err| {
        ctx.fail("{s}: invalid JSONC after comments were stripped ({s})", .{
            config_path, @errorName(err),
        });
        return;
    };
    defer parsed.deinit();

    const root = asObject(parsed.value) orelse {
        ctx.fail("{s}: top level is not a JSON object", .{config_path});
        return;
    };

    if (root.get("$schema")) |schema| {
        switch (schema) {
            .string => |text| {
                if (std.mem.eql(u8, text, "https://opencode.ai/config.json")) {
                    pass("{s}: $schema is the OpenCode config schema", .{config_path});
                } else {
                    ctx.fail("{s}: $schema is \"{s}\", expected \"https://opencode.ai/config.json\"", .{ config_path, text });
                }
            },
            else => ctx.fail("{s}: \"$schema\" is not a string", .{config_path}),
        }
    } else {
        ctx.fail("{s}: missing \"$schema\"", .{config_path});
    }

    const mcp_value = root.get("mcp") orelse {
        ctx.fail("{s}: missing \"mcp\"", .{config_path});
        return;
    };
    const mcp = asObject(mcp_value) orelse {
        ctx.fail("{s}: \"mcp\" is not an object", .{config_path});
        return;
    };

    // V2 nests servers under `mcp.servers`. Anything else here is either a
    // server in the deprecated flat form or a misplaced key.
    var mcp_keys_ok = true;
    var mcp_iterator = mcp.iterator();
    while (mcp_iterator.next()) |entry| {
        const key = entry.key_ptr.*;
        if (std.mem.eql(u8, key, "servers") or std.mem.eql(u8, key, "timeout")) continue;
        mcp_keys_ok = false;
        ctx.fail("{s}: \"mcp.{s}\" is not a V2 MCP key; local servers belong under \"mcp.servers\"", .{ config_path, key });
    }
    if (mcp_keys_ok) pass("{s}: \"mcp\" holds only V2 keys", .{config_path});

    const servers_value = mcp.get("servers") orelse {
        ctx.fail("{s}: missing \"mcp.servers\"", .{config_path});
        return;
    };
    const servers = asObject(servers_value) orelse {
        ctx.fail("{s}: \"mcp.servers\" is not an object", .{config_path});
        return;
    };

    if (servers.count() == 1) {
        pass("{s}: declares exactly one server", .{config_path});
    } else {
        ctx.fail("{s}: declares {d} servers, expected exactly 1", .{ config_path, servers.count() });
    }

    if (!servers.contains("zibra")) {
        ctx.fail("{s}: no server named \"zibra\"", .{config_path});
        return;
    }

    const server = asObject(servers.get("zibra").?) orelse {
        ctx.fail("{s}: server \"zibra\" is not an object", .{config_path});
        return;
    };

    switch (server.get("type") orelse {
        ctx.fail("{s}: server \"zibra\" has no \"type\"", .{config_path});
        return;
    }) {
        .string => |text| {
            if (std.mem.eql(u8, text, "local")) {
                pass("{s}: server \"zibra\" is type \"local\"", .{config_path});
            } else {
                ctx.fail("{s}: server \"zibra\" type is \"{s}\", expected \"local\"", .{ config_path, text });
            }
        },
        else => ctx.fail("{s}: server \"zibra\" type is not a string", .{config_path}),
    }

    const command_value = server.get("command") orelse {
        ctx.fail("{s}: server \"zibra\" has no \"command\"", .{config_path});
        return;
    };
    switch (command_value) {
        .array => |array| {
            var all_strings = true;
            var has_mcp = false;
            for (array.items) |item| {
                switch (item) {
                    .string => |text| {
                        if (std.mem.eql(u8, text, "mcp")) has_mcp = true;
                    },
                    else => all_strings = false,
                }
            }
            if (!all_strings) {
                ctx.fail("{s}: server \"zibra\" command has a non-string element", .{config_path});
            }
            if (array.items.len == 0) {
                ctx.fail("{s}: server \"zibra\" command is empty", .{config_path});
            } else {
                const first = array.items[0];
                switch (first) {
                    .string => |text| {
                        if (std.mem.eql(u8, text, "zibra")) {
                            pass("{s}: server \"zibra\" command[0] == \"zibra\"", .{config_path});
                        } else {
                            ctx.fail("{s}: server \"zibra\" command[0] is \"{s}\", expected \"zibra\"", .{ config_path, text });
                        }
                    },
                    else => ctx.fail("{s}: server \"zibra\" command[0] is not a string", .{config_path}),
                }
            }
            if (has_mcp) {
                pass("{s}: server \"zibra\" command contains \"mcp\"", .{config_path});
            } else {
                ctx.fail("{s}: server \"zibra\" command lacks the \"mcp\" argument", .{config_path});
            }
        },
        else => ctx.fail("{s}: server \"zibra\" command is not an array", .{config_path}),
    }

    // Enabled: no `disabled: true`, and no deprecated `enabled` (see the file
    // comment). Both failures are reported with their own reason.
    var enabled = true;
    if (server.get("enabled")) |value| {
        enabled = false;
        switch (value) {
            .bool => |flag| ctx.fail("{s}: server \"zibra\" sets \"enabled\": {s}; OpenCode V2 ignores " ++
                "\"enabled\" inside \"mcp.servers\" (schema: additionalProperties false). " ++
                "Omit it and leave \"disabled\" unset to keep the server enabled", .{
                config_path, if (flag) "true" else "false",
            }),
            else => ctx.fail("{s}: server \"zibra\" has a non-boolean \"enabled\"", .{config_path}),
        }
    }
    if (server.get("disabled")) |value| {
        switch (value) {
            .bool => |flag| if (flag) {
                enabled = false;
                ctx.fail("{s}: server \"zibra\" is disabled (\"disabled\": true)", .{config_path});
            },
            else => {
                enabled = false;
                ctx.fail("{s}: server \"zibra\" has a non-boolean \"disabled\"", .{config_path});
            },
        }
    }
    if (enabled) {
        pass("{s}: server \"zibra\" is enabled (no \"disabled\", no deprecated \"enabled\")", .{config_path});
    }

    if (server.get("environment")) |environment| {
        var environment_ok = true;
        switch (environment) {
            .object => |map| {
                var it = map.iterator();
                while (it.next()) |entry| {
                    if (entry.value_ptr.* != .string) {
                        environment_ok = false;
                        ctx.fail("{s}: environment variable \"{s}\" is not a string", .{ config_path, entry.key_ptr.* });
                    }
                }
            },
            else => {
                environment_ok = false;
                ctx.fail("{s}: \"environment\" is not an object", .{config_path});
            },
        }
        if (environment_ok) pass("{s}: \"environment\" is a string map", .{config_path});
    }

    var keys_ok = true;
    var server_iterator = server.iterator();
    while (server_iterator.next()) |entry| {
        const key = entry.key_ptr.*;
        // Reported above with a dedicated message.
        if (std.mem.eql(u8, key, "enabled")) continue;
        var known = false;
        for (allowed_server_keys) |allowed| {
            if (std.mem.eql(u8, key, allowed)) known = true;
        }
        if (known) continue;
        keys_ok = false;
        if (std.mem.eql(u8, key, "url")) {
            ctx.fail("{s}: server \"zibra\" declares \"url\"; this package is a local stdio server, not a remote one", .{config_path});
        } else {
            ctx.fail("{s}: server \"zibra\" has undocumented key \"{s}\"", .{ config_path, key });
        }
    }
    if (keys_ok) pass("{s}: server \"zibra\" uses only documented local-server keys", .{config_path});
}

/// Returns the front-matter block and the body when the file starts with a
/// `---` line and closes the block with another `---` line.
fn splitFrontMatter(bytes: []const u8) ?FrontMatter {
    if (!std.mem.startsWith(u8, bytes, "---")) return null;
    const first_end = std.mem.indexOfScalar(u8, bytes, '\n') orelse return null;
    if (!std.mem.eql(u8, std.mem.trim(u8, bytes[0..first_end], " \t\r"), "---")) return null;

    const rest = bytes[first_end + 1 ..];
    var start: usize = 0;
    while (start < rest.len) {
        const end = std.mem.indexOfScalarPos(u8, rest, start, '\n') orelse rest.len;
        const line = std.mem.trim(u8, rest[start..end], " \t\r");
        if (std.mem.eql(u8, line, "---")) {
            const after = if (end < rest.len) end + 1 else rest.len;
            return .{ .block = rest[0..start], .rest = rest[after..] };
        }
        start = end + 1;
    }
    return null;
}

/// Value of a top-level `key:` line, with surrounding quotes removed. Nested
/// YAML (the agent's `permissions:` list) is never matched by a key like
/// `permission:` because the character after the key must be `:`.
fn frontMatterValue(block: []const u8, key: []const u8) ?[]const u8 {
    var lines = std.mem.splitScalar(u8, block, '\n');
    while (lines.next()) |raw| {
        const line = std.mem.trimStart(u8, raw, " \t\r");
        if (!std.mem.startsWith(u8, line, key)) continue;
        if (line.len <= key.len or line[key.len] != ':') continue;
        const value = std.mem.trim(u8, line[key.len + 1 ..], " \t\r\"'");
        if (value.len != 0) return value;
    }
    return null;
}

fn hasKey(block: []const u8, key: []const u8) bool {
    return frontMatterValue(block, key) != null;
}

/// True when a top-level `key:` line exists even with no value on that line,
/// such as a YAML list (`permission:` followed by indented items).
fn hasKeyLine(block: []const u8, key: []const u8) bool {
    var lines = std.mem.splitScalar(u8, block, '\n');
    while (lines.next()) |raw| {
        const line = std.mem.trimStart(u8, raw, " \t\r");
        if (!std.mem.startsWith(u8, line, key)) continue;
        if (line.len > key.len and line[key.len] == ':') return true;
    }
    return false;
}

/// True when the body names `tool` as a code span, e.g. `` `review` ``. A bare
/// substring would also match "reviewer" and "reviews".
fn namesTool(allocator: std.mem.Allocator, body: []const u8, tool: []const u8) bool {
    const needle = std.fmt.allocPrint(allocator, "`{s}`", .{tool}) catch return false;
    return std.mem.indexOf(u8, body, needle) != null;
}

fn loadFrontMatter(ctx: *Context, rel: []const u8) ?FrontMatter {
    const bytes = ctx.readFile(rel) catch |err| {
        ctx.fail("{s}: missing or unreadable ({s})", .{ rel, @errorName(err) });
        return null;
    };
    if (bytes.len == 0) {
        ctx.fail("{s}: empty file", .{rel});
        return null;
    }
    return splitFrontMatter(bytes) orelse {
        ctx.fail("{s}: does not start with a closed \"---\" front-matter block", .{rel});
        return null;
    };
}

fn checkAgent(ctx: *Context) void {
    const front = loadFrontMatter(ctx, agent_path) orelse return;

    if (hasKey(front.block, "description")) {
        pass("{s}: front matter has a description", .{agent_path});
    } else {
        ctx.fail("{s}: front matter has no non-empty \"description:\"", .{agent_path});
    }

    if (frontMatterValue(front.block, "mode")) |mode| {
        if (std.mem.eql(u8, mode, "subagent")) {
            pass("{s}: mode == \"subagent\"", .{agent_path});
        } else {
            ctx.fail("{s}: mode is \"{s}\", expected \"subagent\"", .{ agent_path, mode });
        }
    } else {
        ctx.fail("{s}: front matter has no \"mode:\"; a reviewer must not become the primary agent", .{agent_path});
    }

    // V2 replaced V1's `tools:` and `permission:` with `permissions:`.
    for ([_][]const u8{ "tools", "permission" }) |deprecated| {
        if (hasKeyLine(front.block, deprecated)) {
            ctx.fail("{s}: front matter uses the V1 \"{s}:\" key; V2 uses \"permissions:\"", .{ agent_path, deprecated });
        }
    }

    var missing = false;
    for (tool_names) |tool| {
        if (!namesTool(ctx.allocator, front.rest, tool)) {
            missing = true;
            ctx.fail("{s}: body does not name the \"{s}\" tool", .{ agent_path, tool });
        }
    }
    if (!missing) pass("{s}: body names all seven tools", .{agent_path});
}

fn checkCommand(ctx: *Context, rel: []const u8, tool: []const u8) void {
    const front = loadFrontMatter(ctx, rel) orelse return;

    if (hasKey(front.block, "description")) {
        pass("{s}: front matter has a description", .{rel});
    } else {
        ctx.fail("{s}: front matter has no non-empty \"description:\"", .{rel});
    }

    if (hasKey(front.block, "agent")) {
        pass("{s}: front matter selects an agent", .{rel});
    } else {
        ctx.fail("{s}: front matter has no \"agent:\"; the command should reach the zibra-reviewer", .{rel});
    }

    if (hasKeyLine(front.block, "template")) {
        ctx.fail("{s}: front matter has \"template:\"; for Markdown commands the body is the template", .{rel});
    }

    if (std.mem.indexOf(u8, front.rest, "$ARGUMENTS") != null) {
        pass("{s}: body forwards to the tool with $ARGUMENTS", .{rel});
    } else {
        ctx.fail("{s}: body does not use $ARGUMENTS", .{rel});
    }

    if (namesTool(ctx.allocator, front.rest, tool)) {
        pass("{s}: body names the \"{s}\" tool", .{ rel, tool });
    } else {
        ctx.fail("{s}: body does not name the \"{s}\" tool", .{ rel, tool });
    }
}

fn checkSkill(ctx: *Context, rel: []const u8, expected_name: []const u8) void {
    const front = loadFrontMatter(ctx, rel) orelse return;

    if (frontMatterValue(front.block, "name")) |name| {
        if (std.mem.eql(u8, name, expected_name)) {
            pass("{s}: name == \"{s}\"", .{ rel, name });
        } else {
            ctx.fail("{s}: name is \"{s}\", expected the directory name \"{s}\"", .{ rel, name, expected_name });
        }
    } else {
        ctx.fail("{s}: front matter has no non-empty \"name:\"", .{rel});
    }

    if (hasKey(front.block, "description")) {
        pass("{s}: front matter has a description", .{rel});
    } else {
        ctx.fail("{s}: front matter has no non-empty \"description:\"; OpenCode would not advertise the skill", .{rel});
    }

    if (std.mem.trim(u8, front.rest, " \t\r\n").len == 0) {
        ctx.fail("{s}: body is empty", .{rel});
    }
}

fn checkReadme(ctx: *Context) void {
    const bytes = ctx.readFile(readme_path) catch |err| {
        ctx.fail("{s}: missing or unreadable ({s})", .{ readme_path, @errorName(err) });
        return;
    };
    var missing = false;
    for (doc_urls) |url| {
        if (std.mem.indexOf(u8, bytes, url) == null) {
            missing = true;
            ctx.fail("{s}: does not cite {s}", .{ readme_path, url });
        }
    }
    if (!missing) pass("{s}: cites all {d} OpenCode references", .{ readme_path, doc_urls.len });
}

fn isExecutableExtension(basename: []const u8) bool {
    for (executable_extensions) |extension| {
        if (std.mem.endsWith(u8, basename, extension)) return true;
    }
    return false;
}

fn inPluginsDirectory(path: []const u8) bool {
    var components = std.mem.tokenizeAny(u8, path, "/\\");
    while (components.next()) |component| {
        if (std.mem.eql(u8, component, "plugins")) return true;
    }
    return false;
}

fn checkNoExecutables(ctx: *Context) void {
    // OpenCode auto-loads `.opencode/plugins/*.ts|js`, and a `plugins/` entry in
    // the config is JavaScript too. The package must hold neither.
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
    var files: usize = 0;
    while (walker.next(ctx.io) catch null) |entry| {
        if (entry.kind != .file) continue;
        files += 1;

        if (inPluginsDirectory(entry.path)) {
            clean = false;
            ctx.fail("{s}/{s}: file inside a \"plugins\" directory; OpenCode would load it as JavaScript", .{ ctx.root, entry.path });
            continue;
        }

        const allowed = std.mem.eql(u8, entry.basename, "validate.zig") or
            std.mem.endsWith(u8, entry.basename, ".jsonc") or
            std.mem.endsWith(u8, entry.basename, ".md");

        if (!allowed and isExecutableExtension(entry.basename)) {
            clean = false;
            ctx.fail("{s}/{s}: executable script or source file; the package must hold no executable logic", .{ ctx.root, entry.path });
            continue;
        }
        if (!allowed) {
            clean = false;
            ctx.fail("{s}/{s}: unexpected file type; allowed are .jsonc, .md and validate.zig", .{ ctx.root, entry.path });
            continue;
        }

        const bytes = dir.readFileAlloc(ctx.io, entry.path, ctx.allocator, .limited(read_max)) catch continue;
        // A shebang would make the file an executable script wherever it is read.
        if (std.mem.startsWith(u8, bytes, "#!")) {
            clean = false;
            ctx.fail("{s}/{s}: starts with a shebang", .{ ctx.root, entry.path });
        }
    }
    if (clean) pass("{s}: {d} files, all .jsonc/.md/validate.zig, no plugins, no shebang", .{ ctx.root, files });
}

/// `@src().file` is only the basename for a root source file under `zig run`, so
/// the package directory is found by probing the documented locations instead.
fn resolveRoot(ctx: *Context) ?[]const u8 {
    const candidates = [_][]const u8{
        "integrations/opencode", // repository root, as documented above
        ".", // run from inside the package
    };
    for (candidates) |candidate| {
        const path = std.fs.path.join(ctx.allocator, &.{ candidate, config_path }) catch continue;
        std.Io.Dir.cwd().access(ctx.io, path, .{}) catch continue;
        return candidate;
    }
    return null;
}

pub fn main(init: std.process.Init) !void {
    // A debug allocator under one arena, so the process proves it returns every
    // byte it took: the arena is released, then `deinit` must not report a leak.
    var debug_allocator: std.heap.DebugAllocator(.{}) = .init;
    var arena_state = std.heap.ArenaAllocator.init(debug_allocator.allocator());

    var ctx = Context{ .io = init.io, .allocator = arena_state.allocator() };

    if (resolveRoot(&ctx)) |root| {
        ctx.root = root;
        std.debug.print("Zibra OpenCode package schema test ({s})\n", .{ctx.root});

        checkConfig(&ctx);
        checkAgent(&ctx);
        for (commands) |command| checkCommand(&ctx, command.path, command.tool);
        for (skills) |skill| checkSkill(&ctx, skill.path, skill.name);
        checkReadme(&ctx);
        checkNoExecutables(&ctx);
    } else {
        ctx.fail("cannot find the package; run this from the repository root or from integrations/opencode", .{});
    }

    if (ctx.failures != 0) {
        std.debug.print("\n{d} check(s) failed\n", .{ctx.failures});
    } else {
        std.debug.print("\nall checks passed\n", .{});
    }

    arena_state.deinit();
    const leak = debug_allocator.deinit() == .leak;
    if (leak) {
        std.debug.print("FAIL: the allocator reported leaked memory\n", .{});
    }

    if (ctx.failures != 0 or leak) std.process.exit(1);
}
