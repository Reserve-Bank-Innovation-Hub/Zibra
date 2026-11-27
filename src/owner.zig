// SPDX-License-Identifier: Apache-2.0

//! Ownership: for every reference a shared type holds, who keeps it alive.
//!
//! Cobra's `Prim` mixes three ownership regimes in one record: `txt` and `typ`
//! are heap copies (`hmalloc`+`strcpy` in `new_prim`), `fnm` points into the
//! shared `Files` registry, and `nxt`/`prv`/`jmp`/`bound` point at other `Prim`
//! records from the free list. Nothing in the C says which is which, so a
//! `free` or a recycled slot has to remember it. This file says it once, as
//! data, and a comptime check in `src/types_tests.zig` refuses to build when a
//! shared type grows a reference field with no row here.
//!
//! The table. `holder` is who frees the referent (or, for `.source`, who must
//! keep it untouched); `lifetime` is how long the reference may be used.
//!
//! | shared type | field | holder | lifetime | C field |
//! |---|---|---|---|---|
//! | `Token` | `filename` | `.interned`, this file's `NameTable` | the run | `fnm` (from `Files`) |
//! | `Token` | `class` | `.interned`, this file's `NameTable` | the run | `typ` (copied) |
//! | `Token` | `text` | `.source`, the lexer's source buffer | the run | `txt` (copied) |
//! | `Token` | `next` | `.pool`, `token/token_pool.zig` | until released | `nxt` |
//! | `Token` | `previous` | `.pool` | until released | `prv` |
//! | `Token` | `bounds` | `.pool` | until released | `mbnd[4]` |
//! | `Token` | `bound` | `.pool` | until released | `bound` |
//! | `Token` | `jump` | `.pool` | until released | `jmp` |
//! | `Pattern` | `first` | `.pool`, `token/token_pool.zig` | until released | `prim` |
//! | `Pattern` | `last` | `.pool` | until released | `plst` |
//! | `Pattern` | `cursor` | `.pool` | until released | `cur` |
//!
//! In C, `txt` and `typ` are `hmalloc`+`strcpy` copies, `fnm` borrows the file
//! registry, and the links point at `Prim` records from the free list.
//!
//! The `""` and `null` field defaults are static values: a string literal or a
//! null pointer needs no owner and cannot dangle. `Pattern` itself is owned by
//! `pattern/pattern_pool.zig`; a released `Token` has all its references
//! cleared by the pool before the slot is reused, so no row can outlive its
//! referent by accident.
//!
//! Why `text` is not interned while `class` is. The C copies `txt` only because
//! its `free_tokens[128]` recycle list hands a small text buffer back to the
//! next token; the rewrite deletes that list, and the lexer's source buffer
//! already outlives every token of the run, so borrowing is the faithful and
//! smaller equivalent. Interning `text` would put a `TableFull`/`OutOfBytes`
//! ceiling on distinct token texts, which Cobra does not have, while `class`
//! has at most a few dozen distinct values and `fnm` is already shared in C.
//! `NameTable` is generic and interns any string within its bounds, so a later
//! stream that retires source buffers can route `text` through it — and must
//! then change the `text` row here, which the test enforces.
//!
//! Interning is monotonic: `intern_token` that fails on the class leaves the
//! file name it already stored in the table. That costs slots, never
//! correctness, and keeps the failure path free of rollback.

const std = @import("std");
const assert = std.debug.assert;
const constants = @import("constants.zig");
const string_map = @import("stdx/string_map.zig");
const types = @import("types.zig");

/// Who frees a referent, or who must keep it valid when nobody frees it.
pub const Holder = enum {
    /// A byte buffer the engine does not own: the lexer's source, a static
    /// literal, or any caller-supplied slice that must outlive the token.
    source,
    /// The `NameTable` below; lives for the whole run.
    interned,
    /// A `memory/pool.zig` slot; lives until the slot is released.
    pool,
    /// A fixed arena owned by the module that handed the slice out; lives until
    /// the worker or the run ends (array names and indices here).
    arena,
};

/// One row of the table in this file's header.
pub const Row = struct {
    /// Field name in the shared type.
    field: []const u8,
    /// Who keeps it alive.
    holder: Holder,
    /// The C field it stands for, for the reader comparing with `cobra_prim.h`.
    c_name: []const u8,
};

/// Every reference field of `types.Token`.
pub const token_rows = [_]Row{
    .{ .field = "filename", .holder = .interned, .c_name = "fnm" },
    .{ .field = "class", .holder = .interned, .c_name = "typ" },
    .{ .field = "text", .holder = .source, .c_name = "txt" },
    .{ .field = "next", .holder = .pool, .c_name = "nxt" },
    .{ .field = "previous", .holder = .pool, .c_name = "prv" },
    .{ .field = "bounds", .holder = .pool, .c_name = "mbnd[4]" },
    .{ .field = "bound", .holder = .pool, .c_name = "bound" },
    .{ .field = "jump", .holder = .pool, .c_name = "jmp" },
};

/// Every reference field of `types.Pattern`.
pub const pattern_rows = [_]Row{
    .{ .field = "first", .holder = .pool, .c_name = "prim" },
    .{ .field = "last", .holder = .pool, .c_name = "plst" },
    .{ .field = "cursor", .holder = .pool, .c_name = "cur" },
};

