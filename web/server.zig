// SPDX-License-Identifier: Apache-2.0

//! Zibra web review server: an HTTP front end for the same engine the Cobra Tk
//! GUI drives, plus the review API used by editors.
//!
//! ## Shortcuts: reference/upstream/gui/icobra.tcl and window.tcl -> web routes
//!
//! | Tk GUI feature                              | web route / control                    |
//! |---------------------------------------------|----------------------------------------|
//! | window.tcl showfile: numbered source, jump  | GET /api/source?name=&line=N           |
//! | File.. Add new source file (add_file)       | POST /api/files (paste or upload),     |
//! |                                             | POST /api/files/open (path)            |
//! | File.. opened-files list (f_log)            | GET /api/files                         |
//! | File.. Save results / new patterns / history| GET /api/export/results|patterns|history|
//! | View.. Tokens / Context / Marked / JSON     | GET|POST /api/analyze?view=<view>       |
//! | Find.. Function Def..Var Decl (find_it)     | GET /api/checks + analyze?check=&query= |
//! | Pattern Sets.. Define New Pattern Sets      | POST /api/patterns                     |
//! | Pattern Sets.. Read patterns from file      | POST /api/patterns/load                |
//! | Pattern Sets.. Apply Operations (+ - &)     | POST /api/patterns/apply               |
//! | Pattern Sets.. Show Predefined Checks       | POST /api/options (predefined_checks)  |
//! | Options.. Display Line Numbers              | POST /api/options (line_numbers)       |
//! | Options.. Invert B/W (light/dark)           | POST /api/options (theme)              |
//! | Manual / Tutorial / iManual links           | GET /api/docs (static links)           |
//! | command window + history (h_log)            | GET /api/history, analyze?pattern=     |
//! | commands ps / dp / pe / set / changeformat  | API calls, never TUI strings           |
//!
//! The `ps`, `dp`, `pe` commands become pattern-set POSTs and `set` queries;
//! `changeformat 0..3` becomes the `view` parameter; `set` becomes option
//! POSTs; and the Tk `reverse`/`normal` highlight procs become the light/dark
//! theme option (no terminal or Tk state is involved anywhere).
//!
//! Every analysis forwards to `web/engine.zig`, which calls the one core
//! (`src/core`): the core owns the engine invocation, including the language
//! token map it takes from `src/lang/registry.zig`. No route builds argv.
//! Advisories from `src/lang/advisory.zig` are returned with the status and
//! analysis responses and displayed next to the results; they never filter or
//! re-rank a match.

const std = @import("std");
const http = std.http;
const net = std.Io.net;
const engine = @import("engine.zig");
const state = @import("state.zig");
const App = state.App;
const Backend = @import("backend").Backend;
const model = @import("backend").Model;

const index_html = @embedFile("static/index.html");
const style_css = @embedFile("static/style.css");
const app_js = @embedFile("static/app.js");

const json_bytes_max = 8 * 1024 * 1024;
const body_bytes_max = 8 * 1024 * 1024;
const source_bytes_max = model.source_bytes_max;
const path_len_max = 4096;
const name_len_max = 255;

/// Manual / Tutorial / iManual of the Tk GUI, as static links.
const docs = .{
    .manual = "https://spinroot.com/cobra/manual.html",
    .tutorial = "https://github.com/nimble-code/Cobra/blob/master/doc/Tutorial_July_2019.pdf",
    .icobra = "https://spinroot.com/cobra/icobra.html",
};

pub fn main(init: std.process.Init) !void {
    const allocator = init.arena.allocator();
    const args = try init.minimal.args.toSlice(allocator);
    var port: u16 = 8390;
    var host: []const u8 = "127.0.0.1";
    var engine_override: ?[]const u8 = null;
    var index: usize = 1;
    while (index < args.len) : (index += 1) {
        const argument = args[index];
        if (std.mem.eql(u8, argument, "--port")) {
            index += 1;
            if (index == args.len) return error.MissingPort;
            port = std.fmt.parseInt(u16, args[index], 10) catch return error.InvalidPort;
        } else if (std.mem.eql(u8, argument, "--host")) {
            index += 1;
            if (index == args.len) return error.MissingHost;
            host = args[index];
        } else if (std.mem.eql(u8, argument, "--engine")) {
            index += 1;
            if (index == args.len) return error.MissingEngine;
            engine_override = args[index];
        } else if (std.mem.eql(u8, argument, "--help") or std.mem.eql(u8, argument, "-h")) {
            try notice(init, "zibra-web [--host ADDR] [--port PORT] [--engine PATH]\n", .{});
            return;
        } else return error.UnknownOption;
    }

    // One long-lived review backend, like zibra-lsp. This component is optional
    // and ships separately from the CLI-only install.
    var backend = try Backend.init(init, engine_override);
    defer backend.deinit();
    var app = try App.init(init, engine_override);
    defer app.deinit();

    const bound = try net.IpAddress.resolve(init.io, host, port);
    var server = try bound.listen(init.io, .{ .reuse_address = true });
    defer server.deinit(init.io);

    try notice(init, "zibra-web listening on http://{s}:{d}\n", .{ host, port });
    if (app.engine.rules == null)
        try notice(init, "zibra-web: no rule library found, set C_BASE for -lib checks\n", .{});
    var loop: usize = 0;
    while (loop < std.math.maxInt(u32)) : (loop += 1) {
        var connection = try server.accept(init.io);
        // Close each accepted connection at the end of its own scope; a defer in
        // the loop body would otherwise hold them open until the server exits.
        serve_one(init, &connection, &backend, &app) catch {
            continue;
        };
    }
    return error.ServerLifetimeExceeded;
}

fn serve_one(
    init: std.process.Init,
    connection: *net.Stream,
    backend: *Backend,
    app: *App,
) !void {
    defer connection.close(init.io);
    handle_connection(init, connection, backend, app) catch |err| {
        var buffer: [256]u8 = undefined;
        var writer = std.Io.Writer.fixed(&buffer);
        writer.print("request failed: {s}\n", .{@errorName(err)}) catch {};
        std.Io.File.stderr().writeStreamingAll(init.io, writer.buffered()) catch {};
        return err;
    };
}

