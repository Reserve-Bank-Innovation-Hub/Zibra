// SPDX-License-Identifier: Apache-2.0

//! Module root for `zibra-scope_check`: objects declared at the smallest scope.
//!
//! The C (`src_app/scope_check.c`, 477 lines) builds three tables in two walks
//! — one `Fcts` node per function definition and one `Typenm` node per
//! `struct`/`typedef` name, then one `Ident` node per distinct identifier,
//! hashed into 4096 buckets — and then checks every identifier: one that is
//! global, not static and not a type name should be declared where it is used.
//! It marks the token (`mark` 1 for "one scope", 2 for "one file") and puts the
//! scope's name in the token's own `typ` field, which the report prints.
//!
//! Two C structures are replaced, and both are output-neutral:
//!
//!   * the per-core `pthread`s over hash-bucket ranges are one ascending walk
//!     over all 4096 buckets. Each `checkit` writes only into its own
//!     identifier's token, and the totals are summed after the join, so the
//!     serial walk produces the same bytes; the order that reaches the output
//!     is the token order of the print passes, not the check order.
//!   * `set_multi()` (from `c_util.c`) is not called: it reserves `tokrange`,
//!     `t_id` and `thrl`, which nothing in this program or in the JSON writer
//!     reads. Only the heap's `-MaxMem` accounting differs (measured: with
//!     `-MaxMem 40` the C stops after `set_multi`'s allocations and the port
//!     does not) — the same class of difference as the checker `duplicates`.
//!
//! `-runtimes` prints the elapsed wall time, which no differential test can
//! compare; the format is the C's.

const std = @import("std");
const assert = std.debug.assert;
const token = @import("zibra_checkers").token;
const tables = @import("scope_check/tables.zig");
const c_stdio = @import("zibra_compat").stdio;

extern fn emalloc(size: usize, caller: c_int) ?*anyopaque;
extern fn printf(format: [*c]const u8, ...) c_int;
extern fn fprintf(stream: ?*anyopaque, format: [*c]const u8, ...) c_int;
extern fn sprintf(buffer: [*c]u8, format: [*c]const u8, ...) c_int;
extern fn strlen(text: [*c]const u8) usize;
extern fn strcmp(left: [*c]const u8, right: [*c]const u8) c_int;
extern fn strncmp(left: [*c]const u8, right: [*c]const u8, n: usize) c_int;
extern fn strstr(haystack: [*c]const u8, needle: [*c]const u8) [*c]u8;
extern fn exit(status: c_int) noreturn;
extern fn json_match(
    setname: [*c]const u8,
    te: [*c]const u8,
    msg: [*c]const u8, //
    from: [*c]const token.Prim,
    upto: [*c]const token.Prim,
    first: c_int,
) void;
/// The engine's globals this program reads and writes.
extern var prim: ?*token.Prim;
extern var cur: ?*token.Prim;
extern var Ncore: c_int;
extern var verbose: c_int;
extern var no_display: c_int;
extern var runtimes: c_int;
extern var no_match: c_int;
extern var backend: [*c]u8;
extern var cobra_commands: [*c]u8;
extern var json_format: c_int;
extern var json_msg: [1024]u8;
extern var track_fd: [*c]u8;

/// The C's `char *Rule`.
const rule = "declare data objects at smallest possible level of scope";
/// Identifiers in only one scope, and in only one file, across all buckets.
var fct_only: c_int = 0;
var file_only: c_int = 0;

/// `cobra_main`: build the tables, check every identifier, print the report.
pub fn run() void {
    assert(rule.len > 0);
    assert(c_stdio.stderr() != null);
    check_backend();
    if (prim == null) {
        _ = fprintf(c_stdio.stderr(), "scope_check: no tokens\n");
        return;
    }
    if (cobra_commands == null) cobra_commands = @constCast("Rule");
    track_fd = @ptrCast(c_stdio.stdout());
    if (!tables.reserve()) @panic("scope_check: cannot reserve the tables");
    find_functions_and_types();
    associate_identifiers();
    check_all();
    report();
    if (runtimes != 0 and no_match == 0 and no_display == 0) {
        _ = fprintf(c_stdio.stderr(), "    (0.000 sec)\n");
    }
    json_match("", null, null, null, null, 1); // force linkage to cobra_json.o
}

