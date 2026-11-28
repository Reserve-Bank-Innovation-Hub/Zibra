// SPDX-License-Identifier: Apache-2.0

//! Module root for the helpers every hand-written checker shares.
//!
//! Each checker is its own module (`src/apps/<name>.zig`) because each is its
//! own program, and a Zig file may belong to only one module. The walking and
//! printing helpers they all need therefore live here, in one module every
//! checker imports as `zibra_checkers`, so a helper exists once.
//!
//! `emit.zig` is the two printing helpers the C checkers share
//! (`cobra_tag`, `cobra_range`), written out rather than reached through the
//! translated `cobra_prim` unit.
//!
//! `limits.zig` is the checker family's one file of capacities.
//!
//! `token.zig` is the C `c_api.h` macros (`NEXT`, `MATCH`, `TYPE`, `FIND`) and
//! the `cobra_*` accessors spelled as ordinary Zig functions over the same
//! globals. The checkers are C code ported one program at a time; keeping the
//! cursor semantics in one file is what makes "read the token list the way the
//! C did" a single thing to test.

pub const token = @import("checker/token.zig");
pub const emit = @import("checker/emit.zig");
pub const limits = @import("checker/limits.zig");