fn handle_connection(
    init: std.process.Init,
    connection: *net.Stream,
    backend: *Backend,
    app: *App,
) !void {
    var read_buffer: [8192]u8 = undefined;
    var write_buffer: [32 * 1024]u8 = undefined;
    var net_in = connection.reader(init.io, &read_buffer);
    var net_out = connection.writer(init.io, &write_buffer);
    var http_server = http.Server.init(&net_in.interface, &net_out.interface);
    // One request per connection, with `connection: close` on every response.
    // The accept loop is single-threaded, so a browser keep-alive socket would
    // otherwise hold the server while the page's parallel fetches queue.
    var request = http_server.receiveHead() catch |err| switch (err) {
        error.HttpRequestTruncated, error.HttpConnectionClosing => return,
        else => return err,
    };
    try service(init, &request, backend, app);
}

fn service(
    init: std.process.Init,
    request: *http.Server.Request,
    backend: *Backend,
    app: *App,
) !void {
    var arena_state = std.heap.ArenaAllocator.init(init.gpa);
    defer arena_state.deinit();
    const allocator = arena_state.allocator();
    switch (request.head.method) {
        .GET => handle_get(init, request, app, allocator) catch |err| {
            respond_error(request, status_for(err), @errorName(err), allocator) catch {};
        },
        .POST => handle_post(init, request, backend, app, allocator) catch |err| {
            respond_error(request, status_for(err), @errorName(err), allocator) catch {};
        },
        else => _ = try request.respond("method not allowed", .{
            .status = .method_not_allowed,
            .keep_alive = false,
        }),
    }
}

fn status_for(err: anyerror) http.Status {
    return switch (err) {
        error.BodyTooLarge => .payload_too_large,
        error.MissingContentLength,
        error.EmptyBody,
        error.MissingField,
        error.InvalidField,
        error.InvalidJson,
        error.InvalidEscape,
        error.InvalidName,
        error.InvalidPattern,
        error.InvalidQuery,
        error.UnknownCheck,
        error.UnknownSet,
        error.InvalidLine,
        error.TooManyPatterns,
        => .bad_request,
        else => .internal_server_error,
    };
}

fn handle_get(
    init: std.process.Init,
    request: *http.Server.Request,
    app: *App,
    allocator: std.mem.Allocator,
) !void {
    const target = request.head.target;
    if (route_is(target, "/") or route_is(target, "/index.html"))
        return respond_text(request, .ok, "text/html; charset=utf-8", index_html);
    if (route_is(target, "/static/app.js"))
        return respond_text(request, .ok, "application/javascript", app_js);
    if (route_is(target, "/static/style.css"))
        return respond_text(request, .ok, "text/css", style_css);
    if (route_is(target, "/api/status")) return get_status(request, app, allocator);
    if (route_is(target, "/api/files")) return get_files(request, app, allocator);
    if (route_is(target, "/api/source")) return get_source(request, app, allocator);
    if (route_is(target, "/api/checks")) return get_checks(request, allocator);
    if (route_is(target, "/api/patterns")) return get_patterns(request, app, allocator);
    if (route_is(target, "/api/patterns/query")) return get_pattern_query(request, app, allocator);
    if (route_is(target, "/api/analyze")) return get_analyze(request, app, allocator);
    if (route_is(target, "/api/options")) return get_options(request, app, allocator);
    if (route_is(target, "/api/docs")) return respond_value(request, allocator, .ok, docs);
    if (route_is(target, "/api/history")) return get_history(request, app, allocator);
    if (route_is(target, "/api/results")) return get_results(request, app, allocator);
    if (route_is(target, "/api/export/results"))
        return get_export(request, app, allocator, .results);
    if (route_is(target, "/api/export/patterns"))
        return get_export(request, app, allocator, .patterns);
    if (route_is(target, "/api/export/history"))
        return get_export(request, app, allocator, .history);
    if (route_is(target, "/api/load")) return handle_load(init, request, allocator);
    if (route_is(target, "/api/review")) {
        return respond_error(request, .method_not_allowed, "use POST", allocator);
    }
    return respond_error(request, .not_found, "no such route", allocator);
}

fn handle_post(
    init: std.process.Init,
    request: *http.Server.Request,
    backend: *Backend,
    app: *App,
    allocator: std.mem.Allocator,
) !void {
    const target = request.head.target;
    if (route_is(target, "/api/review")) return post_review(init, request, backend, allocator);
    if (route_is(target, "/api/files")) return post_files(request, app, allocator);
    if (route_is(target, "/api/files/open")) return post_files_open(init, request, app, allocator);
    if (route_is(target, "/api/analyze")) return post_analyze(request, app, allocator);
    if (route_is(target, "/api/patterns")) return post_patterns(request, app, allocator);
    if (route_is(target, "/api/patterns/load")) return post_patterns_load(request, app, allocator);
    if (route_is(target, "/api/patterns/apply"))
        return post_patterns_apply(request, app, allocator);
    if (route_is(target, "/api/patterns/delete"))
        return post_patterns_delete(request, app, allocator);
    if (route_is(target, "/api/options")) return post_options(request, app, allocator);
    return respond_error(request, .not_found, "no such route", allocator);
}

// ---------------------------------------------------------------- responses

fn respond_text(
    request: *http.Server.Request,
    status: http.Status,
    content_type: []const u8,
    body: []const u8,
) !void {
    _ = try request.respond(body, .{
        .status = status,
        .keep_alive = false,
        .extra_headers = &.{.{ .name = "content-type", .value = content_type }},
    });
}

fn respond_value(
    request: *http.Server.Request,
    allocator: std.mem.Allocator,
    status: http.Status,
    value: anytype,
) !void {
    const body = try std.json.Stringify.valueAlloc(
        allocator,
        value,
        .{ .emit_null_optional_fields = false },
    );
    try respond_text(request, status, "application/json", body);
}

