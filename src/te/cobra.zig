// SPDX-License-Identifier: Apache-2.0

//! The `cobra_te` command: the phases of one pattern search.
//!
//! The C's `cobra_te` is one long function. The port keeps the same order and
//! the same early returns, but splits the body into named phases so each
//! function stays under the Tiger Style line limit. The C's static `lastN` and
//! `Fcount` become module variables, so their lifetime across calls is kept.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const commands = @import("commands.zig");
const constraints = @import("constraints.zig");
const construct = @import("construct.zig");
const match_list = @import("match_list.zig");
const patterns = @import("patterns.zig");
const regapi = @import("regapi.zig");
const report = @import("report.zig");
const matched = @import("matched.zig");
const dot = @import("dot.zig");
const search = @import("search.zig");
const sets = @import("sets.zig");
const state = @import("state.zig");

/// The C's static `lastN`: the worker count the thread block was sized for.
var last_n: c_int = 0;

/// The C's static `Fcount`: per-file match counts for `tgrep`.
var fcount: [*c]abi.Fnm = null;

/// The C's `cobra_te`. Returns after one pattern search or one early error.
pub export fn cobra_te(
    te_in: [*c]u8,
    and_arg: c_int,
    inv: c_int,
    topmode_arg: c_int,
) void {
    if (inv != 0) {
        _ = abi.printf("the qualifier 'no' is not supported for pattern searches\n");
        return;
    }
    if (te_in == null) return;
    if (is_help(te_in)) {
        commands.pe_help();
        return;
    }
    abi.has_positions = constraints.get_positions(te_in);
    if (abi.has_positions < 0) return;
    setup_threads();
    const te = constraints.get_constraints(te_in);
    if (te == null) return;
    abi.start_timer(0);
    abi.glob_te = te;
    if (!check_pattern(te)) return;
    if (!check_eol_eof(te)) return;
    if (!run_build(te)) return;
    run_search(topmode_arg);
    gather_matches();
    report_results(te, and_arg);
}

/// The C's three help spellings.
fn is_help(te: [*c]const u8) bool {
    return abi.streq(te, abi.cstr("help")) or
        abi.streq(te, abi.cstr("?")) or
        abi.streq(te, abi.cstr("\\?"));
}

/// Sizes or clears the per-worker thread block. The C's `thrl` allocation.
fn setup_threads() void {
    const bytes = @as(usize, @intCast(abi.Ncore)) * @sizeOf(abi.ThreadLocal);
    if (last_n < abi.Ncore or abi.thrl == null) {
        abi.thrl = @ptrCast(@alignCast(abi.emalloc(bytes, 69)));
        last_n = abi.Ncore;
    } else {
        _ = abi.memset(@ptrCast(abi.thrl), 0, bytes);
    }
}

/// Rejects the negations and bindings the C refuses, and warns about a missing
/// space before `:` or `,`. Returns false after reporting an error.
fn check_pattern(te: [*c]u8) bool {
    assert(te != null);
    var p = te;
    while (p[0] != 0) : (p += 1) {
        if (p[0] == '^') {
            if (p[1] == '.') {
                _ = abi.fprintf(abi.stderr(), "error: cannot negate '.'\n");
                return false;
            }
            if (p[1] == '(') {
                _ = abi.fprintf(abi.stderr(), "error: cannot negated a ( ... ) grouping\n");
                return false;
            }
            var q = p + 1;
            while (abi.isalpha(q[0]) != 0) q += 1;
            if (q != p + 1 and q[0] == ':') {
                _ = abi.fprintf(abi.stderr(), "error: cannot negate a bound var definition\n");
                return false;
            }
        }
        if (p[0] == ':' and p > te and abi.isalpha((p - 1)[0]) != 0) {
            if (p[1] == '^') {
                _ = abi.fprintf(abi.stderr(), "error: cannot bind a negation\n");
                return false;
            }
            if (p[1] == '[') {
                _ = abi.fprintf(abi.stderr(), "error: cannot bind to a [ ... ] range\n");
                return false;
            }
        }
        if (p[0] != ':' or p <= te + 1) continue;
        if (p[1] != '@' and p[1] != ' ' and (p - 1)[0] != ' ' and
            (p - 1)[0] != '^' and (p - 1)[0] != '[')
        {
            _ = abi.fprintf(
                abi.stderr(),
                "warning: is a space missing before : in '%c:%c'?\n",
                @as(c_int, (p - 1)[0]),
                @as(c_int, p[1]),
            );
        }
        if (p[2] == ',' and (p - 1)[0] == ' ' and abi.isalpha(p[1]) != 0) {
            _ = abi.fprintf(
                abi.stderr(),
                "warning: is a space missing before , in '%c:%c,'?\n",
                @as(c_int, (p - 1)[0]),
                @as(c_int, p[1]),
            );
        }
    }
    return true;
}

