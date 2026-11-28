// SPDX-License-Identifier: Apache-2.0

//! The driver's entry: from `argv` to the translated main's post-option body.
//!
//! `tools/entry_name.zig` renamed the translated `main` to
//! `zibra_engine_entry` so `main.zig` can own the process entry and dispatch
//! `zibra mcp`. This stream moves the *front* of that function — the C's
//! prologue and its option loop — into Zig, and leaves the rest of the
//! translated main where it was. `tools/patch_prep.zig` renames the translated
//! function to `zibra_engine_continue` and prepends a wrapper that calls this
//! module, so the seam is one function with the same name and signature as
//! before.
//!
//! The C's prologue is three steps: copy `argv[0]` into `progname` (the tool's
//! diagnostics name themselves with it), allocate the `Preproc` table with the
//! caller id 112, and fill every slot with the empty string. The option loop
//! then runs in `parse.zig`.
//!
//! The hand-off has two entry states, which is how the C's `goto cwe_mode`
//! stays a jump and not a copy: `148` continues just after the loop, `139`
//! continues at the C's label, which skips `preproc_setdefault`, the backend
//! help check, `set_base` and the taint check exactly as the `goto` did. The
//! remaining `argc`/`argv` are the C's, because the option loop advanced the
//! same pointers.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const options_mod = @import("options.zig");
const parse = @import("parse.zig");

/// `zibra_engine_entry`'s replacement: the C's prologue and option loop, then
/// the translated remainder.
pub fn entry(argc: c_int, argv: [*c][*c]u8, hooks: abi.Hooks) c_int {
    assert(argc >= 1);
    assert(argv != null);
    assert(argv[0] != null);
    assert(@intFromPtr(hooks.continue_main) != 0);
    prologue(argv);
    var options: options_mod.Options = .{};
    var cursor: options_mod.Cursor = .{ .argv = argv, .argc = argc };
    const result = parse.parse(&options, &cursor, &hooks);
    return switch (result) {
        .options_done => hooks.continue_main(
            cursor.argc,
            cursor.argv,
            abi.continue_after_options,
        ),
        .cwe_mode => hooks.continue_main(cursor.argc, cursor.argv, abi.continue_cwe_mode),
        .status => |status| status,
    };
}

/// The C's first three statements: `progname`, then an empty `Preproc` table
/// sized from `N_max`. Both allocations use the C's caller id, 112, so the
/// `-MaxMem` accounting the differential suite compares is unchanged.
fn prologue(argv: [*c][*c]u8) void {
    assert(argv != null);
    assert(argv[0] != null);
    const name = argv[0];
    const copied: [*c]u8 = @ptrCast(@alignCast(abi.emalloc(abi.strlen(name) + 1, 112).?));
    assert(copied != null);
    _ = abi.strcpy(copied, name);
    abi.progname = copied;
    assert(abi.N_max > 0);
    const slots: usize = @intCast(abi.N_max);
    const table: [*c][*c]u8 = @ptrCast(@alignCast(abi.emalloc(
        slots * @sizeOf([*c]u8),
        112,
    ).?));
    assert(table != null);
    var index: usize = 0;
    while (index < slots) : (index += 1) table[index] = @constCast("");
    abi.Preproc = table;
}
