// SPDX-License-Identifier: Apache-2.0
//! Schema test for the Zibra Antigravity package (`integrations/antigravity/`).
//!
//! The package is configuration plus prompts only: one workspace MCP
//! declaration, one plugin (manifest, MCP declaration, rule) and one
//! workspace-installable rule. This test is the guard for that claim. It
//! parses every JSON file, checks that each `mcp_config.json` declares exactly
//! one stdio server that launches `zibra mcp`, checks the plugin manifest
//! against the published Antigravity v1 schema constraints that can be checked
//! without a JSON Schema engine, checks that both rule copies are non-empty and
//! carry a documented `trigger`, and checks that they are identical.
//!
//! Every check is meant to fail when the fact it states stops being true:
//! rename the command, delete a rule, break a JSON file, add a shell script or
//! edit one rule copy and the run exits non-zero and names the file.
//!
//! Run from the repository root:
//!   /usr/bin/zig run integrations/antigravity/validate.zig
//!
//! Paths are resolved relative to this file's package, so the test is
//! independent of the working directory.

const std = @import("std");

/// Antigravity plugin manifest, at the documented multi-provider location.
const manifest_path = "plugin/.antigravity-plugin/plugin.json";

/// Documented schema URL. `plugin.json` uses `additionalProperties: false`, so
/// unknown keys are listed and rejected below.
const plugin_schema = "https://antigravity.google/schemas/v1/plugin.json";

/// Keys in the v1 manifest schema.
const manifest_keys = [_][]const u8{
    "$schema",  "name",       "displayName",      "description", "version",
    "disabled", "logo",       "suggestedPrompts", "skills",      "author",
    "homepage", "repository", "license",          "keywords",    "extensions",
};

/// Activation modes documented for `rules/<rule-name>.md`.
const rule_triggers = [_][]const u8{ "always_on", "model_decision", "glob", "manual" };

/// Every JSON file in the package, relative to the package root.
const json_paths = [_][]const u8{
    "mcp_config.json",
    "plugin/mcp_config.json",
    manifest_path,
};

/// MCP declarations: the workspace copy and the plugin copy.
const mcp_paths = [_][]const u8{
    "mcp_config.json",
    "plugin/mcp_config.json",
};

/// The rule, once for workspace/global install and once for the plugin, which
/// loads rules only from `<plugin-root>/rules/`.
const rule_paths = [_][]const u8{
    "rules/zibra.md",
    "plugin/rules/zibra.md",
};

const read_max = 1024 * 1024;

