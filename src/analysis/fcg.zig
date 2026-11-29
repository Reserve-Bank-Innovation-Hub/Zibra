// SPDX-License-Identifier: Apache-2.0
//! The function call graph, hand-written replacement for `cobra_fcg.c`.
//!
//! `fct_defs` walks every worker's token range, records each function
//! definition and the calls it makes, and merges the per-worker tables into
//! one. The exported commands (`fcg`, `findfunction`, `context`) print the
//! graph or one function's callers and callees. The C's intrusive lists and
//! hash table are kept as `FList`/`FHtab` because the engine's other units
//! read `flist` and the printed text is part of the CLI contract.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("zibra_pattern").abi;
const c_stdio = @import("zibra_compat").stdio;

const Prim = abi.prim;
const FList = abi.f_list;
const FHtab = abi.f_htab;
const NAHASH: usize = 512;

extern var Ncore: c_int;
extern var Nfiles: c_int;
extern var no_match: c_int;
extern var no_display: c_int;
extern var cplusplus: c_int;
extern var ada: c_int;
extern var no_caller_info: c_int;
extern var parse_macros: c_int;
extern var cobra_target: [*c]u8;
extern var CobraDot: [64]u8;
extern var ShowDot: [128]u8;
extern var cur: ?*Prim;
extern var tokrange: [*c][*c]abi.tok_range;

extern fn hasher(s: [*c]const u8) c_uint;
extern fn emalloc(size: usize, caller: c_int) ?*anyopaque;
extern fn hmalloc(size: usize, ix: c_int, caller: c_int) [*c]usize;
extern fn run_bup_threads(f: ?*const fn (?*anyopaque) callconv(.c) ?*anyopaque) void;
extern fn show_line(
    stream: ?*anyopaque,
    file: [*c]const u8,
    a: c_int,
    b: c_int,
    c: c_int,
    d: c_int,
) void;
extern fn printf(format: [*c]const u8, ...) c_int;
extern fn fprintf(stream: ?*anyopaque, format: [*c]const u8, ...) c_int;
extern fn fopen(path: [*c]const u8, mode: [*c]const u8) ?*anyopaque;
extern fn fclose(stream: ?*anyopaque) c_int;
extern fn system(command: [*c]const u8) c_int;
extern fn perror(prefix: [*c]const u8) void;
extern fn unlink(path: [*c]const u8) c_int;
extern fn sleep(seconds: c_uint) c_uint;
extern fn strcmp(a: [*c]const u8, b: [*c]const u8) c_int;
extern fn strstr(haystack: [*c]const u8, needle: [*c]const u8) [*c]u8;
extern fn strlen(s: [*c]const u8) usize;
extern fn strcpy(dest: [*c]u8, src: [*c]const u8) [*c]u8;
extern fn memset(dest: ?*anyopaque, value: c_int, count: usize) ?*anyopaque;

pub export var flist: ?[*]?*FHtab = null;
var path: c_int = 1;
var last_fct: ?*FList = null;
var maxn: c_int = 0;

fn cstr(value: ?[*:0]u8) [*c]const u8 {
    return if (value) |bytes| @ptrCast(bytes) else null;
}

fn text(token: ?*const Prim) [*c]const u8 {
    return if (token) |p| cstr(p.txt) else null;
}

fn typ(token: ?*const Prim) [*c]const u8 {
    return if (token) |p| cstr(p.typ) else null;
}

fn fnm(token: ?*const Prim) [*c]const u8 {
    return if (token) |p| cstr(p.fnm) else null;
}

fn eq(left: [*c]const u8, right: [*c]const u8) bool {
    assert(left != null);
    assert(right != null);
    return strcmp(left, right) == 0;
}

fn eq_text(token: ?*const Prim, literal: []const u8) bool {
    assert(literal.len > 0);
    const value = text(token);
    return value != null and strcmp(value, literal.ptr) == 0;
}

fn eq_typ(token: ?*const Prim, literal: []const u8) bool {
    assert(literal.len > 0);
    const value = typ(token);
    return value != null and strcmp(value, literal.ptr) == 0;
}

fn hash(s: [*c]const u8) usize {
    assert(s != null);
    return hasher(s) & (NAHASH - 1);
}

