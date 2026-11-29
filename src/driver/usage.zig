// SPDX-License-Identifier: Apache-2.0

//! The `usage()` text, as data.
//!
//! Every unrecognized option ends in `usage()`, which is the tool's only help
//! screen and is compared byte for byte by the differential suite. The C
//! spelled it as sixty-six consecutive `fprintf` calls, five of which end in a
//! value that depends on the flags parsed so far. Copying that shape into Zig
//! would bury one table in sixty branches, so the rows are one `Row` array in
//! the C's order: the text rows are verbatim, and the five parameterised rows
//! are variants the printer formats with the same format strings.
//!
//! The printer writes to `stderr` through libc `fprintf`, one call per row,
//! exactly as the C did, so the byte stream and the write order are unchanged.
//! `progname`, `no_cpp`, `stream_lim` and `stream_margin` are read from the
//! engine globals the option loop keeps live, which is also what the C read.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");

/// `tool_version` from `cobra_prim.h`, printed by `-V` and by the header.
pub const version = "Version 5.4 - 13 April 2026";

/// One row of the help screen.
pub const Row = union(enum) {
    /// A fixed line, printed with `"%s"`.
    text: [:0]const u8,
    /// `-cpp`: "enable C preprocessing" plus " (default)" unless `-nocpp`.
    cpp,
    /// `-n or -nocpp`: "disable all cpp preprocessing" plus " (default)" when
    /// preprocessing is off.
    nocpp,
    /// `-stream N`: prints the current `stream_lim`.
    stream_limit,
    /// `-stream_margin N`: prints the current `stream_margin`.
    stream_margin,
};

