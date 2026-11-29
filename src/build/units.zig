// SPDX-License-Identifier: Apache-2.0

//! The three modules the language registry and the rewritten units share.
//!
//! A Zig file belongs to one module, so a file two artifacts must both import
//! has to be a module of its own:
//!
//! | module | root | who imports it |
//! |---|---|---|
//! | `zibra_token_class` | `src/lang/token_class.zig` | the registry, the lexer, the profile |
//! | `zibra_profile` | `src/lex/profile.zig` | the descriptors, the lexer, the tests |
//! | `zibra_compat` | `src/compat/compat.zig` | every unit that names a C stream or an assertion |
//!
//! The pattern units (`zibra_pattern`) and the lexer (`zibra_lex`) are wired in
//! `build.zig` because their roots are entry points; these three are data,
//! types and C-library seams, and every builder that compiles `src/` code needs
//! them attached, which is what `attach` is for.
//!
//! `zibra_compat` is here rather than in the engine because the auxiliary
//! checkers (`src/apps/`) and the standalone utilities print through the same
//! C streams and call the same assertion entry point, and a checker module root
//! cannot reach `src/compat/` by a relative path.

const std = @import("std");
const assert = std.debug.assert;

/// The shared modules for one target and optimisation mode.
pub const Units = struct {
    profile: *std.Build.Module,
    classes: *std.Build.Module,
    compat: *std.Build.Module,
};

/// Creates the shared modules.
pub fn add(
    b: *std.Build,
    target: std.Build.ResolvedTarget,
    optimize: std.builtin.OptimizeMode,
) Units {
    assert(b.graph.zig_exe.len > 0);
    const classes = b.createModule(.{
        .root_source_file = b.path("src/lang/token_class.zig"),
        .target = target,
        .optimize = optimize,
    });
    const profile = b.createModule(.{
        .root_source_file = b.path("src/lex/profile.zig"),
        .target = target,
        .optimize = optimize,
    });
    profile.addImport("zibra_token_class", classes);
    const compat = add_compat(b, target, optimize);
    assert(profile.root_source_file != null);
    return .{ .profile = profile, .classes = classes, .compat = compat };
}

/// Creates the compat seam for one target and optimisation mode.
///
/// The C streams and the C assertion entry point are libc symbols, so the
/// module links libc. A builder whose graph cannot see the engine's copy (the
/// C reference trace) creates its own: the seam is one file of declarations
/// plus three accessors, holds no state and exports nothing, so two instances
/// cannot collide.
pub fn add_compat(
    b: *std.Build,
    target: std.Build.ResolvedTarget,
    optimize: std.builtin.OptimizeMode,
) *std.Build.Module {
    assert(b.graph.zig_exe.len > 0);
    const compat = b.createModule(.{
        .root_source_file = b.path("src/compat/compat.zig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });
    assert(compat.root_source_file != null);
    return compat;
}

/// Lets `module` import all three. Every module that reaches `src/lang/` or
/// names a C stream needs this; a module that does neither is unaffected.
pub fn attach(module: *std.Build.Module, units: Units) void {
    assert(units.profile.root_source_file != null);
    assert(units.classes.root_source_file != null);
    assert(units.compat.root_source_file != null);
    module.addImport("zibra_profile", units.profile);
    module.addImport("zibra_token_class", units.classes);
    module.addImport("zibra_compat", units.compat);
}