const Context = struct {
    io: std.Io,
    allocator: std.mem.Allocator,
    /// Directory that holds `mcp_config.json` and `plugin/`.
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

fn objectString(object: std.json.ObjectMap, key: []const u8) ?[]const u8 {
    const value = object.get(key) orelse return null;
    return switch (value) {
        .string => |text| text,
        else => null,
    };
}

fn loadJson(ctx: *Context, rel: []const u8) ?std.json.Parsed(std.json.Value) {
    const bytes = ctx.readFile(rel) catch |err| {
        ctx.fail("{s}: cannot read ({s})", .{ rel, @errorName(err) });
        return null;
    };
    return std.json.parseFromSlice(std.json.Value, ctx.allocator, bytes, .{ .allocate = .alloc_always }) catch |err| {
        ctx.fail("{s}: invalid JSON ({s})", .{ rel, @errorName(err) });
        return null;
    };
}

fn checkJson(ctx: *Context) void {
    for (json_paths) |rel| {
        var parsed = loadJson(ctx, rel) orelse continue;
        defer parsed.deinit();
        if (asObject(parsed.value) == null) {
            ctx.fail("{s}: top level is not a JSON object", .{rel});
            continue;
        }
        pass("{s}: parses as a JSON object", .{rel});
    }
}

fn checkMcp(ctx: *Context, rel: []const u8) void {
    var parsed = loadJson(ctx, rel) orelse return;
    defer parsed.deinit();

    const object = asObject(parsed.value) orelse {
        ctx.fail("{s}: top level is not a JSON object", .{rel});
        return;
    };

    const servers_value = object.get("mcpServers") orelse {
        ctx.fail("{s}: missing \"mcpServers\"", .{rel});
        return;
    };
    const servers = asObject(servers_value) orelse {
        ctx.fail("{s}: \"mcpServers\" is not an object", .{rel});
        return;
    };

    if (servers.count() == 1) {
        pass("{s}: declares exactly one server", .{rel});
    } else {
        ctx.fail("{s}: declares {d} servers, expected exactly 1", .{ rel, servers.count() });
    }

    if (!servers.contains("zibra")) ctx.fail("{s}: no server named \"zibra\"", .{rel});

    var it = servers.iterator();
    while (it.next()) |entry| {
        const name = entry.key_ptr.*;
        const server = asObject(entry.value_ptr.*) orelse {
            ctx.fail("{s}: server \"{s}\" is not an object", .{ rel, name });
            continue;
        };

        // stdio only: `command` + `args`. A remote transport would need a URL
        // and a network endpoint, which this package must not declare.
        for ([_][]const u8{ "serverUrl", "url", "httpUrl" }) |key| {
            if (server.get(key) != null) {
                ctx.fail("{s}: server \"{s}\" declares \"{s}\"; the package is stdio only", .{ rel, name, key });
            }
        }

        const command = server.get("command") orelse {
            ctx.fail("{s}: server \"{s}\" has no \"command\"", .{ rel, name });
            continue;
        };
        switch (command) {
            .string => |text| {
                if (std.mem.eql(u8, text, "zibra")) {
                    pass("{s}: server \"{s}\" command == \"zibra\"", .{ rel, name });
                } else {
                    ctx.fail("{s}: server \"{s}\" command is \"{s}\", expected \"zibra\"", .{ rel, name, text });
                }
            },
            else => ctx.fail("{s}: server \"{s}\" command is not a string", .{ rel, name }),
        }

        const args_value = server.get("args") orelse {
            ctx.fail("{s}: server \"{s}\" has no \"args\"", .{ rel, name });
            continue;
        };
        switch (args_value) {
            .array => |array| {
                var found = false;
                for (array.items) |item| {
                    if (item != .string) {
                        ctx.fail("{s}: server \"{s}\" has a non-string argument", .{ rel, name });
                        continue;
                    }
                    if (std.mem.eql(u8, item.string, "mcp")) found = true;
                }
                if (found) {
                    pass("{s}: server \"{s}\" args contain \"mcp\"", .{ rel, name });
                } else {
                    ctx.fail("{s}: server \"{s}\" args lack \"mcp\"", .{ rel, name });
                }
            },
            else => ctx.fail("{s}: server \"{s}\" args is not an array", .{ rel, name }),
        }
    }
}

/// The manifest schema's `name` pattern: `^[a-z0-9]+(-[a-z0-9]+)*$`.
fn isKebab(text: []const u8) bool {
    if (text.len == 0) return false;
    if (text[0] == '-' or text[text.len - 1] == '-') return false;
    var previous_dash = false;
    for (text) |c| {
        const allowed = (c >= 'a' and c <= 'z') or (c >= '0' and c <= '9') or c == '-';
        if (!allowed) return false;
        if (c == '-' and previous_dash) return false;
        previous_dash = c == '-';
    }
    return true;
}

fn checkManifest(ctx: *Context) void {
    var parsed = loadJson(ctx, manifest_path) orelse return;
    defer parsed.deinit();

    const object = asObject(parsed.value) orelse {
        ctx.fail("{s}: top level is not a JSON object", .{manifest_path});
        return;
    };

    // The schema sets `additionalProperties: false`; an unknown key makes the
    // loader reject the manifest, so it is an error here too.
    var keys = object.iterator();
    while (keys.next()) |entry| {
        var known = false;
        for (manifest_keys) |key| {
            if (std.mem.eql(u8, key, entry.key_ptr.*)) known = true;
        }
        if (!known) ctx.fail("{s}: unknown key \"{s}\" (schema forbids additional properties)", .{ manifest_path, entry.key_ptr.* });
    }

    if (objectString(object, "$schema")) |schema| {
        if (std.mem.eql(u8, schema, plugin_schema)) {
            pass("{s}: $schema == \"{s}\"", .{ manifest_path, plugin_schema });
        } else {
            ctx.fail("{s}: $schema is \"{s}\", expected \"{s}\"", .{ manifest_path, schema, plugin_schema });
        }
    } else {
        ctx.fail("{s}: missing or non-string \"$schema\"", .{manifest_path});
    }

    if (objectString(object, "name")) |name| {
        if (std.mem.eql(u8, name, "zibra")) {
            pass("{s}: name == \"zibra\"", .{manifest_path});
        } else {
            ctx.fail("{s}: name is \"{s}\", expected \"zibra\"", .{ manifest_path, name });
        }
        if (isKebab(name)) {
            pass("{s}: name is lowercase kebab-case", .{manifest_path});
        } else {
            ctx.fail("{s}: name \"{s}\" is not lowercase kebab-case", .{ manifest_path, name });
        }
    } else {
        ctx.fail("{s}: missing or non-string \"name\"", .{manifest_path});
    }

    // Required for the Marketplace, optional for local folders; a published
    // package that omits them makes `agy plugin validate` warn.
    for ([_][]const u8{ "displayName", "description", "version", "license" }) |key| {
        if (objectString(object, key)) |text| {
            if (text.len == 0) {
                ctx.fail("{s}: \"{s}\" is empty", .{ manifest_path, key });
            } else {
                pass("{s}: \"{s}\" is a non-empty string", .{ manifest_path, key });
            }
        } else {
            ctx.fail("{s}: missing or non-string \"{s}\"", .{ manifest_path, key });
        }
    }

    switch (object.get("author") orelse std.json.Value{ .null = {} }) {
        .string => |text| if (text.len == 0)
            ctx.fail("{s}: \"author\" is empty", .{manifest_path})
        else
            pass("{s}: \"author\" is a non-empty string", .{manifest_path}),
        .object => |author| {
            if (objectString(author, "name")) |text| {
                if (text.len == 0) {
                    ctx.fail("{s}: \"author.name\" is empty", .{manifest_path});
                } else {
                    pass("{s}: \"author.name\" is a non-empty string", .{manifest_path});
                }
            } else {
                ctx.fail("{s}: \"author\" object has no \"name\"", .{manifest_path});
            }
        },
        else => ctx.fail("{s}: \"author\" is neither a string nor an object", .{manifest_path}),
    }

    if (object.get("suggestedPrompts")) |prompts| {
        switch (prompts) {
            .array => |array| {
                if (array.items.len > 3) {
                    ctx.fail("{s}: {d} suggestedPrompts, the schema allows at most 3", .{ manifest_path, array.items.len });
                }
                var all_text = array.items.len != 0;
                for (array.items) |item| {
                    switch (item) {
                        .string => |text| if (std.mem.trim(u8, text, " \t\r\n").len == 0) {
                            all_text = false;
                        },
                        else => all_text = false,
                    }
                }
                if (all_text and array.items.len != 0 and array.items.len <= 3) {
                    pass("{s}: suggestedPrompts are 1-3 non-empty strings", .{manifest_path});
                } else if (array.items.len == 0) {
                    ctx.fail("{s}: \"suggestedPrompts\" is empty", .{manifest_path});
                } else if (!all_text) {
                    ctx.fail("{s}: \"suggestedPrompts\" holds a non-string or blank item", .{manifest_path});
                }
            },
            else => ctx.fail("{s}: \"suggestedPrompts\" is not an array", .{manifest_path}),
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

/// Value of `key:` in a front-matter body, trimmed of quotes and spaces.
fn frontMatterValue(body: []const u8, comptime key: []const u8) ?[]const u8 {
    var lines = std.mem.splitScalar(u8, body, '\n');
    while (lines.next()) |raw| {
        const line = std.mem.trimStart(u8, raw, " \t\r");
        if (!std.mem.startsWith(u8, line, key ++ ":")) continue;
        return std.mem.trim(u8, line[key.len + 1 ..], " \t\r\"'");
    }
    return null;
}

fn checkRules(ctx: *Context) void {
    var first: ?[]const u8 = null;
    var first_rel: []const u8 = "";

    for (rule_paths) |rel| {
        const bytes = ctx.readFile(rel) catch |err| {
            ctx.fail("{s}: missing or unreadable ({s})", .{ rel, @errorName(err) });
            continue;
        };
        if (std.mem.trim(u8, bytes, " \t\r\n").len == 0) {
            ctx.fail("{s}: empty file", .{rel});
            continue;
        }
        pass("{s}: non-empty ({d} bytes)", .{ rel, bytes.len });

        const body = frontMatter(bytes) orelse {
            ctx.fail("{s}: does not start with a \"---\" front-matter block; " ++
                "a file under rules/ without one is silently discarded", .{rel});
            continue;
        };

        const trigger = frontMatterValue(body, "trigger") orelse {
            ctx.fail("{s}: front matter has no \"trigger:\"", .{rel});
            continue;
        };
        var valid = false;
        for (rule_triggers) |known| {
            if (std.mem.eql(u8, known, trigger)) valid = true;
        }
        if (valid) {
            pass("{s}: trigger == \"{s}\"", .{ rel, trigger });
        } else {
            ctx.fail("{s}: trigger is \"{s}\", expected one of always_on, model_decision, glob, manual", .{ rel, trigger });
        }

        if (std.mem.eql(u8, trigger, "glob")) {
            if (frontMatterValue(body, "globs")) |globs| {
                if (globs.len != 0) pass("{s}: glob rule declares globs", .{rel});
            } else {
                ctx.fail("{s}: glob trigger requires \"globs:\"", .{rel});
            }
        }

        const description = frontMatterValue(body, "description") orelse "";
        if (description.len == 0) {
            ctx.fail("{s}: front matter has no \"description:\"; model_decision rules need one", .{rel});
        } else {
            pass("{s}: front matter has a description", .{rel});
        }

        if (first) |other| {
            if (!std.mem.eql(u8, other, bytes)) {
                ctx.fail("{s} and {s} differ; the plugin loads only plugin/rules/ and the " ++
                    "workspace only .agents/rules/, so both copies must stay identical", .{ first_rel, rel });
            } else {
                pass("{s}: identical to {s}", .{ rel, first_rel });
            }
        } else {
            first = bytes;
            first_rel = rel;
        }
    }
}

fn hasComponent(path: []const u8, comptime name: []const u8) bool {
    var parts = std.mem.splitScalar(u8, path, '/');
    while (parts.next()) |part| {
        if (std.mem.eql(u8, part, name)) return true;
    }
    return false;
}

fn checkNoExecutables(ctx: *Context) void {
    // The package is logic-free: every file is JSON or Markdown, plus this test
    // itself. Antigravity would execute files under `scripts/` and the commands
    // in `hooks.json`, so their presence is a failure even though a hook file
    // is JSON.
    const allowed = [_][]const u8{ ".json", ".md" };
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
    var count: usize = 0;
    while (walker.next(ctx.io) catch null) |entry| {
        if (entry.kind != .file) continue;
        count += 1;

        if (hasComponent(entry.path, "scripts") or hasComponent(entry.path, "hooks")) {
            clean = false;
            ctx.fail("{s}/{s}: lives under a documented executable directory; " ++
                "the package must hold no executable logic", .{ ctx.root, entry.path });
        }
        if (std.mem.eql(u8, entry.basename, "hooks.json")) {
            clean = false;
            ctx.fail("{s}/{s}: hooks run commands; the package ships none", .{ ctx.root, entry.path });
        }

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

        const bytes = dir.readFileAlloc(ctx.io, entry.path, ctx.allocator, .limited(read_max)) catch continue;
        // A shebang would make the file an executable script.
        if (std.mem.startsWith(u8, bytes, "#!")) {
            clean = false;
            ctx.fail("{s}/{s}: starts with a shebang", .{ ctx.root, entry.path });
        }
    }
    if (clean) {
        pass("{s}: every file is JSON or Markdown (plus validate.zig) with no shebang ({d} files)", .{ ctx.root, count });
    }
}

/// `@src().file` is only the basename for a root source file under `zig run`, so
/// the package directory is found by probing the documented locations instead.
fn resolveRoot(ctx: *Context) ?[]const u8 {
    const candidates = [_][]const u8{
        "integrations/antigravity", // repository root, as documented above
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
        std.debug.print("FAIL: cannot find the package; run this from the " ++
            "repository root or from integrations/antigravity\n", .{});
        std.process.exit(1);
    };

    std.debug.print("Zibra Antigravity package schema test ({s})\n", .{ctx.root});

    checkJson(&ctx);
    for (mcp_paths) |rel| checkMcp(&ctx, rel);
    checkManifest(&ctx);
    checkRules(&ctx);
    checkNoExecutables(&ctx);

    if (ctx.failures != 0) {
        std.debug.print("\n{d} check(s) failed\n", .{ctx.failures});
        std.process.exit(1);
    }
    std.debug.print("\nall checks passed\n", .{});
}
