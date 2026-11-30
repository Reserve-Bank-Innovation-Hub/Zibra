# Parallel programming rules (from King Butcher, TigerBeetle — "Proficient Parallel Programming")

This is the standing brief for every Zibra performance decision. It is distilled
from the talk and applies to the engine rewrite, the adapters and the tools.

## Definitions to keep straight

- **Parallel** = two things at the same time (two coins flipping). The OS gives
  you this for free once you describe work with threads.
- **Concurrency** = two things in flight, not necessarily simultaneously. Write
  the concurrency. Parallelism is the by-product.

## When *not* to thread (the talk's "nope" list)

| Situation | Why |
|---|---|
| Tasks depend on each other | No concurrency exists to exploit |
| The whole design would have to change | Redesign the system instead of bolting on threads (the GIL argument) |
| Concurrency already exists | Non-blocking I/O, SIMD, or a GPU already gives parallelism |
| A single thread is fast enough | Waking a thread costs ~5 µs. Sorting 100 ints costs ~3–5 µs. Spawning costs ~5× a wake |

TigerBeetle itself hit this: offloading checksums and sorting to threads helped
but made the deterministic scheduler hard to reason about, so they **replaced the
slow checksum with a hardware AES implementation** and removed the problem
entirely. *Optimize the single-threaded path first.*

## Measure before and after

1. Profile the whole application. Find CPU hotspots.
2. Use an existing pool/queue implementation before writing primitives.
3. Have a measurement that shows the threading change actually helped —
   threading can make things slower through dependencies, contention and spinning.

## The four rules of the talk

**1. Accumulate** — more tests, higher concurrency.

**2. Saturate** — make tasks fat enough to amortise scheduling, but not so fat
that cores idle. Too small wastes on contention. Too big leaves cores free.

**3. Cut off communication** — the killer of scalability. *Prefer duplicating work
over communicating.* Race-to-register: let every thread compute, and only the
first to register wins.

**4. Consolidate** — ask for help. Use the library, not a hand-rolled primitive.

## The sins

### Spinning
- `while (!flag) {}` — never.
- `pause` instructions — still bad unbounded.
- `yield()` — usually wrong: it often only considers the current core, and may
  hand the CPU to an unrelated thread.
- **Fix: signalling.** Park on a queue. Wake the waiter when the work is done.
  Queues all the way down, including in hardware (cache coherence).
- **Avoid the thundering herd** — chained wakeups: wake one, which wakes the next.

### Dependencies
- Don't funnel tasks onto one shared resource. Run as many as possible.
- Critical sections must be *registration only*, not the whole operation.
- Avoid deferred handoffs (unlock by giving the lock to another thread): good for
  fairness, terrible for throughput, because you wait on a scheduler you don't own.
- Prefer channels/queues to ad-hoc mutexes: `send`/`receive` are the only critical
  section.
- Use a **wait group** (counter down to zero) instead of N joins.
- Prefer an event listener over a condition variable for arbitrary predicates.
- Prefer RW locks over mutexes for read-heavy work. RCU where one writer swaps.

### Contention
- Contention, not the mutex, is the real killer: atomic collisions slow each other.
- Use hardware atomics where the operation maps onto one.
- Otherwise **back off** — measured ~2× throughput over naive retry.
- Lock-free queue trick: **check the length before locking**, so pop-on-empty is
  cheap. Only update counts on actual modification.
- **Split the resource**: futex-style for each address wait queues. Shard maps
  (DashMap-style). Put independent hot fields on dedicated cache lines.
- **Batch before locking**: push five items, then take the lock once.

## Tiger Style performance rules that pair with the above

- Back-of-the-envelope sketches for network, disk, memory, CPU (bandwidth and
  latency) before coding. Land within 90 % of the global maximum.
- Optimize the slowest resource first, weighted by frequency.
- Keep a clear **control plane / data plane** split. Batch the data plane so
  assertions stay cheap.
- Give the CPU large predictable chunks. Don't make it change lanes.
- Be explicit. Don't rely on the compiler guessing.
- **Extract hot loops into standalone functions with primitive arguments and no
  `self`**, so fields can stay in registers and a reader can spot redundant work.
- No allocation after startup (see `static_allocator.zig`), which also removes
  allocator contention by construction.

## How this maps onto Zibra

| Talk rule | Zibra consequence |
|---|---|
| Cut off communication | Each worker owns a contiguous token range. No shared for each token state |
| Signal, don't spin | `workers/` parks on a bounded queue. Wakeups are explicit |
| Wait group, not N joins | The run loop counts down completions once |
| Batch before locking | Token ranges are handed out in chunks, not for each token |
| Split the resource | Per-worker pattern lists, arrays and pools (as Cobra already does with `[ix]`) |
| Optimize single-threaded first | `-N1` is the default and the benchmark baseline |
| Hardware-accelerated primitives | Prefer `std.crypto`/CPU instructions over hand-written loops for checksums and compares |