/// Every reference field of `array_store.Array_var` (`cobra_array.c:Arr_var`).
pub const array_rows = [_]Row{
    .{ .field = "name", .holder = .arena, .c_name = "name" },
    .{ .field = "all", .holder = .pool, .c_name = "all" },
    .{ .field = "buckets", .holder = .arena, .c_name = "ht" },
    .{ .field = "next", .holder = .pool, .c_name = "nxt" },
    .{ .field = "free_next", .holder = .pool, .c_name = "nxt (free_arr)" },
};

/// Every reference field of `array_store.Array_element` (`cobra_array.c:Arr_el`).
pub const array_element_rows = [_]Row{
    .{ .field = "index", .holder = .arena, .c_name = "a_index" },
    .{ .field = "text", .holder = .source, .c_name = "s" },
    .{ .field = "pointer", .holder = .pool, .c_name = "p" },
    .{ .field = "forward", .holder = .pool, .c_name = "forw" },
    .{ .field = "backward", .holder = .pool, .c_name = "back" },
    .{ .field = "next", .holder = .pool, .c_name = "nxt" },
};

/// Every reference field of `variable.Variable` (`cobra_prog.c:Var_nm`).
pub const variable_rows = [_]Row{
    .{ .field = "name", .holder = .source, .c_name = "nm" },
    .{ .field = "text", .holder = .source, .c_name = "s" },
    .{ .field = "token", .holder = .pool, .c_name = "pm" },
    .{ .field = "next", .holder = .pool, .c_name = "nxt" },
    .{ .field = "free_next", .holder = .pool, .c_name = "nxt (v_free)" },
};

/// True when a value of `T` holds a reference: a pointer, an optional pointer,
/// or an array of references.
pub fn holds_reference(comptime T: type) bool {
    // A field of a shared record is storage, never a function body.
    assert(@typeInfo(T) != .@"fn");
    assert(@typeName(T).len > 0);
    const is_reference = switch (@typeInfo(T)) {
        .pointer => true,
        .optional => |optional| holds_reference(optional.child),
        .array => |array| holds_reference(array.child),
        else => false,
    };
    // Whatever holds a reference occupies storage; a zero-sized type cannot.
    assert(!is_reference or @sizeOf(T) > 0);
    return is_reference;
}

/// Refuses to compile unless every reference field of `T` has exactly the rows
/// the table claims and every row names a reference field that exists.
///
/// The two directions and the duplicate check are one pass each, so a field
/// added to `types.Token` without a row here cannot compile, and neither can a
/// row left behind by a deleted field.
pub fn require_complete(comptime T: type, comptime rows: []const Row) void {
    comptime {
        const info = @typeInfo(T).@"struct";
        assert(info.field_names.len > 0);
        assert(info.field_names.len == info.field_types.len);
        assert(rows.len > 0);
        for (info.field_names, info.field_types) |name, FieldType| {
            if (!holds_reference(FieldType)) continue;
            var documented = false;
            for (rows) |row| documented = documented or std.mem.eql(u8, row.field, name);
            if (!documented) {
                @compileError("src/owner.zig: " ++ @typeName(T) ++ "." ++
                    name ++ " holds a reference but has no ownership row");
            }
        }
        for (rows, 0..) |row, index| {
            var FieldType: ?type = null;
            for (info.field_names, info.field_types) |name, Candidate| {
                if (std.mem.eql(u8, name, row.field)) FieldType = Candidate;
            }
            const Kind = FieldType orelse @compileError(
                "src/owner.zig: ownership row " ++ row.field ++ " names no field",
            );
            if (!holds_reference(Kind)) {
                @compileError("src/owner.zig: row " ++ row.field ++ " is not a reference");
            }
            for (rows[index + 1 ..]) |other| {
                if (std.mem.eql(u8, row.field, other.field)) {
                    @compileError("src/owner.zig: two rows for " ++ row.field);
                }
            }
        }
    }
}

/// The one table of interned `class` and `filename` strings. Sized from
/// `constants.zig`: enough distinct names for every file and class, and enough
/// arena bytes for every file's full path. One per run, never copied.
pub const NameTable = string_map.string_map_type(
    constants.name_count_max,
    constants.name_bytes_max,
    constants.path_max,
);

/// Handled failures of the table.
pub const Error = NameTable.Error;

/// Builds a token whose `class` and `filename` are interned in `names`, so the
/// token borrows text the table owns for the whole run. `text` stays borrowed
/// from the source buffer (see the module header).
pub fn intern_token(
    names: *NameTable,
    text: []const u8,
    class: []const u8,
    filename: ?[]const u8,
    line: i32,
    sequence: i32,
) Error!types.Token {
    assert(names.count() <= names.capacity());
    assert(text.len <= constants.token_text_max);
    const owned_class = try names.intern(class);
    const owned_filename = if (filename) |path| try names.intern(path) else null;
    const token = types.Token.init(text, owned_class, owned_filename, line, sequence);
    assert(holds(names, owned_class));
    assert(token.class.ptr == owned_class.ptr);
    return token;
}

/// True when `bytes` needs no owner here: the empty literal is a static value,
/// and any other slice must lie inside `names`' arena.
pub fn holds(names: *const NameTable, bytes: []const u8) bool {
    assert(names.count() <= names.capacity());
    assert(names.bytes_available() <= NameTable.bytes_max_of);
    // A static literal is nobody's payload; anything else must be in the arena.
    if (bytes.len == 0) return true;
    return names.owns(bytes);
}
