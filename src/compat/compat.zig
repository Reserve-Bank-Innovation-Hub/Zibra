// SPDX-License-Identifier: Apache-2.0

//! The C library seams the engine cannot spell portably.
//!
//! Two things the hand-written tree reached for directly are not the same on
//! every target: the three standard streams are data objects on ELF, other data
//! objects on Darwin and a function call on the Windows UCRT, and the assertion
//! entry point is `__assert_fail` on ELF, `__assert_rtn` on Darwin and absent
//! from the UCRT. `stdio.zig` and `assert_fail.zig` each name the difference in
//! one place; this file is the module root the build attaches as `zibra_compat`.
//!
//! The ELF behaviour is the native one and is unchanged: `stdio.zig` reads the
//! C library's own `stdin`/`stdout`/`stderr` objects and `assert_fail.zig` calls
//! the C library's own `__assert_fail`, so the native symbol table holds the
//! same references in the same form.

pub const stdio = @import("stdio.zig");
pub const assert_fail = @import("assert_fail.zig").fail;
