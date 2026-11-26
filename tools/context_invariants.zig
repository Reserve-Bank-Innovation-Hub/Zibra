// SPDX-License-Identifier: Apache-2.0

//! Exact context-argument rules proven against the pinned Cobra C sources.
//! Generic CID assertions remain in the caller; this table selects only the
//! additional functions whose index domain was individually checked.
const std = @import("std");
const assert = std.debug.assert;

pub const Bound = enum { core, preproc, timer };
pub const Parameter = enum { ix, cid };

pub const Dispatch = struct {
    rule_index: usize,
    bound: Bound,
    parameter: Parameter,
};

const UnitRule = struct {
    path: []const u8,
    core_ix: []const []const u8 = &.{},
    core_cid: []const []const u8 = &.{},
    preproc_cid: []const []const u8 = &.{},
    timer_ix: []const []const u8 = &.{},
    timer_cid: []const []const u8 = &.{},
};

const Group = struct {
    names: []const []const u8,
    bound: Bound,
    parameter: Parameter,
};

const unit_rules = [_]UnitRule{
    .{
        .path = "src/cobra_array",
        .core_ix = &.{
            "set_array_element", "find_array_element", "rm_array_element",
            "recycle_els",       "find_array_index",   "array_ix",
            "array_sz",          "is_aname",           "incr_aname_el",
            "rm_aname",          "rm_aname_el",        "set_aname",
            "eval_aname",        "new_array",          "prepopulate",
            "do_split",
        },
        .core_cid = &.{"array_unify"},
    },
    .{
        .path = "src/cobra_eval",
        .core_ix = &.{ "dot_match", "do_bound", "bound_reference", "evaluate", "do_eval" },
    },
    .{ .path = "src/cobra_fcg", .core_ix = &.{ "add_def", "add_caller" } },
    .{
        .path = "src/cobra_heap",
        .core_ix = &.{"hmalloc"},
        .timer_ix = &.{ "start_timer", "have_lock", "do_lock", "do_unlock" },
        .timer_cid = &.{"stop_timer"},
    },
    .{
        .path = "src/cobra_json",
        .core_ix = &.{ "json_add", "json_add2", "json_import" },
        .core_cid = &.{"del_pattern"},
    },
    .{
        .path = "src/cobra_list",
        .core_ix = &.{
            "find_list", "top",        "bot",     "pop_top", "pop_bot", "llength",
            "obtain_el", "release_el", "newlist", "add_top", "add_bot", "unlist",
        },
    },
    .{
        .path = "src/cobra_match",
        .core_ix = &.{ "get_match", "add_match" },
        .core_cid = &.{"add_pattern"},
    },
    .{
        .path = "src/cobra_prog",
        .core_ix = &.{
            "map_var",        "set_actuals",      "find_fct",
            "mk_fsm",         "set_var",          "get_var",
            "split",          "gsub",             "do_common",
            "do_strstr",      "do_strrstr",       "do_strcmp",
            "substr",         "nr_marks_int",     "disambiguate",
            "print_args",     "print_format",     "push_context",
            "bfree",          "pop_context",      "val2str",
            "plus",           "Binexp",           "match_anywhere",
            "match_at_start", "do_and",           "do_or",
            "do_incr_decr",   "do_assignment",    "do_dot",
            "convert2string", "derive_string",    "bad_param_counts",
            "cpush",          "cpop",             "unwind_stack",
            "set_pre",        "do_sum",           "save_int",
            "restore_int",    "fcts_int",         "reset_int",
            "new_scalar",     "handle_arg",       "get_cumulative",
            "name_to_set",    "convert_list2set", "dot_chain",
            "eval_prog",      "check_var",        "mk_var",
            "rm_var",         "dup_tree",         "exec_prog",
        },
    },
    .{
        .path = "src/cobra_te",
        .core_ix = &.{
            "list_states",     "te_regstart", "prep_initial",  "copy_snapshot",
            "get_store",       "bound_prim",  "bound_text",    "leave_state",
            "mk_active",       "copy_list",   "free_list",     "is_accepting",
            "saveas",          "recall",      "move2free",     "clr_stacks",
            "get_prim",        "mark_prim",   "check_match",   "push_prim",
            "pop_prim",        "check_level", "show_curstate", "clone_all",
            "pe_search_range", "pe_search",   "cp_pset",
        },
    },
    .{
        .path = "src/cobra_lex",
        .core_cid = &.{ "line", "add_eof", "t_lex" },
    },
    .{
        .path = "src/cobra_prep",
        .core_cid = &.{ "ini_pre", "add_file", "do_typedefs" },
        .preproc_cid = &.{ "get_preproc", "set_preproc", "strip_directives" },
    },
    .{
        .path = "src/cobra_prim",
        .core_cid = &.{
            "basic_prim", "remember", "sanitycheck", "process_line", "rem_file", "get_file",
        },
    },
};

