// SPDX-License-Identifier: Apache-2.0
//! Schema test for the Zibra Cursor integration package (`integrations/cursor/`).
//!
//! The package is configuration plus prompts only. This test is the guard for
//! that claim: it parses `mcp.json`, checks that it declares exactly one stdio
//! server that launches `zibra mcp`, checks the rules' front matter, checks that
//! the command and subagent files exist and are non-empty, and checks that no
//! file in the package carries a shebang or an executable mode bit (other than
//! this test itself).
//!
//! Run from the repository root:
//!   /usr/bin/zig run integrations/cursor/validate.zig
//!
//! Paths are resolved relative to the package, so the test is independent of
//! the working directory.

const std = @import("std");

const rules = [_][]const u8{
    ".cursor/rules/zibra.mdc",
    ".cursor/rules/zibra-tiger-style.mdc",
};

const commands = [_][]const u8{
    ".cursor/commands/zibra-analyze.md",
    ".cursor/commands/zibra-review.md",
};

const agents = [_][]const u8{
    ".cursor/agents/zibra-reviewer.md",
};

const readme_path = "README.md";
const mcp_path = "mcp.json";

const read_max = 1024 * 1024;

const Context = struct {
    io: std.Io,
    allocator: std.mem.Allocator,
    /// Directory that holds `mcp.json`.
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

fn asObject(value: std.json.Value) ?std.json.ObjectMap {
    return switch (value) {
        .object => |object| object,
        else => null,
    };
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

        // stdio: the client spawns `command` with `args`. A `url` entry would be
        // a remote transport, which this package must not declare.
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

/// Finds a non-empty `key:` line in a front-matter body and returns its value
/// with surrounding whitespace and quotes removed.
fn frontMatterValue(body: []const u8, comptime key: []const u8) ?[]const u8 {
    var lines = std.mem.splitScalar(u8, body, '\n');
    while (lines.next()) |raw| {
        const line = std.mem.trimStart(u8, raw, " \t\r");
        if (!std.mem.startsWith(u8, line, key ++ ":")) continue;
        const value = std.mem.trim(u8, line[key.len + 1 ..], " \t\r\"'");
        if (value.len != 0) return value;
    }
    return null;
}

fn checkRule(ctx: *Context, rel: []const u8) void {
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
    const description = frontMatterValue(body, "description");
    if (description == null) {
        ctx.fail("{s}: front matter has no non-empty \"description:\"", .{rel});
    }
    const globs = frontMatterValue(body, "globs");
    const always_apply = frontMatterValue(body, "alwaysApply");
    if (globs == null and always_apply == null) {
        ctx.fail("{s}: front matter has neither \"globs:\" nor \"alwaysApply:\"", .{rel});
    }
    if (description != null and (globs != null or always_apply != null)) {
        pass("{s}: front matter has description and globs/alwaysApply", .{rel});
    }
}

/// `zibra.mdc` is the always-on rule; the Tiger Style rule is glob-scoped. The
/// generic check above would accept either shape for either file, so pin both
/// roles here.
fn checkRuleRoles(ctx: *Context) void {
    const zibra = ctx.readFile(rules[0]) catch return;
    if (frontMatter(zibra)) |body| {
        const value = frontMatterValue(body, "alwaysApply");
        if (value != null and std.mem.eql(u8, value.?, "true")) {
            pass("{s}: alwaysApply is true", .{rules[0]});
        } else {
            ctx.fail("{s}: alwaysApply is not true", .{rules[0]});
        }
    }

    const tiger = ctx.readFile(rules[1]) catch return;
    if (frontMatter(tiger)) |body| {
        if (frontMatterValue(body, "globs")) |globs| {
            pass("{s}: globs is non-empty", .{rules[1]});
            if (std.mem.indexOf(u8, globs, ".c") == null) {
                ctx.fail("{s}: globs does not mention C files", .{rules[1]});
            }
        } else {
            ctx.fail("{s}: no \"globs:\"", .{rules[1]});
        }
    }
}

fn checkNonEmpty(ctx: *Context, rel: []const u8) void {
    const bytes = ctx.readFile(rel) catch |err| {
        ctx.fail("{s}: missing or unreadable ({s})", .{ rel, @errorName(err) });
        return;
    };
    if (bytes.len == 0) {
        ctx.fail("{s}: empty file", .{rel});
        return;
    }
    pass("{s}: exists and is non-empty ({d} bytes)", .{ rel, bytes.len });
}

fn checkAgent(ctx: *Context, rel: []const u8) void {
    checkNonEmpty(ctx, rel);
    const bytes = ctx.readFile(rel) catch return;
    const body = frontMatter(bytes) orelse {
        ctx.fail("{s}: does not start with a \"---\" front-matter block", .{rel});
        return;
    };
    if (frontMatterValue(body, "description")) |_| {
        pass("{s}: front matter has a description", .{rel});
    } else {
        ctx.fail("{s}: front matter has no non-empty \"description:\"", .{rel});
    }
}

fn checkNoExecutables(ctx: *Context) void {
    // The package is logic-free: every file is JSON, Markdown or MDC, plus this
    // test itself. `file(1)` output is the external report; this check looks at
    // the content and the mode bits.
    const allowed = [_][]const u8{ ".json", ".md", ".mdc" };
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
    while (walker.next(ctx.io) catch null) |entry| {
        if (entry.kind != .file) continue;
        const is_test = std.mem.eql(u8, entry.basename, "validate.zig");

        var ext_allowed = false;
        for (allowed) |ext| {
            if (std.mem.endsWith(u8, entry.basename, ext)) ext_allowed = true;
        }
        if (!is_test and !ext_allowed) {
            clean = false;
            ctx.fail("{s}/{s}: not a JSON, Markdown or MDC file; " ++
                "the package must hold no executable logic", .{ ctx.root, entry.path });
            continue;
        }

        const bytes = dir.readFileAlloc(ctx.io, entry.path, ctx.allocator, .limited(read_max)) catch continue;
        // A shebang would make the file an executable script.
        if (std.mem.startsWith(u8, bytes, "#!")) {
            clean = false;
            ctx.fail("{s}/{s}: starts with a shebang", .{ ctx.root, entry.path });
        }

        if (!is_test) {
            const stat = dir.statFile(ctx.io, entry.path, .{}) catch continue;
            if (comptime std.Io.File.Permissions.has_executable_bit) {
                if (stat.permissions.toMode() & 0o111 != 0) {
                    clean = false;
                    ctx.fail("{s}/{s}: has an executable mode bit", .{ ctx.root, entry.path });
                }
            }
        }
    }
    if (clean) pass("{s}: every file is JSON/Markdown/MDC (plus validate.zig), no shebang, no executable bits", .{ctx.root});
}

/// `@src().file` is only the basename for a root source file under `zig run`, so
/// the package directory is found by probing the documented locations instead.
fn resolveRoot(ctx: *Context) ?[]const u8 {
    const candidates = [_][]const u8{
        "integrations/cursor", // repository root, as documented above
        ".", // run from inside the package
    };
    for (candidates) |candidate| {
        const path = std.fs.path.join(ctx.allocator, &.{ candidate, mcp_path }) catch continue;
        std.Io.Dir.cwd().access(ctx.io, path, .{}) catch continue;
        return candidate;
    }
    return null;
}

pub fn main(init: std.process.Init) !void {
    const allocator = init.arena.allocator();

    var ctx = Context{ .io = init.io, .allocator = allocator };
    ctx.root = resolveRoot(&ctx) orelse {
        std.debug.print("FAIL: cannot find the Cursor package; run this from the " ++
            "repository root or from integrations/cursor\n", .{});
        std.process.exit(1);
    };

    std.debug.print("Zibra Cursor integration schema test ({s})\n", .{ctx.root});

    checkMcp(&ctx);
    for (rules) |rel| checkRule(&ctx, rel);
    checkRuleRoles(&ctx);
    for (commands) |rel| checkNonEmpty(&ctx, rel);
    for (agents) |rel| checkAgent(&ctx, rel);
    checkNonEmpty(&ctx, readme_path);
    checkNoExecutables(&ctx);

    if (ctx.failures != 0) {
        std.debug.print("\n{d} check(s) failed\n", .{ctx.failures});
        std.process.exit(1);
    }
    std.debug.print("\nall checks passed\n", .{});
}
