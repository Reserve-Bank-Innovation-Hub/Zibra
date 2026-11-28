// SPDX-License-Identifier: Apache-2.0

//! The preprocessor state: the `-D`/`-I`/`-U` word list and its per-worker
//! copies.
//!
//! `cobra_prep.c` keeps one `char *Preproc[N_max]` array. Slot 0 accumulates
//! the preprocessing words in command-line order; slots 1..N_max-1 are filled
//! from slot 0 after the options are read (`preproc_setdefault`), because each
//! worker runs the compiler itself. A worker that changes its slot (the lexer
//! does, while reading a `#include`) is expected to restore it, and the driver
//! loop does that explicitly after every file.
//!
//! `strip_directives` is the other half of the invocation: a `-F` file list may
//! carry `compiler -Dx file.c` lines, and the driver splits such a line into
//! "words that become `Preproc[0]`" and "the file name". It edits the line in
//! place, so the caller owns that storage and the returned slice points into it.
//!
//! Allocation happens only while options are parsed (`add_preproc`, and the
//! `-N` growth in `resize_preproc`), never per file. Growth uses the same
//! caller ids as the C so `-MaxMem` accounting is unchanged.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");

/// Appends one preprocessing word to `Preproc[0]`, the slot the C later copies
/// to every worker. The first word also switches preprocessing on.
pub fn add_preproc(word: [*c]const u8) void {
    assert(word != null);
    assert(abi.Preproc != null);
    assert(abi.N_max > 0);
    const current = abi.Preproc[0];
    assert(current != null);
    if (abi.strlen(current) == 0) {
        const bytes = abi.strlen(word) + 1;
        const copy: [*c]u8 = @ptrCast(@alignCast(abi.emalloc(bytes, 16).?));
        assert(copy != null);
        _ = abi.strcpy(copy, word);
        abi.Preproc[0] = copy;
        abi.no_cpp = 0;
        return;
    }
    const total = abi.strlen(current) + abi.strlen(word) + 2;
    assert(total >= 3);
    const joined: [*c]u8 = @ptrCast(@alignCast(abi.emalloc(total, 17).?));
    assert(joined != null);
    _ = abi.snprintf(joined, total, "%s %s", current, word);
    abi.Preproc[0] = joined;
}

/// Copies the accumulated words into every worker's slot.
pub fn preproc_setdefault() void {
    assert(abi.Preproc != null);
    assert(abi.N_max > 0);
    assert(abi.Preproc[0] != null);
    var index: usize = 1;
    const slots: usize = @intCast(abi.N_max);
    while (index < slots) : (index += 1) abi.Preproc[index] = abi.Preproc[0];
}

/// One worker's preprocessing words. Borrowed: `Preproc` owns the storage.
pub fn get_preproc(cid: c_int) [*c]u8 {
    assert(cid >= 0);
    assert(cid < abi.N_max);
    assert(abi.Preproc != null);
    return abi.Preproc[@intCast(cid)];
}

/// Replaces one worker's preprocessing words. `text` stays owned by the caller.
pub fn set_preproc(text: [*c]u8, cid: c_int) void {
    assert(cid >= 0);
    assert(cid < abi.N_max);
    assert(abi.Preproc != null);
    abi.Preproc[@intCast(cid)] = text;
}

/// Grows `Preproc` so `count` workers each have a slot, keeping the old words.
/// Called once, from `-N`, before any file is read.
pub fn resize_preproc(count: c_int) void {
    assert(count > 0);
    assert(abi.Preproc != null);
    assert(abi.N_max > 0);
    const slots: usize = @intCast(count);
    const grown: [*c][*c]u8 = @ptrCast(@alignCast(abi.emalloc(
        slots * @sizeOf([*c]u8),
        16,
    ).?));
    assert(grown != null);
    var index: usize = 0;
    const old: usize = @intCast(abi.N_max);
    while (index < slots) : (index += 1) {
        grown[index] = if (index < old) abi.Preproc[index] else @constCast("");
    }
    abi.N_max = count;
    abi.Preproc = grown;
}

/// Splits a `-F` list line into preprocessing words and a file name, in place.
/// Returns a slice into `f`; the words, if any, are stored in `Preproc[cid]`.
pub fn strip_directives(f: [*c]u8, cid: c_int) [*c]u8 {
    assert(f != null);
    assert(cid >= 0);
    assert(cid < abi.N_max);
    var name = f;
    var ptr: [*c]u8 = name;
    var last: c_int = @bitCast(@as(c_uint, @truncate(abi.strlen(name))));
    // Leading and trailing whitespace is not part of the line.
    while (ptr.* == ' ' or ptr.* == '\t') ptr += 1;
    last -= 1;
    while (last >= 0 and (name[@intCast(last)] == ' ' or name[@intCast(last)] == '\t')) {
        name[@intCast(last)] = 0;
        last -= 1;
    }
    // The last unescaped space separates the words from the name; a name may
    // contain spaces escaped with a backslash.
    while (true) {
        ptr = abi.strrchr(ptr, ' ');
        if (ptr == null) break;
        if ((ptr - 1).* == '\\') ptr -= 1;
        if (ptr.* != '\\') break;
    }
    if (ptr != null and ptr.* == ' ') {
        ptr.* = 0;
        if (abi.strchr(name, '-') != null) {
            if (abi.strstr(name, "-D") != null or
                abi.strstr(name, "-I") != null or
                abi.strstr(name, "-U") != null)
            {
                abi.Preproc[@intCast(cid)] = name;
            }
            name = ptr + 1;
        } else {
            ptr.* = ' ';
        }
    }
    if (abi.verbose != 0) {
        _ = abi.printf("prep: '%s' file: '%s'\n", abi.Preproc[@intCast(cid)], name);
    }
    return name;
}