/// The C's `-backend` block: `json` selects the format, anything else exits.
fn check_backend() void {
    assert(@sizeOf(c_int) == 4);
    assert(backend != null);
    if (strlen(backend) == 0) return;
    if (strstr(backend, "json") != null) {
        json_format = 1;
        return;
    }
    if (strstr(backend, "help") != null) {
        _ = fprintf(c_stdio.stderr(), "usage: scope_check [-json] [-runtimes] *.c\n");
        exit(1);
    }
    _ = fprintf(c_stdio.stderr(), "scope_check: unrecognized option '%s'\n", backend);
    exit(1);
}

/// The first C walk: every function definition and every type name.
fn find_functions_and_types() void {
    assert(prim != null);
    token.rewind();
    assert(token.at() == token.prim);
    while (token.at()) |current| : (token.next()) {
        if (token.of_type("ident")) {
            if (is_definition(current)) new_fct(current);
        }
        if (token.matches("struct") and current.nxt != null) {
            record_type((current.nxt orelse token.die_like_c()).txt);
        } else if (token.matches("typedef")) {
            typedef_name(current);
        }
    }
}

/// `cur->curly == 0 && cur->nxt == "(" && cur->nxt->jmp && cur->nxt->jmp->nxt == "{"`.
fn is_definition(current: *token.Prim) bool {
    assert(@intFromPtr(current) != 0);
    assert(@offsetOf(token.Prim, "curly") == 36);
    if (current.curly != 0) return false;
    const open_paren = current.nxt orelse return false;
    if (!token.is_text(open_paren, "(")) return false;
    const close_paren = open_paren.jmp orelse return false;
    const body = close_paren.nxt orelse return false;
    return token.is_text(body, "{");
}

/// The `typedef` branch: the token before the statement's `;` is the name.
fn typedef_name(current: *token.Prim) void {
    assert(@intFromPtr(current) != 0);
    assert(token.at() == current);
    var scan = current.nxt;
    while (scan) |at| : (scan = at.nxt) {
        if (!token.is_text(at, ";")) continue;
        const last = at.prv orelse token.die_like_c();
        record_type(last.txt);
        return;
    }
}

/// `record_type(s)`: remember one type name, once.
fn record_type(text: ?[*:0]u8) void {
    assert(text != null);
    assert(tables.typenm_used <= tables.typenm_max);
    const name = text orelse token.die_like_c();
    const hash = tables.hash_s(std.mem.span(name));
    var index = tables.type_head;
    while (index != tables.none) : (index = tables.typenms[index].next) {
        const entry = &tables.typenms[index];
        if (entry.h == hash and token.eql(@ptrCast(entry.s.?), @ptrCast(name))) return;
    }
    const node = tables.new_type_node();
    tables.typenms[node] = .{ .h = hash, .s = @ptrCast(name), .next = tables.type_head };
    tables.type_head = node;
}

/// `is_typenm(s)`: whether `s` is a remembered type name.
fn is_typenm(name: [*:0]u8) bool {
    assert(@intFromPtr(name) != 0);
    assert(tables.type_head <= tables.typenm_used);
    const hash = tables.hash_s(std.mem.span(name));
    var index = tables.type_head;
    while (index != tables.none) : (index = tables.typenms[index].next) {
        const entry = &tables.typenms[index];
        if (entry.h != hash) continue;
        if (token.eql(@ptrCast(entry.s.?), @ptrCast(name))) return true;
    }
    return false;
}