/// The C's EOL/EOF guards.
fn check_eol_eof(te: [*c]u8) bool {
    assert(te != null);
    if (abi.eol == 0 and abi.strstr(te, abi.cstr("EOL")) != null) {
        const q1 = abi.strstr(te, abi.cstr("define"));
        const q2 = abi.strstr(te, abi.cstr("EOL"));
        if (abi.no_cpp == 0) {
            _ = abi.fprintf(abi.stderr(), "error: -cpp removes preprocessing directives\n");
            _ = abi.fprintf(abi.stderr(), "       cannot check '%s'\n", te);
            return false;
        }
        if (q1 == null) {
            _ = abi.fprintf(abi.stderr(), "error: expression requires -eol flag\n");
            return false;
        }
        if (@intFromPtr(q1) > @intFromPtr(q2)) {
            _ = abi.fprintf(abi.stderr(), "error: define should precede EOL marker\n");
            _ = abi.fprintf(abi.stderr(), "       cannot check '%s'\n", te);
            return false;
        }
    }
    if (abi.eof == 0 and abi.strstr(te, abi.cstr("EOF")) != null) {
        _ = abi.fprintf(abi.stderr(), "error: use of EOF requires -eof cmdln arg\n");
        return false;
    }
    return true;
}

/// Builds the automaton. Returns false when the C would return early.
fn run_build(te: [*c]u8) bool {
    assert(te != null);
    if (abi.ncalls > 0) {
        construct.reinit_te();
        abi.nerrors = 0;
    }
    abi.ncalls += 1;
    if (abi.verbose != 0) _ = abi.printf("IN: '%s'\n", te);
    construct.thompson(te);
    if (abi.nd_stack == null or abi.nerrors > 0) {
        regapi.stop();
        abi.stop_timer(0, 0, abi.cstr("te"));
        return false;
    }
    if (abi.nd_stack.*.nxt != null) {
        dump_stack(abi.nd_stack);
        _ = abi.fprintf(abi.stderr(), "cobra: error in expression\n");
        abi.noreturn();
    }
    if (abi.has_positions != 0 and construct.check_constraints(abi.nd_stack) == 0) {
        return false;
    }
    if (abi.p_debug != 0) {
        dot.show_fsm();
        abi.stop_timer(0, 0, abi.cstr("te"));
        return false;
    }
    construct.mk_fsa();
    if (abi.nerrors > 0) return false;
    return true;
}

/// The verbose dump of a failed construction stack.
fn dump_stack(head: [*c]abi.NdStack) void {
    if (abi.verbose == 0) return;
    var q = head;
    while (q != null) : (q = q.*.nxt) {
        _ = abi.fprintf(abi.stderr(), "\tseq %d\n", q.*.seq);
        _ = abi.fprintf(abi.stderr(), "\tvis %d\n", q.*.visited);
        _ = abi.fprintf(
            abi.stderr(),
            "\tn   %s\n",
            if (q.*.n != null) q.*.n.*.tok else abi.cstr("--"),
        );
        _ = abi.fprintf(abi.stderr(), "\tlft %p\n", q.*.lft);
        _ = abi.fprintf(abi.stderr(), "\trgt %p\n", q.*.rgt);
        _ = abi.fprintf(abi.stderr(), "\tpnd %p\n", q.*.pend);
        _ = abi.fprintf(abi.stderr(), "---\n");
    }
}

/// Runs the search over the token list. The C's worker handoff and streaming
/// extension are kept in the same order.
fn run_search(topmode_arg: c_int) void {
    var ix: c_int = 0;
    while (ix < abi.Ncore) : (ix += 1) {
        state.copy_list(abi.worker(ix).current, ix, 2);
    }
    if (abi.stream == 1) {
        while (abi.add_stream(null) != 0) {
            if (abi.plst != null and abi.plst.*.seq > abi.stream_lim) break;
        }
    }
    abi.prune_if_zero();
    abi.topmode = topmode_arg;
    if (abi.case_insensitive == 1) {
        abi.case_insensitive += 1;
        sets.map_to_lowercase();
    }
    abi.p_matched = 0;
    if (abi.Ncore > 1) {
        abi.run_threads(&search.pe_search_run);
    } else {
        search.pe_search(abi.prim, abi.plst, 0);
    }
    regapi.stop();
}

