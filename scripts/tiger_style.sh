#!/bin/sh
# SPDX-License-Identifier: Apache-2.0
#
# Tiger Style gate. Runs Zibra's own rule set (`reference/rules/main/
# tiger_zig.zibra`) over the project's Zig sources and fails when a rule
# reports more matches than the recorded baseline.
#
#   scripts/tiger_style.sh <zibra-binary> <baseline-file> <path>...
#
# `--write` after the baseline path regenerates it instead of comparing:
#
#   scripts/tiger_style.sh zig-out/bin/zibra reference/rules/main/tiger_zig.baseline --write src
#
# The analysis is Zibra's; this script only turns its report into an exit
# status and keeps the invocation reproducible (sorted file list, no
# environment dependencies beyond C_BASE for the rule library).
set -eu

usage="usage: tiger_style.sh <zibra> <baseline> [--write] <path>..."
if [ "$#" -lt 3 ]; then
    echo "$usage" >&2
    exit 2
fi

zibra=$1
baseline=$2
shift 2

write=0
if [ "$1" = "--write" ]; then
    write=1
    shift
fi

rules=reference/rules/main/tiger_zig.zibra
if [ ! -f "$rules" ]; then
    echo "tiger-style: missing rule file $rules (run from the repository root)" >&2
    exit 2
fi
if [ "$write" -eq 0 ] && [ ! -f "$baseline" ]; then
    echo "tiger-style: missing baseline $baseline" >&2
    exit 2
fi

# Translated trees are the replay oracle and generated bindings, not authored
# code; the previous scanner skipped them for the same reason and they make the
# patterns quadratic (a 7,000-line translated unit takes minutes on its own).
files=$(find "$@" -type f -name '*.zig' | grep -v -e '/generated/' -e '/host-generated/' | LC_ALL=C sort)
count=$(printf '%s\n' "$files" | grep -c . || true)
if [ "$count" -eq 0 ]; then
    echo "tiger-style: no Zig files under: $*" >&2
    exit 2
fi
# The analyzer is invoked through an unquoted list, so a path with blanks
# would silently become two files. Reject rather than misreport.
if printf '%s\n' "$files" | grep -q '[[:space:]]'; then
    echo "tiger-style: Zig file names with blanks are not supported" >&2
    exit 2
fi

report=$("$zibra" -n -f "$rules" $files main.zig apps_entry.zig)
counts=$(printf '%s\n' "$report" |
    sed -n 's/^[[:space:]]*[0-9][0-9]*: \([A-Za-z_][A-Za-z_0-9]*\), \([0-9][0-9]*\) patterns.*$/\1 \2/p')

echo "tiger-style: $count files, rule file $rules"

if [ "$write" -eq 1 ]; then
    {
        echo "# Tiger Style rule baseline for reference/rules/main/tiger_zig.zibra."
        echo "# Regenerate with: scripts/tiger_style.sh <zibra> <this file> --write src ..."
        printf '%s\n' "$counts" | sort
    } > "$baseline"
    printf '%s\n' "$counts" | sort | sed 's/^/  /'
    echo "tiger-style: baseline written to $baseline"
    exit 0
fi

status=0
while read -r rule allowed; do
    [ -n "$rule" ] || continue
    case $rule in \#*) continue ;; esac
    actual=$(printf '%s\n' "$counts" | awk -v r="$rule" '$1 == r { print $2; exit }')
    actual=${actual:-0}
    if [ "$actual" -gt "$allowed" ]; then
        echo "tiger-style: REGRESSION $rule reports $actual, baseline allows $allowed"
        status=1
    else
        echo "tiger-style: $rule $actual/$allowed"
    fi
done < "$baseline"

if [ "$status" -ne 0 ]; then
    echo "tiger-style: fix the finding or record the accepted count deliberately" >&2
fi
exit "$status"
