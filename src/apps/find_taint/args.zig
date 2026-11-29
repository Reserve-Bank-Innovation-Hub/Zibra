// SPDX-License-Identifier: Apache-2.0

//! `find_taint.c`'s command line: `usage`, `sanity_check` and `handle_args`.
//!
//! A checker does not parse `argv`: the engine's option loop (`cobra_prep.c`)
//! collects every `--word` into `backend`, space-separated, and the checker
//! reads that string. `handle_args` therefore walks `backend` one word at a
//! time, and the walk is the C's, including its one-byte lookahead for `json+`
//! and its `s += n` advances, so a malformed backend string ends in `usage`
//! exactly where the C's did.
//!
//! `sanity_check` is `--sanity`: it walks the whole token list and reports
//! brackets without a partner and brackets whose partner is in another file.

const std = @import("std");
const assert = std.debug.assert;
const engine = @import("engine.zig");
const state = @import("state.zig");

const Prim = engine.Prim;
const token = engine.token;

/// The C's `-v` line lengths, spelled out: `usage` prints them verbatim.
const usage_lines = [_][*:0]const u8{
    "valid options are:",
    "\t--json          generate the basic results in json format (has less detail)",
    "\t--json+         like --json, but includes more detail",
    "\t--sanity        start with a check for missing links in the input token-stream",
    "\t--sequential    disable parallel processing in backend (overruling -N settings)",
    "\t--limitN        with N a number, limit distance from fct call to fct def to Nk tokens",
    "\t--cfg=file      with file the name of a new configs file (in configs dir, or full path)",
    "\t--help          print this message",
    "\t--exit          immediately exit after startup phase in front end is completed",
    "all diagnostic and error output is written to stderr (also when json format is used)",
};

/// `usage()`: the checker's own help, then exit 1.
fn usage() noreturn {
    assert(usage_lines.len == 10);
    assert(engine.backend != null);
    if (engine.strncmp(engine.backend, "help", 4) != 0) {
        _ = engine.fprintf(
            engine.stderr(),
            "find_taint: unrecognized argument '%s'\n",
            engine.backend,
        );
    }
    for (usage_lines) |line| {
        _ = engine.fprintf(engine.stderr(), "%s\n", line);
    }
    engine.exit(1);
}

/// `sanity_check()`: the `--sanity` tally of unpaired and cross-file brackets.
fn sanity_check() void {
    assert(state.link_names.len == 6);
    assert(state.link_names[5][0] == '}');
    var unlinked = [_]c_int{ 0, 0, 0, 0, 0, 0 };
    var crossed = [_]c_int{ 0, 0, 0, 0, 0, 0 };
    var cnt: c_int = 0;
    token.rewind();
    while (token.at()) |current| : (token.next()) {
        cnt += 1;
        for (0..6) |i| {
            if (!state.is_text(current, std.mem.span(state.link_names[i]))) continue;
            const partner = current.jmp;
            if (partner == null) {
                unlinked[i] += 1;
                if (i == 5) {
                    _ = engine.fprintf(
                        engine.stderr(),
                        "missing link on '%s': %s:%d\n",
                        state.link_names[i],
                        current.fnm,
                        current.lnr,
                    );
                }
                continue;
            }
            if (engine.strcmp(current.fnm, partner.?.fnm) == 0) continue;
            crossed[i] += 1;
            _ = engine.fprintf(
                engine.stderr(),
                "cross-file link on '%s': %s:%d -> %s:%d (seq: %d -> %d\n",
                state.link_names[i],
                current.fnm,
                current.lnr,
                partner.?.fnm,
                partner.?.lnr,
                current.seq,
                partner.?.seq,
            );
        }
    }
    assert(token.at() == null);
    _ = engine.fprintf(engine.stderr(), "%d tokens\n", cnt);
    _ = engine.fprintf(engine.stderr(), "tokens without link:\n");
    for (0..6) |i| {
        _ = engine.fprintf(engine.stderr(), "\t'%s'=%d", state.link_names[i], unlinked[i]);
    }
    _ = engine.fprintf(engine.stderr(), "\ncross-file links:\n");
    for (0..6) |i| {
        _ = engine.fprintf(engine.stderr(), "\t'%s'=%d", state.link_names[i], crossed[i]);
    }
    _ = engine.fprintf(engine.stderr(), "\n");
}

/// `handle_args()`: walk `backend`, one `--word` at a time.
pub fn handle_args() void {
    assert(engine.backend != null);
    assert(@sizeOf([*c]u8) == 8);
    engine.track_fd = engine.stdout(); // cobra_links.c
    var s: [*c]u8 = engine.backend;
    while (engine.strlen(s) > 0) {
        if (engine.strncmp(s, "limit", 5) == 0) {
            s = read_limit(s);
        } else if (engine.strncmp(s, "sequential ", 11) == 0) {
            engine.Ncore = 1; // overrides -N from the front end
            _ = engine.fprintf(engine.stderr(), "disabled parallel processing in backend\n");
            s += 11;
        } else if (engine.strncmp(s, "sanity ", 7) == 0) {
            sanity_check();
            s += 7;
        } else if (engine.strncmp(s, "json", 4) == 0) {
            engine.json_format = 1;
            if (s[4] == '+') {
                engine.json_plus = 1;
                s += 1;
            }
            s += 5;
        } else if (engine.strncmp(s, "cfg=", 4) == 0) {
            s = read_cfg(s);
        } else if (engine.strncmp(s, "exit ", 5) == 0) {
            engine.exit(0);
        } else {
            usage();
        }
    }
}

/// `--limitN`: the distance limit, in thousands of tokens; returns the rest.
fn read_limit(s_in: [*c]u8) [*c]u8 {
    assert(s_in != null);
    assert(engine.strncmp(s_in, "limit", 5) == 0);
    var s = s_in;
    const digit = s[5];
    if (engine.isdigit(@as(c_int, @as(i8, @bitCast(digit)))) == 0) usage();
    state.setlimit = engine.atoi(s + 5);
    _ = engine.fprintf(
        engine.stderr(),
        "limiting distance from fct call to fct def to %d,000 tokens\n",
        state.setlimit,
    );
    while (s[0] != ' ' and s[0] != 0) s += 1;
    return s;
}

/// `--cfg=file`: the user's configuration file, which must exist; returns the
/// rest of the backend string.
fn read_cfg(s_in: [*c]u8) [*c]u8 {
    assert(s_in != null);
    assert(engine.strncmp(s_in, "cfg=", 4) == 0);
    var s = s_in;
    const space = engine.strchr(s, ' ');
    const cut = space orelse usage();
    cut[0] = 0;
    state.Cfg = s + 4;
    const fd = engine.fopen(state.Cfg, "r");
    if (fd == null) {
        _ = engine.fprintf(engine.stderr(), "find_taint: no such file '%s'\n", state.Cfg);
        engine.exit(1);
    }
    _ = engine.fclose(fd);
    s = cut;
    s += 1;
    return s;
}
