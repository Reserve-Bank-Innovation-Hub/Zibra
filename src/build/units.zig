// SPDX-License-Identifier: Apache-2.0

//! The two modules the language registry and the rewritten units share.
//!
//! A Zig file belongs to one module, so a file two artifacts must both import
//! has to be a module of its own:
//!
//! | module | root | who imports it |
//! |---|---|---|
//! | `zibra_token_class` | `src/lang/token_class.zig` | the registry, the lexer, the profile |
//! | `zibra_profile` | `src/lex/profile.zig` | the descriptors, the lexer, the tests |
//!
//! The pattern units (`zibra_pattern`) and the lexer (`zibra_lex`) are wired in
//! `build.zig` because their roots are entry points; these two are data and
//! types, and every builder that compiles `src/lang/` or `src/lex/` needs them
//! attached, which is what `attach` is for.

const std = @import("std");
const assert = std.debug.assert;

/// The shared modules for one target and optimisation mode.
pub const Units = struct {
    profile: *std.Build.Module,
    classes: *std.Build.Module,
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
    assert(profile.root_source_file != null);
    return .{ .profile = profile, .classes = classes };
}

/// Lets `module` import both. Every module that reaches `src/lang/` needs this;
/// a module that does not is unaffected.
pub fn attach(module: *std.Build.Module, units: Units) void {
    assert(units.profile.root_source_file != null);
    assert(units.classes.root_source_file != null);
    module.addImport("zibra_profile", units.profile);
    module.addImport("zibra_token_class", units.classes);
}
