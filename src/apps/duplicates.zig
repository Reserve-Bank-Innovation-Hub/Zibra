// SPDX-License-Identifier: Apache-2.0

//! Module root for `zibra-duplicates`: repeated code fragments, patches and
//! multi-clones.
//!
//! The C (`src_app/duplicates.c`, 561 lines) runs three passes: hash every
//! `N`-token window and bucket the equal ones (`hash.zig`), grow the candidates
//! and mark the match length on the ending token (`hash.zig`), then report
//! (`report.zig`). This file is the C's `cobra_main` plus `handle_args`,
//! `dup_init` and `dup_close`:
//!
//!   * `--MinLength=n`, `--GapLimit=n`, `--Detail`, `--Patches`,
//!     `--MultiClones=n` and `--ShowOnly=n` come in one `--` string the engine
//!     already joined (`backend`), and unknown words print the C's usage;
//!   * `--MultiClones` and `--Patches` cannot be combined;
//!   * `--Patches --Detail` opens `tmp_A` and `tmp_B`, and on exit runs the two
//!     `sh` scripts and `rm -f`, exactly as the C does, so the files it leaves
//!     behind are the same.
//!
//! Memory: the fragment table and the node pools are reserved once, in
//! `dup_init`, with the C's own sizes and caller ids (see `limits.zig` and
//! `state.zig`). Nothing allocates afterwards.

const std = @import("std");
const assert = std.debug.assert;
const token = @import("zibra_checkers").token;
const limits = @import("zibra_checkers").limits;
const hash = @import("duplicates/hash.zig");
const report = @import("duplicates/report.zig");
const state = @import("duplicates/state.zig");
const c_stdio = @import("zibra_compat").stdio;

extern fn printf(format: [*c]const u8, ...) c_int;
extern fn fprintf(stream: ?*anyopaque, format: [*c]const u8, ...) c_int;
extern fn atoi(text: [*c]const u8) c_int;
extern fn strlen(text: [*c]const u8) usize;
extern fn strncmp(left: [*c]const u8, right: [*c]const u8, n: usize) c_int;
extern fn fopen(path: [*c]const u8, mode: [*c]const u8) ?*anyopaque;
extern fn fclose(stream: ?*anyopaque) c_int;
extern fn system(command: [*c]const u8) c_int;
extern fn exit(status: c_int) noreturn;
extern var verbose: c_int;
/// The `--` words the engine collected for this backend.
extern var backend: [*c]u8;

/// `cobra_main`: the three passes, then the summary and the patch files.
pub fn run() void {
    assert(limits.fragment_buckets > 0);
    assert(c_stdio.stderr() != null);
    init();
    hash.collect_matches();
    hash.extend_matches();
    report.report_matches();
    close();
    if (verbose != 0) summary();
}

/// The `--verbose` tail: how many references the busiest fragment collected.
fn summary() void {
    assert(state.max_refs >= 0);
    assert(c_stdio.stderr() != null);
    _ = fprintf(c_stdio.stderr(), //
        "max nr of dups seen: %d (including overlapping with other fragments)\n", //
        state.max_refs);
}

/// `dup_init`: the arguments, then the four tables.
fn init() void {
    assert(limits.fragment_buckets > 0);
    assert(backend != null);
    handle_args();
    hash.reserve_tables();
    hash.reserve_nodes();
    if (state.patches != 0 and state.detail != 0) {
        report.patch_a = fopen("tmp_A", "w");
        report.patch_b = fopen("tmp_B", "w");
        if (report.patch_a == null or report.patch_b == null) {
            _ = fprintf(c_stdio.stderr(), //
                "duplicates: cannot create tmp files for detailed output\n");
            exit(1);
        }
    }
}

