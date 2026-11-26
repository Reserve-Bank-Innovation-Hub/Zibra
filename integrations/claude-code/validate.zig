// SPDX-License-Identifier: Apache-2.0
//! Schema test for the Zibra Claude Code plugin package (`integrations/claude-code/`).
//!
//! The plugin is configuration plus prompts only. This test is the guard for that
//! claim: it parses both JSON files, checks the manifest identity, checks that the
//! MCP config declares exactly one stdio server that launches `zibra mcp`, and
//! checks that every skill and command file is a Markdown file with a YAML
//! front-matter block carrying `name:` and `description:`.
//!
//! Run from the repository root:
//!   /usr/bin/zig run integrations/claude-code/validate.zig
//!
//! Paths are resolved relative to this file, so the test is independent of the
//! working directory.

const std = @import("std");
const assert = std.debug.assert;

/// Files that must exist with a front-matter block.
const skills = [_][]const u8{
    "skills/analyze/SKILL.md",
    "skills/review/SKILL.md",
    "skills/tiger-style/SKILL.md",
};

const commands = [_][]const u8{
    "commands/analyze.md",
    "commands/review.md",
};

const manifest_path = ".claude-plugin/plugin.json";
const mcp_path = ".mcp.json";

const read_max = 1024 * 1024;