fn respond_error(
    request: *http.Server.Request,
    status: http.Status,
    message: []const u8,
    allocator: std.mem.Allocator,
) !void {
    try respond_value(request, allocator, status, .{ .@"error" = message });
}

fn respond_attachment(
    request: *http.Server.Request,
    allocator: std.mem.Allocator,
    filename: []const u8,
    body: []const u8,
) !void {
    const disposition = try std.fmt.allocPrint(
        allocator,
        "attachment; filename=\"{s}\"",
        .{filename},
    );
    _ = try request.respond(body, .{
        .keep_alive = false,
        .extra_headers = &.{
            .{ .name = "content-type", .value = "text/plain; charset=utf-8" },
            .{ .name = "content-disposition", .value = disposition },
        },
    });
}

// ------------------------------------------------------------------- routes

fn route_is(target: []const u8, route: []const u8) bool {
    const end = std.mem.indexOfScalar(u8, target, '?') orelse target.len;
    return std.mem.eql(u8, target[0..end], route);
}

fn get_status(request: *http.Server.Request, app: *App, allocator: std.mem.Allocator) !void {
    var language: ?[]const u8 = null;
    var advisories: []const AdvisoryView = &.{};
    if (app.current) |name| if (app.find_file(name)) |file| {
        language = file.language.name;
        advisories = try advisory_views(allocator, state.File.advisories(file.*));
    };
    try respond_value(request, allocator, .ok, .{
        .ok = true,
        .files = app.files.items.len,
        .patterns = app.patterns.items.len,
        .history = app.history.items.len,
        .current = app.current,
        .language = language,
        .advisories = advisories,
    });
}

const AdvisoryView = struct {
    label: []const u8,
    detail: []const u8,
    affects: []const []const u8,
};

/// The advisories verbatim, in registry order: a caveat is reported next to
/// the results, never applied to them.
fn advisory_views(
    allocator: std.mem.Allocator,
    list: []const engine.Advisory,
) ![]AdvisoryView {
    var views: std.ArrayListUnmanaged(AdvisoryView) = .empty;
    for (list) |entry| try views.append(allocator, .{
        .label = entry.label,
        .detail = entry.detail,
        .affects = entry.affects,
    });
    return views.toOwnedSlice(allocator);
}

const FileView = struct {
    name: []const u8,
    path: ?[]const u8,
    language: []const u8,
    lines: usize,
    origin: []const u8,
    current: bool,
};

fn file_view(file: state.File, current: ?[]const u8) FileView {
    return .{
        .name = file.name,
        .path = file.path,
        .language = file.language.name,
        .lines = file.line_count(),
        .origin = @tagName(file.origin),
        .current = if (current) |name| std.mem.eql(u8, name, file.name) else false,
    };
}

fn get_files(request: *http.Server.Request, app: *App, allocator: std.mem.Allocator) !void {
    var list: std.ArrayListUnmanaged(FileView) = .empty;
    for (app.files.items) |file| try list.append(allocator, file_view(file, app.current));
    try respond_value(request, allocator, .ok, .{ .files = list.items });
}

const LineView = struct {
    number: u32,
    text: []const u8,
};

fn split_lines(source: []const u8, allocator: std.mem.Allocator) ![]LineView {
    var list: std.ArrayListUnmanaged(LineView) = .empty;
    var iterator = std.mem.splitScalar(u8, source, '\n');
    var number: u32 = 1;
    while (iterator.next()) |raw| {
        const last = iterator.index == null;
        if (last and raw.len == 0 and number > 1) break;
        const text = if (raw.len > 0 and raw[raw.len - 1] == '\r') raw[0 .. raw.len - 1] else raw;
        try list.append(allocator, .{ .number = number, .text = text });
        number += 1;
    }
    return list.toOwnedSlice(allocator);
}

fn get_source(request: *http.Server.Request, app: *App, allocator: std.mem.Allocator) !void {
    const target = request.head.target;
    const name = try query_param(target, "name", allocator) orelse
        return respond_error(request, .bad_request, "missing name", allocator);
    const file = app.find_file(name) orelse
        return respond_error(request, .not_found, "unknown file", allocator);
    const lines = try split_lines(file.source, allocator);
    var jump: ?u32 = null;
    if (try query_param(target, "line", allocator)) |text| {
        const number = std.fmt.parseInt(u32, text, 10) catch
            return respond_error(request, .bad_request, "invalid line", allocator);
        if (number == 0 or number > @as(u32, @intCast(lines.len)))
            return respond_error(request, .bad_request, "line out of range", allocator);
        jump = number;
    }
    try respond_value(request, allocator, .ok, .{
        .name = file.name,
        .path = file.path,
        .language = file.language.name,
        .lines = lines,
        .jump = jump,
        .advisories = try advisory_views(allocator, state.File.advisories(file.*)),
    });
}

fn get_checks(request: *http.Server.Request, allocator: std.mem.Allocator) !void {
    const CheckView = struct {
        id: []const u8,
        label: []const u8,
        detail: []const u8,
        wants_name: bool,
        bare: []const u8,
    };
    var list: std.ArrayListUnmanaged(CheckView) = .empty;
    for (engine.checks) |check| {
        try list.append(allocator, .{
            .id = check.id,
            .label = check.label,
            .detail = check.detail,
            .wants_name = check.wants_name,
            .bare = check.bare,
        });
    }
    try respond_value(request, allocator, .ok, .{ .checks = list.items });
}

const PatternView = struct {
    name: []const u8,
    pattern: []const u8,
    title: []const u8,
    origin: []const u8,
};

fn pattern_view(set: state.PatternSet) PatternView {
    return .{
        .name = set.name,
        .pattern = set.pattern,
        .title = set.title,
        .origin = @tagName(set.origin),
    };
}

