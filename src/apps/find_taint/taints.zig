// SPDX-License-Identifier: Apache-2.0

//! `find_taint.c`'s phase two and three: the buffers, their uses, and the
//! checks that two marks meet.
//!
//! `find_taintable` marks the fixed-size buffers declared on the stack (a
//! `type` token at block level, not a cast, followed by an identifier and then
//! `[`), and variables assigned from `alloca`. `find_taints` then walks every
//! marked token forward to the end of its function and marks the other
//! occurrences of the same name (`UseOfTaint`), the targets assigned from them
//! (`DerivedFromTaint`) and — with the C's own `gets` bookkeeping — prints the
//! "potentially dangerous assignments" block. `check_contamination` is the
//! last step: a configured copier whose first argument carries a target mark
//! and a later one a source mark is a warning.
//!
//! Two C details are load-bearing. The statement buffer `lbuf[2048]` is built
//! with the C's *initial* length in the bounds test on every append, so a long
//! call can overrun it; the port keeps the test and the appends on the same
//! 2048-byte buffer, so the first token that would overrun it is simply not
//! appended — the C's behaviour there was undefined, and `docs/apps.md` records
//! it as the one place the port bounds what the C left open. And `find_taintable`
//! treats a `struct`/`union` at block level as a reference unless a `{` follows
//! before the `;`, skipping to the matching `}` — the C's `goto findmore` is
//! the loop below.

const std = @import("std");
const assert = std.debug.assert;
const engine = @import("engine.zig");
const state = @import("state.zig");
const cfg = @import("cfg.zig");
const marks = @import("marks.zig");
const scope = @import("scope.zig");

const Prim = engine.Prim;
const token = engine.token;

/// `find_taintable()`: mark the stack buffers (`Target`) and `alloca` results
/// (`Alloca`). Returns the number of marks placed.
pub fn find_taintable() c_int {
    assert(state.target == 2 and state.alloca == 4);
    assert(@offsetOf(Prim, "bracket") == 40);
    var cnt: c_int = 0;
    token.rewind();
    while (token.at() != null) {
        const current = token.at().?;
        if (current.curly > 0 and (token.matches("struct") or token.matches("union"))) {
            skip_record();
            token.next();
            continue;
        }
        if (token.matches("static")) { // not a stack var
            if (!token.step()) break;
            token.next();
            continue;
        }
        if (token.matches("alloca")) {
            if (mark_alloca()) cnt += 1;
            token.next();
            continue;
        }
        if (token.of_type("type") and current.curly > 0 and current.round == 0) {
            cnt += mark_declarators(current);
        }
        token.next();
    }
    if (engine.verbose != 0 and cnt > 0) {
        _ = engine.fprintf(
            engine.stderr(),
            "found %d potentially taintable sources (marked with %d)\n",
            cnt,
            state.target,
        );
    }
    return cnt;
}

/// The `struct`/`union` branch: skip a definition's body, not a reference.
fn skip_record() void {
    assert(token.at() != null);
    assert(state.target == 2);
    while (!token.matches("{") and token.step()) {
        if (token.matches(";")) break; // not a def, dont skip
    }
    const at = token.at() orelse return;
    if (!token.matches(";")) {
        if (at.jmp) |close| token.cur = close;
    }
    assert(token.at() != null or token.matches(";"));
}

/// The `alloca` branch: the identifier the result is assigned to is marked.
fn mark_alloca() bool {
    assert(token.at() != null);
    assert(state.alloca == 4);
    const start = token.at().?;
    token.cur = start.prv orelse token.die_like_c();
    while (!token.matches("=") and !token.matches(";") and !token.of_type("ident")) {
        const at = token.at() orelse token.die_like_c();
        if (at.curly <= 0) break;
        token.prev();
    }
    if (!token.matches("=")) {
        token.cur = start;
        return false;
    }
    token.cur = token.at().?.prv orelse token.die_like_c();
    if (!token.of_type("ident")) {
        token.cur = start;
        return false;
    }
    const target = token.at().?;
    state.mark_or(target, state.alloca);
    if (engine.verbose > 1) {
        _ = engine.fprintf(
            engine.stderr(),
            "possibly taintable (alloca): %s:%d: %s\n",
            target.fnm,
            target.lnr,
            target.txt,
        );
    }
    token.cur = start; // restore
    return true;
}

