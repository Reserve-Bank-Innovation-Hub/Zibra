// SPDX-License-Identifier: Apache-2.0
//! Symbol and scope tracking from `cobra_links.c`: the `symbols` command.
//!
//! This is the second half of the links unit. It keeps the declaration table
//! that `var_links` fills, binds identifiers to their declaration token and
//! prints the summary. The link walker lives in `links.zig`; both files replace
//! the one C translation unit and are exported through `analysis_entry.zig`.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("zibra_pattern").abi;
const c_stdio = @import("zibra_compat").stdio;

const Prim = abi.prim;
const HT_SZ: usize = 512;
const MAXSCOPE: usize = 128;
const PARAMS: usize = 2;
const LOCALS: usize = 0;
const GLOBALS: usize = 1;
const MISSED: usize = 3;

extern var cur: ?*Prim;
extern var prim: ?*Prim;
extern var verbose: c_int;
extern var no_match: c_int;
extern fn emalloc(size: usize, caller: c_int) ?*anyopaque;
extern fn printf(format: [*c]const u8, ...) c_int;
extern fn fprintf(stream: ?*anyopaque, format: [*c]const u8, ...) c_int;
extern fn strstr(haystack: [*c]const u8, needle: [*c]const u8) [*c]u8;
extern fn start_timer(ix: c_int) void;
extern fn stop_timer(ix: c_int, unused: c_int, tag: [*c]const u8) void;

const V_ref = extern struct {
    nm: ?*Prim,
    loc: ?*Prim,
    nxt: ?*V_ref,
};

pub export var track_fd: ?*anyopaque = null;
var counts: [4]c_int = .{ 0, 0, 0, 0 };
var ref_free: ?*V_ref = null;
var scope: ?[*]?[*]?*V_ref = null;
var params: ?*V_ref = null;
var seen_symbols: c_int = 0;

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
    return std.mem.eql(u8, std.mem.span(left), std.mem.span(right));
}

fn order(left: [*c]const u8, right: [*c]const u8) std.math.Order {
    assert(left != null);
    assert(right != null);
    return std.mem.order(u8, std.mem.span(left), std.mem.span(right));
}

fn len(value: [*c]const u8) usize {
    assert(value != null);
    return std.mem.span(value).len;
}

fn alloc(comptime T: type, caller: c_int) *T {
    assert(caller >= 0);
    const raw = emalloc(@sizeOf(T), caller) orelse @panic("links: emalloc returned null");
    return @ptrCast(@alignCast(raw));
}

fn v_new(nm: *Prim, loc: *Prim) *V_ref {
    var p: *V_ref = undefined;
    if (ref_free) |free| {
        p = free;
        ref_free = free.nxt;
        free.nxt = null;
    } else {
        p = alloc(V_ref, 159);
    }
    p.nm = nm;
    p.loc = loc;
    return p;
}

fn v_recycle(head: ?*V_ref) ?*V_ref {
    const p = head;
    if (p == null) return null;
    var q = p;
    while (q) |node| {
        node.nm = null;
        node.loc = null;
        if (node.nxt == null) {
            node.nxt = ref_free;
            break;
        }
        q = node.nxt;
    }
    ref_free = p;
    return null;
}

fn all_uppercase(p: ?*Prim) bool {
    assert(p != null);
    const s = cstr(p.?.txt);
    const n = len(s);
    if (n > 2 and s[n - 1] == 'h' and s[n - 2] == '.') return true;
    var i: usize = 0;
    while (s[i] != 0) : (i += 1) {
        if (std.ascii.isLower(s[i])) return false;
    }
    return true;
}

fn is_it_static(p: ?*Prim) bool {
    var q = p;
    if (q.?.round == 0) {
        while (q) |node| {
            if (node.txt.?[0] == ';' or node.curly != 0) break;
            if (eq(cstr(node.txt), "static")) return true;
            q = node.prv;
        }
    }
    return false;
}