fn alloc_list(ix: c_int, caller: c_int) *FList {
    assert(ix >= 0);
    const raw = hmalloc(@sizeOf(FList), ix, caller);
    return @ptrCast(@alignCast(raw));
}

fn add_def(c: ?*const Prim, r: ?*const Prim, ix: c_int) void {
    assert(ix >= 0 and ix < Ncore);
    var y: ?[*:0]u8 = null;
    if (cplusplus != 0) {
        if (r != null and r.?.prv != null and eq_text(r.?.prv, "::")) {
            const x = r.?.prv.?.prv;
            if (x != null and eq_typ(x, "ident")) y = x.?.txt;
        }
    }
    const s = cstr(r.?.txt);
    const m = hash(s);
    var prev_n: ?*FList = null;
    var q: ?*FList = null;
    if (flist) |table| {
        q = table[@intCast(ix)].?.fht.?[m];
        while (q) |node| {
            const cmp = strcmp(cstr(node.nm), s);
            if (cmp > 0) break;
            if (cmp == 0 and eq(cstr(node.p.?.fnm), cstr(r.?.fnm)) and
                (cplusplus == 0 or y == null or node.ns == null or eq(cstr(node.ns), cstr(y))))
            {
                return;
            }
            prev_n = node;
            q = node.nxt;
        }
    }
    const node = alloc_list(ix, 115);
    node.nm = @ptrCast(@alignCast(hmalloc(strlen(s) + 1, ix, 115)));
    _ = strcpy(@constCast(cstr(node.nm)), s);
    node.p = @constCast(r.?);
    node.q = c;
    if (cplusplus != 0 and y != null) {
        node.ns = @ptrCast(@alignCast(hmalloc(strlen(cstr(y)) + 1, ix, 116)));
        _ = strcpy(@constCast(cstr(node.ns)), cstr(y));
    }
    if (prev_n) |previous| {
        node.nxt = previous.nxt;
        previous.nxt = node;
    } else {
        node.nxt = flist.?[@intCast(ix)].?.fht.?[m];
        flist.?[@intCast(ix)].?.fht.?[m] = node;
    }
    last_fct = node;
}

fn add_caller(r: ?*Prim, x: ?*Prim, ix: c_int) void {
    assert(ix >= 0 and ix < Ncore);
    const last = last_fct orelse return;
    const fct = cstr(x.?.txt);
    var ns: ?[*:0]u8 = null;
    if (cplusplus != 0 and x.?.prv != null and x.?.prv.?.prv != null and
        eq_text(x.?.prv, "::") and eq_typ(x.?.prv.?.prv, "ident"))
    {
        ns = x.?.prv.?.prv.?.txt;
    } else {
        ns = last.nm;
    }
    var c = last.calls;
    while (c) |node| {
        if (eq(cstr(node.nm), fct) and
            (cplusplus == 0 or ns == null or last.ns == null or eq(cstr(ns), cstr(last.ns))))
        {
            return;
        }
        c = node.nxt;
    }
    const node = alloc_list(ix, 117);
    node.p = r;
    node.nm = x.?.txt;
    node.ns = ns;
    node.nxt = last.calls;
    last.calls = node;
}

fn skip_cpp(r: ?*Prim) ?*Prim {
    var p = r;
    while (p != null and p.?.nxt != null and p != p.?.nxt and
        !eq_text(p, "EOL") and !eq_text(p, "EOF"))
    {
        p = p.?.nxt;
    }
    return p;
}

fn preansi_flags(r: ?*Prim, q: ?*Prim) bool {
    var preansi: c_int = 0;
    var t = r.?.nxt;
    while (t != q) : (t = t.?.nxt) {
        if (t == null) break;
        if (t.?.typ != null) {
            if (eq_typ(t, "type")) {
                preansi |= 1 | 2;
                break;
            }
            if (eq_typ(t, "ident")) preansi |= 1;
        }
    }
    if ((preansi & 2) == 0 and (preansi & 1) != 0) return true;
    return false;
}