/// `dup_close`: the patch counters, and the two generated shell scripts.
fn close() void {
    assert(state.patch_count >= 0);
    assert(state.dup_count >= 0);
    if (state.patches == 0) return;
    _ = fprintf(c_stdio.stderr(), "%d duplicates found, %d are patches\n", //
        state.dup_count, state.patch_count);
    if (state.detail == 0) return;
    _ = fclose(report.patch_a);
    _ = fclose(report.patch_b);
    if (state.patch_count > 0) {
        if (system("sh ./tmp_A > patch_A") >= 0 and system("sh ./tmp_B > patch_B") >= 0) {
            _ = fprintf(c_stdio.stderr(), "wrote files: patch_A and patch_B\n");
        } else {
            _ = fprintf(c_stdio.stderr(), "error writing patch_A and patch_B\n");
        }
    }
    if (system("rm -f tmp_A tmp_B") < 0) {
        _ = fprintf(c_stdio.stderr(), "error removing tmp files\n");
    }
}

/// `handle_args`: the `--` words, in the C's order and with its usage text.
fn handle_args() void {
    assert(backend != null);
    assert(limits.fragment_buckets > 0);
    var text: [*c]const u8 = backend;
    while (strlen(text) > 0) {
        text = one_word(text);
    }
    if (state.multiclones != 0 and state.patches != 0) {
        state.patches = 0;
        _ = fprintf(c_stdio.stderr(), "error: cannot combine --MultiClones=%d and --Patches\n", //
            state.multiclones);
        exit(1);
    }
}

/// One `--` word: apply it and return the rest of the string.
fn one_word(text: [*c]const u8) [*c]const u8 {
    assert(text != null);
    assert(text[0] != 0);
    if (strncmp(text, "Detail", 6) == 0) {
        state.detail = 1;
        return skip(text, 6);
    }
    if (strncmp(text, "MinLength=", 10) == 0) {
        state.min_length = atoi(text + 10);
        return skip(text, 10);
    }
    if (strncmp(text, "GapLimit=", 9) == 0) {
        state.gap_limit = atoi(text + 9);
        return skip(text, 9);
    }
    if (strncmp(text, "verbose", 7) == 0) {
        verbose += 1;
        return skip(text, 7);
    }
    if (strncmp(text, "Patches", 7) == 0) {
        state.patches += 1;
        return skip(text, 7);
    }
    if (strncmp(text, "MultiClones=", 12) == 0) {
        state.multiclones = atoi(text + 12);
        if (state.multiclones <= 1) {
            _ = fprintf(c_stdio.stderr(), "usage: --MultiClones=n with n>=2\n");
            exit(1);
        }
        return skip(text, 12);
    }
    if (strncmp(text, "ShowOnly=", 9) == 0) {
        state.showonly = atoi(text + 9);
        state.detail = 1;
        return skip(text, 9);
    }
    if (strncmp(text, "help", 4) != 0) {
        _ = fprintf(c_stdio.stderr(), "duplicates: unrecognized argument '%s'\n", text);
    }
    usage();
    exit(1);
}

/// The C's usage block, printed after an unknown word or `help`.
fn usage() void {
    assert(c_stdio.stderr() != null);
    assert(state.min_length > 0);
    _ = fprintf(c_stdio.stderr(), "usage: duplicates [--verbose] ");
    _ = fprintf(c_stdio.stderr(), "[--MinLength=%d] [--Detail] ", state.min_length);
    _ = fprintf(c_stdio.stderr(), "[--Patches] [--GapLimit=%d] ", state.gap_limit);
    _ = fprintf(c_stdio.stderr(), "[--ShowOnly=0] ");
    _ = fprintf(c_stdio.stderr(), "[--MultiClones=%d]\n", state.multiclones);
}

/// The C's `s += strlen(literal)` followed by skipping spaces: consume the
/// word's own prefix, then everything up to and past the spaces.
fn skip(text: [*c]const u8, prefix: usize) [*c]const u8 {
    assert(prefix > 0);
    assert(text != null);
    var at = text + prefix;
    while (at[0] != ' ' and at[0] != 0) at += 1;
    while (at[0] == ' ') at += 1;
    return at;
}