fn find_in_list(v: ?*Prim, list: ?*V_ref, prefix: [*:0]const u8, level: c_int) bool {
    assert(v != null);
    var d = list;
    while (d) |node| : (d = node.nxt) {
        if (eq(text(v), text(node.nm))) {
            if (!eq(fnm(v), fnm(node.loc)) and is_it_static(node.loc)) {
                continue;
            }
            if (v != node.nm) {
                if (verbose != 0) {
                    _ = fprintf(track_fd orelse c_stdio.stdout(),
                        "%s:%d: '%s'\t%sdeclared at %s:%d (level %d) as %s",
                        fnm(v), v.?.lnr, text(v), prefix,
                        fnm(node.loc), node.loc.?.lnr, level, text(node.loc));
                    if (!eq(fnm(v), fnm(node.loc))) {
                        _ = fprintf(track_fd orelse c_stdio.stdout(), "  (extern)");
                    }
                    _ = fprintf(track_fd orelse c_stdio.stdout(), "\n");
                }
            }
            v.?.bound = node.loc;
            return true;
        }
    }
    return false;
}

fn add_scope(q: ?*Prim, p: ?*Prim, level: c_int, who: c_int) void {
    assert(q != null);
    assert(p != null);
    if (all_uppercase(q)) return;
    if (level == 0 and p.?.round == 1) {
        const y = v_new(q.?, p.?);
        y.nxt = params;
        params = y;
        if (verbose != 0) {
            _ = fprintf(track_fd orelse c_stdio.stdout(), "+Param '%s' '%s' (%d)\n",
                text(q), text(p), who);
        }
    } else if (p.?.round == 0) {
        const y = v_new(q.?, p.?);
        const h = hasher(cstr(q.?.txt)) & (HT_SZ - 1);
        const row = scope.?[@intCast(level)].?;
        y.nxt = row[h];
        row[h] = y;
        if (verbose != 0) {
            _ = fprintf(track_fd orelse c_stdio.stdout(),
                "%s:%d: +Scope[%d] '%s' '%s' (%d::%d %d::%d::%d)\n",
                fnm(q), q.?.lnr, level, text(q), text(p),
                p.?.curly, q.?.curly, p.?.round, q.?.round, who);
        }
    }
    if (q.?.bound != null and !eq(text(q.?.bound), "unsigned") and
        !eq(text(q.?.bound), "signed") and !eq(text(q.?.bound), text(p)))
    {
        if (!eq(typ(p), "type") and !eq(typ(q.?.bound), "void")) return;
        if (verbose != 0) {
            _ = fprintf(track_fd orelse c_stdio.stdout(),
                "%s:%d: bound on '%s' reassigned from '%s' (%s) to '%s' (%s)\n",
                fnm(q), q.?.lnr, text(q), text(q.?.bound), typ(q.?.bound),
                text(p), typ(p));
        }
    }
    q.?.bound = p;
}

fn likely_decl(x: ?*Prim) bool {
    var p = x;
    if (p != null and (p.?.txt.?[0] == ',' or p.?.txt.?[0] == '=')) return false;
    while (p) |node| {
        if (node.txt.?[0] == ';') break;
        if (eq(typ(node), "type") or node.txt.?[0] == '.' or node.txt.?[0] == '{') {
            return false;
        }
        if (eq(text(node), "=")) break;
        p = node.nxt;
    }
    return true;
}

fn possible_typedef(p: ?*Prim, level: c_int) void {
    assert(p != null);
    var q = p;
    if (p.?.prv != null and (p.?.prv.?.txt.?[0] == '*' or p.?.prv.?.txt.?[0] == ',')) return;
    if (p.?.nxt != null) {
        const n = p.?.nxt.?;
        const first = n.txt.?[0];
        const second = n.txt.?[1];
        if (first == ',' or first == '(' or first == ')' or second == '=') return;
    }
    q = q.?.nxt;
    while (q) |node| {
        if (node.txt.?[0] == '*' or node.txt.?[0] == ',') {
            q = node.nxt;
            continue;
        }
        if (node.txt.?[0] == ';' or !eq(typ(node), "ident")) break;
        add_scope(node, p, level, 1);
        break;
    }
}