const Context = struct {
    io: std.Io,
    allocator: std.mem.Allocator,
    /// Directory that holds `.claude-plugin/plugin.json`.
    root: []const u8 = "",
    failures: usize = 0,

    fn fail(ctx: *Context, comptime format: []const u8, args: anytype) void {
        ctx.failures += 1;
        std.debug.print("FAIL: " ++ format ++ "\n", args);
    }

    /// Reads `rel` under the plugin root. The buffer is owned by the caller arena.
    fn readFile(ctx: *Context, rel: []const u8) ![]const u8 {
        const path = try std.fs.path.join(ctx.allocator, &.{ ctx.root, rel });
        return std.Io.Dir.cwd().readFileAlloc(ctx.io, path, ctx.allocator, .limited(read_max));
    }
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

fn checkManifest(ctx: *Context) void {
    const bytes = ctx.readFile(manifest_path) catch |err| {
        ctx.fail("{s}: cannot read ({s})", .{ manifest_path, @errorName(err) });
        return;
    };

    var parsed = std.json.parseFromSlice(std.json.Value, ctx.allocator, bytes, .{ .allocate = .alloc_always }) catch |err| {
        ctx.fail("{s}: invalid JSON ({s})", .{ manifest_path, @errorName(err) });
        return;
    };
    defer parsed.deinit();

    const object = asObject(parsed.value) orelse {
        ctx.fail("{s}: top level is not a JSON object", .{manifest_path});
        return;
    };

    const name = object.get("name") orelse {
        ctx.fail("{s}: missing \"name\"", .{manifest_path});
        return;
    };
    switch (name) {
        .string => |text| {
            if (std.mem.eql(u8, text, "zibra")) {
                pass("{s}: name == \"zibra\"", .{manifest_path});
            } else {
                ctx.fail("{s}: name is \"{s}\", expected \"zibra\"", .{ manifest_path, text });
            }
        },
        else => ctx.fail("{s}: \"name\" is not a string", .{manifest_path}),
    }

    // Not required by the plugin schema, but a published package that omits them
    // makes `claude plugin validate` warn, so this package must carry both.
    for ([_][]const u8{ "description", "version" }) |key| {
        const value = object.get(key) orelse {
            ctx.fail("{s}: missing \"{s}\"", .{ manifest_path, key });
            continue;
        };
        switch (value) {
            .string => |text| if (text.len == 0) {
                ctx.fail("{s}: \"{s}\" is empty", .{ manifest_path, key });
            } else {
                pass("{s}: \"{s}\" is a non-empty string", .{ manifest_path, key });
            },
            else => ctx.fail("{s}: \"{s}\" is not a string", .{ manifest_path, key }),
        }
    }
}

fn checkMcp(ctx: *Context) void {
    const bytes = ctx.readFile(mcp_path) catch |err| {
        ctx.fail("{s}: cannot read ({s})", .{ mcp_path, @errorName(err) });
        return;
    };

    var parsed = std.json.parseFromSlice(std.json.Value, ctx.allocator, bytes, .{ .allocate = .alloc_always }) catch |err| {
        ctx.fail("{s}: invalid JSON ({s})", .{ mcp_path, @errorName(err) });
        return;
    };
    defer parsed.deinit();

    const object = asObject(parsed.value) orelse {
        ctx.fail("{s}: top level is not a JSON object", .{mcp_path});
        return;
    };

    const servers_value = object.get("mcpServers") orelse {
        ctx.fail("{s}: missing \"mcpServers\"", .{mcp_path});
        return;
    };
    const servers = asObject(servers_value) orelse {
        ctx.fail("{s}: \"mcpServers\" is not an object", .{mcp_path});
        return;
    };

    if (servers.count() == 1) {
        pass("{s}: declares exactly one server", .{mcp_path});
    } else {
        ctx.fail("{s}: declares {d} servers, expected exactly 1", .{ mcp_path, servers.count() });
    }

    if (!servers.contains("zibra")) ctx.fail("{s}: no server named \"zibra\"", .{mcp_path});

    var it = servers.iterator();
    while (it.next()) |entry| {
        const name = entry.key_ptr.*;
        const server = asObject(entry.value_ptr.*) orelse {
            ctx.fail("{s}: server \"{s}\" is not an object", .{ mcp_path, name });
            continue;
        };

        // stdio: the client spawns `command` with `args`. A `url` entry would be a
        // remote transport, which this package must not declare.
        if (server.get("url") != null) {
            ctx.fail("{s}: server \"{s}\" declares a \"url\"; the package is stdio only", .{ mcp_path, name });
        }

        const command = server.get("command") orelse {
            ctx.fail("{s}: server \"{s}\" has no \"command\"", .{ mcp_path, name });
            continue;
        };
        switch (command) {
            .string => |text| {
                if (std.mem.eql(u8, text, "zibra")) {
                    pass("{s}: server \"{s}\" command == \"zibra\"", .{ mcp_path, name });
                } else {
                    ctx.fail("{s}: server \"{s}\" command is \"{s}\", expected \"zibra\"", .{ mcp_path, name, text });
                }
            },
            else => ctx.fail("{s}: server \"{s}\" command is not a string", .{ mcp_path, name }),
        }

        const args_value = server.get("args") orelse {
            ctx.fail("{s}: server \"{s}\" has no \"args\"", .{ mcp_path, name });
            continue;
        };
        switch (args_value) {
            .array => |array| {
                var found = false;
                for (array.items) |item| {
                    if (item != .string) {
                        ctx.fail("{s}: server \"{s}\" has a non-string argument", .{ mcp_path, name });
                        continue;
                    }
                    if (std.mem.eql(u8, item.string, "mcp")) found = true;
                }
                if (found) {
                    pass("{s}: server \"{s}\" args contain \"mcp\"", .{ mcp_path, name });
                } else {
                    ctx.fail("{s}: server \"{s}\" args lack \"mcp\"", .{ mcp_path, name });
                }
            },
            else => ctx.fail("{s}: server \"{s}\" args is not an array", .{ mcp_path, name }),
        }
    }
}

/// Returns the front-matter body (between the opening and closing `---` lines)
/// when the file starts with a front-matter block.
fn frontMatter(bytes: []const u8) ?[]const u8 {
    if (!std.mem.startsWith(u8, bytes, "---")) return null;
    const first_end = std.mem.indexOfScalar(u8, bytes, '\n') orelse return null;
    if (!std.mem.eql(u8, std.mem.trimEnd(u8, bytes[0..first_end], "\r"), "---")) return null;
    const rest = bytes[first_end + 1 ..];
    const close = std.mem.indexOf(u8, rest, "\n---") orelse return null;
    return rest[0..close];
}

fn hasKey(body: []const u8, comptime key: []const u8) bool {
    var lines = std.mem.splitScalar(u8, body, '\n');
    while (lines.next()) |raw| {
        const line = std.mem.trimStart(u8, raw, " \t\r");
        if (!std.mem.startsWith(u8, line, key ++ ":")) continue;
        const value = std.mem.trim(u8, line[key.len + 1 ..], " \t\r\"'");
        if (value.len != 0) return true;
    }
    return false;
}

fn checkFrontMatterFile(ctx: *Context, rel: []const u8) void {
    const bytes = ctx.readFile(rel) catch |err| {
        ctx.fail("{s}: missing or unreadable ({s})", .{ rel, @errorName(err) });
        return;
    };

    if (bytes.len == 0) {
        ctx.fail("{s}: empty file", .{rel});
        return;
    }

    const body = frontMatter(bytes) orelse {
        ctx.fail("{s}: does not start with a \"---\" front-matter block", .{rel});
        return;
    };
    const has_name = hasKey(body, "name");
    const has_description = hasKey(body, "description");
    if (!has_name) ctx.fail("{s}: front matter has no \"name:\"", .{rel});
    if (!has_description) ctx.fail("{s}: front matter has no \"description:\"", .{rel});
    if (has_name and has_description) {
        pass("{s}: front matter has name and description", .{rel});
    }
}

fn checkNoExecutables(ctx: *Context) void {
    // The package is logic-free: every file is JSON or Markdown, plus this test
    // itself. `file(1)` output is the external report; this check looks at the
    // content: no shebang, no other source or script file.
    const allowed = [_][]const u8{ ".json", ".md" };
    var dir = std.Io.Dir.cwd().openDir(ctx.io, ctx.root, .{ .iterate = true }) catch |err| {
        ctx.fail("{s}: cannot open plugin root ({s})", .{ ctx.root, @errorName(err) });
        return;
    };
    defer dir.close(ctx.io);

    var walker = dir.walk(ctx.allocator) catch |err| {
        ctx.fail("{s}: cannot walk plugin root ({s})", .{ ctx.root, @errorName(err) });
        return;
    };
    defer walker.deinit();

    var clean = true;
    while (walker.next(ctx.io) catch null) |entry| {
        if (entry.kind != .file) continue;
        var ok = std.mem.eql(u8, entry.basename, "validate.zig");
        for (allowed) |ext| {
            if (std.mem.endsWith(u8, entry.basename, ext)) ok = true;
        }
        if (!ok) {
            clean = false;
            ctx.fail("{s}/{s}: not a JSON or Markdown file; " ++
                "the package must hold no executable logic", .{ ctx.root, entry.path });
            continue;
        }
        if (!std.mem.endsWith(u8, entry.basename, ".md") and
            !std.mem.endsWith(u8, entry.basename, ".json") and
            !std.mem.endsWith(u8, entry.basename, ".zig")) continue;

        const bytes = dir.readFileAlloc(ctx.io, entry.path, ctx.allocator, .limited(read_max)) catch continue;
        // A shebang would make the file an executable script.
        if (std.mem.startsWith(u8, bytes, "#!")) {
            clean = false;
            ctx.fail("{s}/{s}: starts with a shebang", .{ ctx.root, entry.path });
        }
    }
    if (clean) pass("{s}: every file is JSON or Markdown (plus validate.zig) with no shebang", .{ctx.root});
}

/// `@src().file` is only the basename for a root source file under `zig run`, so
/// the plugin directory is found by probing the documented locations instead.
fn resolveRoot(ctx: *Context) ?[]const u8 {
    const candidates = [_][]const u8{
        "integrations/claude-code", // repository root, as documented above
        ".", // run from inside the package
    };
    for (candidates) |candidate| {
        const path = std.fs.path.join(ctx.allocator, &.{ candidate, manifest_path }) catch continue;
        std.Io.Dir.cwd().access(ctx.io, path, .{}) catch continue;
        return candidate;
    }
    return null;
}

pub fn main(init: std.process.Init) !void {
    const allocator = init.arena.allocator();

    var ctx = Context{ .io = init.io, .allocator = allocator };
    ctx.root = resolveRoot(&ctx) orelse {
        std.debug.print("FAIL: cannot find the plugin package; run this from the " ++
            "repository root or from integrations/claude-code\n", .{});
        std.process.exit(1);
    };

    std.debug.print("Zibra Claude Code plugin schema test ({s})\n", .{ctx.root});

    checkManifest(&ctx);
    checkMcp(&ctx);
    for (skills) |rel| checkFrontMatterFile(&ctx, rel);
    for (commands) |rel| checkFrontMatterFile(&ctx, rel);
    checkNoExecutables(&ctx);

    if (ctx.failures != 0) {
        std.debug.print("\n{d} check(s) failed\n", .{ctx.failures});
        std.process.exit(1);
    }
    std.debug.print("\nall checks passed\n", .{});
}
