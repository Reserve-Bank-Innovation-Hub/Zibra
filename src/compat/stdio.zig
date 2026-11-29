// SPDX-License-Identifier: Apache-2.0

//! The three C standard streams, named once per target.
//!
//! Cobra's diagnostics, listings and DOT output all pass a C `FILE *` to the C
//! library, and each C library names the three standard streams differently.
//! An ELF library exports the data objects `stdin`, `stdout` and `stderr`, each
//! of which *holds* its `FILE *`; Darwin exports `__stdinp`, `__stdoutp` and
//! `__stderrp` with that same meaning under another spelling; the Windows UCRT
//! exports no object at all — `__acrt_iob_func(descriptor)` *returns* the stream
//! for descriptor 0, 1 or 2. The hand-written units declared the ELF names
//! themselves, so every Windows and Darwin link had no `stderr` to bind.
//!
//! This module is the one place that names them. A caller asks for a stream and
//! hands the answer to the same libc call it passed the object to before; no
//! call site caches the pointer. Caching would be wrong twice over: `freopen`
//! may replace a stream mid-run, and on ELF the read has to stay a reference to
//! the C library's own object so the native symbol table is unchanged.
//!
//! The C library initialises all three streams before `main` runs, so a null
//! answer here is an invariant violation: it is asserted, never returned as a
//! null `FILE *` for the caller to pass on. There is no allocation and no state,
//! so the accessors cannot fail in any other way.

const std = @import("std");
const assert = std.debug.assert;
const builtin = @import("builtin");

/// Which standard stream to read.
pub const Stream = enum {
    /// Descriptor 0: the interactive editor and Cobra's `-` file argument.
    stdin,
    /// Descriptor 1: results, listings, DOT and JSON output.
    stdout,
    /// Descriptor 2: the diagnostics and the usage texts.
    stderr,
};

/// The `FILE *` of `which`, as the target's C library holds it.
///
/// The target is chosen at comptime, so a Linux build never names the UCRT
/// entry point and a Windows build never names the ELF objects.
pub fn stream(which: Stream) ?*anyopaque {
    const handle = if (comptime builtin.os.tag == .windows)
        @import("stdio_windows.zig").stream(which)
    else if (comptime builtin.os.tag == .macos)
        @import("stdio_darwin.zig").stream(which)
    else
        @import("stdio_elf.zig").stream(which);
    assert(handle != null);
    return handle;
}

/// `stdin` as `FILE *`: the interactive editor's and `-`'s input.
pub fn stdin() ?*anyopaque {
    return stream(.stdin);
}

/// `stdout` as `FILE *`: where results and listings are written.
pub fn stdout() ?*anyopaque {
    return stream(.stdout);
}

/// `stderr` as `FILE *`: where diagnostics are written.
pub fn stderr() ?*anyopaque {
    return stream(.stderr);
}