fn find_decl(p: ?*Prim, level: c_int) bool {
    assert(p != null);
    const x = p.?.nxt;
    if (x != null and (x.?.txt.?[0] == '(' or x.?.txt.?[0] == ':')) return true;
    const prv = p.?.prv;
    if (prv != null) {
        if (prv.?.txt.?[0] == '.' or eq(text(prv), "goto") or eq(text(prv), "->")) return true;
    }
    if (p.?.round > 0 and p.?.prv != null and eq(typ(p.?.prv), "type")) return true;
    if (find_in_list(p, params, "param ", level)) {
        counts[PARAMS] += 1;
        return true;
    }
    var n: c_int = level;
    while (n >= 0) : (n -= 1) {
        const h = hasher(cstr(p.?.txt)) & (HT_SZ - 1);
        if (find_in_list(p, scope.?[@intCast(n)].?[h], "", level)) {
            if (n > 0) counts[LOCALS] += 1 else counts[GLOBALS] += 1;
            return true;
        }
    }
    if (p.?.bound == null and !eq(text(p), "stdin") and !eq(text(p), "stdout") and
        !eq(text(p), "stderr") and strstr(cstr(p.?.txt), "_t") == null and !all_uppercase(p))
    {
        const nlen = len(cstr(p.?.txt));
        if (nlen > 2 and eq(cstr(p.?.txt) + nlen - 2, "_t")) return false;
        if (verbose != 0) {
            _ = fprintf(track_fd orelse c_stdio.stdout(),
                "%s:%d: '%s'\t, declaration not found (level %d::%d)\n",
                fnm(p), p.?.lnr, text(p), level, p.?.curly);
        }
        counts[MISSED] += 1;
    }
    return false;
}

fn not_prototype(p: ?*Prim) bool {
    var q = p;
    if (q.?.round == 0) return true;
    while (q != null and q.?.round > 0) q = q.?.nxt;
    if (q != null and q.?.nxt != null and q.?.nxt.?.txt.?[0] == ';') return false;
    return true;
}

fn get16(p: [*c]const u8) c_uint {
    assert(p != null);
    return (@as(c_uint, p[1]) << 8) +% @as(c_uint, p[0]);
}

/// The C `hasher`: the same FNV-style mix over the token text.
pub export fn hasher(s: [*c]const u8) c_uint {
    assert(s != null);
    var n: c_int = @bitCast(@as(c_uint, @truncate(len(s))));
    var h: c_uint = @bitCast(n);
    const rem: c_int = n & 3;
    n >>= 2;
    var cursor = s;
    while (n > 0) : (n -= 1) {
        h +%= get16(cursor);
        const tmp = (get16(cursor + 2) << 11) ^ h;
        h = (h << 16) ^ tmp;
        cursor += 4;
        h +%= h >> 11;
    }
    switch (rem) {
        3 => {
            h +%= get16(cursor);
            h ^= h << 16;
            const signed: c_int = @as(i8, @bitCast(cursor[2]));
            h ^= @bitCast(signed << 18);
            h +%= h >> 11;
        },
        2 => {
            h +%= get16(cursor);
            h ^= h << 11;
            h +%= h >> 17;
        },
        1 => {
            const signed: c_int = @as(i8, @bitCast(cursor[0]));
            h +%= @bitCast(signed);
            h ^= h << 10;
            h +%= h >> 1;
        },
        else => {},
    }
    h ^= h << 3;
    h +%= h >> 5;
    h ^= h << 4;
    h +%= h >> 17;
    h ^= h << 25;
    h +%= h >> 6;
    return h;
}

