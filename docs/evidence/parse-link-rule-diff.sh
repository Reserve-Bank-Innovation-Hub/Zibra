#!/bin/sh
# Compare the linked inline-program parser with the pinned C build on the rule
# programs the repository ships.
#
# Usage: docs/evidence/parse-link-rule-diff.sh <candidate> <reference>
#   candidate  zig-out/bin/zibra (hand-written parser linked)
#   reference  a C build of reference/upstream/src/*.c
#
# Each program runs with `-f` over reference/upstream/src/cobra_sym.c, with
# C_BASE pointing at the pinned rules. stdout, stderr and the exit status are
# compared byte for byte; the script prints one line per program and exits
# non-zero if any differs. It streams (two files per run, no accumulation).

set -u

candidate=${1:?usage: parse-link-rule-diff.sh <candidate> <reference>}
reference=${2:?usage: parse-link-rule-diff.sh <candidate> <reference>}
input=reference/upstream/src/cobra_sym.c
tmp=${TMPDIR:-/tmp}/parse-link-rule-diff.$$
mkdir -p "$tmp"
trap 'rm -rf "$tmp"' EXIT

C_BASE=reference/upstream/rules
export C_BASE

same=0
differ=0
for name in trygsub tryprefix longest_identifier idents idents2 count2 \
            factorial float powers sieve1 sieve2 shortest_fct print_format; do
    program=reference/upstream/rules/version5/$name.cobra
    "$candidate" -n -f "$program" "$input" > "$tmp/c.out" 2> "$tmp/c.err"
    echo "$?" > "$tmp/c.rc"
    "$reference" -n -f "$program" "$input" > "$tmp/r.out" 2> "$tmp/r.err"
    echo "$?" > "$tmp/r.rc"
    if cmp -s "$tmp/c.out" "$tmp/r.out" &&
       cmp -s "$tmp/c.err" "$tmp/r.err" &&
       cmp -s "$tmp/c.rc" "$tmp/r.rc"; then
        echo "SAME  $name"
        same=$((same + 1))
    else
        echo "DIFF  $name"
        differ=$((differ + 1))
    fi
done
echo "SUMMARY same=$same differ=$differ"
test "$differ" -eq 0