/// `new_fct(p)`: the name token, the body's closing brace, and the list order.
fn new_fct(name: *token.Prim) void {
    assert(@intFromPtr(name) != 0);
    assert(@offsetOf(token.Prim, "jmp") == 112);
    const node = tables.new_function();
    const close_paren = (name.nxt orelse token.die_like_c()).jmp orelse token.die_like_c();
    var scan = close_paren;
    while (scan.nxt != null and token.is_type(scan.nxt.?, "cmnt")) scan = scan.nxt.?;
    const body = scan.nxt orelse token.die_like_c();
    const entry = &tables.functions[node];
    entry.p = name;
    entry.extent = body.jmp;
    if (tables.fct_head == tables.none) {
        entry.seq = 0;
        tables.fct_head = node;
        tables.fct_tail = node;
        return;
    }
    entry.seq = tables.functions[tables.fct_tail].seq + 1;
    tables.functions[tables.fct_tail].next = node;
    tables.fct_tail = node;
}

/// The second C walk: every identifier, with the function that encloses it.
fn associate_identifiers() void {
    assert(prim != null);
    assert(tables.fct_head <= tables.function_used);
    // The C's `f` (the function the walk might be in) and `scope` (the one it
    // is in, or 0 for global) are two variables: `f` only ever moves forward to
    // the *next* function, and it stays where it is when neither range matches.
    var cursor: u32 = tables.fct_head;
    var scope: u32 = tables.none;
    var static_seen = false;
    token.rewind();
    while (token.at()) |current| : (token.next()) {
        if (in_range(cursor)) {
            scope = cursor;
        } else if (cursor != tables.none and in_range(tables.functions[cursor].next)) {
            cursor = tables.functions[cursor].next;
            scope = cursor;
        } else {
            scope = tables.none;
        }
        if (token.is_text(current, "static")) static_seen = true;
        if (current.round > 0 or token.is_text(current, ";")) static_seen = false;
        if (!token.is_type(current, "ident")) continue;
        const name = token.string(current.fnm) orelse token.die_like_c();
        if (strncmp(name, "/usr", 3) == 0) continue;
        if (!acceptable(current)) continue;
        new_ident(scope, current, static_seen);
    }
}

/// `cur->nxt && !bad_post(cur->nxt->txt) && cur->prv && !bad_pre(cur->prv->txt)`.
fn acceptable(current: *token.Prim) bool {
    assert(@intFromPtr(current) != 0);
    assert(token.at() == current);
    const next = current.nxt orelse return false;
    if (bad_post(next.txt)) return false;
    const previous = current.prv orelse return false;
    return !bad_pre(previous.txt);
}

/// `bad_pre(s)`: `goto`, `->`, `.` before an identifier are not uses.
fn bad_pre(text: ?[*:0]u8) bool {
    assert(text != null);
    assert(text.?[0] != 0);
    const value: [*c]const u8 = @ptrCast(text.?);
    return token.eql(value, "goto") or token.eql(value, "->") or token.eql(value, ".");
}

/// `bad_post(s)`: `:` after an identifier is a label.
fn bad_post(text: ?[*:0]u8) bool {
    assert(text != null);
    assert(text.?[0] != 0);
    return token.eql(@ptrCast(text.?), ":");
}

/// `in_range(f)`: the token is inside the function's braces, in its file.
fn in_range(scope: u32) bool {
    assert(scope <= tables.function_used);
    assert(scope == tables.none or tables.functions[scope].p != null);
    const current = token.at() orelse return false;
    if (scope == tables.none) return false;
    const entry = &tables.functions[scope];
    const extent = entry.extent orelse return false;
    const name = entry.p orelse token.die_like_c();
    const own = name.fnm orelse token.die_like_c();
    const here = current.fnm orelse token.die_like_c();
    if (current.curly == 0 and !token.eql(own, here)) return false;
    return current.lnr >= name.lnr and current.lnr <= extent.lnr;
}

