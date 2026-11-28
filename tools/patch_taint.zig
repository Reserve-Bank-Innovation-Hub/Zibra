// SPDX-License-Identifier: Apache-2.0

//! Copy the three generated `find_taint` units and hand their bodies to
//! `zibra_taint`.
//!
//! The reference tree is the replay oracle and must stay byte-identical, so
//! every change is made in a copy under `intermediate/generated/taint/`. The
//! three units are one program (`find_taint.c` calls `find_taint_tbl.c` and
//! `find_taint_cfg.c` directly), so they are one module: this tool writes the
//! aggregation root `taint.zig` that imports them relatively, and the app step
//! attaches `zibra_taint` to it.
//!
//! Two edits are made, each verified to apply exactly once:
//!
//!   1. the body of every function the port owns is replaced by one delegation
//!      call. The signature, its linkage (`pub export` or `pub`) and the
//!      function's name do not change, so every symbol the engine and the
//!      other units link against is exactly the same. The arguments are read
//!      out of the generated signature rather than repeated here, so a
//!      delegation cannot name an argument the copy does not have;
//!   2. file-scope state the hand-written module now owns is deleted from the
//!      copy, because a definition would collide with the port's at link time.
//!
//! The tool always starts from the pinned source, so re-running it is
//! idempotent: the same input yields byte-identical copies.

const std = @import("std");
const assert = std.debug.assert;

const source_dir = "reference/generated/src_app";
const destination_dir = "intermediate/generated/taint";
const aggregation_name = "taint.zig";
const helpers = [_][]const u8{ "c_builtins.zig", "helpers.zig" };
const source_max = 8 * 1024 * 1024;
const entry_max = 128;

/// The three units of the family. `core` is `find_taint.c`.
const Unit = enum { tbl, cfg, core };

fn source_name(unit: Unit) []const u8 {
    assert(entry_max > 0);
    assert(@backingInt(unit) < 3);
    return switch (unit) {
        .tbl => "find_taint_tbl.zig",
        .cfg => "find_taint_cfg.zig",
        .core => "find_taint.zig",
    };
}

/// One function whose body becomes a call into `zibra_taint`: the unit it is
/// generated from, its generated name, and the module-qualified function to
/// call (`submodule.function`).
const Delegation = struct {
    unit: Unit,
    name: []const u8,
    call: []const u8,
};

/// `find_taint_tbl.c`: the two taint tables and their lookups.
const tbl_delegations = [_]Delegation{
    .{ .unit = .tbl, .name = "t_hash", .call = "tbl.t_hash" },
    .{ .unit = .tbl, .name = "tainted_return", .call = "tbl.tainted_return" },
    .{ .unit = .tbl, .name = "taint_init", .call = "tbl.taint_init" },
    .{ .unit = .tbl, .name = "param_is_tainted", .call = "tbl.param_is_tainted" },
    .{ .unit = .tbl, .name = "is_param_tainted", .call = "tbl.is_param_tainted" },
    .{ .unit = .tbl, .name = "search_returns", .call = "tbl.search_returns" },
    .{ .unit = .tbl, .name = "is_return_tainted", .call = "tbl.is_return_tainted" },
    .{ .unit = .tbl, .name = "reset_tables", .call = "tbl.reset_tables" },
};

/// `find_taint_cfg.c`: the rule tables read from `$C_BASE`/`--cfg`.
const cfg_delegations = [_]Delegation{
    .{ .unit = .cfg, .name = "flag_problems", .call = "cfg.flag_problems" },
    .{ .unit = .cfg, .name = "show_configs", .call = "cfg.show_configs" },
    .{ .unit = .cfg, .name = "new_config", .call = "cfg.new_config" },
    .{ .unit = .cfg, .name = "markit", .call = "cfg.markit" },
    .{ .unit = .cfg, .name = "mark_str_args", .call = "cfg.mark_str_args" },
    .{ .unit = .cfg, .name = "in_context", .call = "cfg.in_context" },
    .{ .unit = .cfg, .name = "get_base", .call = "cfg.get_base" },
    .{ .unit = .cfg, .name = "handle_taintsources", .call = "cfg.handle_taintsources" },
    .{ .unit = .cfg, .name = "handle_importers", .call = "cfg.handle_importers" },
    .{ .unit = .cfg, .name = "start_args", .call = "cfg.start_args" },
    .{ .unit = .cfg, .name = "pick_arg", .call = "cfg.pick_arg" },
    .{ .unit = .cfg, .name = "cfg_ignore", .call = "cfg.cfg_ignore" },
    .{ .unit = .cfg, .name = "next_arg", .call = "cfg.next_arg" },
    .{ .unit = .cfg, .name = "is_propagator", .call = "cfg.is_propagator" },
    .{ .unit = .cfg, .name = "taint_configs", .call = "cfg.taint_configs" },
};