fn get_patterns(request: *http.Server.Request, app: *App, allocator: std.mem.Allocator) !void {
    var list: std.ArrayListUnmanaged(PatternView) = .empty;
    for (app.patterns.items) |set| try list.append(allocator, pattern_view(set));
    try respond_value(request, allocator, .ok, .{ .patterns = list.items });
}

fn get_options(request: *http.Server.Request, app: *App, allocator: std.mem.Allocator) !void {
    try respond_value(request, allocator, .ok, .{
        .predefined_checks = app.options.predefined_checks,
        .line_numbers = app.options.line_numbers,
        .theme = @tagName(app.options.theme),
    });
}

fn get_history(request: *http.Server.Request, app: *App, allocator: std.mem.Allocator) !void {
    try respond_value(request, allocator, .ok, .{ .history = app.history.items });
}

fn get_results(request: *http.Server.Request, app: *App, allocator: std.mem.Allocator) !void {
    try respond_value(request, allocator, .ok, .{ .text = app.results orelse "" });
}

const Export = enum { results, patterns, history };

fn get_export(
    request: *http.Server.Request,
    app: *App,
    allocator: std.mem.Allocator,
    which: Export,
) !void {
    switch (which) {
        .results => {
            const text = app.results orelse
                return respond_error(request, .not_found, "no results to save", allocator);
            try respond_attachment(request, allocator, "cobra-results.txt", text);
        },
        .patterns => {
            if (app.patterns.items.len == 0)
                return respond_error(request, .not_found, "no patterns to save", allocator);
            const text = try app.export_patterns(allocator);
            try respond_attachment(request, allocator, "cobra-patterns.txt", text);
        },
        .history => {
            const text = try app.export_history(allocator);
            try respond_attachment(request, allocator, "cobra-history.txt", text);
        },
    }
}

// ------------------------------------------------------------- file routes

fn check_file_name(name: []const u8) bool {
    if (name.len == 0 or name.len > name_len_max) return false;
    if (std.mem.eql(u8, name, ".") or std.mem.eql(u8, name, "..")) return false;
    for (name) |byte| {
        if (byte == 0 or byte == '/' or byte == '\\') return false;
    }
    return true;
}

fn post_files_open(
    init: std.process.Init,
    request: *http.Server.Request,
    app: *App,
    allocator: std.mem.Allocator,
) !void {
    const object = try json_object(allocator, try read_body(request, allocator));
    const path = try required_str(object, "path");
    if (path.len == 0 or path.len > path_len_max)
        return respond_error(request, .bad_request, "invalid path", allocator);
    const source = std.Io.Dir.cwd().readFileAlloc(
        init.io,
        path,
        allocator,
        .limited(source_bytes_max),
    ) catch |err| {
        const message = try std.fmt.allocPrint(allocator, "cannot read {s}: {s}", .{
            path, @errorName(err),
        });
        return respond_error(request, .bad_request, message, allocator);
    };
    const file = try app.add_file(std.fs.path.basename(path), path, source, .opened);
    try app.record(try std.fmt.allocPrint(allocator, "a {s}", .{path}));
    try respond_value(request, allocator, .ok, file_view(file.*, app.current));
}

fn post_files(
    request: *http.Server.Request,
    app: *App,
    allocator: std.mem.Allocator,
) !void {
    const target = request.head.target;
    const body = try read_body(request, allocator);
    var name: []const u8 = undefined;
    var source: []const u8 = undefined;
    var origin: state.Origin = .pasted;
    if (try query_param(target, "name", allocator)) |value| {
        name = value;
        source = body;
        origin = .uploaded;
    } else {
        const object = try json_object(allocator, body);
        name = try required_str(object, "name");
        source = try required_str(object, "source");
        if (optional_str(object, "origin")) |text| {
            origin = std.meta.stringToEnum(state.Origin, text) orelse
                return respond_error(request, .bad_request, "invalid origin", allocator);
        }
    }
    if (!check_file_name(name))
        return respond_error(request, .bad_request, "invalid file name", allocator);
    if (source.len > source_bytes_max)
        return respond_error(request, .payload_too_large, "source too large", allocator);
    const file = try app.add_file(name, null, source, origin);
    try app.record(try std.fmt.allocPrint(allocator, "a {s}", .{name}));
    try respond_value(request, allocator, .ok, file_view(file.*, app.current));
}

/// Compatibility with the original /api/load?path= review helper.
fn handle_load(
    init: std.process.Init,
    request: *http.Server.Request,
    allocator: std.mem.Allocator,
) !void {
    const path = try query_param(request.head.target, "path", allocator) orelse
        return respond_error(request, .bad_request, "missing path", allocator);
    const source = std.Io.Dir.cwd().readFileAlloc(
        init.io,
        path,
        allocator,
        .limited(source_bytes_max),
    ) catch |err| {
        const message = try std.fmt.allocPrint(allocator, "could not read {s}: {s}", .{
            path, @errorName(err),
        });
        return respond_error(request, .bad_request, message, allocator);
    };
    try respond_value(request, allocator, .ok, .{
        .language = state.language_for_path(path).name,
        .source = source,
    });
}

// --------------------------------------------------------- analysis routes

const AnalysisFields = struct {
    file: ?[]const u8 = null,
    view: ?[]const u8 = null,
    check: ?[]const u8 = null,
    query: ?[]const u8 = null,
    pattern: ?[]const u8 = null,
    set: ?[]const u8 = null,
};

fn get_analyze(
    request: *http.Server.Request,
    app: *App,
    allocator: std.mem.Allocator,
) !void {
    const target = request.head.target;
    var fields: AnalysisFields = .{};
    fields.file = try query_param(target, "file", allocator);
    fields.view = try query_param(target, "view", allocator);
    fields.check = try query_param(target, "check", allocator);
    fields.query = try query_param(target, "query", allocator);
    fields.pattern = try query_param(target, "pattern", allocator);
    fields.set = try query_param(target, "set", allocator);
    try analyze(request, app, allocator, fields);
}