fn cpp_throw(q_in: ?*Prim, ptr: ?*Prim) ?*Prim {
    var q = q_in;
    while (q != null and q.?.nxt != null and q.?.nxt.?.typ != null and
        eq_typ(q.?.nxt, "qualifier"))
    {
        q = q.?.nxt;
    }
    if (q != null and q.?.nxt != null and eq_text(q.?.nxt, "throw")) {
        var mx_cnt: c_int = 50;
        q = q.?.nxt;
        if (q.?.jmp != null) {
            q = q.?.jmp;
        } else {
            while (q.?.nxt != null and q.?.curly == ptr.?.curly and
                !eq_text(q.?.nxt, "{") and !eq_text(q.?.nxt, ";") and mx_cnt > 0)
            {
                mx_cnt -= 1;
                q = q.?.nxt;
            }
        }
    }
    return q;
}

fn cpp_specifier(z_in: ?*Prim) ?*Prim {
    var z = z_in;
    while (z != null and z != z.?.nxt and z.?.typ != null and eq_typ(z, "specifier")) {
        z = z.?.nxt;
        if (eq_text(z, "(") and z.?.jmp != null) z = z.?.jmp.?.nxt;
    }
    return z;
}

/// The C's pre-ANSI skip loop. `null` means no `(` was seen; `true` means the
/// outer walk may continue, `false` means the worker must end.
fn preansi_skip(z_in: ?*Prim, r: ?*Prim, upto: ?*Prim) ?bool {
    var z = z_in;
    while (z != null and z != z.?.nxt and !eq_text(z, "{")) {
        if (eq_text(z, "(")) {
            const next = r.?.nxt;
            if (next != null and next.?.seq <= upto.?.seq) return true;
            return false;
        }
        z = z.?.nxt;
    }
    return null;
}

/// The C's `fct_defs_range`: one worker's slice of the token chain.
pub export fn fct_defs_range(arg: ?*anyopaque) callconv(.c) ?*anyopaque {
    assert(arg != null);
    const i: *c_int = @ptrCast(@alignCast(arg.?));
    assert(i.* >= 0);
    const from = tokrange[@intCast(i.*)].*.from;
    const upto = tokrange[@intCast(i.*)].*.upto;
    var ofnm: [*c]const u8 = "";
    var cnt: c_int = 0;
    var r = from;
    while (r != null and r.?.seq <= upto.?.seq) : (r = r.?.nxt) {
        more: while (true) {
            if (Ncore == 1 and no_match == 0 and no_display == 0 and Nfiles > 10000 and
                r.?.fnm != null and !eq(fnm(r), ofnm))
            {
                ofnm = fnm(r);
                cnt += 1;
                if (@divTrunc(Nfiles, 10) != 0 and @mod(cnt, @divTrunc(Nfiles, 10)) == 0) {
                    const pct: f32 = 100.0 * @as(f32, @floatFromInt(cnt)) /
                        @as(f32, @floatFromInt(Nfiles));
                    _ = printf("%d of %d files (%.2f%%)\n", cnt, Nfiles, @as(f64, pct));
                }
            }
            if (r.?.typ != null) {
                if (eq_typ(r, "cpp") and parse_macros == 0) {
                    r = skip_cpp(r);
                    break :more;
                }
                if (!eq_typ(r, "ident")) break :more;
            }
            if (cplusplus != 0) {
                if (r.?.round > 0) break :more;
                if (r.?.prv) |t0| {
                    var t = t0;
                    if (t.txt != null) {
                        if (eq_text(t, ",") or eq_text(t, ".")) break :more;
                        while (t.seq > 0 and eq_text(t, "*")) t = t.prv.?;
                    }
                    if (t.typ != null and !eq_typ(t, "type") and
                        t.prv != null and eq_text(t.prv, ">"))
                    {
                        break :more;
                    }
                }
                if (eq_text(r, "throw")) break :more;
            }
            const ptr = r;
            r = r.?.nxt;
            if (r == null or !eq_text(r, "(") or r.?.jmp == null) {
                r = ptr;
                break :more;
            }
            var q = r.?.jmp;
            const preansi = preansi_flags(r, q);
            if (cplusplus != 0) q = cpp_throw(q, ptr);
            if (q == null or q.?.nxt == null or q.?.curly != ptr.?.curly) break :more;
            var z = q.?.nxt;
            if (cplusplus != 0) z = cpp_specifier(z);
            if (preansi and z != null and z.?.typ != null and z.?.txt != null and
                (eq_typ(z, "type") or eq_text(z, "struct") or eq_text(z, "register")))
            {
                if (preansi_skip(z, r, upto)) |again| {
                    r = r.?.nxt;
                    if (again and r != null and r.?.seq <= upto.?.seq) continue :more;
                    return null;
                }
            }
            if (z != null and eq_text(z, "{") and (cplusplus != 0 or z.?.curly == 0)) {
                add_def(z, ptr, i.*);
            } else if (r.?.curly > 0 and no_caller_info == 0) {
                add_caller(r, ptr, i.*);
            }
            break :more;
        }
    }
    return null;
}