/// `find_taint.c`'s printing, its traceback, and its command line.
const marks_delegations = [_]Delegation{
    .{ .unit = .core, .name = "what_mark", .call = "marks.what_mark" },
    .{ .unit = .core, .name = "trace_back", .call = "marks.trace_back" },
    .{ .unit = .core, .name = "add_details", .call = "marks.add_details" },
    .{ .unit = .core, .name = "add_markings", .call = "marks.add_markings" },
    .{ .unit = .core, .name = "issue_warning", .call = "marks.issue_warning" },
    .{ .unit = .core, .name = "show_bindings", .call = "marks.show_bindings" },
    .{ .unit = .core, .name = "multi_line_from_file", .call = "marks.multi_line_from_file" },
    .{ .unit = .core, .name = "error_overflow", .call = "marks.error_overflow" },
    .{ .unit = .core, .name = "usage", .call = "args.usage" },
    .{ .unit = .core, .name = "sanity_check", .call = "args.sanity_check" },
    .{ .unit = .core, .name = "handle_args", .call = "args.handle_args" },
    .{ .unit = .core, .name = "to_ignore", .call = "cfg.to_ignore" },
};

/// `find_taint.c`'s phase one: the source and scope walks of `scope.zig`.
const scope_delegations = [_]Delegation{
    .{ .unit = .core, .name = "move_to", .call = "scope.move_to" },
    .{ .unit = .core, .name = "likely_decl", .call = "scope.likely_decl" },
    .{ .unit = .core, .name = "search_calls", .call = "scope.search_calls" },
    .{ .unit = .core, .name = "save_set_range", .call = "scope.save_set_range" },
    .{ .unit = .core, .name = "save_set_run", .call = "scope.save_set_run" },
    .{ .unit = .core, .name = "save_set", .call = "scope.save_set" },
    .{ .unit = .core, .name = "check_var", .call = "scope.check_var" },
    .{ .unit = .core, .name = "find_sources", .call = "scope.find_sources" },
    .{ .unit = .core, .name = "pre_scope_range", .call = "scope.pre_scope_range" },
    .{ .unit = .core, .name = "pre_scope_run", .call = "scope.pre_scope_run" },
    .{ .unit = .core, .name = "pre_scope", .call = "scope.pre_scope" },
    .{ .unit = .core, .name = "check_scope_range", .call = "scope.check_scope_range" },
    .{ .unit = .core, .name = "check_scope_run", .call = "scope.check_scope_run" },
    .{ .unit = .core, .name = "check_scope", .call = "scope.check_scope" },
};

/// `find_taint.c`'s propagation through calls (`propagate.zig`).
const propagate_delegations = [_]Delegation{
    .{ .unit = .core, .name = "prop_calls_range", .call = "propagate.prop_calls_range" },
    .{ .unit = .core, .name = "prop_calls_run", .call = "propagate.prop_calls_run" },
    .{ .unit = .core, .name = "prop_calls", .call = "propagate.prop_calls" },
    .{ .unit = .core, .name = "prop_params_range", .call = "propagate.prop_params_range" },
    .{ .unit = .core, .name = "prop_params_run", .call = "propagate.prop_params_run" },
    .{ .unit = .core, .name = "prop_params", .call = "propagate.prop_params" },
    .{ .unit = .core, .name = "prop_returns_range", .call = "propagate.prop_returns_range" },
    .{ .unit = .core, .name = "prop_returns_run", .call = "propagate.prop_returns_run" },
    .{ .unit = .core, .name = "prop_returns", .call = "propagate.prop_returns" },
    .{ .unit = .core, .name = "prop_iterate", .call = "propagate.prop_iterate" },
    .{ .unit = .core, .name = "find_format_str", .call = "propagate.find_format_str" },
    .{ .unit = .core, .name = "propagate_mark", .call = "propagate.propagate_mark" },
    .{ .unit = .core, .name = "propagate_str_args", .call = "propagate.propagate_str_args" },
    .{ .unit = .core, .name = "handle_propagators", .call = "propagate.handle_propagators" },
};

