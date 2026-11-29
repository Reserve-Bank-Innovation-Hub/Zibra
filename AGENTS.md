# Repository rules

Read and apply [TIGER_STYLE.md](TIGER_STYLE.md) and its linked authoritative
TigerBeetle specification when changing implementation code. The translated
engine is in scope; do not mark generated code exempt from the rewrite target.

Preserve Cobra behavior and feature parity. Keep the pinned original C source
unchanged as an independent test reference. Validate semantic changes with
differential execution and explicit expected outcomes. Never claim full parity
or full Tiger Style compliance from sampled tests or formatting checks alone.

Retain Cobra and other third-party notices. Original Zibra contributions use
Apache-2.0 as described in [LICENSING.md](LICENSING.md).

Host memory is shared and limited (22 GiB). Helper and generator scripts must
stream output instead of accumulating unbounded lists, cap their item counts,
and fail loudly when a bound is hit; check `free -g` before a heavy build and
run only one `zig build test*` at a time. An unbounded helper reaching 17 GiB
RSS already caused OOM kills of the session server.

Every invocation of a candidate or reference binary from a sweep must be under
`timeout` (and `ulimit -t` where a shell allows it): the pinned C `lf -f <first
token>` loops forever by design, and an interrupted sweep leaves such children
re-parented and burning a core for hours. Kill whole process groups, and sweep
for strays (`ps -eo pcpu,args --sort=-pcpu`) before reporting a run finished.
