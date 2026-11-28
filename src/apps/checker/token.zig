// SPDX-License-Identifier: Apache-2.0

//! The token list and the cursor macros the auxiliary checkers walk it with.
//!
//! `c_api.h` gives every checker four macros over one global cursor and one
//! global head: `NEXT` (`cobra_nxt`), `LAST` (`cobra_prv`), `MATCH` (compare the
//! cursor's text), `TYPE` (compare its token class) and `FIND` (`continue` the
//! enclosing scan when the text differs). The C sources are terse because those
//! macros hide the null checks; this file is the one place that spells them out
//! for the ports, so a checker reads as the C did and the null rules are stated
//! once.
//!
//! Nothing here allocates, and nothing owns memory: `prim`, `cur` and the
//! tokens they point at belong to the engine (`cobra_prim.c`), which builds the
//! list before any `cobra_main` runs and frees it after. A borrowed token
//! pointer is valid for the whole walk.
//!
//! `text`, `typ` and `base_name` return the C's empty string for a missing
//! field instead of null, exactly as `cobra_txt`, `cobra_typ` and `cobra_bfnm`
//! do, so `printf("%s", …)` prints what the C printed.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("zibra_pattern").abi;

/// `struct Prim` from `cobra_prim.h`.
pub const Prim = abi.prim;

/// The head of the token list, and the cursor the engine sets to the head
/// before calling `cobra_main`.
pub extern var prim: ?*Prim;
pub extern var cur: ?*Prim;

/// Set when the source was read from stdin: `cobra_bfnm` prints `stdin` then.
pub extern var read_stdin: c_int;

/// The number of tokens the engine has created so far (`tnew` in
/// `cobra_prim.c`). It only grows, so at `cobra_main` time it is the token
/// count: an upper bound on any table with one entry per token.
pub extern var tnew: c_int;

/// The token the cursor is on, or null past either end of the list.
pub fn at() ?*Prim {
    assert(@sizeOf(Prim) == 120);
    assert(@sizeOf(?*Prim) == 8);
    return cur;
}

/// `NEXT`: move to the next token; the cursor stays null at the end.
pub fn next() void {
    assert(@offsetOf(Prim, "nxt") == 48);
    assert(@sizeOf(?*Prim) == 8);
    cur = if (cur) |token| token.nxt else null;
}

/// `while (cobra_nxt())`: advance and report whether a token is there.
pub fn step() bool {
    assert(@offsetOf(Prim, "nxt") == 48);
    assert(@sizeOf(?*Prim) == 8);
    next();
    return cur != null;
}

/// `LAST`: move to the previous token; the cursor stays null at the start.
pub fn prev() void {
    assert(@offsetOf(Prim, "prv") == 56);
    assert(@sizeOf(?*Prim) == 8);
    cur = if (cur) |token| token.prv else null;
}

/// `cobra_rewind`: back to the head of the list.
pub fn rewind() void {
    // Note: the head does *not* always have a null predecessor. Preprocessing
    // (comment stripping, pruning) can leave `prim` on a token whose `prv` is
    // set, and `scope_check` rewinds after it — an assertion on `prv == null`
    // here was false and panicked (measured). Only the field layout is checked.
    assert(@offsetOf(Prim, "prv") == 56);
    assert(@sizeOf(?*Prim) == 8);
    cur = prim;
}

/// `FIND`'s test: the cursor is on the token whose text is `want`.
///
/// The callers write `if (!matches("else")) continue;` right after `next()`,
/// which is what `FIND` expanded to.
pub fn matches(want: []const u8) bool {
    assert(want.len > 0);
    assert(want.len < 64 * 1024);
    return std.mem.eql(u8, std.mem.span(text()), want);
}

/// `TYPE`: the cursor is on a token of class `want` (`ident`, `cpp`, ...).
pub fn of_type(want: []const u8) bool {
    assert(want.len > 0);
    assert(want.len < 64 * 1024);
    return std.mem.eql(u8, std.mem.span(typ()), want);
}

/// `MATCH`/`TYPE` against the current token's length, for the `%d` fields.
pub fn length() c_int {
    assert(@sizeOf(c_short) == 2);
    assert(@offsetOf(Prim, "len") == 42);
    return if (cur) |token| token.len else 0;
}

/// `cobra_txt`: the cursor's text, or the empty string.
pub fn text() [*c]const u8 {
    assert(@sizeOf(Prim) == 120);
    assert(@offsetOf(Prim, "txt") == 16);
    const token = cur orelse return empty();
    return if (token.txt) |bytes| @ptrCast(bytes) else empty();
}

/// `cobra_typ`: the cursor's token class, or the empty string.
pub fn typ() [*c]const u8 {
    assert(@sizeOf(Prim) == 120);
    assert(@offsetOf(Prim, "typ") == 8);
    const token = cur orelse return empty();
    return if (token.typ) |bytes| @ptrCast(bytes) else empty();
}