fn post_analyze(
    request: *http.Server.Request,
    app: *App,
    allocator: std.mem.Allocator,
) !void {
    const object = try json_object(allocator, try read_body(request, allocator));
    const fields: AnalysisFields = .{
        .file = optional_str(object, "file"),
        .view = optional_str(object, "view"),
        .check = optional_str(object, "check"),
        .query = optional_str(object, "query"),
        .pattern = optional_str(object, "pattern"),
        .set = optional_str(object, "set"),
    };
    try analyze(request, app, allocator, fields);
}

const Spec = struct {
    kind: []const u8,
    text: []const u8,
    view: engine.View,
};

fn resolve_spec(
    app: *App,
    allocator: std.mem.Allocator,
    fields: AnalysisFields,
    view: engine.View,
) !Spec {
    if (fields.set) |name| {
        if (!engine.valid_set_name(name)) return error.InvalidName;
        return .{
            .kind = "set",
            .text = try app.pattern_commands(allocator, name, view),
            .view = .none,
        };
    }
    if (fields.pattern) |pattern| {
        if (!engine.valid_pattern(pattern)) return error.InvalidPattern;
        return .{
            .kind = "pattern",
            .text = try std.fmt.allocPrint(allocator, "pe {s}", .{pattern}),
            .view = view,
        };
    }
    const id = fields.check orelse return error.InvalidQuery;
    const check = engine.find_check(id) orelse return error.UnknownCheck;
    const name = fields.query orelse "";
    if (name.len > 0 and !engine.valid_name(name)) return error.InvalidName;
    return .{
        .kind = "check",
        .text = try engine.analysis(check, name, allocator),
        .view = view,
    };
}

fn analyze(
    request: *http.Server.Request,
    app: *App,
    allocator: std.mem.Allocator,
    fields: AnalysisFields,
) !void {
    const name = fields.file orelse app.current orelse
        return respond_error(request, .bad_request, "no file selected", allocator);
    const file = app.find_file(name) orelse
        return respond_error(request, .not_found, "unknown file", allocator);
    const view_text = fields.view orelse "context";
    const view = engine.View.parse(view_text) orelse
        return respond_error(request, .bad_request, "unknown view", allocator);
    const spec = resolve_spec(app, allocator, fields, view) catch |err| {
        return respond_error(request, .bad_request, @errorName(err), allocator);
    };
    const output = run_engine(app, allocator, file, spec.text, spec.view) catch |err| {
        return respond_error(request, .internal_server_error, @errorName(err), allocator);
    };
    defer output.deinit();
    if (engine_problem(output)) |problem| {
        return respond_error(request, .bad_request, problem, allocator);
    }
    try app.set_results(output.stdout);
    try app.record(spec.text);
    try finish_result(request, allocator, file.name, view_text, spec, output);
}

fn finish_result(
    request: *http.Server.Request,
    allocator: std.mem.Allocator,
    file: []const u8,
    view_text: []const u8,
    spec: Spec,
    output: engine.Output,
) !void {
    var matches = engine.parse_matches(allocator, output.stdout) catch &[_]engine.Match{};
    if (matches.len == 0) matches = derive_lines(allocator, output.stdout) catch matches;
    try respond_value(request, allocator, .ok, .{
        .file = file,
        .view = view_text,
        .kind = spec.kind,
        .command = spec.text,
        .text = output.stdout,
        .stderr = output.stderr,
        .matches = matches,
        .advisories = try advisory_views(allocator, output.advisories),
    });
}

fn run_engine(
    app: *App,
    allocator: std.mem.Allocator,
    file: *state.File,
    analysis: []const u8,
    view: engine.View,
) !engine.Output {
    const name = try app.engine.write_source(allocator, file.name, file.source);
    return app.engine.run(.{
        .file = name,
        .analysis = analysis,
        .view = view,
        .language = file.language.name,
    });
}

fn engine_problem(output: engine.Output) ?[]const u8 {
    if (output.exit_code != 0) return "engine failed";
    const trimmed = std.mem.trim(u8, output.stderr, " \t\r\n");
    if (!std.mem.startsWith(u8, trimmed, "error:")) return null;
    // A missing ~/.cobra only disables the -lib rule library; pattern and set
    // commands still run, exactly as they do in the Tk GUI without a config.
    if (std.mem.indexOf(u8, trimmed, "~/.cobra") != null) return null;
    return trimmed;
}

/// Result navigation for the non-JSON views: each displayed match starts with
/// `<line><->file:<line>` (l/d/p) or with `1: <line>` (dp pattern display).
fn derive_lines(allocator: std.mem.Allocator, text: []const u8) ![]engine.Match {
    var list: std.ArrayListUnmanaged(engine.Match) = .empty;
    var iterator = std.mem.splitScalar(u8, text, '\n');
    while (iterator.next()) |line| {
        const number = pattern_line(line) orelse display_line(line) orelse continue;
        try list.append(allocator, .{
            .kind = "match",
            .message = "",
            .file = "",
            .line = number,
            .end_line = number,
        });
    }
    return list.toOwnedSlice(allocator);
}

fn leading_number(text: []const u8) ?u32 {
    var end: usize = 0;
    while (end < text.len and std.ascii.isDigit(text[end])) end += 1;
    if (end == 0) return null;
    return std.fmt.parseInt(u32, text[0..end], 10) catch null;
}

fn pattern_line(line: []const u8) ?u32 {
    const arrow = std.mem.indexOf(u8, line, "<->") orelse return null;
    return leading_number(line[0..arrow]);
}

fn display_line(line: []const u8) ?u32 {
    const colon = std.mem.indexOfScalar(u8, line, ':') orelse return null;
    _ = leading_number(line[0..colon]) orelse return null;
    const rest = std.mem.trim(u8, line[colon + 1 ..], " \t");
    return leading_number(rest);
}

// --------------------------------------------------------- pattern routes