/// The declaration branch: from a `type` token, mark every declarator that is
/// an array (`name [`) at the same block level. The C's `goto findmore` is the
/// `outer` loop.
fn mark_declarators(type_token: *Prim) c_int {
    assert(@intFromPtr(type_token) != 0);
    assert(token.at() == type_token);
    var cnt: c_int = 0;
    outer: while (true) {
        while (true) {
            if (token.of_type("ident") or token.matches(";")) break;
            const at = token.at() orelse token.die_like_c();
            if (at.curly != type_token.curly) break;
            if (token.matches("=")) { // skip initializers
                while (!token.matches(",") and !token.matches(";")) {
                    token.next();
                    if (token.at() == null) token.die_like_c();
                }
                if (token.matches(";")) break;
            }
            token.next();
            if (token.at() == null) token.die_like_c();
        }
        const at = token.at() orelse break :outer;
        if (!token.of_type("ident") or at.round != 0 or at.curly != type_token.curly) break;
        cnt += mark_array(at);
    }
    token.cur = type_token; // restore
    return cnt;
}

/// One declarator: an array is vulnerable, anything else is not.
fn mark_array(declarator: *Prim) c_int {
    assert(@intFromPtr(declarator) != 0);
    assert(declarator.round == 0);
    token.cur = declarator;
    token.next();
    if (!token.matches("[")) return 0;
    state.mark_or(declarator, state.target);
    if (engine.verbose > 1) {
        _ = engine.fprintf(
            engine.stderr(),
            "possibly taintable: %s:%d: %s\n",
            declarator.fnm,
            declarator.lnr,
            declarator.txt,
        );
    }
    return 1;
}

/// `find_taints()`: mark the uses of every marked name within its function.
pub fn find_taints() c_int {
    assert(state.use_of_taint == 8 and state.derived_from_taint == 16);
    assert(@offsetOf(Prim, "mark") == 32);
    var cnt: c_int = 0;
    token.rewind();
    while (token.at()) |current| : (token.next()) {
        if (current.mark == 0) continue; // a target, search to the end of the fct
        const q = current;
        const before = q.prv orelse token.die_like_c();
        if (state.is_text(before, ".") or state.is_text(before, "->")) continue;
        token.next();
        while ((token.at() orelse token.die_like_c()).curly > 0) {
            const step = scan_use(q);
            cnt += step.added;
            if (step.stop) break;
        }
        token.cur = q; // restore cur
    }
    if (engine.verbose != 0 and cnt > 0) {
        _ = engine.fprintf(
            engine.stderr(),
            "found %d propagated marks (%d)\n",
            cnt,
            state.use_of_taint,
        );
    }
    return cnt;
}

/// What one token of `find_taints`'s inner walk changed.
const Step = struct {
    /// The C's `break`: the walk ends here.
    stop: bool,
    /// New `DerivedFromTaint` marks this token placed.
    added: c_int,
};

/// One token of `find_taints`'s inner walk.
fn scan_use(q: *Prim) Step {
    assert(@intFromPtr(q) != 0);
    assert(q.mark != 0);
    const at = token.at() orelse token.die_like_c();
    const previous = at.prv orelse token.die_like_c();
    if (!state.is_text(at, state.text_of(q)) or state.is_text(previous, ".") or
        state.is_text(previous, "->"))
    {
        token.next();
        return .{ .stop = false, .added = 0 };
    }
    if (at.mark & state.use_of_taint != 0) return .{ .stop = true, .added = 0 };
    if (state.mset(at, 3) != 0) { // was it marked ExternalSource before?
        report_statement(at);
        return .{ .stop = true, .added = 0 };
    }
    state.mark_or(at, state.use_of_taint);
    if (engine.verbose != 0) engine.show_bindings("find_taints1", at, q, 0);
    if (at.bound == null) at.bound = q; // remember origin
    if (engine.verbose > 1) {
        _ = engine.fprintf(
            engine.stderr(),
            "%s:%d: marked place where %s is used (+%d -> %d [%d::%d])\n",
            at.fnm,
            at.lnr,
            q.txt,
            state.use_of_taint,
            at.mark,
            state.mset(at, 1),
            state.mset(at, 3),
        );
    }
    const added = mark_assignment_target(at, q);
    token.next();
    return .{ .stop = false, .added = added };
}