/// `find_taint.c`'s third look: what a marked value is used for (`uses.zig`).
const uses_delegations = [_]Delegation{
    .{ .unit = .core, .name = "handle_targets", .call = "uses.handle_targets" },
    .{ .unit = .core, .name = "percent_n_check", .call = "uses.percent_n_check" },
    .{ .unit = .core, .name = "check_uses", .call = "uses.check_uses" },
};

/// `find_taint.c`'s phase two and three (`taints.zig`) and the program itself
/// (`main.zig`): the five phases and the entry point.
const taints_delegations = [_]Delegation{
    .{ .unit = .core, .name = "find_taintable", .call = "taints.find_taintable" },
    .{ .unit = .core, .name = "find_taints", .call = "taints.find_taints" },
    .{ .unit = .core, .name = "check_contamination", .call = "taints.check_contamination" },
    .{ .unit = .core, .name = "phase_zero", .call = "main.phase_zero" },
    .{ .unit = .core, .name = "phase_one", .call = "main.phase_one" },
    .{ .unit = .core, .name = "phase_two", .call = "main.phase_two" },
    .{ .unit = .core, .name = "phase_three", .call = "main.phase_three" },
    .{ .unit = .core, .name = "cobra_main", .call = "main.run" },
};

/// Every delegation this round replaces, unit by unit.
const delegations = tbl_delegations ++ cfg_delegations ++ marks_delegations ++
    scope_delegations ++ propagate_delegations ++ uses_delegations ++
    taints_delegations;

/// File-scope definitions the port now owns. Each text is the whole
/// declaration as the generator wrote it, and must occur exactly once.
const Removal = struct { unit: Unit, text: []const u8 };

const removals = [_]Removal{
    // `thr` (static in `find_taint_tbl.c`) is `tbl.thr`.
    .{
        .unit = .tbl,
        .text = "pub var thr: [*c]ThreadLocal_taint = null;\n",
    },
    // The family's globals are `state.zig`'s: once no generated body reads
    // them, the copy must not define a second copy of each.
    .{ .unit = .core, .text = "pub var setlimit: c_int = 0;\n" },
    .{ .unit = .core, .text = "pub var Into: c_int = 0;\n" },
    .{ .unit = .core, .text = "pub var banner: c_int = 0;\n" },
    .{ .unit = .core, .text = "pub var ngets_bad: c_int = 0;\n" },
    .{ .unit = .core, .text = "pub var nfopen: c_int = 0;\n" },
    .{ .unit = .core, .text = "pub var first_e: c_int = 1;\n" },
    .{ .unit = .core, .text = "pub export var ngets: c_int = 0;\n" },
    .{ .unit = .core, .text = "pub export var warnings: c_int = 0;\n" },
    .{ .unit = .core, .text = "pub export var Cfg: [*c]u8 = null;\n" },
    // `marks[]` and `t_links[]` were read only by the bodies above.
    .{
        .unit = .core,
        .text = "pub var marks: [12][*c]const u8 = [12][*c]const u8{\n" ++
            "    \"None\",\n" ++
            "    \"FctName\",\n" ++
            "    \"Target\",\n" ++
            "    \"Alloca\",\n" ++
            "    \"Taintable\",\n" ++
            "    \"DerivedFromTaint\",\n" ++
            "    \"PropViaFct\",\n" ++
            "    \"VulnerableTarget\",\n" ++
            "    \"CorruptableSource\",\n" ++
            "    \"ExternalSource\",\n" ++
            "    \"DerivedFromExternal\",\n" ++
            "    \"Stop\",\n" ++
            "};\n",
    },
    .{
        .unit = .core,
        .text = "pub var t_links: [6][*c]const u8 = [6][*c]const u8{\n" ++
            "    \"[\",\n" ++
            "    \"]\",\n" ++
            "    \"(\",\n" ++
            "    \")\",\n" ++
            "    \"{\",\n" ++
            "    \"}\",\n" ++
            "};\n",
    },
    // `configged[]` and `configmap[]` (`find_taint_cfg.c`) are `cfg`'s.
    .{
        .unit = .cfg,
        .text = "pub export var configged: [5][*c]ConfigDefs = " ++
            "@import(\"std\").mem.zeroes([5][*c]ConfigDefs);\n",
    },
};