fn find_match(z: ?*FList) ?*FList {
    const node = z orelse return null;
    if (node.matched == null) node.matched = find_match_str(@constCast(cstr(node.nm)));
    return node.matched;
}

fn print_marked(val: c_int) void {
    var fd: ?*anyopaque = null;
    if (cobra_target == null) fd = fopen(@as([*c]const u8, @ptrCast(&CobraDot)), "a");
    if (cobra_target == null and fd == null) {
        _ = fprintf(c_stdio.stderr(), "error: cannot create output file '%s'\n",
            @as([*c]const u8, @ptrCast(&CobraDot)));
        return;
    }
    if (fd != null) _ = fprintf(fd, "digraph fcg {\n");
    var nodes: c_int = 0;
    var edges: c_int = 0;
    var ix: c_int = 0;
    while (ix < Ncore) : (ix += 1) {
        var n: usize = 0;
        while (n < NAHASH) : (n += 1) {
            var f = flist.?[@intCast(ix)].?.fht.?[n];
            while (f) |node| : (f = node.nxt) {
                if (node.marked == val and node.calls != null) {
                    nodes += 1;
                    node.p.?.mark = 1;
                    var g = node.calls;
                    while (g) |call| : (g = call.nxt) {
                        const h = find_match(call) orelse continue;
                        if (h.marked == val and fd != null) {
                            const ns_text: [*c]const u8 =
                                if (node.ns) |ns| cstr(ns) else @as([*c]const u8, "");
                            _ = fprintf(fd, "  %s_ -> %s_;\t// :: %s\n",
                                cstr(node.nm), cstr(h.nm), ns_text);
                            edges += 1;
                        }
                    }
                }
            }
        }
    }
    if (fd != null) {
        _ = fprintf(fd, "}\n");
        _ = fclose(fd);
    }
    if (nodes > 0 and edges > 0) {
        if (nodes <= 32) {
            if (system(@ptrCast(&ShowDot)) < 0) perror(@ptrCast(&ShowDot));
            _ = sleep(1);
            _ = unlink(@as([*c]const u8, @ptrCast(&CobraDot)));
        } else {
            _ = printf("wrote: %s (%d nodes, %d edges)\n",
                @as([*c]const u8, @ptrCast(&CobraDot)), nodes, edges);
            _ = printf("view with: !%s\n", @as([*c]const u8, @ptrCast(&ShowDot)));
        }
    }
}

fn call_graph() void {
    var ix: c_int = 0;
    while (ix < Ncore) : (ix += 1) {
        var n: usize = 0;
        while (n < NAHASH) : (n += 1) {
            var f = flist.?[@intCast(ix)].?.fht.?[n];
            while (f) |node| : (f = node.nxt) {
                node.marked = 1;
                var g = node.calls;
                while (g) |call| : (g = call.nxt) call.marked = 1;
            }
        }
    }
    print_marked(1);
}

fn from_src(f: ?*FList) void {
    const node = f orelse return;
    if (node.visited != 0) return;
    node.visited = 1;
    node.marked |= 1;
    var g = node.calls;
    while (g) |call| : (g = call.nxt) {
        if (find_match(call)) |match| from_src(match);
    }
}

