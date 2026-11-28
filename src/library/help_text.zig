// SPDX-License-Identifier: Apache-2.0

//! The fixed text of the `help` command: the summary that follows the answer
//! table.
//!
//! The C prints these lines with ~98 literal `printf` calls. They are data, not
//! logic, so each line is one entry of a compile-time table and `emit_all`
//! writes them with the same format and the same arguments. The seven parts
//! are the generated unit's own split, kept so the text can be diffed against
//! it line by line.

const std = @import("std");
const assert = std.debug.assert;
const help_output = @import("help_output.zig");

/// One summary line: a plain literal, a two-field row, or the `quit` row.
pub const Entry = union(enum) {
    plain: [:0]const u8,
    row2: [2][:0]const u8,
    row3: struct {
        letter: c_int,
        name: [:0]const u8,
        detail: [:0]const u8,
    },
};

/// Writes every summary line, in order.
pub fn emit_all() void {
    assert(parts.len == 7);
    for (parts) |part| emit(part);
    assert(parts[0].len > 0);
}

/// Writes one part of the summary.
fn emit(part: []const Entry) void {
    assert(part.len > 0);
    assert(part.len <= 32);
    for (part) |entry| {
        switch (entry) {
            .plain => |text| help_output.line(text),
            .row2 => |row| help_output.row2(row[0], row[1]),
            .row3 => |row| help_output.row3(row.letter, row.name, row.detail),
        }
    }
}

const parts = [_][]const Entry{
    &part_1, &part_2, &part_3, &part_4, &part_5, &part_6, &part_7,
};

/// Summary lines 1 of 7.
const part_1 = [_]Entry{
    .{ .row3 = .{ .letter = @as(c_int, 'q'), .name = "quit", .detail = "         end cobra" ++
        " session" } },
    .{ .plain = "\n" },
    .{ .row2 = .{ ">n", "        save marks and ranges in set n: 1..3" } },
    .{ .row2 = .{ ">=n", "        same as >n" } },
    .{ .row2 = .{ "<n", "        restore marks and ranges from set n: 1..3" } },
    .{ .row2 = .{ "<=n", "        same as <n" } },
    .{ .row2 = .{ "<|n", "        or <+n, add marks and ranges from set n (union)" } },
    .{ .row2 = .{ "<&n", "        or <*n, keep only marks and ranges also in set n (intersect)" } },
    .{ .row2 = .{ "<^n", "        or <-n, keep only marks and ranges not in set n (subtract)" } },
    .{ .row2 = .{ ": s", "        execute the script named s (cf cmdline arg -f)" } },
    .{ .row2 = .{ ". f", "        same as 'import f'" } },
    .{ .row2 = .{ "import f", "        load and execute commands from file f (cf cmdline arg" ++
        " -f)" } },
    .{ .row2 = .{ "! c", "        execute command(s) c in a background shell" } },
    .{ .row2 = .{ "%{  ...  %}", "     execute an inline Cobra program" } },
    .{ .row2 = .{ "def ... end", "     define a named script" } },
    .{ .plain = "\nAdditional commands that cannot be abbreviated:\n" },
};

/// Summary lines 2 of 7.
const part_2 = [_]Entry{
    .{ .row2 = .{ "cfg", "fct         show control-flow graph for function fct (cf fcg)" } },
    .{ .row2 = .{ "comments", "            switch to the comments token sequence (cf source)" } },
    .{ .row2 = .{ "context", "fct         show callers and callees of function fct" } },
    .{ .row2 = .{ "cpp", "off|on    disable/re-enable preprocessing" } },
    .{ .row2 = .{ "default", "c         set c as the default command on empty line (eg 'default" ++
        " !date'" } },
    .{ .row2 = .{ "fcts", "          mark all fct definitions" } },
    .{ .row2 = .{ "fcg", "[f|*] [g] show fct call graph [from fct f] [to fct g]" } },
    .{ .row2 = .{ "ff", "fct         find and display function fct" } },
    .{ .row2 = .{ "ft", "t         mark the definition of structure type t" } },
    .{ .row2 = .{ "json", "[msg]     print results of a pattern search (pe) in json format" } },
    .{ .row2 = .{ "ncore", "n         set the number of cores to use to n" } },
    .{ .row2 = .{ "quiet", "on|off    more/less verbose in script executions" } },
    .{ .row2 = .{ "save", "n         alternative syntax for: >n" } },
    .{ .row2 = .{ "re", "expr      match a token expression (cf commandline option -e expr)" } },
    .{ .row2 = .{ "pat", "[Name:] pattern   match a pattern (optionally stored in set 'Name')" } },
    .{ .row2 = .{ "pe", "[Name:] pattern   same as pat or pattern (pe=pattern expression)" } },
};

