// SPDX-License-Identifier: Apache-2.0

//! Execute the complete translation pipeline; run this Zig test with Zig 0.17.1.
const std = @import("std");
const assert = std.debug.assert;
const Io = std.Io;
const io = std.testing.io;
const prepare = @import("prepare.zig").prepare;
const lower = @import("lower.zig").lower;
const fix = @import("fix.zig").fix;

test "numeric-extension float conversions preserve pinned C scalar code generation" {
    try run_fixture("docs/evidence/numeric-cast-boundaries",
        \\#include <stdio.h>
        \\#include <stdlib.h>
        \\#include <stddef.h>
        \\int print_args(float v) { return (int)v; }
        \\short val2str(float v) { short result=v; return result; }
        \\size_t eval_aname(float v) { return v; }
        \\int get_var(double v) { return (int)v; }
        \\unsigned int mk_var(float v) { return v; }
        \\int main(void) {
        \\ const char *values[]={"0","-0","0.25","-0.25","0.5","-0.5",
    ++ "\"1.5\",\"-1.5\",\"32767\",\"32768\",\"-32768\",\"-32769\",\"65535\"," ++
        "\"65536\",\"2147483520\",\"2147483647\",\"2147483648\",\"2147483904\"," ++
        "\"-2147483648\",\"-2147483904\",\"4294967040\",\"4294967295\"," ++
        "\"4294967296\",\"9223372036854775807\",\"18446744073709551615\"," ++
        "\"3.402823466e38\",\"-3.402823466e38\",\"1e39\",\"-1e39\",\"1e-50\"," ++
        "\"1.401298464e-45\",\"inf\",\"-inf\",\"nan\"};\n" ++
        \\ for (int i=0;i<(int)(sizeof(values)/sizeof(values[0]));i++) {
        \\  volatile float f=atof(values[i]); volatile double d=atof(values[i]);
        \\  printf("%s %d %d %zu %d %u\n",values[i],print_args(f),
    ++ "val2str(f),eval_aname(f),get_var(d),mk_var(f));\n" ++
        \\ }
        \\ return 0;
        \\}
        \\
    , 34);
    const cast_root = "docs/evidence/numeric-cast-boundaries";
    const cast_diag = "integer part of floating point value out of bounds";
    try require_numeric_negative(cast_root, cast_diag);
}

test "numeric-extension native shifts and signed remainder preserve all count residues" {
    try run_fixture("docs/evidence/numeric-operator-boundaries",
        \\#include <stdio.h>
        \\#include <limits.h>
        \\int eval_prog(int a,int b,int op) { if(op==0) return a<<b; 
    ++ "if(op==1) return a>>b; return a%b; }\n" ++
        \\int main(void) {
        \\ int values[]={0,1,-128,INT_MIN};
        \\ for (int count=-128;count<128;count++) {
        \\  for(int i=0;i<4;i++) {
        \\   volatile int value=values[i], shift=count, positive=3, negative=-3;
        \\   printf("%d %d %d %d %d %d\n",count,value,eval_prog(value,
    ++ "shift,0),eval_prog(value,shift,1),eval_prog(value,positive," ++
        "2),eval_prog(value,negative,2));\n" ++
        \\  }
        \\ }
        \\ return 0;
        \\}
        \\
    , 1024);
    var expected: std.ArrayList(u8) = .empty;
    defer expected.deinit(std.testing.allocator);
    for (0..256) |row| {
        const count: i32 = @as(i32, @intCast(row)) - 128;
        const shift: u5 = @truncate(@as(u32, @bitCast(count)));
        for ([_]i32{ 0, 1, -128, std.math.minInt(i32) }) |value| {
            const row_values = .{
                count,          value,           value << shift, value >> shift, //
                @rem(value, 3), @rem(value, -3),
            };
            try expected.print(std.testing.allocator, "{d} {d} {d} {d} {d} {d}\n", row_values);
        }
    }
    const original = try Io.Dir.cwd().readFileAlloc(io, //
        "docs/evidence/numeric-operator-boundaries/original.stdout", //
        std.testing.allocator, .limited(256 * 1024));
    defer std.testing.allocator.free(original);
    // This oracle is for the explicitly pinned x86_64 reference machine, not
    // a portable C guarantee for undefined overflow or out-of-range shifts.
    try std.testing.expectEqualStrings(expected.items, original);
    try require_numeric_negative("docs/evidence/numeric-operator-boundaries", //
        "integer does not fit in destination type");
}

test "numeric-extension original array increments preserve signed integer boundaries" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const a = arena.allocator();
    const upstream = try Io.Dir.cwd().readFileAlloc(io, "reference/upstream/src/cobra_array.c", a, //
        .limited(1024 * 1024));
    const type_start = std.mem.find(u8, upstream, "typedef struct Arr_var").?;
    const type_end = std.mem.find(u8, upstream, "static Arr_var **arr_vars;").?;
    const declarations = upstream[type_start..type_end];
    const source = try std.mem.concat(a, u8, &.{
        "#include <limits.h>\n#include " ++
            "\"../../../reference/upstream/src/cobra.h\"\n#include " ++
            "\"../../../reference/upstream/src/cobra_prog.h\"\n",
        declarations,
        try extract_function(a, upstream, "static const char *\nlooktyp("),
        \\
        \\static Arr_var storage;
        \\static Arr_el element;
        \\static Arr_var *find_array(const char *name,int ix,int 
        ++ "create) { (void)name; (void)ix; (void)create; return " ++
            "&storage; }\n" ++
            \\static Arr_el *find_array_element(const char *name,const 
        ++ "char *key,int ix) { (void)name; (void)key; (void)ix; return " ++
            "&element; }\n" ++
            \\
        ,
        try extract_function(a, upstream, "int\nincr_aname_el("),
        \\
        \\int main(void) {
        \\ const char *values[]={"0","1","-1","2147483644",
        ++ "\"2147483645\",\"2147483646\",\"2147483647\",\"-2147483648\"," ++
            "\"-2147483647\",\"-2147483646\",\"-2147483645\"};\n" ++
            \\ Lextok token={0}; Rtype key={0},result={0}; token.s="a"; key.s="k"; storage.typ=VAL;
            \\ for(int i=0;i<11;i++) for(int direction=0;direction<2;direction++) {
            \\  element.val=strtol(values[i],0,10);
            \\  for(int step=0;step<4;step++) {
            \\   int ok=incr_aname_el(&token,&key,direction?DECR:INCR,&result,0);
            \\   printf("%d %d %d %d %d %.0f\n",i,direction,step,ok,element.val,(double)result.val);
            \\  }
            \\ }
            \\ return 0;
            \\}
            \\
        ,
    });
    try run_fixture("docs/evidence/numeric-array-boundaries", source, 88);
    var expected: std.ArrayList(u8) = .empty;
    const initials = [_]i32{
        0,          1,           -1,          2147483644,  2147483645,  2147483646, //
        2147483647, -2147483648, -2147483647, -2147483646, -2147483645,
    };
    for (initials, 0..) |initial, index| {
        for (0..2) |direction| {
            var value = initial;
            for (0..4) |step| {
                value = if (direction == 0) value +% 1 else value -% 1;
                // C_TYP is float; formatting rounds its already-converted value.
                const stored: f32 = @floatFromInt(value);
                const float_bits = @as(i64, @intFromFloat(stored)); //
                try expected.print(a, "{d} {d} {d} 1 {d} {d}\n", //
                    .{ index, direction, step, value, float_bits });
            }
        }
    }
    const original = try Io.Dir.cwd().readFileAlloc(io, //
        "docs/evidence/numeric-array-boundaries/original.stdout", a, .limited(256 * 1024));
    try std.testing.expectEqualStrings(expected.items, original);
    try require_numeric_negative("docs/evidence/numeric-array-boundaries", "integer overflow");
}

fn require_numeric_negative(comptime root: []const u8, diagnostic: []const u8) !void {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const a = arena.allocator();
    const cwd = Io.Dir.cwd();
    const zig17 = try std.testing.environ.getAlloc(a, "ZIBRA_ZIG17");
    if (comptime std.mem.endsWith(u8, root, "array-boundaries")) {
        // Keep the historical enum-width repair required to compile this real
        // upstream function. Undo exactly the two new arithmetic repairs so
        // the negative control must execute and fail on their overflow.
        const fixed = try cwd.readFileAlloc(io, root ++ "/translated.zig", a, //
            .limited(2 * 1024 * 1024));
        try std.testing.expectEqual(@as(usize, 1), std.mem.count(u8, fixed, "e.*.val +%= 1;"));
        try std.testing.expectEqual(@as(usize, 1), std.mem.count(u8, fixed, "e.*.val -%= 1;"));
        const addition = try std.mem.replaceOwned(u8, a, fixed, "e.*.val +%= 1;", "e.*.val += 1;");
        const from = "e.*.val -%= 1;";
        const to = "e.*.val -= 1;";
        const original = try std.mem.replaceOwned(u8, a, addition, from, to);
        try cwd.writeFile(io, .{ .sub_path = root ++ "/unrepaired.zig", .data = original });
    }
    const build_args = &.{
        zig17, "build-exe", root ++ "/unrepaired.zig", //
        "-target", "x86_64-linux-musl", "-static",                              "-lc", //
        "-O",      "ReleaseSafe",       "-femit-bin=" ++ root ++ "/unrepaired",
    };
    _ = try command(a, build_args);
    const control_argv = &.{root ++ "/unrepaired"};
    const control = try std.process.run(a, io, .{
        .argv = control_argv, //
        .stdout_limit = .limited(2 * 1024 * 1024),
        .stderr_limit = .limited(2 * 1024 * 1024),
    });
    try cwd.writeFile(io, .{
        .sub_path = root ++ "/unrepaired.stdout", //
        .data = control.stdout,
    });
    try cwd.writeFile(io, .{
        .sub_path = root ++ "/unrepaired.stderr", //
        .data = control.stderr,
    });
    const status = try std.fmt.allocPrint(a, "{any}\n", .{control.term});
    try cwd.writeFile(io, .{
        .sub_path = root ++ "/unrepaired.status", //
        .data = status,
    });
    try std.testing.expectEqualDeep(std.process.Child.Term{ .signal = .ABRT }, control.term);
    try std.testing.expect(std.mem.find(u8, control.stderr, diagnostic) != null);
}

test "executed C and translated Zig agree across goto structured control and local lifetimes" {
    try run_fixture("docs/evidence/control-flow", fixture, 24);
}

test "translated upstream quicksort preserves empty singleton duplicate and extreme arrays" {
    try run_fixture("docs/evidence/qsort-boundaries", qsort_fixture, null);
}

test "actual upstream lexer promotes all 256 bytes and EOF with signed char semantics" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const a = arena.allocator();
    const upstream = try Io.Dir.cwd().readFileAlloc(io, "reference/upstream/src/cobra_lex.c", a, //
        .limited(1024 * 1024));
    const first = std.mem.find(u8, upstream, "static int\nnextchar(int cid)").?;
    const last = std.mem.findPos(u8, upstream, first, "static void\nshow1(").?;
    // Execute the unchanged function text, with the real pinned Pre definition.
    const source = try std.mem.concat(a, u8, &.{
        "#include <stdio.h>\n#include <string.h>\n#include " ++
            "<assert.h>\n#include <limits.h>\n#include " ++
            "\"../../../reference/upstream/src/cobra_pre.h\"\nint " ++
            "Ncore=1;\nstatic Pre storage;\nPre *pre=&storage;\n",
        upstream[first..last],
        \\
        \\int main(void) {
        \\ assert(CHAR_MIN == -128 && CHAR_MAX == 127);
        \\ for (int byte=0; byte<256; byte++) {
        \\  memset(pre,0,sizeof(*pre)); pre->lex_got=1; pre->lex_in[0]=(char)byte;
        \\  int direct=nextchar(0); int line=pre->lex_lineno;
        \\  pushback(byte,0); int pending=pre->lex_pcnt; int after_push=pre->lex_lineno;
        \\  int pushed=nextchar(0);
        \\  printf("%d %d %d %d %d %d %d\n",byte,direct,pushed,
        ++ "pending,pre->lex_pcnt,line,after_push);\n" ++
            \\ }
            \\ memset(pre,0,sizeof(*pre)); pushback(EOF,0); printf("eof %d\n",nextchar(0));
            \\ pre->lex_yyin=-1; printf("read-error %d\n",nextchar(0));
            \\ return 0;
            \\}
            \\
    });
    try run_fixture("docs/evidence/lexer-char-boundaries", source, 258);
    var expected: std.ArrayList(u8) = .empty;
    for (0..256) |byte| {
        const promoted: i32 = if (byte < 128) @intCast(byte) else @as(i32, @intCast(byte)) - 256;
        const newline_flag = @intFromBool(byte == '\n'); //
        try expected.print(a, "{d} {d} {d} 1 0 {d} 0\n", //
            .{ byte, promoted, promoted, newline_flag });
    }
    try expected.appendSlice(a, "eof -1\nread-error -1\n");
    const actual = try Io.Dir.cwd().readFileAlloc(io, //
        "docs/evidence/lexer-char-boundaries/original.stdout", a, .limited(16384));
    try std.testing.expectEqualStrings(expected.items, actual);
}

test "upstream byte hashes preserve all byte values and word-length residues" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const a = arena.allocator();
    var source: std.ArrayList(u8) = .empty;
    try source.appendSlice(a,
        \\#include <stdio.h>
        \\#include <stdint.h>
        \\#include <string.h>
        \\typedef unsigned int uint;
        \\typedef unsigned long ulong;
        \\#define get16bits(d) ((((uint32_t)(((const uint8_t 
    ++ "*)(d))[1])) << 8) +(uint32_t)(((const uint8_t *)(d))[0]))\n" ++
        \\
    );
    for ([_]struct { path: []const u8, prefix: []const u8 }{
        .{ .path = "reference/upstream/src/cobra_links.c", .prefix = "uint\nhasher(" },
        .{ .path = "reference/upstream/src/cobra_prim.c", .prefix = "static int\nfhash(" },
        .{ .path = "reference/upstream/src/cobra_prep.c", .prefix = "static inline int\ns_hash(" },
        .{ .path = "reference/upstream/src/cobra_prog.c", .prefix = "static ulong\nhash2_cum(" },
        .{ .path = "reference/upstream/src/cobra_prog.c", .prefix = "static ulong\nhash2(" },
        .{ .path = "reference/upstream/src/cobra_prog.c", .prefix = "static ulong\nhash3(" },
    }) |item| {
        const bytes = try Io.Dir.cwd().readFileAlloc(io, item.path, a, .limited(1024 * 1024));
        try source.appendSlice(a, try extract_function(a, bytes, item.prefix));
        try source.append(a, '\n');
    }
    try source.appendSlice(a,
        \\int main(void) {
        \\ for (int byte=0; byte<256; byte++) {
        \\  for (int count=1; count<=9; count++) {
        \\   char bytes[12]={0}; memset(bytes,byte,count);
        \\   ulong start=hash2_cum(bytes,0); ulong next=hash2_cum("suffix",1);
        \\   printf("%d %d %u %d %d %lu %lu %lu %lu\n",byte,count,
    ++ "hasher(bytes),fhash(bytes),s_hash(bytes),hash2(bytes)," ++
        "hash3(bytes),start,next);\n" ++
        \\  }
        \\ }
        \\ return 0;
        \\}
        \\
    );
    try run_fixture("docs/evidence/hash-char-boundaries", source.items, 256 * 9);
}

test "upstream expression diagnostic prints all signed byte values" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const a = arena.allocator();
    const upstream = try Io.Dir.cwd().readFileAlloc(io, "reference/upstream/src/cobra_eval.c", a, //
        .limited(1024 * 1024));
    const source = try std.mem.concat(a, u8, &.{
        "#include <stdio.h>\n#include <limits.h>\n#include " ++
            "<assert.h>\nstatic char yytext[2];\nstatic int " ++
            "iscan, parse_error;\n",
        try extract_function(a, upstream, "static void\nyyerror("),
        "\nint main(void) { assert(CHAR_MIN == -128); for " ++
            "(int byte=0; byte<256; byte++) { " ++
            "yytext[0]=(char)byte; yyerror(\"fixture\"); } " ++
            "assert(parse_error==256); return 0; }\n",
    });
    try run_fixture("docs/evidence/diagnostic-char-boundaries", source, null);
    var expected: std.ArrayList(u8) = .empty;
    for (0..256) |byte| {
        try expected.appendSlice(a, "expr: fixture\n");
        if (byte != 0) try expected.append(a, @intCast(byte));
        const promoted: i32 = if (byte < 128) @intCast(byte) else @as(i32, @intCast(byte)) - 256;
        try expected.print(a, "\n^\n<{d}>", .{promoted});
    }
    const actual = try Io.Dir.cwd().readFileAlloc(io, //
        "docs/evidence/diagnostic-char-boundaries/original.stdout", a, .limited(16384));
    try std.testing.expectEqualStrings(expected.items, actual);
}

fn check_typedef_unsigned_control(a: std.mem.Allocator, actual: []const u8) !void {
    const root = "docs/evidence/typedef-char-boundaries";
    const cwd = Io.Dir.cwd();
    const repaired = try cwd.readFileAlloc(io, root ++ "/translated.zig", a, .limited(1024 * 1024));
    const needle = "var level: i8 = @bitCast(@as(i8, @truncate(c.*.curly)));";
    try std.testing.expectEqual(@as(usize, 1), std.mem.count(u8, repaired, needle));
    const unsigned_form = "var level: u8 = @bitCast(@as(i8, @truncate(c.*.curly)));"; //
    const baseline = try std.mem.replaceOwned(u8, a, repaired, needle, unsigned_form);
    try cwd.writeFile(io, .{ .sub_path = root ++ "/unsigned-control.zig", .data = baseline });
    const compiler = try std.testing.environ.getAlloc(a, "ZIBRA_ZIG17");
    const build_args = &.{
        compiler, "build-exe", root ++ "/unsigned-control.zig", //
        "-target", "x86_64-linux-musl", //
        "-static",                                    "-lc", "-O", "ReleaseSafe", //
        "-femit-bin=" ++ root ++ "/unsigned-control",
    };
    _ = try command(a, build_args);
    const argv = &.{root ++ "/unsigned-control"};
    const control = try std.process.run(a, io, .{ .argv = argv });
    try cwd.writeFile(io, .{
        .sub_path = root ++ "/unsigned-control.stdout", //
        .data = control.stdout,
    });
    try cwd.writeFile(io, .{
        .sub_path = root ++ "/unsigned-control.stderr", //
        .data = control.stderr,
    });
    try std.testing.expectEqual(std.process.Child.Term{ .exited = 0 }, control.term);
    try std.testing.expectEqualStrings("", control.stderr);
    try std.testing.expect(!std.mem.eql(u8, actual, control.stdout));
}

test "upstream typedef level retains signed char truncation and scope comparisons" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const a = arena.allocator();
    const upstream = try Io.Dir.cwd().readFileAlloc(io, "reference/upstream/src/cobra_prep.c", a, //
        .limited(1024 * 1024));
    var source: std.ArrayList(u8) = .empty;
    try source.appendSlice(a,
        \\#include "../../../reference/upstream/src/cobra_pre.h"
        \\#include <limits.h>
        \\int Ncore=1;
        \\static Pre storage;
        \\Pre *pre=&storage;
        \\size_t *hmalloc(size_t bytes, const int cid, const int tag) 
    ++ "{ (void)cid; (void)tag; return (size_t *)calloc(1,bytes); }\n" ++
        \\
    );
    const prefixes = [_][]const u8{
        "static inline int\ns_hash(", //
        "static void\nrecord_typename(",
        "static void\nscope_up(",
    };
    for (prefixes) |prefix| {
        try source.appendSlice(a, try extract_function(a, upstream, prefix));
        try source.append(a, '\n');
    }
    try source.appendSlice(a,
        \\int main(void) {
        \\ assert(CHAR_MIN == -128);
        \\ for (int depth=-512; depth<=512; depth++) {
        \\  memset(pre,0,sizeof(*pre)); Prim token={0}; token.txt="Name"; token.curly=depth;
        \\  int slot=s_hash(token.txt)&(NAHASH-1);
        \\  record_typename(&token,0); Typedef *first=pre->lex_tps[slot]; int level=first->level;
        \\  record_typename(&token,0);
        \\  assert(pre->lex_tps[slot]==first && first->lst->nxt && !first->up);
        \\  scope_up(depth-1,0);
        \\  printf("%d %d %d\n",depth,level,pre->lex_tps[slot]!=NULL);
        \\ }
        \\ return 0;
        \\}
        \\
    );
    try run_fixture("docs/evidence/typedef-char-boundaries", source.items, 1025);
    var expected: std.ArrayList(u8) = .empty;
    var depth: i32 = -512;
    while (depth <= 512) : (depth += 1) {
        const low = depth & 255;
        const promoted = if (low < 128) low else low - 256;
        const scoped = @intFromBool(promoted <= depth - 1); //
        try expected.print(a, "{d} {d} {d}\n", .{ depth, promoted, scoped });
    }
    const actual = try Io.Dir.cwd().readFileAlloc(io, //
        "docs/evidence/typedef-char-boundaries/original.stdout", a, .limited(32768));
    try std.testing.expectEqualStrings(expected.items, actual);
    try check_typedef_unsigned_control(a, actual);
}

test "auxiliary hashes preserve signed bytes in duplicate scope and taint checks" {
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const a = arena.allocator();
    var source: std.ArrayList(u8) = .empty;
    try source.appendSlice(a, "#include <stdio.h>\n#include <stdint.h>\n#include <string.h>\n");
    for ([_]struct { path: []const u8, prefix: []const u8 }{
        .{ .path = "reference/upstream/src_app/duplicates.c", .prefix = "static uint64_t\nhash2_cum(" },
        .{ .path = "reference/upstream/src_app/scope_check.c", .prefix = "int\nhash_s(" },
        .{ .path = "reference/upstream/src_app/find_taint_tbl.c", .prefix = "static unsigned int\nt_hash(" },
    }) |item| {
        const bytes = try Io.Dir.cwd().readFileAlloc(io, item.path, a, .limited(1024 * 1024));
        try source.appendSlice(a, try extract_function(a, bytes, item.prefix));
        try source.append(a, '\n');
    }
    try source.appendSlice(a,
        \\int main(void) {
        \\ for (int byte=0; byte<256; byte++) {
        \\  for (int count=1; count<=9; count++) {
        \\   char bytes[12]={0}; memset(bytes,byte,count);
        \\   uint64_t start=hash2_cum(bytes,0); uint64_t next=hash2_cum("suffix",1);
        \\   printf("%d %d %d %u %lu %lu\n",byte,count,hash_s(bytes),t_hash(bytes),start,next);
        \\  }
        \\ }
        \\ return 0;
        \\}
        \\
    );
    try run_fixture("docs/evidence/aux-hash-char-boundaries", source.items, 256 * 9);
}

fn extract_function(a: std.mem.Allocator, source: []const u8, prefix: []const u8) ![]const u8 {
    assert(source.len <= 64 * 1024 * 1024);
    assert(prefix.len <= 64 * 1024 * 1024);
    const first = std.mem.find(u8, source, prefix) orelse return error.MissingOriginalFunction;
    const tokens = try @import("prepare.zig").tokenize(a, source[first..]);
    var depth: usize = 0;
    for (tokens) |token| {
        const spelling = source[first + token.start .. first + token.end];
        if (std.mem.eql(u8, spelling, "{")) depth += 1;
        if (std.mem.eql(u8, spelling, "}")) {
            if (depth == 0) return error.UnbalancedOriginalFunction;
            depth -= 1;
            if (depth == 0) return source[first .. first + token.end];
        }
    }
    return error.UnterminatedOriginalFunction;
}

fn run_fixture(comptime root: []const u8, source: []const u8, expected_lines: ?usize) !void {
    assert(root.len <= 64 * 1024 * 1024);
    var arena = std.heap.ArenaAllocator.init(std.testing.allocator);
    defer arena.deinit();
    const a = arena.allocator();
    const zig17 = try std.testing.environ.getAlloc(a, "ZIBRA_ZIG17");
    const lib17 = try std.testing.environ.getAlloc(a, "ZIBRA_LIB17");
    const translator = try std.testing.environ.getAlloc(a, "ZIBRA_TRANSLATE_C");
    assert(source.len > 0);
    try prepare_and_translate(a, root, source, zig17, lib17, translator);
    try compile_fixture(a, root, zig17);
    try run_and_compare(a, root, expected_lines);
}

fn prepare_and_translate(
    a: std.mem.Allocator,
    comptime root: []const u8,
    source: []const u8,
    zig17: []const u8,
    lib17: []const u8,
    translator: []const u8,
) !void {
    assert(root.len <= 64 * 1024 * 1024);
    const cwd = Io.Dir.cwd();
    try cwd.createDirPath(io, root);
    try cwd.writeFile(io, .{ .sub_path = root ++ "/original.c", .data = source });
    const cc_preprocess = &.{
        zig17,      "cc",                  "-target",  "x86_64-linux-musl", //
        "-std=c99", "-O2",                 "-UNDEBUG", "-E",
        "-P",       root ++ "/original.c",
    };
    const preprocessed = try command(a, cc_preprocess);
    const prepared = try prepare(a, preprocessed);
    try cwd.writeFile(io, .{ .sub_path = root ++ "/prepared.c", .data = prepared });
    const lib_arg = try std.fmt.allocPrint(a, "--zig-lib={s}", .{lib17});
    const translate_args = &.{
        translator, "--target=x86_64-linux-musl", "-lc", //
        lib_arg,    "--",                         root ++ "/prepared.c",
    };
    const translated = try command(a, translate_args);
    const demoted = "unable to translate function, demoted to extern";
    try std.testing.expect(std.mem.find(u8, translated, demoted) == null);
    const lowered = try lower(a, try a.dupeSentinel(u8, translated, 0));
    try cwd.writeFile(io, .{ .sub_path = root ++ "/unrepaired.zig", .data = lowered });
    const output = try fix(a, try a.dupeSentinel(u8, lowered, 0));
    try cwd.writeFile(io, .{ .sub_path = root ++ "/translated.zig", .data = output });
    for ([_][]const u8{ "helpers.zig", "c_builtins.zig" }) |name| {
        const src = try std.fmt.allocPrint(a, //
            "tooling/packages/translate-c/lib/{s}", .{name});
        const dst = try std.fmt.allocPrint(a, root ++ "/{s}", .{name});
        try cwd.copyFile(src, cwd, dst, io, .{});
    }
}

fn compile_fixture(a: std.mem.Allocator, comptime root: []const u8, zig17: []const u8) !void {
    assert(root.len <= 64 * 1024 * 1024);
    assert(zig17.len <= 64 * 1024 * 1024);
    const cc_link = &.{
        zig17, "cc", "-target", "x86_64-linux-musl", //
        "-static",             "-std=c99", "-UNDEBUG",          "-O2", //
        root ++ "/original.c", "-o",       root ++ "/original",
    };
    _ = try command(a, cc_link);
    const exe_args = &.{
        zig17, "build-exe", root ++ "/translated.zig", //
        "-target", "x86_64-linux-musl", "-static", //
        "-lc",                                  "-O", "ReleaseSafe", //
        "-femit-bin=" ++ root ++ "/translated",
    };
    _ = try command(a, exe_args);
}

fn run_and_compare(
    a: std.mem.Allocator,
    comptime root: []const u8,
    expected_lines: ?usize,
) !void {
    const ref_argv = &.{root ++ "/original"};
    const reference = try std.process.run(a, io, .{
        .argv = ref_argv, //
        .stdout_limit = .limited(2 * 1024 * 1024),
        .stderr_limit = .limited(2 * 1024 * 1024),
    });
    const cand_argv = &.{root ++ "/translated"};
    const candidate = try std.process.run(a, io, .{
        .argv = cand_argv, //
        .stdout_limit = .limited(2 * 1024 * 1024),
        .stderr_limit = .limited(2 * 1024 * 1024),
    });
    const cwd = Io.Dir.cwd();
    try cwd.writeFile(io, .{
        .sub_path = root ++ "/original.stdout", //
        .data = reference.stdout,
    });
    try cwd.writeFile(io, .{
        .sub_path = root ++ "/translated.stdout", //
        .data = candidate.stdout,
    });
    try cwd.writeFile(io, .{
        .sub_path = root ++ "/original.stderr", //
        .data = reference.stderr,
    });
    try cwd.writeFile(io, .{
        .sub_path = root ++ "/translated.stderr", //
        .data = candidate.stderr,
    });
    try std.testing.expectEqual(std.process.Child.Term{ .exited = 0 }, reference.term);
    try std.testing.expectEqualDeep(reference.term, candidate.term);
    try std.testing.expectEqualStrings(reference.stdout, candidate.stdout);
    try std.testing.expectEqualStrings(reference.stderr, candidate.stderr);
    assert(reference.stdout.len <= 2 * 1024 * 1024);
    if (expected_lines) |lines| {
        const count = std.mem.count(u8, reference.stdout, "\n");
        try std.testing.expectEqual(lines, count);
    }
}

fn command(a: std.mem.Allocator, argv: []const []const u8) ![]const u8 {
    assert(argv.len > 0);
    assert(argv[0].len > 0);
    const result = try std.process.run(a, io, .{
        .argv = argv, //
        .stdout_limit = .limited(16 * 1024 * 1024),
        .stderr_limit = .limited(16 * 1024 * 1024),
    });
    if (result.term != .exited or result.term.exited != 0) {
        std.debug.print("{s}: {s}\n", .{ argv[0], result.stderr });
        return error.FixtureCommandFailed;
    }
    return result.stdout;
}

const fixture =
    \\#include <stdio.h>
    \\int forward(int n) { int r=1; if(n<0) goto negative; 
++ "if(n==0) goto done; r=n*3; goto done; negative: r=-n; done: " ++
    "return r; }\n" ++
    \\int backward(int n) { int i=0,r=0; again: if(i>=n) goto 
++ "done; r+=i++; goto again; done: return r; }\n" ++
    \\int loops(int n) { int r=0; for(int i=0;i<n;i++) { if(i%2) 
++ "continue; int j=0; while(j<4) { j++; if(j==2) continue; " ++
    "if(i+j>12) goto done; if(j==4) break; r+=i+j; } } done: " ++
    "return r; }\n" ++
    \\int fallthrough(int n) { int r=0; switch(n%5) { case 0: 
++ "r+=1; case 1: r+=2; goto done; case 2: r+=4; case 3: r+=8; " ++
    "break; default: r=16; } r+=32; done: return r; }\n" ++
    \\int shadows(int n) { int x=n,r=0; { int x=100+n; if(n&1) 
++ "goto inside; x+=7; inside: r+=x; } x++; return r+x; }\n" ++
    \\int statics(int n) { static int calls=0; calls++; if(n<0) 
++ "goto finish; calls+=n; finish: return calls; }\n" ++
    \\int effect=0;
    \\int initializer(int n) { if(n&1) goto after; int x=++effect; (void)x; after: return effect; }
    \\int do_switch(int n) { int i=0,r=0; do { i++; switch(i%3) { 
++ "case 0: continue; case 1: r+=1; break; default: r+=2; } " ++
    "if(i>n) goto done; } while(i<8); done: return r; }\n" ++
    \\int main(void) { for(int n=-3;n<=20;n++) printf("%d %d %d 
++ "%d %d %d %d %d %d\\n\",n,forward(n),backward(n),loops(n)," ++
    "fallthrough(n),shadows(n),statics(n),initializer(n)," ++
    "do_switch(n)); return 0; }\n" ++
    \\
;

const qsort_fixture =
    \\#define main upstream_example_main
    \\#include "../../../reference/upstream/rules/version5/parallel_sort/qsort.c"
    \\#undef main
    \\#include <limits.h>
    \\int main(void) {
    \\ int arrays[6][8]={{0},{42},{1,2,3,4,5,6,7,8},{8,7,6,5,4,3,
++ "2,1},{2,2,1,1,2,0,0,2},{INT_MAX,INT_MIN,0,-1,1,INT_MIN," ++
    "INT_MAX,0}};\n" ++
    \\ int counts[6]={0,1,8,8,8,8};
    \\ for(int c=0;c<6;c++) { printf("case %d\n",c); 
++ "quickSort(arrays[c],0,counts[c]-1); printArray(arrays[c]," ++
    "counts[c]); }\n" ++
    \\ return 0;
    \\}
    \\
;
