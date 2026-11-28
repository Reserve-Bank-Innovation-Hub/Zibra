// SPDX-License-Identifier: Apache-2.0

//! Differential runner for the inline-program parser link.
//!
//! Runs one corpus of `-c` programs through three binaries — the linked
//! candidate, the unlinked baseline and the pinned C reference — and compares
//! stdout, stderr and the termination status byte for byte. A case passes only
//! when the candidate matches *both* other binaries; the three-way comparison
//! separates a parser regression from a difference the baseline already had.
//!
//! The corpus file holds one program per line. Blank lines and lines starting
//! with `#` are skipped; `\n`, `\t`, `\\` and `\"` are decoded so a program can
//! span lines. Every run is bounded (16 MiB stdout, 1 MiB stderr, 20 s) and the
//! case count is capped, so the tool streams and fails loudly instead of
//! growing without limit.
//!
//! Usage:
//!   zig run tools/parse_link_diff.zig -- <candidate> <baseline> <reference> <corpus>

const std = @import("std");
const assert = std.debug.assert;

/// Corpus size cap: fail loudly rather than read an unbounded file.
const cases_max: usize = 4096;
const case_bytes_max: usize = 16 * 1024;
const corpus_bytes_max: usize = 4 * 1024 * 1024;
const stdout_max: usize = 16 * 1024 * 1024;
const stderr_max: usize = 1024 * 1024;
const timeout_seconds = 5;

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const allocator = init.arena.allocator();
    const args = try init.minimal.args.toSlice(allocator);
    if (args.len != 5) return error.UsageCandidateBaselineReferenceCorpus;
    assert(args.len == 5);
    const verbose = init.minimal.environ.getPosix("PARSE_LINK_VERBOSE") != null;
    const extra = init.minimal.environ.getPosix("PARSE_LINK_EXTRA") orelse "";
    const corpus = try std.Io.Dir.cwd().readFileAlloc(
        io,
        args[4],
        allocator,
        .limited(corpus_bytes_max),
    );
    assert(corpus.len <= corpus_bytes_max);

    var passed: usize = 0;
    var failed: usize = 0;
    var cases: usize = 0;
    var lines = std.mem.splitScalar(u8, corpus, '\n');
    while (lines.next()) |line| {
        if (line.len == 0 or line[0] == '#') continue;
        cases += 1;
        if (cases > cases_max) return error.CorpusCaseLimit;
        const program = try unescape(allocator, line);
        if (program.len > case_bytes_max) return error.CaseTooLarge;
        var results: [3]std.process.RunResult = undefined;
        const outcome = try compare(io, allocator, args[1..4], program, extra, &results);
        if (outcome == .same) {
            passed += 1;
            continue;
        }
        failed += 1;
        std.debug.print("FAIL [{s}] {s}\n", .{ @tagName(outcome), line });
        if (verbose) dump(&results);
    }
    std.debug.print("SUMMARY cases={d} passed={d} failed={d}\n", .{ cases, passed, failed });
    if (failed != 0) return error.CasesDiffer;
}

const Outcome = enum { same, candidate_differs, baseline_differs, all_differ };

/// Runs `-c program` through the three binaries and classifies the result.
fn compare(
    io: std.Io,
    allocator: std.mem.Allocator,
    binaries: []const []const u8,
    program: []const u8,
    extra: []const u8,
    results: *[3]std.process.RunResult,
) !Outcome {
    assert(binaries.len == 3);
    assert(program.len <= case_bytes_max);
    assert(extra.len == 0 or extra.len < 64);
    // `extra` adds flags before `-c` (for example `-d` for the token trace), so
    // one corpus exercises both the quiet and the traced parse. It is at most
    // one flag; an empty value is removed from the argv rather than passed on.
    var argv = [_][]const u8{
        "",                                   "-n",
        "-solo",                              "-d",
        "-c",                                 program,
        "reference/upstream/src/cobra_sym.c",
    };
    var argc: usize = argv.len;
    if (extra.len == 0) {
        argv[3] = "-c";
        argv[4] = program;
        argv[5] = "reference/upstream/src/cobra_sym.c";
        argv[6] = "";
        argc = 6;
    }
    assert(argc >= 6 and argc <= argv.len);
    for (binaries, 0..) |binary, index| {
        var copy = argv;
        copy[0] = binary;
        results[index] = std.process.run(allocator, io, .{
            .argv = copy[0..argc],
            .stdout_limit = .limited(stdout_max),
            .stderr_limit = .limited(stderr_max),
            .timeout = .{ .duration = .{
                .raw = .fromSeconds(timeout_seconds),
                .clock = .awake,
            } },
        }) catch |err| {
            std.debug.print("RUN [{s}] {s}: {s}\n", .{ binary, @errorName(err), program });
            return .candidate_differs;
        };
    }
    const candidate_same = same(&results[0], &results[2]);
    const baseline_same = same(&results[1], &results[2]);
    if (candidate_same and baseline_same) return .same;
    if (baseline_same) return .candidate_differs;
    if (candidate_same) return .baseline_differs;
    return .all_differ;
}

/// Prints the three observations for a differing case.
fn dump(results: *const [3]std.process.RunResult) void {
    assert(results.len == 3);
    for (results, 0..) |result, index| {
        std.debug.print("  [{d}] term={s} out={d} err={d} | {s} | {s}\n", .{
            index,
            @tagName(result.term),
            result.stdout.len,
            result.stderr.len,
            preview(result.stdout),
            preview(result.stderr),
        });
    }
}

/// First line of a captured stream, for the failure report.
fn preview(bytes: []const u8) []const u8 {
    assert(bytes.len <= stdout_max);
    const end = std.mem.indexOfScalar(u8, bytes, '\n') orelse bytes.len;
    return bytes[0..@min(end, 120)];
}

/// True when two runs agree on status, stdout and stderr.
fn same(left: *const std.process.RunResult, right: *const std.process.RunResult) bool {
    assert(left.stdout.len <= stdout_max);
    assert(right.stdout.len <= stdout_max);
    return std.meta.eql(left.term, right.term) and
        std.mem.eql(u8, left.stdout, right.stdout) and
        std.mem.eql(u8, left.stderr, right.stderr);
}

/// Decodes the four escapes the corpus uses; everything else is literal.
fn unescape(allocator: std.mem.Allocator, line: []const u8) ![]const u8 {
    assert(line.len <= case_bytes_max * 2);
    var out: std.ArrayList(u8) = .empty;
    errdefer out.deinit(allocator);
    var index: usize = 0;
    while (index < line.len) : (index += 1) {
        if (line[index] != '\\') {
            try out.append(allocator, line[index]);
            continue;
        }
        index += 1;
        if (index >= line.len) return error.DanglingEscape;
        try out.append(allocator, switch (line[index]) {
            'n' => '\n',
            't' => '\t',
            '\\' => '\\',
            '"' => '"',
            else => return error.UnknownEscape,
        });
    }
    if (out.items.len > case_bytes_max) return error.CaseTooLarge;
    return try out.toOwnedSlice(allocator);
}