fn find_dest(p: ?*FList, to: ?*FList) bool {
    const node = p orelse return false;
    if (node.visited == 2) return false;
    node.visited = 2;
    if (eq(cstr(node.nm), cstr(to.?.nm))) {
        _ = fprintf(c_stdio.stderr(), " %s", cstr(to.?.nm));
        return true;
    }
    var f = node.calls;
    while (f) |call| : (f = call.nxt) {
        if (find_match(call)) |h| {
            if ((h.marked & 1) != 0 and find_dest(h, to)) {
                _ = fprintf(c_stdio.stderr(), " <- %s", cstr(node.nm));
                return true;
            }
        }
    }
    return false;
}

fn find_path(fr: ?*FList, to: ?*FList) void {
    _ = fprintf(c_stdio.stderr(), "Sample Path:\n");
    var f = fr.?.calls;
    while (f) |call| : (f = call.nxt) {
        const h = find_match(call) orelse continue;
        if ((h.marked & 1) != 0 and find_dest(h, to)) {
            _ = fprintf(c_stdio.stderr(), " <- %s\n", cstr(fr.?.nm));
            return;
        }
    }
    _ = fprintf(c_stdio.stderr(), "not found\n");
}

fn to_dest(t: ?*FList) void {
    var ix: c_int = 0;
    while (ix < Ncore) : (ix += 1) {
        var n: usize = 0;
        while (n < NAHASH) : (n += 1) {
            var f = flist.?[@intCast(ix)].?.fht.?[n];
            while (f) |node| : (f = node.nxt) {
                var g = node.calls;
                while (g) |call| : (g = call.nxt) {
                    const h = find_match(call) orelse continue;
                    if (eq(cstr(h.nm), cstr(t.?.nm)) and
                        (t.?.ns == null or node.ns == null or eq(cstr(t.?.ns), cstr(node.ns))) and
                        ((node.marked & 2) == 0 or (h.marked & 2) == 0))
                    {
                        node.marked |= 2;
                        h.marked |= 2;
                        to_dest(node);
                        break;
                    }
                }
            }
        }
    }
}

fn from_src_to_dest(s: ?*FList, t: ?*FList) void {
    from_src(s);
    to_dest(t);
    if (path != 0) {
        path = 2;
        find_path(s, t);
        path = 1;
    }
}

fn clear_flist() void {
    var ix: c_int = 0;
    while (ix < Ncore) : (ix += 1) {
        var n: usize = 0;
        while (n < NAHASH) : (n += 1) {
            var f = flist.?[@intCast(ix)].?.fht.?[n];
            while (f) |node| : (f = node.nxt) {
                node.visited = 0;
                node.marked = 0;
                var g = node.calls;
                while (g) |call| : (g = call.nxt) {
                    call.visited = 0;
                    call.marked = 0;
                }
            }
        }
    }
}

fn merge_lists() void {
    if (flist == null) return;
    var ix: c_int = 1;
    while (ix < Ncore) : (ix += 1) {
        var n: usize = 0;
        while (n < NAHASH) : (n += 1) {
            var f = flist.?[@intCast(ix)].?.fht.?[n];
            while (f) |node| {
                const next = node.nxt;
                node.nxt = flist.?[0].?.fht.?[n];
                flist.?[0].?.fht.?[n] = node;
                f = next;
            }
        }
    }
}

/// The C's `fct_defs`: build the table once, or grow it for more workers.
pub export fn fct_defs() void {
    const o_cur = cur;
    if (flist == null or Ncore > maxn) {
        const raw = emalloc(@sizeOf(?*FHtab) * @as(usize, @intCast(Ncore)), 108) orelse
            @panic("fcg: emalloc returned null");
        flist = @ptrCast(@alignCast(raw));
        var i: c_int = 0;
        while (i < Ncore) : (i += 1) {
            const table = emalloc(@sizeOf(FHtab), 108) orelse @panic("fcg: emalloc returned null");
            const cells = emalloc(@sizeOf(?*FList) * NAHASH, 108) orelse
                @panic("fcg: emalloc returned null");
            const tab: *FHtab = @ptrCast(@alignCast(table));
            tab.fht = @ptrCast(@alignCast(cells));
            _ = memset(cells, 0, @sizeOf(?*FList) * NAHASH);
            flist.?[@intCast(i)] = tab;
        }
        if (Ncore > maxn) maxn = Ncore;
        run_bup_threads(fct_defs_range);
        cur = o_cur;
        merge_lists();
    }
}

