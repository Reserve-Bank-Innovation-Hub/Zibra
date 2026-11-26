# I/O and networking: dedicated files, host-adaptive

All I/O and networking live in their own modules — never scattered through the
engine. TigerBeetle's rule applies: the control flow of the program must stay
under its own control, not react to every external event.

## File ownership

```
src/platform/io/
  io.zig            the interface every caller uses
  io_linux.zig      io_uring fast path (Linux ≥ 5.1)
  io_posix.zig      read/write + epoll fallback (Linux without io_uring, BSD, macOS)
  io_windows.zig    IOCP / overlapped fallback
  buffer.zig        fixed-capacity read buffers, no allocation after startup
src/platform/net/
  net.zig           the interface (listener, connection, request/response)
  net_posix.zig     sockets, accept loop
  net_windows.zig   Winsock
  http.zig          minimal HTTP/1.1 for the web adapter (no external dependency)
```

Rules:

1. **One interface.** `io.zig` exposes `read`, `write`, `accept`, `connect`,
   `close` and a completion/queue type. Callers never branch on the host.
2. **Selected once at startup.** `io.init(io_backend)` probes the host, prints
   the choice under `-verbose`, and freezes it. No per-call detection.
3. **Fallback is always implemented.** A missing io_uring (old kernel, seccomp,
   EPERM) must degrade to the fallback silently but visibly in diagnostics — never
   fail the run.
4. **No allocation after startup.** Buffers are fixed-capacity and owned by the
   platform module (see `src/static_allocator.zig`).
5. **Signal, don't spin.** Waits park on the completion queue; a bounded queue,
   per the parallel-programming brief.
6. **Batch before submitting.** Read as many completions as are ready, then
   process; do not submit one operation per loop iteration.

## io_uring selection (Linux)

```
probe order: io_uring_setup(entries) -> on success use io_uring
              EPERM / ENOSYS / ENOMEM -> fall back to read/write + epoll
```

- Probe with the smallest queue depth needed by the configured limits, and state
  the bound (queue depth is capped by `constants.io_queue_depth_max`).
- Report the chosen backend in `-verbose` output and in the web UI's status line,
  so a benchmark always says which path it measured.
- The fallback must be exercised by a test (`-io=posix` forcing flag) so it does
  not rot.

## Networking policy

- The only network surface Zibra ships is the **local web UI**, bound to
  loopback by default; a remote bind is explicit and off by default.
- No outbound networking in the analysis engine. The MCP and LSP adapters speak
  over stdio, not sockets.
- HTTP is implemented in-house (`http.zig`) to honour the zero-dependency rule;
  it parses only what the UI emits and rejects anything else with a clear status.
- Every connection has a timeout and a byte ceiling; both constants live in
  `src/constants.zig`.

## Measuring I/O work

Before and after any I/O change, record with callgrind plus a wall-clock run:

| Metric | How |
|---|---|
| syscalls per request | `strace -c` on a scripted session |
| bytes copied | buffer accounting in `-verbose` |
| backend chosen | startup diagnostic |
| latency per request | `tools/bench.sh` on a scripted client |

An I/O change that does not reduce syscalls, copies, or latency is reverted.