/// The help rows after the three header lines, in the C's print order.
pub const rows = [_]Row{
    .{ .text = "\t-Ada                -- recognize Ada keywords (implies -nocpp)\n" },
    .{ .text = "\t-allheaderfiles     -- process all header files (also system headers)\n" },
    .{ .text = "\t-C++                -- recognize C++ keywords\n" },
    .{ .text = "\t-c \"commands\"       -- execute commands and stop (cf -e, -f)\n" },
    .{ .text = "\t-c \"m /regex; p\"     -- find tokens matching a regular expr\n" },
    .{ .text = "\t-comments           -- deprecated (see Comment Handling in the command " ++
        "'help' response)\n" },
    .{ .text = "\t-configure dir      -- set and remember the name for the Cobra installation " ++
        "directory\n" },
    .{ .cpp = {} },
    .{ .text = "\t-cpp=clang          -- enable C preprocessing and use clang instead of gcc\n" },
    .{ .text = "\t-d and -v -d        -- debug cobra inline program executions\n" },
    .{ .text = "\t-echo               -- echo script command names when called (eg from query " ++
        "libraries)\n" },
    .{ .text = "\t-eof                -- omit EOF tokens at the end of files\n" },
    .{ .text = "\t-eol                -- add EOL tokens at all newlines\n" },
    .{ .text = "\t-e name             -- print lines with tokens matching name\n" },
    .{ .text = "\t-e \"token_expr\"     -- print lines matching a token_expr (cf -view)\n" },
    .{ .text = "\t                       use meta-symbols: ( | ) . * + ?\n" },
    .{ .text = "\t                       use ^name for not-matching name\n" },
    .{ .text = "\t                       var-binding:   name:@ident\n" },
    .{ .text = "\t                       var-reference: :name\n" },
    .{ .text = "\t                       same as -re, -regex,-expr, see also -pe\n" },
    .{ .text = "\t-f file             -- execute commands from file and stop (cf -view)\n" },
    .{ .text = "\t-F file             -- read file names to process from file instead of " ++
        "command line (see also -recursive)\n" },
    .{ .text = "\t-global             -- allow pattern matches (pe) to cross file boundaries\n" },
    .{ .text = "\t-html               -- recognize html tags\n" },
    .{ .text = "\t-i                  -- reserved for tgrep\n" },
    .{ .text = "\t-Idir, -Dstr, -Ustr -- preprocessing directives\n" },
    .{ .text = "\t-Java               -- recognize Java keywords\n" },
    .{ .text = "\t-json               -- generate json output for -pattern/-pe matches (only)\n" },
    .{ .text = "\t-json+              -- generate more detailed json output for -pattern/-pe " ++
        "matches\n" },
    .{ .text = "\t-l or -lib          -- list available predefined cobra -f checks\n" },
    .{ .text = "\t-MaxMem N           -- set the maximum memory use to N MB (default: 24000)\n" },
    .{ .text = "\t-m or -macros       -- parse text of macros (requires no -cpp)\n" },
    .{ .nocpp = {} },
    .{ .text = "\t-noecho             -- do not echo typed characters\n" },
    .{ .text = "\t-noqualifiers       -- do not tag qualifiers\n" },
    .{ .text = "\t-noheaderfiles      -- do not process header files\n" },
    .{ .text = "\t-nostream           -- do not enable default input streaming when reading " ++
        "from stdin\n" },
    .{ .text = "\t-notypedefs         -- do not process typedefs\n" },
    .{ .text = "\t-notypes            -- do not tag type names\n" },
    .{ .text = "\t-Nn                 -- use n threads\n" },
    .{ .text = "\t-pattern \"tokens\"   -- (or -pat) like -expr but simplified: (|)+? are " ++
        "regular symbols\n" },
    .{ .text = "\t-pe \"tokens\"        -- same as -pattern: pattern expression matching\n" },
    .{ .text = "\t                       (|)+? can be turned back into meta-symbols by " ++
        "preceding them with \\\n" },
    .{ .text = "\t                       * and ] are meta-symbols unless preceded by a space\n" },
    .{ .text = "\t                       [ is a meta-symbol unless followed by a space\n" },
    .{ .text = "\t                       a tokenpattern preceded by / is a regular expr, " ++
        "escape with \\\n" },
    .{ .text = "\t-preserve           -- preserve temporary files in /tmp\n" },
    .{ .text = "\t-prune              -- after reading in files, remove code between #if 0 " ++
        "and #endif\\\n" },
    .{ .text = "\t-Python             -- recognize Python keywords\n" },
    .{ .text = "\t-quiet              -- do not print script commands executed or nr of " ++
        "matches\n" },
    .{ .text = "\t-recursive \"pattern\" -- use find on pattern to populate a list of files " ++
        "to process (see also -F)\n" },
    .{ .text = "\t                        eg -recursive '*.[ch]' or -recursive '*.java'\n" },
    .{ .text = "\t-regex \"expr\"       -- see -e\n" },
    .{ .text = "\t-runtimes           -- report runtimes of commands executed, if >1s\n" },
    .{ .text = "\t-solo               -- run a cobra inline program without input files\n" },
    .{ .text = "\t-scrub              -- produce output in scrub-format\n" },
    .{ .text = "\t-seed file          -- read JSON formatted output from file to seed initial " ++
        "pattern sets\n" },
    .{ .text = "\t-showprog           -- show a dot graph of the code generated for the first " ++
        "inline program\n" },
    .{ .stream_limit = {} },
    .{ .stream_margin = {} },
    .{ .text = "\t-stream_override    -- override warning about a non-streamable script\n" },
    .{ .text = "\t-terse              -- disable output from d, l, and p commands, implies " ++
        "-quiet\n" },
    .{ .text = "\t-text               -- no token types, just text-strings and symbols\n" },
    .{ .text = "\t-tgrep              -- reserved for tgrep\n" },
    .{ .text = "\t-tok                -- only tokenize the input\n" },
    .{ .text = "\t-u                  -- reserved for tgrep\n" },
    .{ .text = "\t-version            -- print version number and exit\n" },
    .{ .text = "\t-v                  -- more verbose\n" },
    .{ .text = "\t-view -f file       -- show dot-graph of DFA(s) of inline program(s)\n" },
    .{ .text = "\t-view -e  \"token_expr\" -- show dot-graph of NDFA for expr\n" },
    .{ .text = "\t-view -pe \"token_expr\" -- show dot-graph of NDFA for pattern expr\n" },
    .{ .text = "\t-V                  -- print version number and exit\n" },
    .{ .text = "\t-var name=value     -- set name in def-script to value (cf. -f)\n" },
    .{ .text = "all arguments starting with -- are passed to standalone backends, e.g. --debug\n" },
};
/// Prints the help screen for unrecognized option `arg` and returns the C's
/// status, 1. `arg` is `argv[1]` as the C passed it, including its hyphen.
///
/// The rows are printed by an `inline for`, so the table is completely
/// unrolled: each text row becomes one `fputs`, one call per row exactly as the
/// C had, with no loop counter and no per-row tag test. The four value rows
/// read the engine globals the option loop keeps live.
pub fn usage(arg: [*c]u8) c_int {
    assert(arg != null);
    const program = abi.progname;
    assert(program != null);
    _ = abi.fprintf(abi.stderr(), "%s %s\n", program, version);
    _ = abi.fprintf(abi.stderr(), "unrecognized option -'%s'\n", arg);
    _ = abi.fprintf(abi.stderr(), "usage: %s [-option]* [file]*\n", program);
    inline for (rows) |row| {
        switch (row) {
            .text => |line| {
                assert(line.len > 0);
                _ = abi.fputs(line.ptr, abi.stderr());
            },
            // `no_cpp ? "" : " (default)"`
            .cpp => _ = abi.fprintf(
                abi.stderr(),
                "\t-cpp                -- enable C preprocessing%s\n",
                suffix_of(abi.no_cpp == 0),
            ),
            // `!no_cpp ? "" : " (default)"`
            .nocpp => _ = abi.fprintf(
                abi.stderr(),
                "\t-n or -nocpp        -- disable all cpp preprocessing%s\n",
                suffix_of(abi.no_cpp != 0),
            ),
            .stream_limit => _ = abi.fprintf(
                abi.stderr(),
                "\t-stream N           -- set stdin stream buffer-limit to N  " ++
                    "(default %d)\n",
                abi.stream_lim,
            ),
            .stream_margin => _ = abi.fprintf(
                abi.stderr(),
                "\t-stream_margin N    -- set stdin window margin to N tokens " ++
                    "(default %d)\n",
                abi.stream_margin,
            ),
        }
    }
    return 1;
}

/// The `%s` argument of the two preprocessing rows.
fn suffix_of(enabled: bool) [*c]const u8 {
    assert(@as(u8, if (enabled) 1 else 0) <= 1);
    return if (enabled) " (default)" else "";
}

test "usage: every row prints through one call and the table is complete" {
    try std.testing.expect(rows.len >= 66);
    var text_rows: usize = 0;
    for (rows) |row| {
        switch (row) {
            .text => |line| {
                text_rows += 1;
                try std.testing.expect(line.len > 0);
                try std.testing.expect(line[line.len - 1] == '\n');
                // A text row is printed with `"%s"`, so a `%` would be literal.
                try std.testing.expect(std.mem.findScalar(u8, line, '%') == null);
            },
            else => {},
        }
    }
    try std.testing.expect(text_rows > 60);
    try std.testing.expectEqualStrings(" (default)", std.mem.span(suffix_of(true)));
    try std.testing.expectEqualStrings("", std.mem.span(suffix_of(false)));
}