/// The exported `var_links`: fill the declaration table and print the summary.
pub export fn var_links(unused: [*c]u8, unused2: [*c]u8) void {
    // The C's command handler ignores both arguments; the dispatcher always
    // passes two non-null buffers. The preconditions are the C ABI's, not a
    // new failure path: a null here would be a dispatcher bug.
    assert(unused != null);
    assert(unused2 != null);
    start_timer(0);
    if (seen_symbols != 0) {
        summary();
        stop_timer(0, 1, "V2");
        return;
    }
    if (scope == null) {
        const raw = emalloc(@sizeOf(?[*]?*V_ref) * MAXSCOPE, 115) orelse
            @panic("links: emalloc returned null");
        scope = @ptrCast(@alignCast(raw));
        var row: usize = 0;
        while (row < MAXSCOPE) : (row += 1) {
            const cells = emalloc(@sizeOf(?*V_ref) * HT_SZ, 116) orelse
                @panic("links: emalloc returned null");
            scope.?[row] = @ptrCast(@alignCast(cells));
        }
    } else {
        var row: usize = 0;
        while (row < MAXSCOPE) : (row += 1) {
            @memset(scope.?[row].?[0..HT_SZ], null);
        }
    }
    counts = .{ 0, 0, 0, 0 };
    var level: c_int = 0;
    cur = prim;
    while (cur != null) : (cur = if (cur) |p| p.nxt else null) {
        const c0 = cur.?.txt.?[0];
        if (c0 == '{') {
            level = cur.?.curly + 1;
            if (level >= MAXSCOPE) {
                _ = fprintf(c_stdio.stderr(), "%s:%d: error: scope to deeply nested (max %d)\n",
                    fnm(cur), cur.?.lnr, MAXSCOPE);
                stop_timer(0, 0, "V1");
                return;
            }
            var h: usize = 0;
            while (h < HT_SZ) : (h += 1) {
                scope.?[@intCast(level)].?[h] = v_recycle(scope.?[@intCast(level)].?[h]);
            }
            continue;
        }
        if (c0 == '}') {
            level = cur.?.curly;
            if (level < 0) {
                _ = fprintf(c_stdio.stdout(), "%s:%d: error: bad nesting\n", fnm(cur), cur.?.lnr);
                level = 0;
            }
            if (level == 0) params = v_recycle(params);
            continue;
        }
        if ((eq(typ(cur), "type") or eq(typ(cur), "modifier")) and cur.?.bracket == 0) {
            if (eq(typ(cur), "modifier") and cur.?.nxt != null and eq(typ(cur.?.nxt), "type")) {
                cur = cur.?.nxt;
            }
            if (cur.?.round == 1 and cur.?.curly == 0) {
                if (cur.?.nxt != null) {
                    const after = cur.?.nxt.?.txt.?[0];
                    if (after == ',' or after == '=') continue;
                }
                var x = cur;
                while (x != null and x.?.round >= 1 and x.?.txt.?[0] != ',') {
                    if (eq(typ(x), "ident")) add_scope(x, cur, level, 2);
                    x = x.?.nxt;
                }
                continue;
            }
            if (cur.?.round == 0 and likely_decl(cur.?.nxt)) {
                decl: while (true) {
                    const x = cur;
                    decl_while: while (cur != null and cur.?.txt.?[0] != ';') {
                        if (eq(text(cur), "=")) {
                            cur = cur.?.nxt;
                            while (cur != null and cur.?.txt.?[0] != ',' and
                                cur.?.txt.?[0] != ';')
                            {
                                if (eq(typ(cur), "ident")) _ = find_decl(cur, level);
                                const cc = cur.?.txt.?[0];
                                if (cc == '{') level = cur.?.curly + 1;
                                if (cc == '}') level = cur.?.curly;
                                cur = cur.?.nxt;
                            }
                            if (cur != null and cur.?.txt.?[0] == ';') continue :decl_while;
                        }
                        if (eq(typ(cur), "type")) {
                            if (cur.?.seq != x.?.seq) continue :decl;
                        }
                        if (cur != null and eq(typ(cur), "ident") and cur.?.nxt != null and
                            cur.?.nxt.?.txt.?[0] != '(' and not_prototype(cur))
                        {
                            add_scope(cur, x, level, 3);
                        }
                        cur = if (cur) |p| p.nxt else null;
                    }
                    break;
                }
                continue;
            }
        }
        if (eq(typ(cur), "ident")) {
            if (!find_decl(cur, level)) possible_typedef(cur, level);
        }
    }
    summary();
    seen_symbols = 1;
    stop_timer(0, 1, "V2");
}

fn summary() void {
    if (no_match == 0) {
        _ = printf("symbols: linked %d params, %d locals, %d globals, %d unknown\n",
            counts[PARAMS], counts[LOCALS], counts[GLOBALS], counts[MISSED]);
    }
}

/// Reset the scope state from `clear_seen`.
pub fn clear_scope() void {
    seen_symbols = 0;
    counts[PARAMS] = 0;
    counts[LOCALS] = 0;
    counts[GLOBALS] = 0;
    counts[MISSED] = 0;
}
