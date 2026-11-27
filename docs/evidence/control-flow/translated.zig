const __root = @This();
pub const __builtin = @import("c_builtins.zig");
pub const __helpers = @import("helpers.zig");

pub extern fn __zibra_goto([*c]const u8) void;
pub extern fn __zibra_label([*c]const u8) void;
pub const struct__IO_FILE = extern struct {
    __x: u8,
    pub const fclose = __root.fclose;
    pub const feof = __root.feof;
    pub const ferror = __root.ferror;
    pub const fflush = __root.fflush;
    pub const clearerr = __root.clearerr;
    pub const fseek = __root.fseek;
    pub const ftell = __root.ftell;
    pub const rewind = __root.rewind;
    pub const fgetpos = __root.fgetpos;
    pub const fsetpos = __root.fsetpos;
    pub const fgetc = __root.fgetc;
    pub const getc = __root.getc;
    pub const fprintf = __root.fprintf;
    pub const vfprintf = __root.vfprintf;
    pub const fscanf = __root.fscanf;
    pub const vfscanf = __root.vfscanf;
    pub const setvbuf = __root.setvbuf;
    pub const setbuf = __root.setbuf;
};
pub const FILE = struct__IO_FILE;
pub const struct___va_list_tag_1 = extern struct {
    unnamed_0: c_uint,
    unnamed_1: c_uint,
    unnamed_2: ?*anyopaque,
    unnamed_3: ?*anyopaque,
};
pub const __builtin_va_list = [1]struct___va_list_tag_1;
pub const __isoc_va_list = __builtin_va_list;
pub const union__G_fpos64_t = extern union {
    __opaque: [16]u8,
    __lldata: c_longlong,
    __align: f64,
};
pub const fpos_t = union__G_fpos64_t;
pub extern const stdin: [*c]FILE;
pub extern const stdout: [*c]FILE;
pub extern const stderr: [*c]FILE;
pub extern fn fopen(noalias [*c]const u8, noalias [*c]const u8) [*c]FILE;
pub extern fn freopen(noalias [*c]const u8, noalias [*c]const u8, noalias [*c]FILE) [*c]FILE;
pub extern fn fclose([*c]FILE) c_int;
pub extern fn remove([*c]const u8) c_int;
pub extern fn rename([*c]const u8, [*c]const u8) c_int;
pub extern fn feof([*c]FILE) c_int;
pub extern fn ferror([*c]FILE) c_int;
pub extern fn fflush([*c]FILE) c_int;
pub extern fn clearerr([*c]FILE) void;
pub extern fn fseek([*c]FILE, c_long, c_int) c_int;
pub extern fn ftell([*c]FILE) c_long;
pub extern fn rewind([*c]FILE) void;
pub extern fn fgetpos(noalias [*c]FILE, noalias [*c]fpos_t) c_int;
pub extern fn fsetpos([*c]FILE, [*c]const fpos_t) c_int;
pub extern fn fread(noalias ?*anyopaque, usize, usize, noalias [*c]FILE) usize;
pub extern fn fwrite(noalias ?*const anyopaque, usize, usize, noalias [*c]FILE) usize;
pub extern fn fgetc([*c]FILE) c_int;
pub extern fn getc([*c]FILE) c_int;
pub extern fn getchar() c_int;
pub extern fn ungetc(c_int, [*c]FILE) c_int;
pub extern fn fputc(c_int, [*c]FILE) c_int;
pub extern fn putc(c_int, [*c]FILE) c_int;
pub extern fn putchar(c_int) c_int;
pub extern fn fgets(noalias [*c]u8, c_int, noalias [*c]FILE) [*c]u8;
pub extern fn gets([*c]u8) [*c]u8;
pub extern fn fputs(noalias [*c]const u8, noalias [*c]FILE) c_int;
pub extern fn puts([*c]const u8) c_int;
pub extern fn printf(noalias [*c]const u8, ...) c_int;
pub extern fn fprintf(noalias [*c]FILE, noalias [*c]const u8, ...) c_int;
pub extern fn sprintf(noalias [*c]u8, noalias [*c]const u8, ...) c_int;
pub extern fn snprintf(noalias [*c]u8, usize, noalias [*c]const u8, ...) c_int;
pub extern fn vprintf(noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn vfprintf(noalias [*c]FILE, noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn vsprintf(noalias [*c]u8, noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn vsnprintf(noalias [*c]u8, usize, noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn scanf(noalias [*c]const u8, ...) c_int;
pub extern fn fscanf(noalias [*c]FILE, noalias [*c]const u8, ...) c_int;
pub extern fn sscanf(noalias [*c]const u8, noalias [*c]const u8, ...) c_int;
pub extern fn vscanf(noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn vfscanf(noalias [*c]FILE, noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn vsscanf(noalias [*c]const u8, noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn perror([*c]const u8) void;
pub extern fn setvbuf(noalias [*c]FILE, noalias [*c]u8, c_int, usize) c_int;
pub extern fn setbuf(noalias [*c]FILE, noalias [*c]u8) void;
pub extern fn tmpnam([*c]u8) [*c]u8;
pub extern fn tmpfile() [*c]FILE;
pub export fn forward(arg_n: c_int) c_int {
var __zibra_v381_n: @TypeOf(arg_n) = undefined;
var __zibra_v388_r: c_int = undefined;
var __zibra_pc: usize = 12;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
unreachable;
},
1 => {
return __zibra_v388_r;
},
2 => {
__zibra_v388_r = -__zibra_v381_n;
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
__zibra_pc = 1; continue :__zibra_machine;

},
4 => {
__zibra_v388_r = __zibra_v381_n * @as(c_int, 3);
__zibra_pc = 3; continue :__zibra_machine;
},
5 => {
__zibra_pc = 1; continue :__zibra_machine;

},
6 => {
__zibra_pc = if (__zibra_v381_n == @as(c_int, 0)) 5 else 4; continue :__zibra_machine;
},
7 => {
__zibra_pc = 2; continue :__zibra_machine;

},
8 => {
__zibra_pc = if (__zibra_v381_n < @as(c_int, 0)) 7 else 6; continue :__zibra_machine;
},
9 => {
_ = &__zibra_v388_r;
__zibra_pc = 8; continue :__zibra_machine;
},
10 => {
__zibra_v388_r = 1;
__zibra_pc = 9; continue :__zibra_machine;
},
11 => {
_ = &__zibra_v381_n;
__zibra_pc = 10; continue :__zibra_machine;
},
12 => {
__zibra_v381_n = arg_n;
__zibra_pc = 11; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub export fn backward(arg_n: c_int) c_int {
var __zibra_v441_n: @TypeOf(arg_n) = undefined;
var __zibra_v448_i: c_int = undefined;
var __zibra_v455_r: c_int = undefined;
var __zibra_pc: usize = 11;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
unreachable;
},
1 => {
return __zibra_v455_r;
},
2 => {
__zibra_pc = 5; continue :__zibra_machine;

},
3 => {
__zibra_v455_r += blk: {
        const ref = &__zibra_v448_i;
        const tmp = ref.*;
        ref.* += 1;
        break :blk tmp;
    };
__zibra_pc = 2; continue :__zibra_machine;
},
4 => {
__zibra_pc = 1; continue :__zibra_machine;

},
5 => {
__zibra_pc = if (__zibra_v448_i >= __zibra_v441_n) 4 else 3; continue :__zibra_machine;
},
6 => {
_ = &__zibra_v455_r;
__zibra_pc = 5; continue :__zibra_machine;
},
7 => {
__zibra_v455_r = 0;
__zibra_pc = 6; continue :__zibra_machine;
},
8 => {
_ = &__zibra_v448_i;
__zibra_pc = 7; continue :__zibra_machine;
},
9 => {
__zibra_v448_i = 0;
__zibra_pc = 8; continue :__zibra_machine;
},
10 => {
_ = &__zibra_v441_n;
__zibra_pc = 9; continue :__zibra_machine;
},
11 => {
__zibra_v441_n = arg_n;
__zibra_pc = 10; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub export fn loops(arg_n: c_int) c_int {
var __zibra_v500_n: @TypeOf(arg_n) = undefined;
var __zibra_v507_r: c_int = undefined;
var __zibra_v514_i: c_int = undefined;
var __zibra_v538_j: c_int = undefined;
var __zibra_pc: usize = 19;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
unreachable;
},
1 => {
return __zibra_v507_r;
},
2 => {
__zibra_pc = if (__zibra_v514_i < __zibra_v500_n) 13 else 1; continue :__zibra_machine;
},
3 => {
__zibra_v514_i += 1;
__zibra_pc = 2; continue :__zibra_machine;
},
4 => {
__zibra_pc = if (__zibra_v538_j < @as(c_int, 4)) 10 else 3; continue :__zibra_machine;
},
5 => {
__zibra_v507_r += __zibra_v514_i + __zibra_v538_j;
__zibra_pc = 4; continue :__zibra_machine;
},
6 => {
__zibra_pc = if (__zibra_v538_j == @as(c_int, 4)) 3 else 5; continue :__zibra_machine;
},
7 => {
__zibra_pc = 1; continue :__zibra_machine;

},
8 => {
__zibra_pc = if ((__zibra_v514_i + __zibra_v538_j) > @as(c_int, 12)) 7 else 6; continue :__zibra_machine;
},
9 => {
__zibra_pc = if (__zibra_v538_j == @as(c_int, 2)) 4 else 8; continue :__zibra_machine;
},
10 => {
__zibra_v538_j += 1;
__zibra_pc = 9; continue :__zibra_machine;
},
11 => {
_ = &__zibra_v538_j;
__zibra_pc = 4; continue :__zibra_machine;
},
12 => {
__zibra_v538_j = 0;
__zibra_pc = 11; continue :__zibra_machine;
},
13 => {
__zibra_pc = if (__helpers.signed_remainder(__zibra_v514_i, @as(c_int, 2)) != 0) 3 else 12; continue :__zibra_machine;
},
14 => {
_ = &__zibra_v514_i;
__zibra_pc = 2; continue :__zibra_machine;
},
15 => {
__zibra_v514_i = 0;
__zibra_pc = 14; continue :__zibra_machine;
},
16 => {
_ = &__zibra_v507_r;
__zibra_pc = 15; continue :__zibra_machine;
},
17 => {
__zibra_v507_r = 0;
__zibra_pc = 16; continue :__zibra_machine;
},
18 => {
_ = &__zibra_v500_n;
__zibra_pc = 17; continue :__zibra_machine;
},
19 => {
__zibra_v500_n = arg_n;
__zibra_pc = 18; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub export fn fallthrough(arg_n: c_int) c_int {
var __zibra_v599_n: @TypeOf(arg_n) = undefined;
var __zibra_v606_r: c_int = undefined;
var __zibra_pc: usize = 20;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
unreachable;
},
1 => {
return __zibra_v606_r;
},
2 => {
__zibra_v606_r += 32;
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
__zibra_v606_r += 8;
__zibra_pc = 2; continue :__zibra_machine;
},
4 => {
__zibra_v606_r += 4;
__zibra_pc = 3; continue :__zibra_machine;
},
5 => {
__zibra_pc = 1; continue :__zibra_machine;

},
6 => {
__zibra_v606_r += 2;
__zibra_pc = 5; continue :__zibra_machine;
},
7 => {
__zibra_v606_r += 1;
__zibra_pc = 6; continue :__zibra_machine;
},
8 => {
__zibra_v606_r += 8;
__zibra_pc = 2; continue :__zibra_machine;
},
9 => {
__zibra_v606_r += 4;
__zibra_pc = 8; continue :__zibra_machine;
},
10 => {
__zibra_pc = 1; continue :__zibra_machine;

},
11 => {
__zibra_v606_r += 2;
__zibra_pc = 10; continue :__zibra_machine;
},
12 => {
__zibra_v606_r += 8;
__zibra_pc = 2; continue :__zibra_machine;
},
13 => {
__zibra_v606_r += 4;
__zibra_pc = 12; continue :__zibra_machine;
},
14 => {
__zibra_v606_r += 8;
__zibra_pc = 2; continue :__zibra_machine;
},
15 => {
__zibra_v606_r = 16;
__zibra_pc = 2; continue :__zibra_machine;
},
16 => {
__zibra_pc = switch (__helpers.signed_remainder(__zibra_v599_n, @as(c_int, 5))) {
@as(c_int, 0) => 7,
@as(c_int, 1) => 11,
@as(c_int, 2) => 13,
@as(c_int, 3) => 14,
else => 15,
}; continue :__zibra_machine;
},
17 => {
_ = &__zibra_v606_r;
__zibra_pc = 16; continue :__zibra_machine;
},
18 => {
__zibra_v606_r = 0;
__zibra_pc = 17; continue :__zibra_machine;
},
19 => {
_ = &__zibra_v599_n;
__zibra_pc = 18; continue :__zibra_machine;
},
20 => {
__zibra_v599_n = arg_n;
__zibra_pc = 19; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub export fn shadows(arg_n: c_int) c_int {
var __zibra_v699_n: @TypeOf(arg_n) = undefined;
var __zibra_v706_x: c_int = undefined;
var __zibra_v713_r: c_int = undefined;
var __zibra_v720_x_1: c_int = undefined;
var __zibra_pc: usize = 14;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
unreachable;
},
1 => {
return __zibra_v713_r + __zibra_v706_x;
},
2 => {
__zibra_v706_x += 1;
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
__zibra_v713_r += __zibra_v720_x_1;
__zibra_pc = 2; continue :__zibra_machine;
},
4 => {
__zibra_v720_x_1 += 7;
__zibra_pc = 3; continue :__zibra_machine;
},
5 => {
__zibra_pc = 3; continue :__zibra_machine;

},
6 => {
__zibra_pc = if ((__zibra_v699_n & @as(c_int, 1)) != 0) 5 else 4; continue :__zibra_machine;
},
7 => {
_ = &__zibra_v720_x_1;
__zibra_pc = 6; continue :__zibra_machine;
},
8 => {
__zibra_v720_x_1 = @as(c_int, 100) + __zibra_v699_n;
__zibra_pc = 7; continue :__zibra_machine;
},
9 => {
_ = &__zibra_v713_r;
__zibra_pc = 8; continue :__zibra_machine;
},
10 => {
__zibra_v713_r = 0;
__zibra_pc = 9; continue :__zibra_machine;
},
11 => {
_ = &__zibra_v706_x;
__zibra_pc = 10; continue :__zibra_machine;
},
12 => {
__zibra_v706_x = __zibra_v699_n;
__zibra_pc = 11; continue :__zibra_machine;
},
13 => {
_ = &__zibra_v699_n;
__zibra_pc = 12; continue :__zibra_machine;
},
14 => {
__zibra_v699_n = arg_n;
__zibra_pc = 13; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub export fn statics(arg_n: c_int) c_int {
var __zibra_v765_n: @TypeOf(arg_n) = undefined;
const __zibra_v771_static_local_calls = struct {
        var calls: c_int = 0;
    };
var __zibra_pc: usize = 8;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
unreachable;
},
1 => {
return __zibra_v771_static_local_calls.calls;
},
2 => {
__zibra_v771_static_local_calls.calls += __zibra_v765_n;
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
__zibra_pc = 1; continue :__zibra_machine;

},
4 => {
__zibra_pc = if (__zibra_v765_n < @as(c_int, 0)) 3 else 2; continue :__zibra_machine;
},
5 => {
__zibra_v771_static_local_calls.calls += 1;
__zibra_pc = 4; continue :__zibra_machine;
},
6 => {
_ = &__zibra_v771_static_local_calls;
__zibra_pc = 5; continue :__zibra_machine;
},
7 => {
_ = &__zibra_v765_n;
__zibra_pc = 6; continue :__zibra_machine;
},
8 => {
__zibra_v765_n = arg_n;
__zibra_pc = 7; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub export var effect: c_int = 0;
pub export fn initializer(arg_n: c_int) c_int {
var __zibra_v812_n: @TypeOf(arg_n) = undefined;
var __zibra_v832_x: c_int = undefined;
var __zibra_pc: usize = 8;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
unreachable;
},
1 => {
return effect;
},
2 => {
_ = &__zibra_v832_x;
__zibra_pc = 1; continue :__zibra_machine;
},
3 => {
_ = &__zibra_v832_x;
__zibra_pc = 2; continue :__zibra_machine;
},
4 => {
__zibra_v832_x = blk: {
        const ref = &effect;
        ref.* += 1;
        break :blk ref.*;
    };
__zibra_pc = 3; continue :__zibra_machine;
},
5 => {
__zibra_pc = 1; continue :__zibra_machine;

},
6 => {
__zibra_pc = if ((__zibra_v812_n & @as(c_int, 1)) != 0) 5 else 4; continue :__zibra_machine;
},
7 => {
_ = &__zibra_v812_n;
__zibra_pc = 6; continue :__zibra_machine;
},
8 => {
__zibra_v812_n = arg_n;
__zibra_pc = 7; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub export fn do_switch(arg_n: c_int) c_int {
var __zibra_v862_n: @TypeOf(arg_n) = undefined;
var __zibra_v869_i: c_int = undefined;
var __zibra_v876_r: c_int = undefined;
var __zibra_pc: usize = 15;
__zibra_machine: while (true) {
switch (__zibra_pc) {
0 => {
unreachable;
},
1 => {
return __zibra_v876_r;
},
2 => {
__zibra_pc = if (true) 9 else 1; continue :__zibra_machine;
},
3 => {
__zibra_pc = if (!(__zibra_v869_i < @as(c_int, 8))) 1 else 2; continue :__zibra_machine;
},
4 => {
__zibra_pc = 1; continue :__zibra_machine;

},
5 => {
__zibra_pc = if (__zibra_v869_i > __zibra_v862_n) 4 else 3; continue :__zibra_machine;
},
6 => {
__zibra_v876_r += 1;
__zibra_pc = 5; continue :__zibra_machine;
},
7 => {
__zibra_v876_r += 2;
__zibra_pc = 5; continue :__zibra_machine;
},
8 => {
__zibra_pc = switch (__helpers.signed_remainder(__zibra_v869_i, @as(c_int, 3))) {
@as(c_int, 0) => 2,
@as(c_int, 1) => 6,
else => 7,
}; continue :__zibra_machine;
},
9 => {
__zibra_v869_i += 1;
__zibra_pc = 8; continue :__zibra_machine;
},
10 => {
_ = &__zibra_v876_r;
__zibra_pc = 2; continue :__zibra_machine;
},
11 => {
__zibra_v876_r = 0;
__zibra_pc = 10; continue :__zibra_machine;
},
12 => {
_ = &__zibra_v869_i;
__zibra_pc = 11; continue :__zibra_machine;
},
13 => {
__zibra_v869_i = 0;
__zibra_pc = 12; continue :__zibra_machine;
},
14 => {
_ = &__zibra_v862_n;
__zibra_pc = 13; continue :__zibra_machine;
},
15 => {
__zibra_v862_n = arg_n;
__zibra_pc = 14; continue :__zibra_machine;
},
else => unreachable,
}
}
}

pub export fn main() c_int {
    {
        var n: c_int = -@as(c_int, 3);
        _ = &n;
        while (n <= @as(c_int, 20)) : (n += 1) {
            _ = printf("%d %d %d %d %d %d %d %d %d\n", n, forward(n), backward(n), loops(n), fallthrough(n), shadows(n), statics(n), initializer(n), do_switch(n));
        }
    }
    return 0;
}

pub const __VERSION__ = "Aro 0.0.0";
pub const __Aro__ = "";
pub const __STDC__ = @as(c_int, 1);
pub const __STDC_HOSTED__ = @as(c_int, 1);
pub const __STDC_UTF_16__ = @as(c_int, 1);
pub const __STDC_UTF_32__ = @as(c_int, 1);
pub const __STDC_EMBED_NOT_FOUND__ = @as(c_int, 0);
pub const __STDC_EMBED_FOUND__ = @as(c_int, 1);
pub const __STDC_EMBED_EMPTY__ = @as(c_int, 2);
pub const __STDC_VERSION__ = @as(c_long, 201710);
pub const __GNUC__ = @as(c_int, 7);
pub const __GNUC_MINOR__ = @as(c_int, 1);
pub const __GNUC_PATCHLEVEL__ = @as(c_int, 0);
pub const __ARO_EMULATE_NO__ = @as(c_int, 0);
pub const __ARO_EMULATE_CLANG__ = @as(c_int, 1);
pub const __ARO_EMULATE_GCC__ = @as(c_int, 2);
pub const __ARO_EMULATE_MSVC__ = @as(c_int, 3);
pub const __ARO_EMULATE__ = __ARO_EMULATE_GCC__;
pub inline fn __building_module(x: anytype) @TypeOf(@as(c_int, 0)) {
    _ = &x;
    return @as(c_int, 0);
}
pub const linux = @as(c_int, 1);
pub const __linux = @as(c_int, 1);
pub const __linux__ = @as(c_int, 1);
pub const unix = @as(c_int, 1);
pub const __unix = @as(c_int, 1);
pub const __unix__ = @as(c_int, 1);
pub const __code_model_small__ = @as(c_int, 1);
pub const __amd64__ = @as(c_int, 1);
pub const __amd64 = @as(c_int, 1);
pub const __x86_64__ = @as(c_int, 1);
pub const __x86_64 = @as(c_int, 1);
pub const __SEG_GS = @as(c_int, 1);
pub const __SEG_FS = @as(c_int, 1);
pub const __seg_gs = @compileError("unable to translate macro: undefined identifier `address_space`");
// <builtin>:33:9
pub const __seg_fs = @compileError("unable to translate macro: undefined identifier `address_space`");
// <builtin>:34:9
pub const __FXSR__ = @as(c_int, 1);
pub const __SSE2__ = @as(c_int, 1);
pub const __SSE__ = @as(c_int, 1);
pub const __SSE_MATH__ = @as(c_int, 1);
pub const __MMX__ = @as(c_int, 1);
pub const __GCC_HAVE_SYNC_COMPARE_AND_SWAP_8 = @as(c_int, 1);
pub const __SIZEOF_FLOAT128__ = @as(c_int, 16);
pub const _LP64 = @as(c_int, 1);
pub const __LP64__ = @as(c_int, 1);
pub const __FLOAT128__ = @as(c_int, 1);
pub const __ORDER_LITTLE_ENDIAN__ = @as(c_int, 1234);
pub const __ORDER_BIG_ENDIAN__ = @as(c_int, 4321);
pub const __ORDER_PDP_ENDIAN__ = @as(c_int, 3412);
pub const __BYTE_ORDER__ = __ORDER_LITTLE_ENDIAN__;
pub const __LITTLE_ENDIAN__ = @as(c_int, 1);
pub const __ELF__ = @as(c_int, 1);
pub const __ATOMIC_RELAXED = @as(c_int, 0);
pub const __ATOMIC_CONSUME = @as(c_int, 1);
pub const __ATOMIC_ACQUIRE = @as(c_int, 2);
pub const __ATOMIC_RELEASE = @as(c_int, 3);
pub const __ATOMIC_ACQ_REL = @as(c_int, 4);
pub const __ATOMIC_SEQ_CST = @as(c_int, 5);
pub const __ATOMIC_BOOL_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_CHAR_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_CHAR16_T_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_CHAR32_T_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_WCHAR_T_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_WINT_T_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_SHORT_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_INT_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_LONG_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_LLONG_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_POINTER_LOCK_FREE = @as(c_int, 1);
pub const __WINT_UNSIGNED__ = @as(c_int, 1);
pub const __CHAR_BIT__ = @as(c_int, 8);
pub const __BOOL_WIDTH__ = @as(c_int, 8);
pub const __SCHAR_MAX__ = @as(c_int, 127);
pub const __SCHAR_WIDTH__ = @as(c_int, 8);
pub const __SHRT_MAX__ = @as(c_int, 32767);
pub const __SHRT_WIDTH__ = @as(c_int, 16);
pub const __INT_MAX__ = __helpers.promote_int_literal(c_int, 2147483647, .decimal);
pub const __INT_WIDTH__ = @as(c_int, 32);
pub const __LONG_MAX__ = __helpers.promote_int_literal(c_long, 9223372036854775807, .decimal);
pub const __LONG_WIDTH__ = @as(c_int, 64);
pub const __LONG_LONG_MAX__ = @as(c_longlong, 9223372036854775807);
pub const __LONG_LONG_WIDTH__ = @as(c_int, 64);
pub const __WCHAR_MAX__ = __helpers.promote_int_literal(c_int, 2147483647, .decimal);
pub const __WCHAR_WIDTH__ = @as(c_int, 32);
pub const __WINT_MAX__ = __helpers.promote_int_literal(c_uint, 4294967295, .decimal);
pub const __WINT_WIDTH__ = @as(c_int, 32);
pub const __INTMAX_MAX__ = __helpers.promote_int_literal(c_long, 9223372036854775807, .decimal);
pub const __INTMAX_WIDTH__ = @as(c_int, 64);
pub const __SIZE_MAX__ = __helpers.promote_int_literal(c_ulong, 18446744073709551615, .decimal);
pub const __SIZE_WIDTH__ = @as(c_int, 64);
pub const __UINTMAX_MAX__ = __helpers.promote_int_literal(c_ulong, 18446744073709551615, .decimal);
pub const __UINTMAX_WIDTH__ = @as(c_int, 64);
pub const __PTRDIFF_MAX__ = __helpers.promote_int_literal(c_long, 9223372036854775807, .decimal);
pub const __PTRDIFF_WIDTH__ = @as(c_int, 64);
pub const __INTPTR_MAX__ = __helpers.promote_int_literal(c_long, 9223372036854775807, .decimal);
pub const __INTPTR_WIDTH__ = @as(c_int, 64);
pub const __UINTPTR_MAX__ = __helpers.promote_int_literal(c_ulong, 18446744073709551615, .decimal);
pub const __UINTPTR_WIDTH__ = @as(c_int, 64);
pub const __SIG_ATOMIC_MAX__ = __helpers.promote_int_literal(c_int, 2147483647, .decimal);
pub const __SIG_ATOMIC_WIDTH__ = @as(c_int, 32);
pub const __BITINT_MAXWIDTH__ = __helpers.promote_int_literal(c_int, 65535, .decimal);
pub const __SIZEOF_FLOAT__ = @as(c_int, 4);
pub const __SIZEOF_DOUBLE__ = @as(c_int, 8);
pub const __SIZEOF_LONG_DOUBLE__ = @as(c_int, 10);
pub const __SIZEOF_SHORT__ = @as(c_int, 2);
pub const __SIZEOF_INT__ = @as(c_int, 4);
pub const __SIZEOF_LONG__ = @as(c_int, 8);
pub const __SIZEOF_LONG_LONG__ = @as(c_int, 8);
pub const __SIZEOF_POINTER__ = @as(c_int, 8);
pub const __SIZEOF_PTRDIFF_T__ = @as(c_int, 8);
pub const __SIZEOF_SIZE_T__ = @as(c_int, 8);
pub const __SIZEOF_WCHAR_T__ = @as(c_int, 4);
pub const __SIZEOF_WINT_T__ = @as(c_int, 4);
pub const __SIZEOF_INT128__ = @as(c_int, 16);
pub const __INTPTR_TYPE__ = c_long;
pub const __UINTPTR_TYPE__ = c_ulong;
pub const __INTMAX_TYPE__ = c_long;
pub const __INTMAX_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `L`");
// <builtin>:116:9
pub const __INTMAX_C = __helpers.l_suffix;
pub const __UINTMAX_TYPE__ = c_ulong;
pub const __UINTMAX_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `UL`");
// <builtin>:119:9
pub const __UINTMAX_C = __helpers.ul_suffix;
pub const __PTRDIFF_TYPE__ = c_long;
pub const __SIZE_TYPE__ = c_ulong;
pub const __WCHAR_TYPE__ = c_int;
pub const __WINT_TYPE__ = c_uint;
pub const __CHAR16_TYPE__ = c_ushort;
pub const __CHAR32_TYPE__ = c_uint;
pub const __INT8_TYPE__ = i8;
pub const __INT8_FMTd__ = "hhd";
pub const __INT8_FMTi__ = "hhi";
pub const __INT8_C_SUFFIX__ = "";
pub inline fn __INT8_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __INT16_TYPE__ = c_short;
pub const __INT16_FMTd__ = "hd";
pub const __INT16_FMTi__ = "hi";
pub const __INT16_C_SUFFIX__ = "";
pub inline fn __INT16_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __INT32_TYPE__ = c_int;
pub const __INT32_FMTd__ = "d";
pub const __INT32_FMTi__ = "i";
pub const __INT32_C_SUFFIX__ = "";
pub inline fn __INT32_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __INT64_TYPE__ = c_long;
pub const __INT64_FMTd__ = "ld";
pub const __INT64_FMTi__ = "li";
pub const __INT64_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `L`");
// <builtin>:145:9
pub const __INT64_C = __helpers.l_suffix;
pub const __UINT8_TYPE__ = u8;
pub const __UINT8_FMTo__ = "hho";
pub const __UINT8_FMTu__ = "hhu";
pub const __UINT8_FMTx__ = "hhx";
pub const __UINT8_FMTX__ = "hhX";
pub const __UINT8_C_SUFFIX__ = "";
pub inline fn __UINT8_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __UINT8_MAX__ = @as(c_int, 255);
pub const __INT8_MAX__ = @as(c_int, 127);
pub const __UINT16_TYPE__ = c_ushort;
pub const __UINT16_FMTo__ = "ho";
pub const __UINT16_FMTu__ = "hu";
pub const __UINT16_FMTx__ = "hx";
pub const __UINT16_FMTX__ = "hX";
pub const __UINT16_C_SUFFIX__ = "";
pub inline fn __UINT16_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __UINT16_MAX__ = __helpers.promote_int_literal(c_int, 65535, .decimal);
pub const __INT16_MAX__ = @as(c_int, 32767);
pub const __UINT32_TYPE__ = c_uint;
pub const __UINT32_FMTo__ = "o";
pub const __UINT32_FMTu__ = "u";
pub const __UINT32_FMTx__ = "x";
pub const __UINT32_FMTX__ = "X";
pub const __UINT32_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `U`");
// <builtin>:170:9
pub const __UINT32_C = __helpers.u_suffix;
pub const __UINT32_MAX__ = __helpers.promote_int_literal(c_uint, 4294967295, .decimal);
pub const __INT32_MAX__ = __helpers.promote_int_literal(c_int, 2147483647, .decimal);
pub const __UINT64_TYPE__ = c_ulong;
pub const __UINT64_FMTo__ = "lo";
pub const __UINT64_FMTu__ = "lu";
pub const __UINT64_FMTx__ = "lx";
pub const __UINT64_FMTX__ = "lX";
pub const __UINT64_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `UL`");
// <builtin>:179:9
pub const __UINT64_C = __helpers.ul_suffix;
pub const __UINT64_MAX__ = __helpers.promote_int_literal(c_ulong, 18446744073709551615, .decimal);
pub const __INT64_MAX__ = __helpers.promote_int_literal(c_long, 9223372036854775807, .decimal);
pub const __INT_LEAST8_TYPE__ = i8;
pub const __INT_LEAST8_MAX__ = @as(c_int, 127);
pub const __INT_LEAST8_WIDTH__ = @as(c_int, 8);
pub const INT_LEAST8_FMTd__ = "hhd";
pub const INT_LEAST8_FMTi__ = "hhi";
pub const __UINT_LEAST8_TYPE__ = u8;
pub const __UINT_LEAST8_MAX__ = @as(c_int, 255);
pub const UINT_LEAST8_FMTo__ = "hho";
pub const UINT_LEAST8_FMTu__ = "hhu";
pub const UINT_LEAST8_FMTx__ = "hhx";
pub const UINT_LEAST8_FMTX__ = "hhX";
pub const __INT_FAST8_TYPE__ = i8;
pub const __INT_FAST8_MAX__ = @as(c_int, 127);
pub const __INT_FAST8_WIDTH__ = @as(c_int, 8);
pub const INT_FAST8_FMTd__ = "hhd";
pub const INT_FAST8_FMTi__ = "hhi";
pub const __UINT_FAST8_TYPE__ = u8;
pub const __UINT_FAST8_MAX__ = @as(c_int, 255);
pub const UINT_FAST8_FMTo__ = "hho";
pub const UINT_FAST8_FMTu__ = "hhu";
pub const UINT_FAST8_FMTx__ = "hhx";
pub const UINT_FAST8_FMTX__ = "hhX";
pub const __INT_LEAST16_TYPE__ = c_short;
pub const __INT_LEAST16_MAX__ = @as(c_int, 32767);
pub const __INT_LEAST16_WIDTH__ = @as(c_int, 16);
pub const INT_LEAST16_FMTd__ = "hd";
pub const INT_LEAST16_FMTi__ = "hi";
pub const __UINT_LEAST16_TYPE__ = c_ushort;
pub const __UINT_LEAST16_MAX__ = __helpers.promote_int_literal(c_int, 65535, .decimal);
pub const UINT_LEAST16_FMTo__ = "ho";
pub const UINT_LEAST16_FMTu__ = "hu";
pub const UINT_LEAST16_FMTx__ = "hx";
pub const UINT_LEAST16_FMTX__ = "hX";
pub const __INT_FAST16_TYPE__ = c_short;
pub const __INT_FAST16_MAX__ = @as(c_int, 32767);
pub const __INT_FAST16_WIDTH__ = @as(c_int, 16);
pub const INT_FAST16_FMTd__ = "hd";
pub const INT_FAST16_FMTi__ = "hi";
pub const __UINT_FAST16_TYPE__ = c_ushort;
pub const __UINT_FAST16_MAX__ = __helpers.promote_int_literal(c_int, 65535, .decimal);
pub const UINT_FAST16_FMTo__ = "ho";
pub const UINT_FAST16_FMTu__ = "hu";
pub const UINT_FAST16_FMTx__ = "hx";
pub const UINT_FAST16_FMTX__ = "hX";
pub const __INT_LEAST32_TYPE__ = c_int;
pub const __INT_LEAST32_MAX__ = __helpers.promote_int_literal(c_int, 2147483647, .decimal);
pub const __INT_LEAST32_WIDTH__ = @as(c_int, 32);
pub const INT_LEAST32_FMTd__ = "d";
pub const INT_LEAST32_FMTi__ = "i";
pub const __UINT_LEAST32_TYPE__ = c_uint;
pub const __UINT_LEAST32_MAX__ = __helpers.promote_int_literal(c_uint, 4294967295, .decimal);
pub const UINT_LEAST32_FMTo__ = "o";
pub const UINT_LEAST32_FMTu__ = "u";
pub const UINT_LEAST32_FMTx__ = "x";
pub const UINT_LEAST32_FMTX__ = "X";
pub const __INT_FAST32_TYPE__ = c_int;
pub const __INT_FAST32_MAX__ = __helpers.promote_int_literal(c_int, 2147483647, .decimal);
pub const __INT_FAST32_WIDTH__ = @as(c_int, 32);
pub const INT_FAST32_FMTd__ = "d";
pub const INT_FAST32_FMTi__ = "i";
pub const __UINT_FAST32_TYPE__ = c_uint;
pub const __UINT_FAST32_MAX__ = __helpers.promote_int_literal(c_uint, 4294967295, .decimal);
pub const UINT_FAST32_FMTo__ = "o";
pub const UINT_FAST32_FMTu__ = "u";
pub const UINT_FAST32_FMTx__ = "x";
pub const UINT_FAST32_FMTX__ = "X";
pub const __INT_LEAST64_TYPE__ = c_long;
pub const __INT_LEAST64_MAX__ = __helpers.promote_int_literal(c_long, 9223372036854775807, .decimal);
pub const __INT_LEAST64_WIDTH__ = @as(c_int, 64);
pub const INT_LEAST64_FMTd__ = "ld";
pub const INT_LEAST64_FMTi__ = "li";
pub const __UINT_LEAST64_TYPE__ = c_ulong;
pub const __UINT_LEAST64_MAX__ = __helpers.promote_int_literal(c_ulong, 18446744073709551615, .decimal);
pub const UINT_LEAST64_FMTo__ = "lo";
pub const UINT_LEAST64_FMTu__ = "lu";
pub const UINT_LEAST64_FMTx__ = "lx";
pub const UINT_LEAST64_FMTX__ = "lX";
pub const __INT_FAST64_TYPE__ = c_long;
pub const __INT_FAST64_MAX__ = __helpers.promote_int_literal(c_long, 9223372036854775807, .decimal);
pub const __INT_FAST64_WIDTH__ = @as(c_int, 64);
pub const INT_FAST64_FMTd__ = "ld";
pub const INT_FAST64_FMTi__ = "li";
pub const __UINT_FAST64_TYPE__ = c_ulong;
pub const __UINT_FAST64_MAX__ = __helpers.promote_int_literal(c_ulong, 18446744073709551615, .decimal);
pub const UINT_FAST64_FMTo__ = "lo";
pub const UINT_FAST64_FMTu__ = "lu";
pub const UINT_FAST64_FMTx__ = "lx";
pub const UINT_FAST64_FMTX__ = "lX";
pub const __FLT16_DENORM_MIN__ = @as(f16, 5.9604644775390625e-8);
pub const __FLT16_HAS_DENORM__ = "";
pub const __FLT16_DIG__ = @as(c_int, 3);
pub const __FLT16_DECIMAL_DIG__ = @as(c_int, 5);
pub const __FLT16_EPSILON__ = @as(f16, 9.765625e-4);
pub const __FLT16_HAS_INFINITY__ = "";
pub const __FLT16_HAS_QUIET_NAN__ = "";
pub const __FLT16_MANT_DIG__ = @as(c_int, 11);
pub const __FLT16_MAX_10_EXP__ = @as(c_int, 4);
pub const __FLT16_MAX_EXP__ = @as(c_int, 16);
pub const __FLT16_MAX__ = @as(f16, 6.5504e+4);
pub const __FLT16_MIN_10_EXP__ = -@as(c_int, 4);
pub const __FLT16_MIN_EXP__ = -@as(c_int, 13);
pub const __FLT16_MIN__ = @as(f16, 6.103515625e-5);
pub const __FLT_DENORM_MIN__ = @as(f32, 1.40129846e-45);
pub const __FLT_HAS_DENORM__ = "";
pub const __FLT_DIG__ = @as(c_int, 6);
pub const __FLT_DECIMAL_DIG__ = @as(c_int, 9);
pub const __FLT_EPSILON__ = @as(f32, 1.19209290e-7);
pub const __FLT_HAS_INFINITY__ = "";
pub const __FLT_HAS_QUIET_NAN__ = "";
pub const __FLT_MANT_DIG__ = @as(c_int, 24);
pub const __FLT_MAX_10_EXP__ = @as(c_int, 38);
pub const __FLT_MAX_EXP__ = @as(c_int, 128);
pub const __FLT_MAX__ = @as(f32, 3.40282347e+38);
pub const __FLT_MIN_10_EXP__ = -@as(c_int, 37);
pub const __FLT_MIN_EXP__ = -@as(c_int, 125);
pub const __FLT_MIN__ = @as(f32, 1.17549435e-38);
pub const __DBL_DENORM_MIN__ = @as(f64, 4.9406564584124654e-324);
pub const __DBL_HAS_DENORM__ = "";
pub const __DBL_DIG__ = @as(c_int, 15);
pub const __DBL_DECIMAL_DIG__ = @as(c_int, 17);
pub const __DBL_EPSILON__ = @as(f64, 2.2204460492503131e-16);
pub const __DBL_HAS_INFINITY__ = "";
pub const __DBL_HAS_QUIET_NAN__ = "";
pub const __DBL_MANT_DIG__ = @as(c_int, 53);
pub const __DBL_MAX_10_EXP__ = @as(c_int, 308);
pub const __DBL_MAX_EXP__ = @as(c_int, 1024);
pub const __DBL_MAX__ = @as(f64, 1.7976931348623157e+308);
pub const __DBL_MIN_10_EXP__ = -@as(c_int, 307);
pub const __DBL_MIN_EXP__ = -@as(c_int, 1021);
pub const __DBL_MIN__ = @as(f64, 2.2250738585072014e-308);
pub const __LDBL_DENORM_MIN__ = @as(c_longdouble, 3.64519953188247460253e-4951);
pub const __LDBL_HAS_DENORM__ = "";
pub const __LDBL_DIG__ = @as(c_int, 18);
pub const __LDBL_DECIMAL_DIG__ = @as(c_int, 21);
pub const __LDBL_EPSILON__ = @as(c_longdouble, 1.08420217248550443401e-19);
pub const __LDBL_HAS_INFINITY__ = "";
pub const __LDBL_HAS_QUIET_NAN__ = "";
pub const __LDBL_MANT_DIG__ = @as(c_int, 64);
pub const __LDBL_MAX_10_EXP__ = @as(c_int, 4932);
pub const __LDBL_MAX_EXP__ = @as(c_int, 16384);
pub const __LDBL_MAX__ = @as(c_longdouble, 1.18973149535723176502e+4932);
pub const __LDBL_MIN_10_EXP__ = -@as(c_int, 4931);
pub const __LDBL_MIN_EXP__ = -@as(c_int, 16381);
pub const __LDBL_MIN__ = @as(c_longdouble, 3.36210314311209350626e-4932);
pub const __FLT_EVAL_METHOD__ = @as(c_int, 0);
pub const __FLT_RADIX__ = @as(c_int, 2);
pub const __DECIMAL_DIG__ = __LDBL_DECIMAL_DIG__;
pub const _IO_FILE = struct__IO_FILE;
pub const _G_fpos64_t = union__G_fpos64_t;
