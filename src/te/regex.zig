// SPDX-License-Identifier: Apache-2.0

//! The regular-expression cache used by transition patterns.
//!
//! A `/.../` transition compiles its pattern once per worker and reuses the
//! compiled expression while the engine runs. The C's `start`/`stop` pair is
//! reproduced here; the cache is the same `Rlist` chain and the same caller
//! numbers so the allocator's bookkeeping is unchanged.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const errors = @import("errors.zig");

/// Compiles `pattern` and returns the cached expression. The C's `start`.
pub fn start(pattern: [*c]const u8, ix: c_int) [*c]abi.Regex {
    assert(pattern != null);
    assert(ix >= 0);
    var locked = false;
    if (abi.have_lock(ix) == 0) {
        abi.do_lock(ix, 8);
        locked = true;
    }
    var entry = abi.re_list;
    while (entry != null) {
        if (abi.streq(entry.*.s, pattern)) {
            if (locked) abi.do_unlock(ix, 8);
            return entry.*.trex;
        }
        entry = entry.*.nxt;
    }
    const fresh = abi.emalloc_obj(abi.Rlist, 90);
    const length = abi.strlen(pattern);
    fresh.*.s = abi.emalloc_array(u8, length + 1, 110);
    _ = abi.strcpy(fresh.*.s, pattern);
    fresh.*.trex = abi.emalloc_obj(abi.Regex, 90);
    const code = abi.regcomp(fresh.*.trex, pattern, abi.reg_nosub | abi.reg_extended);
    if (code != 0) {
        var buffer: [256]u8 = @splat(0);
        _ = abi.regerror(code, fresh.*.trex, &buffer, buffer.len);
        _ = abi.fprintf(abi.stderr(), "error: regcomp failed for %s\n", pattern);
        if (locked) abi.do_unlock(ix, 8);
        errors.te_error(@ptrCast(&buffer));
        return null;
    }
    fresh.*.nxt = abi.re_list;
    abi.re_list = fresh;
    if (locked) abi.do_unlock(ix, 8);
    return fresh.*.trex;
}

/// Releases the compiled expressions. The C's `stop`.
pub fn stop() void {
    abi.do_lock(0, 9);
    while (abi.re_list != null) {
        abi.regfree(abi.re_list.*.trex);
        abi.re_list = abi.re_list.*.nxt;
    }
    abi.do_unlock(0, 9);
}

/// Runs one compiled expression against `text`. The C's `regexec` wrapper.
pub fn match(rx: [*c]const abi.Regex, text: [*c]const u8) bool {
    assert(rx != null);
    assert(text != null);
    return abi.regexec(rx, text, 0, null, 0) == 0;
}
