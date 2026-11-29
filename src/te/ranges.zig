// SPDX-License-Identifier: Apache-2.0

//! The `[ a b c ]` alternatives of a transition pattern.
//!
//! `range` splits the bracket text on whitespace and links one `Range` per
//! alternative. The C mutates the caller's string in place to delimit each
//! alternative; the port reproduces that temporarily so the split text is
//! byte-identical to the text the C hands to `new_range`.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");

/// Creates one alternative and links it in front of `next`. The C warns when
/// an alternative contains a `name:` binding, which it cannot represent.
pub fn new_range(s: [*c]u8, next: [*c]abi.Range) [*c]abi.Range {
    assert(s != null);
    const result = abi.emalloc_obj(abi.Range, 99);
    const length = abi.strlen(s);
    result.*.pat = abi.emalloc_array(u8, length + 1, 99);
    _ = abi.strcpy(result.*.pat, s);
    result.*.or_ = next;
    var index: usize = 0;
    while (index < length) : (index += 1) {
        if (s[index] == ':' and index > 0 and abi.isalpha(@as(c_int, s[index - 1])) != 0 and
            (abi.isalpha(@as(c_int, s[index + 1])) != 0 or s[index + 1] == '@'))
        {
            _ = abi.fprintf(
                abi.stderr(),
                "error: cannot use bound var defs inside a [ ... ] range\n",
            );
            abi.nerrors += 1;
        }
    }
    return result;
}

/// Splits `[ ... ]` into alternatives. `s` is the caller's pattern text and is
/// restored before returning.
pub fn range(s: [*c]u8) [*c]abi.Range {
    assert(s != null);
    var result: [*c]abi.Range = null;
    var index: usize = 1;
    while (true) {
        while (s[index] == ' ' or s[index] == '\t') index += 1;
        const start = index;
        while (s[index] != 0 and s[index] != ' ' and s[index] != '\t' and s[index] != ']') {
            index += 1;
        }
        if (index == start) break;
        const saved = s[index];
        s[index] = 0;
        result = new_range(s + start, result);
        s[index] = saved;
        if (saved == 0 or saved == ']') break;
    }
    return result;
}