fn current_file(
    request: *http.Server.Request,
    app: *App,
    allocator: std.mem.Allocator,
) !?*state.File {
    const name = app.current orelse {
        try respond_error(request, .bad_request, "no file selected", allocator);
        return null;
    };
    const file = app.find_file(name) orelse {
        try respond_error(request, .bad_request, "unknown file", allocator);
        return null;
    };
    return file;
}

fn post_patterns(
    request: *http.Server.Request,
    app: *App,
    allocator: std.mem.Allocator,
) !void {
    const object = try json_object(allocator, try read_body(request, allocator));
    const name = try required_str(object, "name");
    const pattern = try required_str(object, "pattern");
    const title = optional_str(object, "title") orelse "";
    if (!engine.valid_set_name(name))
        return respond_error(request, .bad_request, "invalid set name", allocator);
    if (!engine.valid_pattern(pattern))
        return respond_error(request, .bad_request, "invalid pattern", allocator);
    const file = try current_file(request, app, allocator) orelse return;
    const saved = if (app.find_pattern(name)) |set| set.* else null;
    _ = try app.define_pattern(name, pattern, title, .defined);
    const script = try app.pattern_commands(allocator, name, .context);
    const output = run_engine(app, allocator, file, script, .none) catch |err| {
        app.restore(name, saved);
        return respond_error(request, .internal_server_error, @errorName(err), allocator);
    };
    defer output.deinit();
    if (engine_problem(output)) |problem| {
        app.restore(name, saved);
        return respond_error(request, .bad_request, problem, allocator);
    }
    try app.set_results(output.stdout);
    try app.record(try std.fmt.allocPrint(allocator, "pe {s}: {s}", .{ name, pattern }));
    const set = app.find_pattern(name).?;
    try respond_value(request, allocator, .ok, .{
        .pattern = pattern_view(set.*),
        .text = output.stdout,
    });
}

fn post_patterns_load(
    request: *http.Server.Request,
    app: *App,
    allocator: std.mem.Allocator,
) !void {
    const object = try json_object(allocator, try read_body(request, allocator));
    var text: []const u8 = undefined;
    var source_text: []const u8 = "text";
    if (optional_str(object, "path")) |path| {
        if (path.len == 0 or path.len > path_len_max)
            return respond_error(request, .bad_request, "invalid path", allocator);
        text = std.Io.Dir.cwd().readFileAlloc(
            app.engine.io,
            path,
            allocator,
            .limited(source_bytes_max),
        ) catch |err| {
            const message = try std.fmt.allocPrint(allocator, "cannot read {s}: {s}", .{
                path, @errorName(err),
            });
            return respond_error(request, .bad_request, message, allocator);
        };
        source_text = path;
    } else text = try required_str(object, "text");
    const parsed = try parse_pattern_text(text, allocator);
    const file = try current_file(request, app, allocator) orelse return;
    for (parsed.definitions) |entry| {
        _ = try app.define_pattern(entry.name, entry.pattern, "", .file);
    }
    for (parsed.operations) |entry| {
        if (app.find_pattern(entry.lhs) == null or app.find_pattern(entry.rhs) == null)
            return respond_error(request, .bad_request, "unknown source set", allocator);
        _ = try app.define_operation(entry.name, entry.lhs, entry.rhs, entry.op.?, "");
    }
    for (parsed.captions) |entry| {
        if (app.find_pattern(entry.name) != null) try app.retitle(entry.name, entry.title);
    }
    const loaded = parsed.definitions.len + parsed.captions.len + parsed.operations.len;
    if (loaded > 0 and app.patterns.items.len > 0) {
        var script: std.ArrayListUnmanaged(u8) = .empty;
        const last = app.patterns.items[app.patterns.items.len - 1].name;
        try script.appendSlice(allocator, try app.pattern_commands(allocator, last, .context));
        try script.appendSlice(allocator, "; ps list");
        const output = run_engine(app, allocator, file, script.items, .none) catch |err| {
            return respond_error(request, .internal_server_error, @errorName(err), allocator);
        };
        defer output.deinit();
        if (engine_problem(output)) |problem|
            return respond_error(request, .bad_request, problem, allocator);
        try app.set_results(output.stdout);
    }
    try app.record(try std.fmt.allocPrint(allocator, "load_pats {s}", .{source_text}));
    try respond_value(request, allocator, .ok, .{
        .loaded = loaded,
        .patterns = pattern_views(app, allocator) catch &[_]PatternView{},
    });
}

fn pattern_views(app: *App, allocator: std.mem.Allocator) ![]PatternView {
    var list: std.ArrayListUnmanaged(PatternView) = .empty;
    for (app.patterns.items) |set| try list.append(allocator, pattern_view(set));
    return list.toOwnedSlice(allocator);
}

const ParsedText = struct {
    definitions: []state.ParsedPattern,
    captions: []state.ParsedPattern,
    operations: []state.ParsedPattern,
};

fn parse_pattern_text(text: []const u8, allocator: std.mem.Allocator) !ParsedText {
    var definitions: std.ArrayListUnmanaged(state.ParsedPattern) = .empty;
    var captions: std.ArrayListUnmanaged(state.ParsedPattern) = .empty;
    var operations: std.ArrayListUnmanaged(state.ParsedPattern) = .empty;
    var iterator = std.mem.splitScalar(u8, text, '\n');
    var found: usize = 0;
    while (iterator.next()) |line| {
        const trimmed = std.mem.trim(u8, line, " \t\r");
        if (trimmed.len == 0 or trimmed[0] == '#') continue;
        const entry = state.parse_pattern_line(trimmed) orelse return error.InvalidPattern;
        if (!engine.valid_set_name(entry.name)) return error.InvalidName;
        if (entry.op != null) {
            try operations.append(allocator, entry);
        } else if (entry.is_caption) {
            try captions.append(allocator, entry);
        } else {
            if (!engine.valid_pattern(entry.pattern)) return error.InvalidPattern;
            try definitions.append(allocator, entry);
        }
        found += 1;
    }
    if (found == 0) return error.InvalidPattern;
    return .{
        .definitions = try definitions.toOwnedSlice(allocator),
        .captions = try captions.toOwnedSlice(allocator),
        .operations = try operations.toOwnedSlice(allocator),
    };
}