/// Summary lines 3 of 7.
const part_3 = [_]Entry{
    .{ .row2 = .{ "pe", "A: B [+-&] C pe set union, difference, or intersection of B and C," ++
        " stored in A" } },
    .{ .row2 = .{ "restore", "n         alternative syntax for: <n" } },
    .{ .row2 = .{ "seed", "fnm       seed markings by reading JSON formatted Cobra output file" ++
        " fnm" } },
    .{ .row2 = .{ "setlinks", "          set .bound field for if/else/switch/case/break stmnts" } },
    .{ .row2 = .{ "source", "            switch to the source code token sequence (cf" ++
        " comments)" } },
    .{ .row2 = .{ "stream", "[mode=text] [limit=N] [margin=N] when streaming input from stdin" } },
    .{ .row2 = .{ "terse", "on|off    enable/disable display of details with d/l/p" } },
    .{ .row2 = .{ "ticks", "on|off    lone ticks as tokens (Zibra extension)" } },
    .{ .row2 = .{ "track", "start fnm|stop temporarily divert all output to fnm" } },
    .{ .row2 = .{ "unmark", "p [p2]    alternative syntax for: mark no p [p2]" } },
    .{ .row2 = .{ "verbose", "on|off    increas/decrease verbosity" } },
    .{ .row2 = .{ "view", "          list known command script names (also 'scripts')" } },
    .{ .row2 = .{ "=", "[string [(expr)]    print nr of matches, with optional string/expr" } },
    .{ .plain = "\nFile Browsing\n" },
    .{ .plain = "  B file.c\t\tbrowse file.c, starting at line 1\n" },
    .{ .plain = "  B file.c N\t\tbrowse file.c, starting at line N\n" },
    .{ .plain = "  B N\t\t\tcontinue browsing, moving to line N\n" },
};

/// Summary lines 4 of 7.
const part_4 = [_]Entry{
    .{ .plain = "  B\t\t\tcontinue browsing, advancing 20 lines\n" },
    .{ .plain = "  V file [N]\t\tview the file with a popup tcl/tk window\n" },
    .{ .plain = "  F\t\t\tlist all currently open files\n" },
    .{ .plain = "  F name\t\tprint the full name of filenames containing name\n" },
    .{ .plain = "  G expr\t\tgrep -e \"expr\" in the source of all current files\n" },
    .{ .plain = "\nQualifiers\n" },
    .{ .plain = "  in the above list [q] refers to an option qualifier, see below\n" },
    .{ .plain = "  p, and p2 can be strings or regular expressions\n" },
    .{ .plain = "  regular expressions must start with a forward slash '/'\n" },
    .{ .plain = "  n, n1, and n2 are integer numbers, and s is a string\n" },
    .{ .plain = "  qualifiers [q] can be:\n" },
    .{ .plain = "    no  -- to find non-matches (supported in: contains and mark)\n" },
    .{ .plain = "    ir  -- restrict to matching in ranges (supported in: mark, stretch)\n" },
    .{ .plain = "    &   -- (or 'and') restrict to marks that also match a new pattern (mark)\n" },
    .{ .plain = "    top -- restrict to matching at same nesting level as mark (contains," ++
        " stretch)\n" },
    .{ .plain = "    up  -- restrict to matching one nesting level up as mark (contains," ++
        " stretch)\n" },
};

/// Summary lines 5 of 7.
const part_5 = [_]Entry{
    .{ .plain = "\nToken Patterns\n" },
    .{ .plain = "  token-names can be identifiers, operators, keywords, or tokens\n" },
    .{ .plain = "\nToken Types\n" },
    .{ .plain = "  names starting with @ are considered typenames, with the following meaning:\n" },
    .{ .plain = "    @cpp (preprocessor directive)\n" },
    .{ .plain = "    @modifier  (long, short, signed, unsigned)\n" },
    .{ .plain = "    @qualifier (const, volatile)\n" },
    .{ .plain = "    @storage   (static, extern, register, auto)\n" },
    .{ .plain = "    @type      (int, char, float, double, void)\n" },
    .{ .plain = "    @ident (identifier), @chr, @str (string), @key (C keyword), @oper" ++
        " (operator)\n" },
    .{ .plain = "    @const (or more specific: @const_int, @const_hex, @const_oct, const_flt," ++
        " const_bin),\n" },
    .{ .plain = "    @cmnt (see Comment Handling below)\n" },
    .{ .plain = "  struct, union, and enum are categorized as @key (i.e., keywords)\n" },
    .{ .plain = "  commands can be separated by newlines or semi-colons\n" },
    .{ .plain = "\nComment Handling\n" },
    .{ .plain = "  Comments (counting as white-space) are removed from the main token sequence," ++
        " but\n" },
};

/// Summary lines 6 of 7.
const part_6 = [_]Entry{
    .{ .plain = "  preserved in a separate token sequence. You can switch to that token" ++
        " seqience\n" },
    .{ .plain = "  with the 'comments' command, and switch back to the main sequence with the" ++
        " 'source'\n" },
    .{ .plain = "  command\n" },
    .{ .plain = "  (unless -cpp preprocessing is defined, which removes all comments\n" },
    .{ .plain = "  or when reading streaming input from stdin, which leaves all comments in" ++
        " place\n" },
    .{ .plain = "  all comment tokens keep their filename and linenumber attributes\n" },
    .{ .plain = "  the comment tokens also contain a .bound field that points to the sucessor" ++
        " token in\n" },
    .{ .plain = "  the original source text (which could of course still be another comment)\n" },
    .{ .plain = "  if starting cobra without the -cpp flag and you later enable preprocessing\n" },
    .{ .plain = "  with a 'cpp on' command, the separate token stream is preserved and remains" ++
        " accessible\n" },
    .{ .plain = "\nExpressions\n" },
    .{ .plain = "  expressions are boolean clauses enclosed in round braces\n" },
    .{ .plain = "  e.g.: mark (a <= b && (.lnr < 100 || .fnm == cobra_lib.c))\n" },
    .{ .plain = "  the usual arithmetic and boolean operators can be used.\n" },
    .{ .plain = "  operands can be constants or .len, .curly, .round, .bracket, .fct or .fnm\n" },
    .{ .plain = "\nSpecial Symbols\n" },
};

/// Summary lines 7 of 7.
const part_7 = [_]Entry{
    .{ .plain = "  the symbol $$ refers to the text of the current token,\n" },
    .{ .plain = "  which can be useful with mark ir in scripts\n" },
};
