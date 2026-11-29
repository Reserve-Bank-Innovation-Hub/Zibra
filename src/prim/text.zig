// SPDX-License-Identifier: Apache-2.0

//! The six C string primitives this unit runs once per token.
//!
//! `process_line` searches every line for two GCC markers, a tab and a newline,
//! `new_prim` measures and copies every token's text, and `single` and the `{}`
//! repair compare token texts and classes against literals. On the 4,152-line
//! corpus those calls are this layer's largest cost: through the byte-at-a-time
//! shims that `extern strcmp`/`strstr`/`strchr` resolve to in this build they
//! cost 91M instructions, which is the whole program's cost before this unit was
//! hand-written (docs/prim.md §6).
//!
//! The engine already owns one implementation of these six primitives:
//! `tools/libc_scanners_impl.zig`, whose 16-byte, page-safe scanners
//! `tools/libc_scanners.zig` injects into every translated unit. Writing a
//! second one would give the engine two answers to `strlen`, so this file
//! imports that implementation through the `zibra_libc_scanners` module
//! (`src/build/engine.zig`) and names it for the layer. The imported file is
//! plain Zig with no imports beyond `builtin` and `std`, written to be embedded
//! verbatim, so this is the same code the translated units ran.
//!
//! Behaviour is libc's for these uses: bytes compare as unsigned, `strncmp`
//! with `n == 0` is equal, `strncpy` zero-fills up to `n`, `strchr(s, 0)` finds
//! the terminator, `strstr` with an empty needle returns the haystack. A vector
//! load is issued only when all 16 bytes lie inside one 4 KiB page, so no read
//! can cross into an unmapped page where the byte-wise C loop would stop.

const std = @import("std");
const assert = std.debug.assert;

const scanners = @import("zibra_libc_scanners");

/// C `strlen`: bytes before the terminating NUL.
pub const length = scanners.zb_strlen;
/// C `strcmp`: -1, 0 or 1, every use here compares against 0.
pub const compare = scanners.zb_strcmp;
/// C `strncmp`: the same, over at most `n` bytes.
pub const compare_n = scanners.zb_strncmp;
/// C `strchr`: the first byte equal to `symbol` (its low byte), or null.
pub const find_byte = scanners.zb_strchr;
/// C `strstr`: the first occurrence of `needle` in `haystack`, or null.
pub const find = scanners.zb_strstr;
/// C `strncpy`: at most `n` bytes, zero-filled when the source ends first.
pub const copy = scanners.zb_strncpy;

comptime {
    // The imported scanners are the engine's single implementation, and the
    // C signatures the call sites were written against have not drifted.
    assert(@TypeOf(length) == fn ([*c]const u8) usize);
    assert(@TypeOf(compare) == fn ([*c]const u8, [*c]const u8) c_int);
    assert(@TypeOf(find) == fn ([*c]const u8, [*c]const u8) [*c]u8);
    assert(@TypeOf(copy) == fn ([*c]u8, [*c]const u8, usize) [*c]u8);
}