fn post_patterns_delete(
    request: *http.Server.Request,
    app: *App,
    allocator: std.mem.Allocator,
) !void {
    const object = try json_object(allocator, try read_body(request, allocator));
    const name = try required_str(object, "name");
    if (!app.delete_pattern(name))
        return respond_error(request, .not_found, "unknown set", allocator);
    try respond_value(request, allocator, .ok, .{
        .deleted = name,
        .patterns = pattern_views(app, allocator) catch &[_]PatternView{},
    });
}

fn post_patterns_apply(
    request: *http.Server.Request,
    app: *App,
    allocator: std.mem.Allocator,
) !void {
    const object = try json_object(allocator, try read_body(request, allocator));
    const target = try required_str(object, "target");
    const lhs = try required_str(object, "lhs");
    const rhs = try required_str(object, "rhs");
    const op_text = try required_str(object, "op");
    if (!engine.valid_set_name(target) or !engine.valid_set_name(lhs) or
        !engine.valid_set_name(rhs))
        return respond_error(request, .bad_request, "invalid set name", allocator);
    const op = state.parse_op(op_text) orelse
        return respond_error(request, .bad_request, "invalid operation", allocator);
    if (app.find_pattern(lhs) == null or app.find_pattern(rhs) == null)
        return respond_error(request, .not_found, "unknown source set", allocator);
    const file = try current_file(request, app, allocator) orelse return;
    const saved = if (app.find_pattern(target)) |set| set.* else null;
    const title = try std.fmt.allocPrint(allocator, "{s}{s}{s}", .{
        lhs, state.symbol(op), rhs,
    });
    _ = try app.define_operation(target, lhs, rhs, op, title);
    var script: std.ArrayListUnmanaged(u8) = .empty;
    try script.appendSlice(allocator, try app.pattern_commands(allocator, target, .context));
    try script.appendSlice(allocator, "; ps list");
    const output = run_engine(app, allocator, file, script.items, .none) catch |err| {
        app.restore(target, saved);
        return respond_error(request, .internal_server_error, @errorName(err), allocator);
    };
    defer output.deinit();
    if (engine_problem(output)) |problem| {
        app.restore(target, saved);
        return respond_error(request, .bad_request, problem, allocator);
    }
    try app.set_results(output.stdout);
    try app.record(try std.fmt.allocPrint(allocator, "ps {s} = {s} {s} {s}", .{
        target, lhs, state.symbol(op), rhs,
    }));
    try respond_value(request, allocator, .ok, .{
        .text = output.stdout,
        .patterns = pattern_views(app, allocator) catch &[_]PatternView{},
    });
}

fn get_pattern_query(
    request: *http.Server.Request,
    app: *App,
    allocator: std.mem.Allocator,
) !void {
    const target = request.head.target;
    const name = try query_param(target, "name", allocator) orelse
        return respond_error(request, .bad_request, "missing name", allocator);
    const view_text = try query_param(target, "view", allocator) orelse "context";
    const view = engine.View.parse(view_text) orelse
        return respond_error(request, .bad_request, "unknown view", allocator);
    if (!engine.valid_set_name(name))
        return respond_error(request, .bad_request, "invalid set name", allocator);
    if (app.find_pattern(name) == null)
        return respond_error(request, .not_found, "unknown set", allocator);
    const file_name = try query_param(target, "file", allocator) orelse app.current orelse
        return respond_error(request, .bad_request, "no file selected", allocator);
    const file = app.find_file(file_name) orelse
        return respond_error(request, .not_found, "unknown file", allocator);
    const script = try app.pattern_commands(allocator, name, view);
    const output = run_engine(app, allocator, file, script, .none) catch |err| {
        return respond_error(request, .internal_server_error, @errorName(err), allocator);
    };
    defer output.deinit();
    if (engine_problem(output)) |problem|
        return respond_error(request, .bad_request, problem, allocator);
    try app.set_results(output.stdout);
    try app.record(script);
    try finish_result(request, allocator, file.name, view_text, .{
        .kind = "set",
        .text = script,
        .view = .none,
    }, output);
}

// --------------------------------------------------------- option routes

fn post_options(
    request: *http.Server.Request,
    app: *App,
    allocator: std.mem.Allocator,
) !void {
    const object = try json_object(allocator, try read_body(request, allocator));
    if (optional_str(object, "theme")) |theme| {
        app.options.theme = std.meta.stringToEnum(state.Theme, theme) orelse
            return respond_error(request, .bad_request, "invalid theme", allocator);
    }
    if (optional_bool(object, "predefined_checks")) |value|
        app.options.predefined_checks = value;
    if (optional_bool(object, "line_numbers")) |value| app.options.line_numbers = value;
    try get_options(request, app, allocator);
}

// ------------------------------------------------------- review API (editors)

fn post_review(
    init: std.process.Init,
    request: *http.Server.Request,
    backend: *Backend,
    allocator: std.mem.Allocator,
) !void {
    const bytes = try read_body(request, allocator);
    run_review(init, request, backend, bytes, allocator) catch |err| {
        const message = try std.fmt.allocPrint(allocator, "{s}", .{@errorName(err)});
        return respond_error(request, .bad_request, message, allocator);
    };
}

const ReviewRequest = struct {
    language: *const model.Language,
    source: []const u8,
    agentic: bool,
};