/// The "potentially dangerous assignments" record the C builds in `lbuf`.
fn report_statement(at: *Prim) void {
    assert(@intFromPtr(at) != 0);
    assert(engine.json_format == 0 or marks.record_max == 4096);
    var lbuf: [marks.statement_max]u8 = @splat(0);
    const buffer: [*c]u8 = @ptrCast(&lbuf);
    state.warnings += 1;
    _ = engine.snprintf(
        buffer,
        marks.statement_max,
        " %3d: %s:%d: '%s' in ",
        state.warnings,
        at.fnm,
        at.lnr,
        at.txt,
    );
    var r = at;
    while (r.round > 0 and r.round == at.round) r = r.prv orelse token.die_like_c();
    r = r.prv orelse token.die_like_c(); // token before ( ... ) if enclosed
    r = r.prv orelse token.die_like_c(); // undo first r->nxt
    const len = engine.strlen(buffer);
    var noprint = true; // by default, don't print these
    while (true) {
        r = r.nxt orelse token.die_like_c();
        if (len + engine.strlen(r.txt) + 1 < marks.statement_max) {
            _ = engine.strcat(buffer, r.txt);
        }
        if (state.is_text(r, "gets")) {
            state.ngets_bad += 1;
            if (engine.verbose != 0 or engine.no_display == 0 or engine.no_match == 0) {
                noprint = false; // print if not terse
            }
        }
        const end = (at.nxt orelse token.die_like_c()).seq;
        if (r.seq == end) break;
    }
    if (!noprint) {
        emit_statement(buffer, r, at);
    } else {
        state.warnings -= 1; // no warning issued, undo increment
    }
    state.mark_or(at, state.use_of_taint);
}

/// The record, plain or JSON, once `report_statement` decided to print it.
fn emit_statement(buffer: [*c]u8, last: *Prim, at: *Prim) void {
    assert(buffer != null);
    assert(@intFromPtr(last) != 0);
    if (engine.json_format == 0) {
        if (state.banner == 0) {
            _ = engine.printf("=== Potentially dangerous assignments:\n");
            state.banner = 1;
        }
        _ = engine.printf("%s", buffer);
        if (state.first_byte(last) == ',' or state.first_byte(last) == '[') {
            _ = engine.printf("...");
        }
        state.mset_or(at, 1, state.use_of_taint); // for add_details
        state.set_mbnd(at, 1, at.bound);
        marks.add_details(engine.stdout(), at, 1, at, 3);
        return;
    }
    var nbuf: [marks.record_max]u8 = @splat(0);
    const record: [*c]u8 = @ptrCast(&nbuf);
    _ = engine.snprintf(record, marks.record_max, "potentially dangerous: %s", buffer);
    if (state.first_byte(last) == ',' or state.first_byte(last) == '[') {
        _ = engine.strcat(record, "... ");
    }
    if (engine.json_plus != 0) append_details(record, at);
    engine.json_match("", "find_taint", record, at, null, state.first_e);
    state.first_e = 0;
}

/// The `--json+` extra lines, read back out of a temporary file as the C does.
fn append_details(record: [*c]u8, at: *Prim) void {
    assert(record != null);
    assert(@intFromPtr(at) != 0);
    const fd = engine.tmpfile();
    if (fd == null) return;
    marks.add_details(fd, at, 1, at, 3);
    const text = marks.multi_line_from_file(fd, 0);
    _ = engine.fclose(fd);
    if (engine.strlen(record) + engine.strlen(text) + 1 < marks.record_max) {
        _ = engine.strcat(record, text);
    } else {
        marks.error_overflow();
    }
}

