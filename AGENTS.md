# Repository rules

Read and apply [TIGER_STYLE.md](TIGER_STYLE.md) and its linked authoritative
TigerBeetle specification when changing implementation code. The translated
engine is in scope. Do not mark generated code exempt from the rewrite target.

Preserve Cobra behavior and feature parity. Keep the pinned original C source
unchanged as an independent test reference. Validate semantic changes with
differential execution and explicit expected outcomes. Never claim full parity
or full Tiger Style compliance from sampled tests or formatting checks alone.

Retain Cobra and other third-party notices. Original Zibra contributions use
Apache-2.0 as described in [LICENSING.md](LICENSING.md).

Host memory is shared and limited (22 GiB). Helper and generator scripts must
stream output instead of accumulating unbounded lists, cap their item counts,
and fail loudly when a bound is hit. Check `free -g` before a heavy build and
run only one `zig build test*` at a time. An unbounded helper reaching 17 GiB
RSS already caused OOM kills of the session server.

Every invocation of a candidate or reference binary from a sweep must be under
`timeout` (and `ulimit -t` where a shell allows it). The pinned C `lf -f <first
token>` loops forever by design. An interrupted sweep leaves such children
re-parented and burning a core for hours. Kill whole process groups, and sweep
for strays (`ps -eo pcpu,args --sort=-pcpu`) before reporting a run finished.

## Hooks for repositories that use Zibra

A repository that uses Zibra should install the hook that runs it on every code
change. Give the agent [integrations/hooks/AGENTS.md](integrations/hooks/AGENTS.md)
and run `zibra_hook.sh --install` in each checkout. The hook picks the rule set
from the file extension. It reports the findings and lets the commit pass, and
`--strict` blocks a commit on a finding.

## Language versions

The tree requires Zig 0.17, and `build.zig` stops on another release with one
message. A rule run may target an older language release with one selector
string: `-L java17`, `-L python2.7`, `-L zig0.13`. A release whose keyword
table is not checked against the official reference stops the run. Add the
table and its source to `src/lang/keyword_versions.zig` and
`docs/keywords.md` before you mark a release verified.