/// Identifiers a copy calls under the C's name while another unit of the same
/// link defines a *different* function with that name. `find_taint.c` calls
/// `c_util.c`'s `run_threads` (returning the sum of the windows' counts); the
/// engine's command layer defines `run_threads` too (returning nothing), and
/// both are in the link. The port exports the family's own under a name of its
/// own and the copy calls that.
const Renamed = struct { unit: Unit, from: []const u8, to: []const u8, uses: usize };

const renamed = [_]Renamed{
    .{ .unit = .core, .from = "run_threads", .to = "find_taint_run_threads", .uses = 7 },
};

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const allocator = init.arena.allocator();
    assert(delegations.len <= entry_max);
    assert(removals.len <= entry_max);
    try std.Io.Dir.cwd().createDirPath(io, destination_dir);
    for (helpers) |name| {
        const from = try std.fmt.allocPrint(allocator, "{s}/{s}", .{ source_dir, name });
        const to = try std.fmt.allocPrint(allocator, "{s}/{s}", .{ destination_dir, name });
        const bytes = try std.Io.Dir.cwd().readFileAlloc(io, from, allocator, .limited(source_max));
        try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = to, .data = bytes });
    }
    inline for (.{ Unit.tbl, Unit.cfg, Unit.core }) |unit| {
        const name = comptime source_name(unit);
        const source = try std.Io.Dir.cwd().readFileAlloc(
            io,
            source_dir ++ "/" ++ name,
            allocator,
            .limited(source_max),
        );
        assert(source.len > 0);
        const patched = try patch(allocator, unit, source);
        try std.Io.Dir.cwd().writeFile(io, .{
            .sub_path = destination_dir ++ "/" ++ name,
            .data = patched,
        });
    }
    try std.Io.Dir.cwd().writeFile(io, .{
        .sub_path = destination_dir ++ "/" ++ aggregation_name,
        .data = aggregation(),
    });
}

/// The module root the app step compiles: the three copies, imported so their
/// `pub export` declarations reach the link, as `taint.zig` did before.
fn aggregation() []const u8 {
    assert(entry_max > 0);
    assert(aggregation_name.len > 0);
    return "// SPDX-License-Identifier: Apache-2.0\n" ++
        "\n" ++
        "//! Written by `tools/patch_taint.zig`; do not edit.\n" ++
        "//!\n" ++
        "//! The three patched `find_taint` units as one module: they are one\n" ++
        "//! program, and each delegates its ported bodies to `zibra_taint`.\n" ++
        "\n" ++
        "comptime {\n" ++
        "    _ = @import(\"find_taint.zig\");\n" ++
        "    _ = @import(\"find_taint_tbl.zig\");\n" ++
        "    _ = @import(\"find_taint_cfg.zig\");\n" ++
        "}\n";
}

/// Applies every edit for one unit and returns the copy.
fn patch(allocator: std.mem.Allocator, unit: Unit, source: []const u8) ![]const u8 {
    assert(source.len > 0);
    assert(source.len <= source_max);
    var output = source;
    // Renames come first: they count the uses in the generated body, before a
    // delegation can remove one.
    for (renamed) |item| {
        if (item.unit != unit) continue;
        if (std.mem.count(u8, output, item.from) != item.uses) return error.RenameUseCountChanged;
        output = try std.mem.replaceOwned(u8, allocator, output, item.from, item.to);
        // The new name contains the old one, so the old name is gone exactly
        // when every use became the new one.
        assert(std.mem.count(u8, output, item.to) >= item.uses);
    }
    for (delegations) |item| {
        if (item.unit != unit) continue;
        output = try replace_body(allocator, output, item);
    }
    for (removals) |item| {
        if (item.unit != unit) continue;
        if (std.mem.count(u8, output, item.text) != 1) return error.RemovalSiteChanged;
        output = try std.mem.replaceOwned(u8, allocator, output, item.text, "");
        assert(std.mem.count(u8, output, item.text) == 0);
    }
    assert(output.len > 0);
    assert(output.len <= source_max);
    return output;
}