/// The C's tail: a name assigned from the marked one becomes tainted. Returns
/// the number of new marks.
fn mark_assignment_target(at: *Prim, q: *Prim) c_int {
    assert(@intFromPtr(at) != 0);
    assert(@intFromPtr(q) != 0);
    var r = at.prv orelse token.die_like_c();
    const next = at.nxt orelse token.die_like_c();
    if (state.is_text(next, "[") or
        std.mem.indexOfScalar(u8, state.text_of(next), '=') != null)
    {
        return 0; // if =, q is overwritten
    }
    if (state.is_text(r, "&")) r = r.prv orelse token.die_like_c(); // address taken
    if (!state.is_text(r, "=")) return 0; // q used in assignment
    r = r.prv orelse token.die_like_c();
    if (state.is_text(r, "]")) {
        const open = r.jmp orelse token.die_like_c();
        r = open.prv orelse token.die_like_c();
    }
    if (!state.is_type(r, "ident") or r.mark & state.derived_from_taint != 0) return 0;
    state.mark_or(r, state.derived_from_taint); // newly tainted
    if (engine.verbose != 0) engine.show_bindings("find_taints2", r, q, 0);
    if (r.bound == null) r.bound = q; // remember origin
    if (engine.verbose > 1) {
        _ = engine.fprintf(
            engine.stderr(),
            "%s:%d '%s' tainted by asignment from taintable '%s'\n",
            r.fnm,
            r.lnr,
            r.txt,
            q.txt,
        );
    }
    return 1;
}

/// `check_contamination(a, b, cid)`: a copier whose arguments carry both a
/// target mark (`a`) and a source mark (`b`).
pub fn check_contamination(a: c_int, b: c_int, cid: c_int) void {
    assert(a >= 0 and a < 4 and b >= 0 and b < 4);
    assert(state.target == 2 and state.derived_from_external == 512);
    token.rewind();
    while (token.at()) |current| : (token.next()) {
        if (!token.of_type("ident")) continue;
        // `sscanf` is handled elsewhere.
        if (cfg.is_propagator(current.txt) == 0 or state.is_text(current, "sscanf")) continue;
        scan_arguments(current, a, b, cid);
    }
}

/// One copier call: the C's argument walk and the warning it may raise.
fn scan_arguments(call: *Prim, a: c_int, b: c_int, cid: c_int) void {
    assert(@intFromPtr(call) != 0);
    assert(a >= 0 and b >= 0);
    const open = scope.move_to(call, "(") orelse return;
    const start: *Prim = engine.ptr(open) orelse token.die_like_c();
    var p: ?*Prim = start;
    var cnt: c_int = 0;
    var commas: c_int = 0;
    var dots: c_int = 0;
    const level: c_int = if (start.nxt) |next| @as(c_int, next.round) else 0;
    while (true) {
        p = p.?.nxt orelse token.die_like_c();
        const at = p.?;
        if (state.is_text(at, ",")) {
            dots = 0;
            commas += 1;
        } else if (state.is_text(at, ".") or state.is_text(at, "->")) {
            dots += 1;
        } else if (dots == 0 and at.bracket == 0 and @as(c_int, at.round) == level) {
            if (state.mset(at, @intCast(a)) != 0 and commas == 0) cnt |= 1;
            if (state.mset(at, @intCast(b)) != 0 and commas != 0) {
                if (engine.strstr(call.txt, "printf") != null or commas == 1) cnt |= 2;
            }
        }
        if (cnt >= 3) break;
        if (p.?.nxt == null or @as(c_int, p.?.round) <= @as(c_int, call.round)) break;
    }
    // `q` is the start of the argument list.
    if (cnt == 3) marks.issue_warning(start, a, b, cid);
}