/// Moves each worker's matches into the global list and counts files for
/// `tgrep`. The C's reverse-order splice is kept.
fn gather_matches() void {
    if (abi.tgrep != 0 and (abi.tcount != 0 or abi.lcount != 0) and fcount == null) {
        const bytes = @as(usize, @intCast(abi.Nfiles)) * @sizeOf(abi.Fnm);
        fcount = @ptrCast(@alignCast(abi.emalloc(bytes, 100)));
    }
    var ix: c_int = 0;
    while (ix < abi.Ncore) : (ix += 1) {
        var m = abi.worker(ix).t_matches;
        while (m != null) {
            const om = m.*.nxt;
            m.*.nxt = abi.matches;
            abi.matches = m;
            if (abi.tgrep != 0 and (abi.tcount != 0 or abi.lcount != 0)) {
                count_file(m);
            }
            m = om;
        }
    }
}

/// Adds one match to the per-file count. The C's inner `Fcount` loop.
fn count_file(m: [*c]abi.Match) void {
    var fi: c_int = 0;
    while (fi < abi.Nfiles) : (fi += 1) {
        const slot = &fcount[@intCast(fi)];
        if (slot.*.s != null) {
            if (abi.streq(slot.*.s, m.*.from.?.fnm)) {
                slot.*.n += 1;
                break;
            }
            continue;
        }
        slot.*.s = m.*.from.?.fnm;
        slot.*.n = 1;
        break;
    }
}

/// The C's reporting tail. `and_arg` selects the additive merge path.
fn report_results(te: [*c]u8, and_arg: c_int) void {
    if (abi.cobra_texpr == null) {
        if (and_arg != 0) patterns.modify_match();
        const n_cnt = patterns.preserve_matches();
        abi.set_cnt(n_cnt);
        if (n_cnt != 0) report_sets(te, n_cnt);
    } else if (abi.stream <= 0) {
        report_stream(te);
    } else {
        report_streaming();
    }
    abi.stop_timer(0, 0, abi.cstr("te"));
}

/// The `pe` command's set reporting branch.
fn report_sets(te: [*c]u8, n_cnt: c_int) void {
    if (abi.json_format != 0) {
        if (abi.no_display == 0 and abi.no_match == 0) abi.json(te);
        _ = match_list.clr_matches(match_list.new_m);
        return;
    }
    if (abi.no_display == 0 and abi.no_match != 0 and abi.tgrep == 0) {
        _ = abi.printf(
            "%d token%s marked (%d pattern%s)\n",
            n_cnt,
            if (n_cnt == 1) abi.cstr("") else abi.cstr("s"),
            abi.p_matched,
            if (abi.p_matched == 1) abi.cstr("") else abi.cstr("s"),
        );
    }
    if (abi.tgrep != 0 and abi.tcount != 0) {
        print_counts(false);
    } else if (abi.tgrep != 0 and abi.lcount != 0) {
        print_counts(true);
    }
}

/// Prints the per-file counts. `names_only` selects `tgrep -l` output.
fn print_counts(names_only: bool) void {
    var fi: c_int = 0;
    while (fi < abi.Nfiles) : (fi += 1) {
        const slot = fcount[@intCast(fi)];
        if (slot.s == null) continue;
        if (names_only) {
            _ = abi.printf("%s\n", slot.s);
        } else {
            _ = abi.printf("%s:%d\n", slot.s, slot.n);
        }
    }
}

/// The non-streaming `pe` branch.
fn report_stream(te: [*c]u8) void {
    if (patterns.preserve_matches() > 0) {
        if (abi.json_format != 0) {
            abi.json(te);
        } else {
            matched.pattern_full(0, -1, -1);
        }
        return;
    }
    if (abi.json_format != 0) {
        if (abi.nr_json > 0) {
            _ = abi.printf("]\n");
            abi.closed = 1;
        }
    } else if (abi.no_display == 0 and abi.no_match == 0) {
        _ = abi.printf("0 patterns matched\n");
    }
}

/// The streaming-input branch.
fn report_streaming() void {
    if (abi.json_format != 0) {
        if (abi.nr_json > 0) {
            _ = abi.printf("]\n");
            abi.closed = 1;
        }
    } else if (abi.no_display == 0 and abi.no_match == 0) {
        _ = abi.printf(
            "%d pattern%s matched\n",
            abi.p_matched,
            if (abi.p_matched == 1) abi.cstr("") else abi.cstr("s"),
        );
    }
}