fn parse_review(allocator: std.mem.Allocator, bytes: []const u8) !ReviewRequest {
    const parsed = try std.json.parseFromSlice(std.json.Value, allocator, bytes, .{});
    if (parsed.value != .object) return error.InvalidReviewBody;
    const language_name = parsed.value.object.get("language") orelse return error.MissingLanguage;
    if (language_name != .string) return error.InvalidLanguage;
    const language = model.language_from_id(language_name.string) catch
        return error.InvalidLanguage;
    const source_value = parsed.value.object.get("source") orelse return error.MissingSource;
    if (source_value != .string) return error.InvalidSource;
    if (source_value.string.len == 0 or source_value.string.len > model.source_bytes_max)
        return error.InvalidSource;
    const mode_value = parsed.value.object.get("mode");
    const agentic = if (mode_value) |mv|
        mv == .string and std.mem.eql(u8, mv.string, "agentic")
    else
        false;
    return .{ .language = language, .source = source_value.string, .agentic = agentic };
}

fn write_findings(
    store: *model.Store,
    menu: u16,
    agentic: bool,
    writer: *std.Io.Writer,
) !usize {
    try writer.writeAll("{\"findings\":[");
    var emitted: usize = 0;
    for (store.findings[0..store.count]) |finding| {
        if (finding.document != menu) continue;
        if (!agentic and !store.visible(finding)) continue;
        if (emitted > 0) try writer.writeByte(',');
        try writer.print(
            "{{\"line\":{d},\"rule\":\"{s}\",\"category\":\"{s}\",\"message\":",
            .{ finding.line, @tagName(finding.rule), @tagName(finding.rule.category()) },
        );
        try std.json.Stringify.value(finding.rule.message(), .{}, writer);
        try writer.writeAll("}");
        emitted += 1;
    }
    try writer.writeAll("]}\n");
    return emitted;
}

fn run_review(
    init: std.process.Init,
    request: *http.Server.Request,
    backend: *Backend,
    bytes: []const u8,
    allocator: std.mem.Allocator,
) !void {
    const parsed = try parse_review(allocator, bytes);
    var store = try allocator.create(model.Store);
    store.* = .{};
    const menu: u16 = try store.document_index("memory://review");
    const document = &store.documents[menu];
    document.language = parsed.language;
    try document.set_text(parsed.source, 0);
    var memory = std.heap.ArenaAllocator.init(allocator);
    defer memory.deinit();
    try backend.review(store, menu, memory.allocator());
    try store.review_line_width(menu);
    store.select_batch();

    var buffer: [json_bytes_max]u8 = undefined;
    var writer = std.Io.Writer.fixed(&buffer);
    const emitted = try write_findings(store, menu, parsed.agentic, &writer);
    try notice(init, "reviewed {d} finding(s) for {s}\n", .{ emitted, parsed.language.name });
    try respond_text(request, .ok, "application/json", writer.buffered());
}

// ------------------------------------------------------------------ helpers

fn notice(init: std.process.Init, comptime format: []const u8, args: anytype) !void {
    var buffer: [512]u8 = undefined;
    var writer = std.Io.Writer.fixed(&buffer);
    try writer.print(format, args);
    try std.Io.File.stdout().writeStreamingAll(init.io, writer.buffered());
}

fn read_body(request: *http.Server.Request, allocator: std.mem.Allocator) ![]const u8 {
    const length = request.head.content_length orelse return error.MissingContentLength;
    if (length == 0) return error.EmptyBody;
    if (length > body_bytes_max) return error.BodyTooLarge;
    var buffer: [16 * 1024]u8 = undefined;
    const reader = request.readerExpectNone(&buffer);
    const body = try reader.readAllocAll(allocator, @intCast(length));
    if (body.len == 0) return error.EmptyBody;
    return body;
}

fn json_object(allocator: std.mem.Allocator, body: []const u8) !std.json.ObjectMap {
    const parsed = try std.json.parseFromSlice(std.json.Value, allocator, body, .{});
    if (parsed.value != .object) return error.InvalidJson;
    return parsed.value.object;
}

fn optional_str(object: std.json.ObjectMap, name: []const u8) ?[]const u8 {
    const value = object.get(name) orelse return null;
    if (value != .string) return null;
    return value.string;
}

fn required_str(object: std.json.ObjectMap, name: []const u8) ![]const u8 {
    const value = object.get(name) orelse return error.MissingField;
    if (value != .string) return error.InvalidField;
    return value.string;
}

fn optional_bool(object: std.json.ObjectMap, name: []const u8) ?bool {
    const value = object.get(name) orelse return null;
    return switch (value) {
        .bool => |flag| flag,
        else => null,
    };
}

fn query_param(
    target: []const u8,
    key: []const u8,
    allocator: std.mem.Allocator,
) !?[]const u8 {
    const start = std.mem.indexOfScalar(u8, target, '?') orelse return null;
    var iterator = std.mem.splitScalar(u8, target[start + 1 ..], '&');
    while (iterator.next()) |pair| {
        if (pair.len == 0) continue;
        const equals = std.mem.indexOfScalar(u8, pair, '=') orelse continue;
        if (!std.mem.eql(u8, pair[0..equals], key)) continue;
        return try percent_decode(allocator, pair[equals + 1 ..]);
    }
    return null;
}

fn percent_decode(allocator: std.mem.Allocator, input: []const u8) ![]const u8 {
    var out = std.Io.Writer.fixed(try allocator.alloc(u8, input.len));
    var index: usize = 0;
    while (index < input.len) {
        if (input[index] == '%') {
            if (index + 2 >= input.len) return error.InvalidEscape;
            const hi = hex_value(input[index + 1]) orelse return error.InvalidEscape;
            const lo = hex_value(input[index + 2]) orelse return error.InvalidEscape;
            try out.writeByte(hi * 16 + lo);
            index += 3;
            continue;
        }
        if (input[index] == '+') {
            try out.writeByte(' ');
        } else {
            try out.writeByte(input[index]);
        }
        index += 1;
    }
    return out.buffered();
}

fn hex_value(c: u8) ?u8 {
    return switch (c) {
        '0'...'9' => c - '0',
        'a'...'f' => c - 'a' + 10,
        'A'...'F' => c - 'A' + 10,
        else => null,
    };
}
