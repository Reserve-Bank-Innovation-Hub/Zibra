// SPDX-License-Identifier: Apache-2.0

//! Remove only copied repository metadata; source revisions must be recorded first.
const std = @import("std");
const assert = std.debug.assert;

/// Vendored packages whose copied `.git` directories are removed, in this order.
const packages = [_][]const u8{ "translate-c", "aro" };
/// A recorded revision file holds exactly 40 hexadecimal digits and a newline.
const revision_digits = 40;
/// Path buffers are fixed: package names are compile-time constants.
const path_bytes_max = 128;

pub fn main(init: std.process.Init) !void {
    // Each package is verified and cleaned before the next one is checked.
    for (packages) |name| {
        try check_revision(init.io, name);
        try delete_metadata(init.io, name);
    }
}

/// Fails unless docs/evidence/<name>-revision.txt records a pinned revision.
fn check_revision(io: std.Io, name: []const u8) !void {
    assert(name.len > 0);
    var path_buffer: [path_bytes_max]u8 = undefined;
    const evidence = try std.fmt.bufPrint(&path_buffer, "docs/evidence/{s}-revision.txt", .{name});
    var bytes: [64]u8 = undefined;
    const revision = try std.Io.Dir.cwd().readFile(io, evidence, &bytes);
    assert(revision.len <= bytes.len);
    if (revision.len != revision_digits + 1) return error.MissingPinnedRevision;
    for (revision[0..revision_digits]) |digit| {
        if (!std.ascii.isHex(digit)) return error.InvalidPinnedRevision;
    }
}

/// Deletes tooling/packages/<name>/.git and nothing else.
fn delete_metadata(io: std.Io, name: []const u8) !void {
    // A separator in the name could direct the deletion outside the package.
    assert(name.len > 0 and std.mem.findScalar(u8, name, '/') == null);
    var path_buffer: [path_bytes_max]u8 = undefined;
    const metadata = try std.fmt.bufPrint(&path_buffer, "tooling/packages/{s}/.git", .{name});
    assert(std.mem.startsWith(u8, metadata, "tooling/packages/"));
    assert(std.mem.endsWith(u8, metadata, "/.git"));
    try std.Io.Dir.cwd().deleteTree(io, metadata);
}
