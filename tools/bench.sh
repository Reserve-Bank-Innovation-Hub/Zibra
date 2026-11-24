#!/bin/sh
# SPDX-License-Identifier: Apache-2.0
# Records a stable median wall-time for a real engine review. Run from the
# repository root after `zig build --release=fast -j1`. This is the
# performance gate for the Tiger Style rewrite: each rewrite stage must be
# equal-or-better than the recorded baseline.
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
engine="$root/zig-out/bin/zibra"
corpus="${1:-$root/upstream/src/cobra_lib.c}"
runs="${2:-7}"

if [ ! -x "$engine" ]; then
    echo "engine not built; run: zig build --release=fast -j1" >&2
    exit 1
fi
if [ ! -f "$corpus" ]; then
    echo "corpus not found: $corpus" >&2
    exit 1
fi

echo "corpus: $corpus ($(wc -l < "$corpus") lines)"
times=""
for _ in $(seq 1 "$runs"); do
    start=$(date +%s%N)
    "$engine" -n -c 'm int; p' "$corpus" >/dev/null 2>&1
    end=$(date +%s%N)
    times="$times $(( (end - start) / 1000000 ))"
done
# Median of the recorded milliseconds.
median=$(printf '%s\n' $times | sort -n | awk '{a[NR]=$1} END { print a[int((NR+1)/2)] }')
echo "runs: $times"
echo "median_ms: $median"