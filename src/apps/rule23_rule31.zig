// SPDX-License-Identifier: Apache-2.0

//! Module root for `zibra-rule23_rule31`: `#if`/`#else`/`#endif` pairing
//! (House Rule 23) and `#include` after code (House Rule 31).
//!
//! The C (`src_app/rule23_rule31.c`, 115 lines) keeps a stack of the open
//! conditional directives. `#endif` pops until it pops an `#if`; if the stack
//! ran out or the top was an `#else`/`#elif`, it reports. A file change flushes
//! the stack for the previous file, and the end of the walk flushes the last.
//!
//! Three C behaviours are kept:
//!
//!   * files are compared by *name* here (`strcmp`), not by pointer as `igrep`
//!     and `lf` do, so two arguments naming the same file continue one stack;
//!   * the missing-`#endif` report lists the open directives oldest first — the
//!     C does that with a recursive `reverse_print`, the port with a loop over
//!     its own stack;
//!   * without `-n` the C prints the usage line and *returns* (status 0), it
//!     does not exit.
//!
//! The C allocates one node per nesting level with `emalloc(…, 15)` and reuses
//! popped nodes from a free list. The port reserves one array of nodes sized
//! from the engine's token count at the start of `run` (a conditional can only
//! come from a token), so the free list has no observable effect and is gone.

const std = @import("std");
const assert = std.debug.assert;
const token = @import("zibra_checkers").token;
const c_stdio = @import("zibra_compat").stdio;

extern fn printf(format: [*c]const u8, ...) c_int;
extern fn fprintf(stream: ?*anyopaque, format: [*c]const u8, ...) c_int;
extern fn emalloc(size: usize, caller: c_int) ?*anyopaque;
/// `-n`/`-nocpp`: the flag the tool needs.
extern var no_cpp: c_int;
/// The engine's token count: an upper bound on the nesting depth.
extern var tnew: c_int;

const rule23 = "=== Place #else, #elif, and #endif in the same file as the matching #if or #ifdef";
const rule31 = "=== Do not place code or declarations before an #include directive";

/// The kind of a conditional directive.
const Kind = enum(c_int) { @"if", @"else", endif };

/// One open directive.
const Node = extern struct {
    kind: Kind = .@"if",
    tok: ?*token.Prim = null,
};

/// The reserved stack for this run.
var nodes: [*]Node = undefined;
/// How many nodes the stack holds; the last one is the top.
var depth: usize = 0;

/// `cobra_main`: the two rules over one walk.
pub fn run() void {
    assert(@sizeOf(Node) == 16);
    assert(depth == 0);
    reserve();
    if (no_cpp == 0) {
        _ = fprintf(c_stdio.stderr(), "usage: rule23_rule31 -nocpp file.c\n");
        return;
    }
    var current_file: [*c]const u8 = @ptrCast("");
    var code_seen = false;
    token.rewind();
    while (token.at()) |current| : (token.next()) {
        const name = current.fnm orelse token.die_like_c();
        if (!token.eql(current_file, @ptrCast(name))) {
            flush(current_file);
            current_file = @ptrCast(name);
            code_seen = false;
        }
        if (token.matches(";")) code_seen = true;
        if (!token.of_type("cpp")) continue;
        const text = token.text_of(current);
        directives(text);
        if (std.mem.indexOf(u8, text, "#include") != null and code_seen) {
            _ = printf("%s\n", rule31);
            _ = printf("%s:%d: #include preceded by code\n", current_file, //
                @as(c_int, current.lnr));
            code_seen = false;
        }
    }
    flush(current_file);
}

/// Reserves the node array: one node per token, since a conditional is a token.
fn reserve() void {
    assert(@sizeOf(Node) == 16);
    assert(tnew >= 0);
    const slots: usize = @as(usize, @intCast(tnew)) + 1;
    const bytes = slots * @sizeOf(Node);
    const block = emalloc(bytes, 15) orelse @panic("rule23_rule31: no memory for the stack");
    nodes = @ptrCast(@alignCast(block));
    depth = 0;
}

/// The four directive patterns, in the C's order.
fn directives(text: []const u8) void {
    assert(text.len < 64 * 1024);
    assert(depth <= capacity());
    if (std.mem.indexOf(u8, text, "#ifdef") != null or
        std.mem.indexOf(u8, text, "#if") != null)
    {
        push(.@"if");
        return;
    }
    if (std.mem.indexOf(u8, text, "#else") != null or
        std.mem.indexOf(u8, text, "#elif") != null)
    {
        push(.@"else");
        return;
    }
    if (std.mem.indexOf(u8, text, "#endif") != null) pop_endif();
}

/// `handle(t)` for `IF`/`ELSE`: record one more open directive.
fn push(kind: Kind) void {
    assert(kind != .endif);
    assert(depth < capacity());
    const current = token.at() orelse token.die_like_c();
    nodes[depth] = .{ .kind = kind, .tok = current };
    depth += 1;
}

/// `handle(ENDIF)`: pop to the matching `#if`, reporting when there is none.
fn pop_endif() void {
    assert(depth <= capacity());
    assert(token.at() != null);
    var matched = false;
    while (depth > 0) {
        depth -= 1;
        if (nodes[depth].kind == .@"if") {
            matched = true;
            break;
        }
    }
    if (matched) return;
    const current = token.at() orelse token.die_like_c();
    _ = printf("%s\n", rule23);
    _ = printf("%s:%d: #endif without matching #if\n", token.string(current.fnm), //
        @as(c_int, current.lnr));
}

/// `check_stack(f)`: everything still open at the end of a file, oldest first.
fn flush(file: [*c]const u8) void {
    assert(file != null);
    assert(depth <= capacity());
    if (depth == 0) return;
    _ = printf("%s\n", rule23);
    _ = printf("%s:1: missing #endif after:\n", file);
    var index: usize = 0;
    while (index < depth) : (index += 1) {
        const opened = nodes[index].tok orelse token.die_like_c();
        _ = printf("  %s:%d: %s\n", token.string(opened.fnm), //
            @as(c_int, opened.lnr), token.string(opened.txt));
    }
    depth = 0;
}

/// The capacity `reserve` allocated.
fn capacity() usize {
    assert(tnew >= 0);
    assert(@sizeOf(usize) == 8);
    return @as(usize, @intCast(tnew)) + 1;
}