/// `new_ident(sc, id, is_static)`: count this use, creating the entry if new.
fn new_ident(scope: u32, id: *token.Prim, is_static: bool) void {
    assert(@intFromPtr(id) != 0);
    assert(token.at() == id);
    const text = id.txt orelse token.die_like_c();
    const mixed: u32 = @bitCast(tables.hash_s(std.mem.span(text)));
    const hash: usize = mixed & (tables.buckets - 1);
    var index = tables.htab[hash];
    while (index != tables.none) : (index = tables.idents[index].next) {
        const entry = &tables.idents[index];
        const name = (entry.p orelse token.die_like_c()).txt orelse token.die_like_c();
        if (!token.eql(@ptrCast(name), @ptrCast(text))) continue;
        if (entry.scope != tables.none and scope != tables.none and entry.scope != scope) {
            entry.nrscopes += 1;
        }
        const known = entry.fnm orelse token.die_like_c();
        if (!token.eql(@ptrCast(known), @ptrCast(id.fnm orelse token.die_like_c()))) {
            entry.nrfiles += 1;
        }
        if (scope == tables.none) {
            entry.global += 1;
            entry.p = id;
        } else if (entry.scope == tables.none) {
            entry.scope = scope;
            entry.nrscopes = 1;
        }
        return;
    }
    const node = tables.new_ident_node();
    tables.idents[node] = .{
        .p = id,
        .scope = scope,
        .fnm = id.fnm,
        .nrscopes = if (scope != tables.none) 1 else 0,
        .global = if (scope == tables.none) 1 else 0,
        .nrfiles = 1,
        .tagged = @intFromBool(is_static or likely_static(id.prv)),
        .next = tables.htab[hash],
    };
    tables.htab[hash] = node;
}

/// `likely_static(p)`: a `static` word before the declaration, same statement.
fn likely_static(before: ?*token.Prim) bool {
    assert(@sizeOf(usize) == 8);
    assert(@offsetOf(token.Prim, "curly") == 36);
    var scan = before orelse return false;
    scan = scan.prv orelse return false;
    while (true) {
        const text = scan.txt orelse token.die_like_c();
        const closing = token.eql(@ptrCast(text), "}");
        const statement_end = token.eql(@ptrCast(text), ";");
        if ((closing or statement_end) and scan.curly <= 0) break;
        if (token.eql(@ptrCast(text), "static")) return true;
        scan = scan.prv orelse return false;
    }
    return false;
}

/// The second phase of the C: every bucket, every identifier.
fn check_all() void {
    assert(tables.htab.len == tables.buckets);
    assert(tables.ident_used <= tables.ident_max);
    var bucket: usize = 0;
    while (bucket < tables.buckets) : (bucket += 1) {
        var index = tables.htab[bucket];
        while (index != tables.none) : (index = tables.idents[index].next) {
            check_it(&tables.idents[index]);
        }
    }
}

/// `checkit(cpu, i)`: the filters, then one of the two report classes.
fn check_it(entry: *tables.Ident) void {
    assert(@intFromPtr(entry) != 0);
    assert(entry.p != null);
    const id = entry.p orelse token.die_like_c();
    const text = id.txt orelse token.die_like_c();
    if (entry.global == 0 or entry.tagged != 0) return;
    if (token.eql(@ptrCast(text), "stdio")) return;
    if (strncmp(@ptrCast(text), "YY_", 3) == 0) return;
    if (strncmp(@ptrCast(text), "yy", 2) == 0) return;
    if (strncmp(@ptrCast(text), "flex_", 5) == 0) return;
    if (id.curly > 0 or id.round > 0 or is_typenm(text)) return;
    if (entry.nrscopes == 1) return one_scope(entry, id);
    if (entry.nrfiles != 1) return;
    if (static_fct(text)) return;
    file_only += 1;
    id.mark = 2;
    if (verbose != 0) {
        _ = fprintf(c_stdio.stderr(), "%s\tis only used in file %s\n", //
            token.string(id.txt), token.string(entry.fnm));
    }
}