/// `cobra_lnr`: the cursor's line number, or 0.
pub fn line() c_int {
    assert(@sizeOf(c_int) == 4);
    assert(@offsetOf(Prim, "lnr") == 24);
    return if (cur) |token| token.lnr else 0;
}

/// `cobra_bfnm`: the file name the cursor's line came from, without its
/// directory, or `stdin` when the source was read from standard input.
pub fn base_name() [*c]const u8 {
    assert(@sizeOf(Prim) == 120);
    assert(@offsetOf(Prim, "fnm") == 0);
    if (read_stdin != 0) return @ptrCast("stdin");
    const token = cur orelse return empty();
    const name = token.fnm orelse return empty();
    const bytes = std.mem.span(name);
    const cut = std.mem.lastIndexOfScalar(u8, bytes, '/') orelse return @ptrCast(name);
    return @ptrCast(name + cut + 1);
}

/// `strcmp(left, right) == 0` over two C strings from the engine.
pub fn eql(left: [*c]const u8, right: [*c]const u8) bool {
    assert(left != null);
    assert(right != null);
    return std.mem.eql(u8, std.mem.span(left), std.mem.span(right));
}

/// `cobra_bfnm()` for a given token rather than for the cursor.
pub fn base_name_of(which: *const Prim) [*c]const u8 {
    assert(@intFromPtr(which) != 0);
    assert(@offsetOf(Prim, "fnm") == 0);
    if (read_stdin != 0) return @ptrCast("stdin");
    const name = which.fnm orelse return empty();
    const bytes = std.mem.span(name);
    const cut = std.mem.lastIndexOfScalar(u8, bytes, '/') orelse return @ptrCast(name);
    return @ptrCast(name + cut + 1);
}

/// `cobra_lnr()` for a given token rather than for the cursor.
pub fn line_of(which: *const Prim) c_int {
    assert(@intFromPtr(which) != 0);
    assert(@offsetOf(Prim, "lnr") == 24);
    return which.lnr;
}

/// `strcmp(q->txt, want) == 0` for a given token rather than for the cursor.
pub fn is_text(which: *const Prim, want: []const u8) bool {
    assert(@intFromPtr(which) != 0);
    assert(want.len > 0);
    return std.mem.eql(u8, text_of(which), want);
}

/// `strcmp(q->typ, want) == 0` for a given token rather than for the cursor.
pub fn is_type(which: *const Prim, want: []const u8) bool {
    assert(@intFromPtr(which) != 0);
    assert(want.len > 0);
    return std.mem.eql(u8, typ_of(which), want);
}

/// A token's text as a slice; empty when the field is missing. A slice, not a
/// C pointer, so a comparison does not need the token to be the cursor. It
/// borrows the lexer's storage and is valid as long as the token list is.
pub fn text_of(which: *const Prim) []const u8 {
    assert(@intFromPtr(which) != 0);
    assert(@offsetOf(Prim, "txt") == 16);
    const bytes = which.txt orelse return "";
    return std.mem.span(bytes);
}

/// A token's class as a slice; empty when the field is missing.
pub fn typ_of(which: *const Prim) []const u8 {
    assert(@intFromPtr(which) != 0);
    assert(@offsetOf(Prim, "typ") == 8);
    const bytes = which.typ orelse return "";
    return std.mem.span(bytes);
}

/// A token field as `printf("%s")` receives it. Null stays null, so the C
/// library prints its own `(null)` for a missing field, as it did in the C.
pub fn string(value: ?[*:0]u8) ?[*:0]const u8 {
    assert(@sizeOf(?[*:0]u8) == 8);
    assert(@sizeOf(?[*:0]const u8) == 8);
    return value;
}

/// The cursor's text length in bytes (`strlen(cobra_txt())`).
pub fn text_len() usize {
    assert(@sizeOf(usize) == 8);
    assert(text() != null);
    return std.mem.len(text());
}

/// The address of a one-byte empty C string.
fn empty() [*c]const u8 {
    assert(@sizeOf([*c]const u8) == 8);
    assert(empty_string.len == 0);
    return @ptrCast(empty_string);
}

/// Terminates the process on SIGSEGV, the way the C does when it reads through
/// a null token pointer.
///
/// Several checkers dereference the cursor or the head without a null check
/// because the C did; a `ReleaseSafe` build turns the same read into a checked
/// panic, and a panic is SIGABRT, which is a different status byte than the
/// reference's. The signal is therefore raised explicitly: stdout is as empty,
/// stderr is as silent, and the wait status is 139 as in the pinned C. This is
/// the only place the process is killed on purpose.
pub fn die_like_c() noreturn {
    assert(sigsegv == 11);
    assert(sigsegv > 0);
    _ = raise(sigsegv);
    // A blocked or ignored signal would return here; the C's read would still
    // have died, so the process must not continue.
    @panic("SIGSEGV did not terminate the process");
}

/// `SIGSEGV` as `signal.h` gives it.
const sigsegv: c_int = 11;

/// The one-byte C string a missing field reads as.
const empty_string: [:0]const u8 = "";

extern fn raise(signal: c_int) c_int;
