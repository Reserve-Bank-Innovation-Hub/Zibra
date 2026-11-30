# SIMD and threading: what is compiled, what is chosen at runtime

Zibra must use the whole machine when asked and never assume anything about the
machine it wakes up on. That means every fast path has three parts:

1. a **compile-time** portable implementation (scalar, deterministic).2. a **runtime** choice between compiled variants, made once at startup.3. a **test** proving the variants agree, so the fastest path cannot be silently
   wrong.

## Compile time vs runtime — keep the two apart

| Kind | Lives in | May depend on | Must not |
|---|---|---|---|
| Compile-time | `comptime` blocks, `@Vector` widths, `std.Target` | the target triple the binary was built for | assume the host that runs it |
| Runtime | `src/platform/cpu.zig`, `src/config.zig` | CPUID / `AT_HWCAP`, environment, flags | change after start-up |

A binary built for a baseline target must still use AVX2 on a machine that has
it, so vector code is compiled **unconditionally** into separate functions and
selected by a feature check. Zig cannot emit a target-feature-specific function
on demand, so the practical pattern is:

```zig
// Every variant is compiled. The scalar one is always available.
Fn scanScalar(bytes: []const u8, needle: u8) ?usize { ... }
fn scanVector(comptime lanes: usize, bytes: []const u8, needle: u8) ?usize { ... }

pub const Scan = *const fn ([]const u8, u8) ?usize;

pub fn select() Scan {
    if (cpu.has(.avx2)) return &scanVector(32);
    if (cpu.has(.sse2)) return &scanVector(16);
    return &scanScalar;
}
```

`src/platform/cpu.zig` already does the detection (CPUID on x86-64, `AT_HWCAP` on
AArch64) and compiles `@Vector(16)` and `@Vector(32)` variants. Its probe was
verified to agree with the compiler's host feature set. The selection result is
stored once and never re-probed.

**Rules**

- Detection happens once, at start-up, and is reported under `-verbose`.
- The scalar path stays compiled and tested on every host. A container that
  masks AVX2 must not change results, only speed.
- A flag forces the portable path (`-simd=off`) so the fallback is exercised in
  CI rather than rotting.
- Vector code compares the same bytes as the scalar code. Equivalence tests use
  randomised inputs plus the boundary lengths `0, 1, lanes-1, lanes, lanes+1`.
- No vector fast path may read past the end of a slice. Tail bytes go through the
  scalar loop.

## Where SIMD pays in Zibra

Measured hot paths first (see `optimization-playbook.md`). Candidates, in the
order the profile suggests:

| Path | Operation | Why SIMD helps |
|---|---|---|
| `mem.eqlBytes` | compare two byte ranges | already vectorised by `std.mem.eql`. Replace hand-written loops first |
| `c_lex` | scan to the next delimiter, count newlines | one pass, no branches for each byte |
| `mem.find__func_*` | substring search | compare 16/32 bytes for each step |
| `memset` | bulk zeroing of tables | wide stores |
| token classification | map a byte to a character class | 16-entry lookup by `@shuffle` |

Do not vectorise anything that is not in the profile's top ten.

## Threading

The rules in `parallel-programming.md` are the authority. This section is the
mechanical consequence.

- **Default is one core.** `-N` (already bounded at 1024) sets the worker count.  the default must keep producing byte-identical output, including ordering.
- **Work unit**: a contiguous token range. Each worker owns its range and its
  for each worker arrays. No token-level sharing, no for each token locks.
- **Distribution**: ranges are handed out in chunks, not one token at a time, so
  the queue is touched rarely (batch before locking).
- **Completion**: a wait group counts down. The main thread parks, never spins.
- **Ordering**: results are merged in range order, so `-N4` output equals `-N1`
  output byte for byte. That equality is a required test, not a hope.
- **Measurement**: record `-N1`, `-N4`, `-N16` wall time on the standing corpus.
  A change that does not scale is reverted rather than tuned.
- **When not to thread**: if the profile shows the single-threaded path is I/O
  bound or already dominated by a hardware primitive, do not thread it.

## Interaction with the I/O layer

`src/platform/io/` uses the same discipline: io_uring when the kernel allows it,
`read`/`write` otherwise, chosen once. The completion queue is the only place
threads wait, and it is bounded. See `io-and-networking.md`.