/// The C's `fct_which`: the function name containing a token, or "global".
pub export fn fct_which(p: ?*const Prim) [*c]u8 {
    assert(p != null);
    if (flist == null) fct_defs();
    var ix: c_int = 0;
    while (ix < Ncore) : (ix += 1) {
        var n: usize = 0;
        while (n < NAHASH) : (n += 1) {
            var f = flist.?[@intCast(ix)].?.fht.?[n];
            while (f) |node| : (f = node.nxt) {
                if (node.p != null and node.q != null and node.q.?.jmp != null and
                    p.?.lnr >= node.p.?.lnr and p.?.lnr <= node.q.?.jmp.?.lnr and
                    eq(cstr(node.p.?.fnm), cstr(p.?.fnm)))
                {
                    return @constCast(cstr(node.nm));
                }
            }
        }
    }
    return @constCast("global");
}

/// The C's `find_match_str`: look up one name, optionally `ns::name`.
pub export fn find_match_str(s_in: [*c]u8) ?*FList {
    assert(s_in != null);
    var s = s_in;
    var ns: [*c]u8 = null;
    var os: [*c]u8 = null;
    var g: ?*FList = null;
    var cnt: c_int = 0;
    os = strstr(s, "::");
    if (os != null) {
        os[0] = 0;
        ns = s;
        s = os + 2;
    }
    const n = hash(s);
    var ix: c_int = 0;
    while (ix < Ncore) : (ix += 1) {
        var f = flist.?[@intCast(ix)].?.fht.?[n];
        while (f) |node| : (f = node.nxt) {
            if (eq(cstr(node.nm), s)) {
                if (cplusplus == 0 or ns == null or node.ns == null or
                    eq(cstr(ns), cstr(node.ns)))
                {
                    g = node;
                    cnt += 1;
                }
            }
        }
    }
    if (cnt > 1) {
        if (path != 2) {
            const ns_text: [*c]const u8 = if (ns) |x| cstr(x) else "";
            const sep: [*c]const u8 = if (ns != null) "::" else "";
            _ = fprintf(c_stdio.stderr(), "there are %d matches for '%s%s%s':\n", cnt, ns_text,
                sep, s);
            cnt = 1;
            var jx: c_int = 0;
            while (jx < Ncore) : (jx += 1) {
                var f = flist.?[@intCast(jx)].?.fht.?[n];
                while (f) |node| : (f = node.nxt) {
                    if (!eq(cstr(node.nm), s)) continue;
                    if (cplusplus == 0 or ns == null or node.ns == null or
                        eq(cstr(ns), cstr(node.ns)))
                    {
                        const member_ns: [*c]const u8 = if (node.ns) |x| cstr(x) else "";
                        const member_sep: [*c]const u8 = if (node.ns != null) "::" else "";
                        _ = fprintf(c_stdio.stderr(), "%d\t%s%s%s\n", cnt, member_ns, member_sep,
                            cstr(node.nm));
                        cnt += 1;
                    }
                }
            }
        }
        g = null;
    }
    if (os != null) os[0] = ':';
    return g;
}

/// The C's `fcg`: print the call graph selected by the two names.
pub export fn fcg(from_f: [*c]u8, to_f: [*c]u8) void {
    assert(from_f != null);
    assert(to_f != null);
    if (ada != 0) {
        _ = fprintf(c_stdio.stderr(), "builtin function fcg is not (yet) available for Ada\n");
        return;
    }
    if (cplusplus != 0) {
        _ = fprintf(c_stdio.stderr(), "warning: fcg builtin support is still poor for C++\n");
    }
    if (flist == null) fct_defs() else clear_flist();
    var src: ?*FList = null;
    var dst: ?*FList = null;
    if (from_f[0] != 0 and from_f[0] != '*') {
        src = find_match_str(from_f);
        if (src == null) return;
    }
    if (to_f[0] != 0 and to_f[0] != '*') {
        dst = find_match_str(to_f);
        if (dst == null) return;
    }
    if (src != null and dst == null) {
        from_src(src);
        print_marked(1);
    } else if (dst != null and src == null) {
        to_dest(dst);
        print_marked(2);
    } else if (src != null and dst != null) {
        from_src_to_dest(src, dst);
        path = if (path == 1) 2 else 0;
        print_marked(1 | 2);
        path = if (path == 2) 1 else 0;
    } else {
        call_graph();
    }
}

