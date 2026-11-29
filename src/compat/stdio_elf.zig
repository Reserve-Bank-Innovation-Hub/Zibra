// SPDX-License-Identifier: Apache-2.0

//! The ELF spelling of the C standard streams.
//!
//! An ELF C library (glibc, musl) exports `stdin`, `stdout` and `stderr` as
//! data objects that hold the `FILE *`. Reading one is a load from the library's
//! own object — the same load the hand-written units performed when they
//! declared these names as `extern var`, which is why the native symbol table
//! stays exactly as it was.
const std = @import("std");
const assert = std.debug.assert;
const Stream = @import("stdio.zig").Stream;

extern var stdin: ?*anyopaque;
extern var stdout: ?*anyopaque;
extern var stderr: ?*anyopaque;

/// The C library's stream for `which`, read from its data object.
pub fn stream(which: Stream) ?*anyopaque {
    assert(@sizeOf(Stream) == 1);
    const handle = switch (which) {
        .stdin => stdin,
        .stdout => stdout,
        .stderr => stderr,
    };
    // The C library opens all three streams before `main` runs; a null object
    // would mean the program never got a C runtime, not a stream to write to.
    assert(handle != null);
    return handle;
}
