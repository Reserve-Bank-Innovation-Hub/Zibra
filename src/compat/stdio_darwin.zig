// SPDX-License-Identifier: Apache-2.0

//! The Darwin spelling of the C standard streams.
//!
//! libSystem exports the three streams as `__stdinp`, `__stdoutp` and
//! `__stderrp` — data objects holding the `FILE *`, like the ELF ones — and
//! exports no `stdin`/`stdout`/`stderr`, which is why an ELF-spelled reference
//! does not link on macOS. The accessor reads the object on every call for the
//! same reason the ELF one does: `freopen` may replace the stream.
const std = @import("std");
const assert = std.debug.assert;
const Stream = @import("stdio.zig").Stream;
extern var __stdinp: ?*anyopaque;
extern var __stdoutp: ?*anyopaque;
extern var __stderrp: ?*anyopaque;

/// libSystem's stream for `which`, read from its data object.
pub fn stream(which: Stream) ?*anyopaque {
    assert(@sizeOf(Stream) == 1);
    const handle = switch (which) {
        .stdin => __stdinp,
        .stdout => __stdoutp,
        .stderr => __stderrp,
    };
    // libSystem opens all three streams before `main` runs; a null object would
    // mean the program never got a C runtime, not a stream to write to.
    assert(handle != null);
    return handle;
}
