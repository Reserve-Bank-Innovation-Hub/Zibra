#!/bin/sh
# SPDX-License-Identifier: Apache-2.0
# Records a stable median wall-time for a real engine review. Run from the
# repository root after `zig build --release=fast -j1`. This is the
# performance gate for the Tiger Style rewrite: each rewrite stage must be
# equal-or-better than the recorded baseline, and no slower than Cobra itself.
#
# Usage: tools/bench.sh [corpus] [runs]
#   corpus  source file to analyse (default: reference/upstream/src/cobra_lib.c)
#   runs    timed repetitions (default: 7)
#
# The engine is pinned to one CPU when `taskset` is available, so a busy host
# cannot move the measurement between cores mid-run. Always report the machine
# state with the number: an agent-heavy host invalidates the comparison.
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
engine="$root/zig-out/bin/zibra"
reference="$root/zig-out/bin/cobra"
corpus="${1:-$root/reference/upstream/src/cobra_lib.c}"
runs="${2:-7}"

if [ ! -x "$engine" ]; then
    echo "engine not built; run: zig build --release=fast -j1" >&2
    exit 1
fi
if [ ! -f "$corpus" ]; then
    echo "corpus not found: $corpus" >&2
    exit 1
fi

pin=""
if command -v taskset >/dev/null 2>&1; then
    pin="taskset -c 0"
fi

# median <space-separated milliseconds> -> median on stdout
median() {
    printf '%s\n' $1 | sort -n | awk '{a[NR]=$1} END { print a[int((NR+1)/2)] }'
}

# bench <binary> -> prints the recorded runs and the median
bench() {
    bin="$1"
    times=""
    i=0
    while [ "$i" -lt "$runs" ]; do
        start=$(date +%s%N)
        $pin "$bin" -n -c 'm int; p' "$corpus" >/dev/null 2>&1
        end=$(date +%s%N)
        times="$times $(( (end - start) / 1000000 ))"
        i=$((i + 1))
    done
    echo "runs:$times"
    echo "median_ms:$(median "$times")"
}

echo "corpus: $corpus ($(wc -l < "$corpus") lines)"
echo "pin: ${pin:-none}"
zibra_out=$(bench "$engine")
echo "zibra $zibra_out"
zibra_ms=$(printf '%s\n' "$zibra_out" | sed -n 's/^median_ms://p')

if [ -x "$reference" ]; then
    cobra_out=$(bench "$reference")
    echo "cobra $cobra_out"
    cobra_ms=$(printf '%s\n' "$cobra_out" | sed -n 's/^median_ms://p')
    awk -v z="$zibra_ms" -v c="$cobra_ms" 'BEGIN {
        if (c > 0) printf "ratio_zibra_over_cobra: %.3f\n", z / c
    }'
else
    echo "cobra: not built (zig build test-references or test); ratio unavailable"
fi
