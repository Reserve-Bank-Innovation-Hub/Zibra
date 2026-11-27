//! Remove only copied repository metadata; source revisions must be recorded first.
const std = @import("std");
pub fn main() !void {
    for ([_][]const u8{ "translate-c", "aro" }) |name| {
        var path: [128]u8 = undefined;
        const evidence = try std.fmt.bufPrint(&path, "evidence/{s}-revision.txt", .{name});
        var bytes: [64]u8 = undefined;
        const hash = try std.fs.cwd().readFile(evidence, &bytes);
        if (hash.len != 41) return error.MissingPinnedRevision;
        for (hash[0..40]) |c| if (!std.ascii.isHex(c)) return error.InvalidPinnedRevision;
        const metadata = try std.fmt.bufPrint(&path, "tooling/packages/{s}/.git", .{name});
        try std.fs.cwd().deleteTree(metadata);
    }
}
