// SPDX-License-Identifier: Apache-2.0

//! The `ps help` text.
//!
//! `help` dispatches `? ps` here before printing the summary. The C prints
//! seventeen literal lines; they are data, so each is one call to the shared
//! literal-line helper.

const std = @import("std");
const assert = std.debug.assert;
const line = @import("help_output.zig").line;

/// `ps_help`: prints the pattern-set command help.
pub export fn ps_help() callconv(.c) void {
    line("ps caption n message\t# add (or replace) a caption to an existing " ++
        "pattern set 'n'\n");
    line("ps convert n\t\t# convert a pattern set 'n' into basic token markings\n");
    line("ps create n\t\t# convert basic token markings into a pattern set named 'n'\n");
    line("ps delete n\t\t# delete pattern set 'n'\n");
    line("ps list [n]\t\t# list a specific or all pattern sets, and their membership\n");
    line("ps rename n newname\t# renames an existing pattern set n to newname\n");
    line("ps json\tn\t\t# show matches from set n in json format\n");
    line("ps n1 = n2 & n3         # define n1 as the intersection of n2 and n3\n");
    line("ps n1 = n2 + n3         # define n1 as the union of n2 and n3\n");
    line("ps n1 = n2 - n3         # define n1 as the difference of n2 and n3\n");
    line("ps n1 = n2 * n3         # matches in n2 that contain at least one match in n3\n");
    line("ps n1 = n2 m n3         # matches where the start of n3 meets the end of n2\n");
    line("ps n1 = n2 < n3         # matches in n2 that precede those in n3\n");
    line("ps n1 = n2 > n3         # matches in n2 that follow those in n3\n");
    line("ps n1 = n2 with (expr)\t# define n1 as the subset of n2 with only matches " ++
        "that comply with the token expression\n");
    line("ps n1 = n2 with \"constraint\"\t# define n1 as the subset of n2 with only " ++
        "matches that contain the string 'constraint'\n");
    line("ps help\t\t\t# print this message\n");
    assert(@sizeOf(u8) == 1);
}