/// The C's `findfunction`: print one function's location and body.
pub export fn findfunction(s: [*c]u8, unused: [*c]u8) void {
    assert(s != null);
    _ = unused;
    if (flist == null) fct_defs();
    const f = find_match_str(s) orelse {
        _ = printf("function '%s' not found\n", s);
        return;
    };
    _ = printf("%s:%d-%d:\n", cstr(f.p.?.fnm), f.p.?.lnr,
        if (f.q.?.jmp) |jmp| jmp.lnr else f.p.?.lnr);
    if (f.q.?.jmp != null and f.q.?.jmp.?.lnr > f.p.?.lnr) {
        show_line(c_stdio.stdout(), cstr(f.p.?.fnm), 0, f.p.?.lnr - 1, f.q.?.jmp.?.lnr, f.p.?.lnr);
    }
}

/// The C's `context`: print callers and callees of one function.
pub export fn context(s: [*c]u8, unused: [*c]u8) void {
    assert(s != null);
    _ = unused;
    if (flist == null) fct_defs();
    const f = find_match_str(s) orelse {
        _ = printf("function '%s' not found\n", s);
        return;
    };
    const fd: ?*anyopaque = fopen(@as([*c]const u8, @ptrCast(&CobraDot)), "a");
    if (fd != null) _ = fprintf(fd, "digraph fcontext {\n") else
        _ = printf("could not create digraph output in %s\n",
            @as([*c]const u8, @ptrCast(&CobraDot)));
    _ = printf("%s:%d-%d\n", cstr(f.p.?.fnm), f.p.?.lnr,
        if (f.q.?.jmp) |jmp| jmp.lnr else f.p.?.lnr);
    _ = printf("calls:\n");
    var g = f.calls;
    while (g) |call| : (g = call.nxt) {
        _ = printf("\t%s:%d: %s()", if (call.p) |p| cstr(p.fnm) else @as([*c]const u8, "?"),
            if (call.p) |p| p.lnr else 0, cstr(call.nm));
        if (cplusplus != 0 and call.ns != null and f.ns != null and
            !eq(cstr(f.ns), cstr(call.ns)))
        {
            _ = printf("\t// %s::", cstr(call.ns));
        }
        _ = printf("\n");
        if (fd != null) _ = fprintf(fd, "\t%s -> %s;\n", cstr(f.nm), cstr(call.nm));
    }
    _ = printf("is called by:\n");
    const n = hash(s);
    var ix: c_int = 0;
    while (ix < Ncore) : (ix += 1) {
        var node = flist.?[@intCast(ix)].?.fht.?[n];
        while (node) |caller| : (node = caller.nxt) {
            var cg = caller.calls;
            while (cg) |call| : (cg = call.nxt) {
                if (eq(cstr(call.nm), s)) {
                    const where: [*c]const u8 = if (call.p) |p| cstr(p.fnm) else "?";
                    const lnr: c_int = if (call.p) |p| p.lnr else 0;
                    _ = printf("\t%s:%d: %s()", where, lnr, cstr(caller.nm));
                    if (cplusplus != 0 and caller.ns != null and call.ns != null and
                        !eq(cstr(caller.ns), cstr(call.ns)))
                    {
                        _ = printf("\t// %s::", cstr(call.ns));
                    }
                    _ = printf("\n");
                    if (fd != null) {
                        _ = fprintf(fd, "\t%s -> %s;\n", cstr(caller.nm), cstr(call.nm));
                    }
                    break;
                }
            }
        }
    }
    if (fd != null) {
        _ = fprintf(fd, "}\n");
        _ = fclose(fd);
        if (system(@ptrCast(&ShowDot)) < 0) perror(@ptrCast(&ShowDot));
        _ = sleep(1);
        _ = unlink(@as([*c]const u8, @ptrCast(&CobraDot)));
    }
}