/// Replaces one function's body with its delegation, keeping its signature.
fn replace_body(
    allocator: std.mem.Allocator,
    source: []const u8,
    item: Delegation,
) ![]const u8 {
    assert(item.name.len > 0);
    assert(item.call.len > 0);
    assert(source.len <= source_max);
    const marker = try std.fmt.allocPrint(allocator, "fn {s}(", .{item.name});
    defer allocator.free(marker);
    if (std.mem.count(u8, source, marker) != 1) return error.DelegationSiteChanged;
    const start = std.mem.find(u8, source, marker).?;
    const open = body_open(source, start) orelse return error.DelegationBodyMissing;
    const close = body_close(source, open) orelse return error.DelegationBodyMalformed;
    var arguments: std.Io.Writer.Allocating = .init(allocator);
    const shape = try signature(source, start, open, &arguments);
    // A pointer that reaches the port is cast: the copy's `Prim` and `FILE`
    // are its own declarations of the C structs, so the two types are
    // distinct to the compiler even though they are the same C layout.
    const prefix = if (!shape.returns) "" else if (shape.pointer) "return @ptrCast(" else "return ";
    const suffix = if (shape.returns and shape.pointer) ")" else "";
    const body = try std.fmt.allocPrint(
        allocator,
        "\n    {s}@import(\"zibra_taint\").{s}({s}){s};\n",
        .{ prefix, item.call, arguments.written(), suffix },
    );
    defer allocator.free(body);
    const output = try std.mem.concat(allocator, u8, &.{
        source[0 .. open + 1],
        body,
        source[close..],
    });
    assert(output.len > 0);
    assert(std.mem.count(u8, output, marker) == 1);
    return output;
}

/// What a function's signature says about its return value.
const Shape = struct { returns: bool, pointer: bool };

/// The call arguments, in the generated signature's order; returns whether the
/// function has a return type, and whether that type is a pointer.
///
/// The generated signatures are `fn name(` then one `arg_name: Type,` per
/// parameter, then `)` and either `callconv(.c) Type` or `void`. Only the
/// names are forwarded: a parameter is the text before the first `:` of its
/// comma-separated group, at bracket depth zero.
fn signature(
    source: []const u8,
    start: usize,
    open: usize,
    arguments: *std.Io.Writer.Allocating,
) !Shape {
    assert(start < open);
    assert(source[open] == '{');
    const open_paren = std.mem.findScalarPos(u8, source, start, '(') orelse
        return error.SignatureMalformed;
    const close_paren = paren_close(source, open_paren) orelse return error.SignatureMalformed;
    if (close_paren > open) return error.SignatureMalformed;
    assert(close_paren > open_paren);
    var depth: usize = 0;
    var group_start = open_paren + 1;
    var index = open_paren + 1;
    var first = true;
    while (index <= close_paren) : (index += 1) {
        const byte = if (index < close_paren) source[index] else ',';
        switch (byte) {
            '(', '[', '{' => depth += 1,
            ')', ']', '}' => {
                if (depth == 0) return error.SignatureMalformed;
                depth -= 1;
            },
            ',' => if (depth == 0) {
                const group = std.mem.trim(u8, source[group_start..index], " \n");
                group_start = index + 1;
                if (group.len == 0) continue;
                const colon = std.mem.findScalar(u8, group, ':') orelse
                    return error.SignatureMalformed;
                const name = std.mem.trim(u8, group[0..colon], " \n");
                if (!is_identifier(name)) return error.SignatureMalformed;
                const kind = std.mem.trim(u8, group[colon + 1 ..], " \n");
                if (!first) try arguments.writer.writeAll(", ");
                if (is_pointer_type(kind)) {
                    try arguments.writer.print("@ptrCast({s})", .{name});
                } else {
                    try arguments.writer.writeAll(name);
                }
                first = false;
            },
            else => {},
        }
    }
    assert(depth == 0);
    const returned = return_type(std.mem.trim(u8, source[close_paren + 1 .. open], " \n"));
    if (returned.len == 0) return error.SignatureMalformed;
    return .{ .returns = !std.mem.eql(u8, returned, "void"), .pointer = is_pointer_type(returned) };
}

