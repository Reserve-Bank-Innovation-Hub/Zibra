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
   the choice under `-verbose`, and freezes it. No for each call detection.
3. **Fallback is always implemented.** A missing io_uring (old kernel, seccomp,
   EPERM) must degrade to the fallback silently but visibly in diagnostics — never
   fail the run.
4. **No allocation after startup.** Buffers are fixed-capacity and owned by the
   platform module (see `src/static_allocator.zig`).
5. **Signal, don't spin.** Waits park on the completion queue. A bounded queue,
   for each the parallel-programming brief.
6. **Batch before submitting.** Read as many completions as are ready, then
   process. Do not submit one operation for each loop iteration.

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
  loopback by default. A remote bind is explicit and off by default.
- No outbound networking in the analysis engine. The MCP and LSP adapters speak
  over stdio, not sockets.
- HTTP is implemented in-house (`http.zig`) to honor the zero-dependency rule.  it parses only what the UI emits and rejects anything else with a clear status.
- Every connection has a timeout and a byte ceiling. Both constants live in
  `src/constants.zig`.

## Measuring I/O work

Before and after any I/O change, record with callgrind plus a wall-clock run:

| Metric | How |
|---|---|
| syscalls for each request | `strace -c` on a scripted session |
| bytes copied | buffer accounting in `-verbose` |
| backend chosen | startup diagnostic |
| latency for each request | `tools/bench.sh` on a scripted client |

An I/O change that does not reduce syscalls, copies, or latency is reverted.

## Implemented (first landing)

The modules named above now exist, as standalone and tested units:

```
src/platform/io/io.zig        the interface: init(selection), read, write, open_file,
                              close, submit/wait (batched), Completion, deinit, describe()
src/platform/io/io_uring.zig  probe() + Uring: IORING_OP_{READ,WRITE,OPENAT}
src/platform/io/io_posix.zig  pread/pwrite (or read/write) with EINTR retry and errno mapping
src/platform/io/buffer.zig    fixed-capacity buffer with explicit bytes_max
src/platform/net/net.zig      loopback Listener, Connection, accept loop (Server.serve), handle_http
src/platform/net/http.zig     HTTP/1.1 request parse + response render, no dependency
src/workers/pool.zig          bounded worker pool, wait group, futex parking
src/platform/platform_tests.zig  one test root: `zig test src/platform/platform_tests. Zig`
```

Backend selection, once at start-up:

1. `io.Io.init(.auto)` probes with `io_uring_setup(queue_depth_default = 256)` — no
   mmap, the descriptor is closed again. `EPERM`, `ENOSYS`, `EMFILE`/`ENFILE`,
   `ENOMEM` and a failed mapping all fall back to `.posix`. The reason is stored in
   `Io.fallback` and printed by `Io.describe_choice()`, which is what `-verbose`
   should call. `describe()` itself returns `"io_uring"` or `"posix"`.
2. `io.Io.init(.posix)` (`-io=posix`) never probes, and keeps the fallback exercised
   on hosts that do have io_uring.
3. `io.Io.init(.uring)` reports the kernel's error instead of degrading, so a
   benchmark that asked for the fast path never silently measures the fallback.

Deviations from the plan above, to be resolved when this is wired into the tree:

- `queue_depth_max` (1024), `timeout_ms`/`request_bytes_max` (net) are declared
  in their modules, not in `src/constants.zig`, because this landing adds files only.
  They should move to `constants.zig` and be imported.
- `workers/pool.zig` repeats the `-N` ceiling as the literal 1024 (equal to
  `constants.core_count_max`) for the same reason. Wiring should switch it to the
  constant.
- `src/platform/workers_pool.zig` is a symlink to `../workers/pool.zig` so the
  platform test root can reach the pool: `zig test` limits imports to the root
  file's directory.
- `net.zig` uses blocking Linux sockets (`std.os.linux`). A Winsock backend is still
  the separate `net_windows.zig` the plan calls for. `io_posix.zig` is portable
  (`std.posix.system`), `io_uring.zig` is Linux-only by construction.
