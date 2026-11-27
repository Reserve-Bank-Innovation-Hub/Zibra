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

## Findings from the repair-tools migration (verified, not guessed)

The `fix`, `numeric_fix`, `extend` and `graph` migration surfaced four changes
that the initial table missed. All four are confirmed by the 0.17.1 sources and
by a compiling, passing test suite.

| Change | 0.14.1 | 0.17.1 | Impact |
|---|---|---|---|
| **`Ast.Node.Data` is a per-tag tagged union** | `data[node].lhs` / `.rhs` | `.node_and_node`, `.node_and_token`, `.opt_node_and_opt_node`, `.token`, …; absent optionals are `.none` | **largest change** — every AST consumer must map per tag |
| `std.meta.fields` | returns a slice | `@compileError`; use `@typeInfo(T).@"struct".field_names` | compile-time introspection |
| `Allocator.dupeZ` | present | `allocator.dupeSentinel(u8, s, 0)` | 5 sites in `fix.zig` alone |
| `std.mem.trimLeft/trimRight` | present | `trimStart`/`trimEnd` | helpers |
| `ArrayList` | `init(allocator)`, `.writer()` | unmanaged `= .empty`, allocator per call, no `writer()` | build text with `allocPrint` + `appendSlice` |
| `Ast.fullCall` | also handled builtin calls | builtins use `builtinCallParams` with `[2]Node.Index` | `printf(...)` still a normal call |

`std.array_list.Managed` is marked `/// Deprecated.` in 0.17.1
(`std/array_list.zig:10`), so the unmanaged form is the correct target even
though the first table named `Managed`.

### Independent verification of the `Node.Data` mapping

Rather than trust a hand mapping, the agent wrote a throw-away oracle that
parsed **1,863 files** (`intermediate/**` plus all four `generated/` targets),
reconstructed each touched node's source text and compared it against the arm
chosen:

```
assign=682358 compound=33825 shift=8363 array=80609 field=783516
builtin_two=1214384 deref=303910   mismatches=0
```

That is the standard for the remaining AST tools: prove the arm, do not guess.

## Repair-tools gate (0.17.1)

```
zig test tools/fix.zig          -> All 4 tests passed
zig test tools/numeric_fix.zig  -> All 1 tests passed
zig test tools/extend.zig       -> All 3 tests passed
zig test tools/graph.zig        -> All 3 tests passed
zig build-exe tools/{fix,extend,graph}.zig -> rc=0
zig fmt --check <four files>    -> rc=0
```

No `count_exact` expectation was relaxed; the `expected … found …` lines in the
output come from tests asserting their own negative paths.

## Platform-tool findings (darwin / macho / pe / notices)

The fourth migration surfaced one genuine semantic break and one important
environmental trap.

**Semantic break — `{}` no longer calls custom formatters.** `std.zig.fmtId(x)`
printed with `{}` yields `. { .bytes = { 114, … }, .flags = … }`; it must be
`{f}`. In `darwin.zig` this silently mangled generated symbol names until the
file's own alias test caught it. Anywhere a custom `format` method is involved,
use `{f}`.

**Environmental trap — gitignored bison outputs.** `upstream/src/cobra_prog.c`,
`cobra_eval.c` and `cobra_prog.h` are generated by bison and listed in
`upstream/.gitignore`, so a fresh worktree has 54 of the 56 units and
`regenerate` fails with `PinnedCobraSourceSetChanged`. This — not a code
regression — is why two earlier agent worktrees reported a broken baseline.
Every agent worktree must stage `upstream/` as well as `intermediate/`,
`tooling/cache14` and the translator binary.

More substitutions confirmed:

| 0.14.1 | 0.17.1 |
|---|---|
| `{}` for a custom formatter | `{f}` |
| `Child.run` result `Term` struct fields | `Term` is `union(enum)`: `.exited: u8`, `.signal: SIG`, `.stopped`, `.unknown` |
| `getEnvVarOwned` | `std.process.Environ.getAlloc(environ, gpa, key)`; tests use `std.testing.environ` and `std.testing.io` |
| `indexOfScalarPos` / `indexOfAny` | `findScalarPos` / `findAny` |
| `FnProto.ast.return_type`, `VarDecl.ast.init_node` as `Index` 0 | `Node.OptionalIndex`; `.unwrap() orelse .root` preserves the old reading |