/// The type after an optional `callconv(...)` in a generated return position.
fn return_type(text: []const u8) []const u8 {
    assert(text.len > 0);
    assert(text.len <= 64 * 1024);
    if (!std.mem.startsWith(u8, text, "callconv(")) return text;
    var depth: usize = 0;
    var index: usize = 0;
    while (index < text.len) : (index += 1) {
        switch (text[index]) {
            '(' => depth += 1,
            ')' => {
                depth -= 1;
                if (depth == 0) break;
            },
            else => {},
        }
    }
    const rest = std.mem.trim(u8, text[index + 1 ..], " \n");
    return rest;
}

/// A generated type that the port receives as an engine pointer.
fn is_pointer_type(text: []const u8) bool {
    assert(text.len <= 64 * 1024);
    assert(text.len >= 0);
    return std.mem.startsWith(u8, text, "[*c]") or std.mem.startsWith(u8, text, "*") or
        std.mem.startsWith(u8, text, "?*") or std.mem.startsWith(u8, text, "?[*c]");
}

/// `[A-Za-z_][A-Za-z0-9_]*`.
fn is_identifier(text: []const u8) bool {
    assert(text.len > 0);
    assert(text.len <= 64 * 1024);
    if (!std.ascii.isAlphabetic(text[0]) and text[0] != '_') return false;
    for (text[1..]) |byte| {
        if (!std.ascii.isAlphanumeric(byte) and byte != '_') return false;
    }
    return text.len > 0;
}

/// Index of the `)` that closes the parenthesis at `open`.
fn paren_close(source: []const u8, open: usize) ?usize {
    assert(open < source.len);
    assert(source[open] == '(');
    var depth: usize = 0;
    var index = open;
    while (index < source.len) : (index += 1) {
        switch (source[index]) {
            '(' => depth += 1,
            ')' => {
                depth -= 1;
                if (depth == 0) return index;
            },
            else => {},
        }
    }
    return null;
}

/// Index of the `{` that opens the body after a function marker.
fn body_open(source: []const u8, marker_start: usize) ?usize {
    assert(marker_start < source.len);
    assert(source.len <= source_max);
    var index = marker_start;
    var parentheses: usize = 0;
    while (index < source.len) : (index += 1) {
        switch (source[index]) {
            '(' => parentheses += 1,
            ')' => parentheses -= 1,
            '{' => if (parentheses == 0) return index,
            ';' => return null,
            else => {},
        }
    }
    return null;
}

/// Index of the `}` that closes the body opened at `open`.
///
/// The translated bodies contain `}` inside string literals (the token `"}"`
/// in `typedefs`, for one), so braces inside strings, character literals, `//`
/// comments and `\\` multiline strings do not count.
fn body_close(source: []const u8, open: usize) ?usize {
    assert(open < source.len);
    assert(source[open] == '{');
    var depth: usize = 0;
    var index = open;
    var line_start = false;
    while (index < source.len) : (index += 1) {
        const byte = source[index];
        if (byte == '\n') {
            line_start = true;
            continue;
        }
        if (line_start and (byte == ' ' or byte == '\t')) continue;
        if (line_start and byte == '\\' and index + 1 < source.len and
            source[index + 1] == '\\')
        {
            while (index < source.len and source[index] != '\n') index += 1;
            continue;
        }
        line_start = false;
        if (byte == '/' and index + 1 < source.len and source[index + 1] == '/') {
            while (index < source.len and source[index] != '\n') index += 1;
            continue;
        }
        if (byte == '"' or byte == '\'') {
            index = quoted_end(source, index, byte);
            continue;
        }
        switch (byte) {
            '{' => depth += 1,
            '}' => {
                depth -= 1;
                if (depth == 0) return index;
            },
            else => {},
        }
    }
    return null;
}

/// The index of the quote that closes the literal opened at `start`.
fn quoted_end(source: []const u8, start: usize, quote: u8) usize {
    assert(start < source.len);
    assert(source[start] == quote);
    var index = start + 1;
    while (index < source.len) : (index += 1) {
        if (source[index] == '\\') {
            index += 1;
            continue;
        }
        if (source[index] == quote) return index;
    }
    return source.len - 1;
}
