// SPDX-License-Identifier: Apache-2.0

//! The compiled-regex cache. The C's `te_regstart` and `te_regstop`.
//!
//! A transition whose pattern starts with `/` carries a compiled `regex_t`.
//! The cache keeps one entry per distinct pattern text so a repeated pattern
//! compiles once. The C's `te_regstart` takes the engine lock while it looks
//! up or compiles, because the cache is shared by the worker threads.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");

/// Finds or compiles `s` and returns its `regex_t`. The C's `te_regstart`.
pub fn start(s: [*c]const u8, ix: c_int) [*c]abi.Regex {
    assert(s != null);
    assert(ix >= 0 and ix < abi.Ncore);
    var mylock: c_int = 0;
    if (abi.have_lock(ix) == 0) {
        abi.do_lock(ix, 8);
        mylock = 1;
    }
    var entry = abi.re_list;
    while (entry != null) : (entry = entry.*.nxt) {
        if (abi.streq(entry.*.s, s)) {
            if (mylock != 0) abi.do_unlock(ix, 8);
            return entry.*.trex;
        }
    }
    const fresh = abi.emalloc_obj(abi.Rlist, 90);
    fresh.*.trex = abi.emalloc_obj(abi.Regex, 90);
    fresh.*.s = abi.dupe(s, 110);
    const n = abi.regcomp(fresh.*.trex, s, abi.REG_NOSUB | abi.REG_EXTENDED);
    if (n != 0) {
        var ebuf: [128]u8 = undefined;
        _ = abi.regerror(n, fresh.*.trex, &ebuf, ebuf.len);
        _ = abi.fprintf(abi.stderr(), "error: regcomp on input '%s' returned: %d\n", s, n);
        if (mylock != 0) abi.do_unlock(ix, 8);
        @import("errors.zig").te_error(&ebuf[0]);
        return null;
    }
    fresh.*.nxt = abi.re_list;
    abi.re_list = fresh;
    if (mylock != 0) abi.do_unlock(ix, 8);
    return fresh.*.trex;
}

/// Releases every compiled regex. The C's `te_regstop`.
pub fn stop() void {
    abi.do_lock(0, 9);
    while (abi.re_list != null) {
        _ = abi.regfree(abi.re_list.*.trex);
        abi.re_list = abi.re_list.*.nxt;
    }
    abi.do_unlock(0, 9);
}