### Behavioural proof for the platform tools

- `platform_notices`: regenerated `LICENSES/Darwin-header-NOTICES` and
  `docs/evidence/platforms/darwin-headers.sha256` are byte-identical to the
  committed files (`56 units × 2 targets, 183 headers, 111 comments`).
- `macho_audit`: end-to-end on real macOS executables produced
  `libSystem_tbd_sha256=01089e97…0588ab`, `compatible_export_symbols=9970`,
  matching the committed report.
- `pe_audit`: `load_exports("/usr/lib/zig", "kernel32.dll")` → 1669 exports and
  four hash lines equal to `windows-import-definitions.sha256`.
- `darwin.zig` in isolation: `replay 56/56` for `x86_64-linux-musl`,
  `x86_64-macos`, `aarch64-macos` (the Windows target never calls it).

### Known evidence artifact to regenerate

`docs/evidence/platforms/fortify/{0..5}.status` record
`{any}`-rendered `process.Child.Term` values. 0.17 renamed the fields, so a rerun
would write `reference=exited with code 0` instead of
`reference=process.Child.Term{ .Exited = 0 }`. No assertion changed
(`match=true`); the files only need regeneration by their owner.

## Analyzer-tool findings (scanner, coverage, audits)

The fifth migration produced the strongest single proof in the whole effort: the
**style scanner is byte-identical** to a 0.14.1-built reference.

```
fixed set      BYTE-IDENTICAL  md5 6a02dad5…3834
544-file run   BIG-RUN-IDENTICAL md5 4f0f5ef4…ab20
               (all counters non-zero: funcs=24604 over_len=624 over_cols=12189
                low_assert=23902 uppercase=3440 lines_over_cols=63390)
548-file sweep identical=544, mismatches=4 — each explained:
  · 3 files where 0.14 rejected `.async(` and 0.17 parses it
  · 1 evidence copy using `**`, removed from the language
synthetic edges EDGE-IDENTICAL (unnamed tests, camelCase fns, @"quoted names",
  tabs, non-ASCII, 100/101-column and 70/71-line boundaries)
```

Because the scanner is how every other claim in this project is measured, a
byte-identical scanner is what makes the other migrations' numbers trustworthy.

### The trap that would have shipped a segfault

**Unmanaged `ArrayList` mixes allocators fatally.** In 0.17 every
`append`/`print(gpa, …)` must receive the allocator that owns `items`. Passing a
per-unit arena to grow a buffer allocated in the outer arena segfaulted inside
`Io.Writer`/`memcpy`. `coverage`, `char_audit` and `numeric_audit` now thread an
explicit report allocator (`Sink`).

Removing per-unit arenas to "simplify" also caused a measured memory
regression — peak RSS **1,879,644 kB vs 140,212 kB** — restored to 160,956 kB by
keeping the per-unit arenas. Measured from `/proc/<pid>/status VmHWM`, which is
why the arenas stay.

### More confirmed substitutions

| 0.14.1 | 0.17.1 |
|---|---|
| `Term.Exited` `{any}` → `process.Child.Term{ .Exited = 0 }` | `union(enum)` with `.success()`; `{any}` prints `.{ .exited = 0 }` |
| `Child.run(max_output_bytes)` | `std.process.run(gpa, io, .{ .stdout_limit = .limited(n), .stderr_limit = .limited(n) })` |
| `std.os.linux.E.init(r)` | `std.os.linux.errno(r)` |
| `File.read` | `file.reader(io, &.{})` + `readSliceShort` |
| `makePath` / `copyFile(3 args)` | `createDirPath` / `copyFile(src, dir, dest, io, .{})` |
| `.test_decl` name `0` when unnamed | `.opt_token_and_node[0]` is `.none` |

`repeat.zig` renders the legacy `Term` text explicitly so its evidence TSV stays
byte-stable rather than silently changing format.