fn groups(unit: UnitRule) [5]Group {
    return .{
        .{ .names = unit.core_ix, .bound = .core, .parameter = .ix },
        .{ .names = unit.core_cid, .bound = .core, .parameter = .cid },
        .{ .names = unit.preproc_cid, .bound = .preproc, .parameter = .cid },
        .{ .names = unit.timer_ix, .bound = .timer, .parameter = .ix },
        .{ .names = unit.timer_cid, .bound = .timer, .parameter = .cid },
    };
}

fn same_path(path: []const u8, unit_path: []const u8) bool {
    const stem = if (std.mem.endsWith(u8, path, ".c"))
        path[0 .. path.len - 2]
    else if (std.mem.endsWith(u8, path, ".zig"))
        path[0 .. path.len - 4]
    else
        return false;
    return std.mem.eql(u8, stem, unit_path);
}

fn same_name(rule_name: []const u8, actual: []const u8) bool {
    if (std.mem.eql(u8, rule_name, actual)) return true;
    // The identifier repair follows this stage, so replaying repaired source
    // must recognize the sole renamed dispatch target without broad matching.
    return std.mem.eql(u8, rule_name, "Binexp") and std.mem.eql(u8, actual, "binexp");
}

fn name_index(names: []const []const u8, actual: []const u8) ?usize {
    for (names, 0..) |rule_name, index| {
        if (same_name(rule_name, actual)) return index;
    }
    return null;
}

fn rule_total(unit: UnitRule) usize {
    var total: usize = 0;
    for (groups(unit)) |group| total += group.names.len;
    return total;
}

fn countRules() usize {
    var total: usize = 0;
    for (unit_rules) |unit| total += rule_total(unit);
    return total;
}

pub const rule_count = countRules();

fn classCounts() [3]usize {
    var counts = [_]usize{0} ** 3;
    for (unit_rules) |unit| {
        counts[0] += unit.core_ix.len + unit.core_cid.len;
        counts[1] += unit.preproc_cid.len;
        counts[2] += unit.timer_ix.len + unit.timer_cid.len;
    }
    return counts;
}

comptime {
    const counts = classCounts();
    assert(counts[0] == 137);
    assert(counts[1] == 3);
    assert(counts[2] == 5);
    assert(rule_count == 145);
    assert(2 * counts[0] == 274);
    assert(2 * counts[1] == 6);
    assert(2 * counts[2] == 10);
}

/// Returns the single exact path/name rule, plus its stable duplicate-check slot.
pub fn find(path: []const u8, name: []const u8) ?Dispatch {
    var slot: usize = 0;
    for (unit_rules) |unit| {
        for (groups(unit)) |group| {
            if (same_path(path, unit.path)) {
                if (name_index(group.names, name)) |index| {
                    return .{
                        .rule_index = slot + index,
                        .bound = group.bound,
                        .parameter = group.parameter,
                    };
                }
            }
            slot += group.names.len;
        }
    }
    assert(slot == rule_count);
    return null;
}

/// Number of dispatch functions required in this unit; zero means unmapped.
pub fn expected(path: []const u8) usize {
    for (unit_rules) |unit| {
        if (same_path(path, unit.path)) return rule_total(unit);
    }
    return 0;
}

pub fn boundText(bound: Bound) []const u8 {
    return switch (bound) {
        .core => "Ncore",
        .preproc => "N_max",
        .timer => "2 * (Ncore + 1)",
    };
}

test "dispatch uses exact paths and excludes non-invariant array indexes" {
    const selected = find("src/cobra_array.zig", "array_unify").?;
    try std.testing.expectEqual(Bound.core, selected.bound);
    try std.testing.expectEqual(Parameter.cid, selected.parameter);
    try std.testing.expect(find("other/src/cobra_array.c", "array_unify") == null);
    try std.testing.expect(find("src/cobra_array.c", "find_array") == null);
    try std.testing.expect(find("src/cobra_array.c", "resize_array") == null);
    try std.testing.expect(find("src/cobra_array.c", "get_array_element") == null);
    try std.testing.expect(find("src/cobra_prog.c", "Binexp") != null);
    try std.testing.expect(find("src/cobra_prog.c", "binexp") != null);
}

test "special bounds have independent domains" {
    const preproc = find("src/cobra_prep.c", "get_preproc").?;
    try std.testing.expectEqualStrings("N_max", boundText(preproc.bound));
    const timer = find("src/cobra_heap.c", "stop_timer").?;
    try std.testing.expectEqual(Parameter.cid, timer.parameter);
    try std.testing.expectEqualStrings("2 * (Ncore + 1)", boundText(timer.bound));
}
