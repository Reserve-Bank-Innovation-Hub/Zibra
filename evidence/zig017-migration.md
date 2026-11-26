# Migrating the translation tools from Zig 0.14.1 to 0.17.1

## The toolchain question, answered

`0.17.1` is **already installed and is the stable release**: `/usr/bin/zig
version` prints `0.17.1`, and `zig env` reports `lib_dir: /usr/lib/zig`,
`version: "0.17.1"`. Nothing needs downloading.

The 0.14.1 copy at
`/home/a/research/nozlop/.tooling/zig-x86_64-linux-0.14.1/zig` exists only
because the translation tools were written against the 0.14 standard library,
and `build.zig` pins them through `-Dzig14`. The engine and every shipped
artifact already build with 0.17.1.

## Verified substitutions (checked against `/usr/lib/zig/std` on 0.17.1)

| 0.14.1 idiom | 0.17.1 replacement | Evidence |
|---|---|---|
| `pub fn main() !void` | `pub fn main(init: std.process.Init) !void` | `std/process.zig:31` |
| `std.process.argsAlloc(alloc)` | `try init.minimal.args.toSlice(init.arena.allocator())` | `std/Random/benchmark.zig:136` |
| `std.heap.ArenaAllocator.init(page_allocator)` in `main` | `init.arena.allocator()` (process-lifetime arena provided) | `std/process.zig:36` |
| `std.io.getStdOut().writer()` | `var buf: [0x1000]u8 = undefined; var w = std.Io.File.stdout().writer(io, &buf); const out = &w.interface;` | `std/Io/File.zig:597`, `std/Build.zig:2731` |
| `std.fs.cwd()` | `std.Io.Dir.cwd()` | `std/Io/Dir.zig:88` |
| `dir.readFileAllocOptions(alloc, path, max, null, 1, 0)` | `dir.readFileAllocOptions(io, path, gpa, .limited(max), .@"1", 0)` | `std/Io/Dir.zig:1353` |
| `std.ArrayList(T).init(a)` | `std.array_list.Managed(T).init(a)` | `std/array_list.zig:11` |
| `std.mem.indexOf` | `std.mem.find` | `std/mem.zig:1487` |
| `Ast.parse(alloc, src, .zig)` | `Ast.parse(alloc, src, .{})` | `std/zig/Ast.zig:142` |
| `@intCast(node_index)` | `Ast.Node.Index` is now an **enum(u32)**; use the enum or `@backingInt`/`@fromBackingInt` | `std/zig/Ast.zig:2920` |
| `x ** n` | `@splat(v)` | 0.17 release notes |
| `|err|` capture on `errdefer` | removed; wrap in an inner `!void` fn | 0.17 release notes |

## Scale of the work

Files needing changes, by API:

| API | Files |
|---|---:|
| `std.process.argsAlloc` | 17 |
| `std.fs.cwd()` | 24 |
| `std.mem.indexOf` | 32 |
| `std.ArrayList(T).init` | 27 |
| `std.io.getStdOut` | 1 |
| `std.zig.Ast` node indexing | 5 |

## Why this is not a blind find-and-replace

A trial migration of `tools/tiger_style_scan.zig` reached a hard stop at
`Ast.Node.Index`: in 0.14 the node index is a plain `u32`, so the scanner does
raw arithmetic (`@intCast(index)`, `node < tree.nodes.len`). In 0.17 it is an
`enum(u32)`, so every such site must switch to the enum or `@backingInt`. That
is a semantic change per site, not a rename.

## Order of work

1. **Low-risk tools first** (no `Ast` use): `thread_limit`, `split_output`,
   `lexer_number`, `lexer_name`, `graph`, `extend`, `fix`, `numeric_fix`,
   `prepare`, `lower`, `regenerate`, `replay`.
2. **AST tools last** (5 files), since `Ast.Node.Index` needs per-site review.
3. Then delete the pin: remove the `-Dzig14` option from `build.zig`, drop
   `add_tools_step`/`add_schedules`/`add_repair_tests`' `zig14` parameter, and
   use `b.graph.zig_exe` (0.17.1) everywhere.

## Gate for every step

The translator must produce byte-identical output after migration:

- `zig build test-replay` → **56/56 identical on all four targets** is the
  acceptance test. It compares generator output against the checked-in
  `generated/` tree, so any behavioural drift in `prepare`/`lower`/`fix`/
  `extend`/`regenerate` shows up immediately.
- The full 15-step suite must also stay green.

Migration is only worth doing if replay stays at 56/56; otherwise the 0.14 pin
is buying real stability rather than convenience.