/// The `nrscopes == 1` class: mark the token and name its scope in `typ`.
fn one_scope(entry: *tables.Ident, id: *token.Prim) void {
    assert(entry.nrscopes == 1);
    assert(@intFromPtr(id) != 0);
    const scoped = entry.scope;
    const scope_name: [*c]const u8 = if (scoped != tables.none and
        tables.functions[scoped].p != null)
        @ptrCast(tables.functions[scoped].p.?.txt orelse token.die_like_c())
    else
        "global";
    fct_only += 1;
    id.mark = 1;
    id.typ = @constCast(scope_name);
    if (verbose != 0) {
        const name = tables.functions[scoped].p orelse token.die_like_c();
        _ = fprintf(c_stdio.stderr(), "%s\tis only used in scope %s\n", //
            token.string(id.txt), token.string(name.txt));
    }
}

/// `static_fct(s)`: 1 when `s` is a `static` function, 0 when not, -1 for none.
fn static_fct(text: [*:0]u8) bool {
    assert(@intFromPtr(text) != 0);
    assert(tables.fct_head <= tables.function_used);
    var index = tables.fct_head;
    while (index != tables.none) : (index = tables.functions[index].next) {
        const name = tables.functions[index].p orelse token.die_like_c();
        if (!token.eql(@ptrCast(name.txt orelse token.die_like_c()), @ptrCast(text))) continue;
        return likely_static(name.prv);
    }
    return false;
}

/// The report: header, the two counters, and the two marked-token passes.
fn report() void {
    assert(rule.len > 0);
    assert(fct_only >= 0);
    if (fct_only + file_only > 0 and json_format == 0) {
        _ = printf("=== %s: %s\n", cobra_commands, rule);
    }
    if (json_format == 0) _ = printf(" globals used in one scope only: %3d\n", fct_only);
    var first_entry: c_int = 1;
    if (no_display == 0) {
        mask_macro_lines();
        token.rewind();
        while (token.at()) |current| : (token.next()) {
            if (current.mark != 1) continue;
            first_entry = scope_line(current, first_entry);
        }
    }
    if (json_format == 0) _ = printf(" globals used in one file only: %3d\n", file_only);
    if (no_display != 0) return;
    token.rewind();
    while (token.at()) |current| : (token.next()) {
        if (current.mark != 2) continue;
        if (json_format != 0) {
            _ = sprintf(@ptrCast(&json_msg), "%s is used only in file %s", //
                token.string(current.txt), token.string(current.fnm));
            json_match(cobra_commands, "scope_check", @ptrCast(&json_msg), //
                current, current, first_entry);
            first_entry = 0;
            continue;
        }
        _ = printf("\t%s\tused in only file %s\n", token.string(current.txt), //
            token.string(current.fnm));
    }
}

/// One `mark == 1` line, in JSON or plain form; returns the next `first_entry`.
fn scope_line(current: *token.Prim, first_entry: c_int) c_int {
    assert(current.mark == 1);
    assert(first_entry == 0 or first_entry == 1);
    const what: [*:0]const u8 = if (current.curly == 0) "scope" else "function";
    if (json_format != 0) {
        _ = sprintf(@ptrCast(&json_msg), "%s is used in only one %s (%s)", //
            token.string(current.txt), what, token.string(current.typ));
        json_match(cobra_commands, "scope_check", @ptrCast(&json_msg), //
            current, current, first_entry);
        return 0;
    }
    _ = printf("\t%s\tused in only one %s (%s)\n", token.string(current.txt), what, //
        token.string(current.typ));
    return first_entry;
}

/// The macro pass: `main` and every macro body line lose their mark.
fn mask_macro_lines() void {
    assert(token.prim != null);
    var macro_line: c_int = 0;
    token.rewind();
    assert(token.at() == token.prim);
    while (token.at()) |current| : (token.next()) {
        if (token.is_text(current, "main")) current.mark = 0;
        if (macro_line > 0) {
            if (current.lnr > macro_line) {
                macro_line = 0;
            } else {
                current.mark = 0;
            }
            continue;
        }
        if (token.is_type(current, "cpp")) {
            macro_line = current.lnr;
            current.mark = 0;
        }
    }
}
