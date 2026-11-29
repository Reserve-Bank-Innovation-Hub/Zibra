// SPDX-License-Identifier: Apache-2.0

//! The Windows UCRT spelling of the C standard streams.
//!
//! The UCRT exports no stream objects: `__acrt_iob_func(descriptor)` returns the
//! `FILE *` that belongs to descriptor 0, 1 or 2, and it is the same entry point
//! mingw-w64's own `_assert` calls for `stderr`. Nothing to bind, so the ELF
//! declaration has no Windows answer; this is the answer instead. The handle is
//! requested on every call so a replaced stream is observed, exactly as on the
//! other targets.
const std = @import("std");
const assert = std.debug.assert;
const Stream = @import("stdio.zig").Stream;

extern "c" fn __acrt_iob_func(descriptor: c_uint) ?*anyopaque;

/// The UCRT stream for `which`, by its descriptor.
pub fn stream(which: Stream) ?*anyopaque {
    assert(@sizeOf(Stream) == 1);
    const descriptor: c_uint = switch (which) {
        .stdin => 0,
        .stdout => 1,
        .stderr => 2,
    };
    const handle = __acrt_iob_func(descriptor);
    // `__acrt_iob_func` only fails for a descriptor outside 0..2, and the switch
    // above can produce nothing else; a null handle is the runtime failing to
    // start, which must not be passed on as a null stream.
    assert(handle != null);
    return handle;
}
