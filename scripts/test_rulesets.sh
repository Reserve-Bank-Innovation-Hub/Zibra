#!/bin/sh
# SPDX-License-Identifier: Apache-2.0
#
# Cross-language Tiger rule-set differential.
#
# For each violation there is one C fixture that the C Tiger set flags with a
# known rule id, and one translation for every language whose Tiger set
# expresses the same rule. The C report is the reference for the *rule*: it
# proves the fixture is a Tiger violation and fixes the line. It is not an
# implementation oracle for the other languages, which have no pinned engine.
# Each translation must therefore report its own mapped id on its own marked
# line. See docs/evidence/ruleset-differential-2026-12-04.md.
#
#   scripts/test_rulesets.sh <zibra-binary>
#
# Run from the repository root. The data files are:
#
#   tests/rulesets/matrix.tsv      violation <tab> language <tab> expected id
#   tests/rulesets/languages.tsv   language <tab> ext <tab> set <tab> flag
#   tests/rulesets/<violation>/    c.c and one <language>.<ext> for each row
#
# A fixture marks the line the rule is expected to report with
# `ruleset:match`; the token pattern reports the first line of its match, which
# for a function rule is the function's head, not the inner offending token.
#
# The engine's `-f` report prints a rule count and the rule's ordinal, never a
# line, so each run appends one `ps json <id>` command: that is the shipped
# `ps` command and it prints the match with its line. The rule file is used
# exactly as it ships.
#
# Exit status: 0 every cell agrees, 1 a cell disagrees, 2 a harness error.
#
# Bounds: at most 26 violations, 17 languages, 512 matrix rows and 1024 engine
# runs. Every run is `timeout -k 5 60`, which signals the engine's process
# group, so an interrupted run leaves no child behind.
set -eu

usage="usage: test_rulesets.sh <zibra-binary>"
if [ "$#" -ne 1 ]; then
    echo "$usage" >&2
    exit 2
fi

zibra=$1
base=tests/rulesets
marker=ruleset:match
max_violations=26
max_languages=17
max_rows=512
max_runs=1024

die () {
    echo "rulesets: $1" >&2
    exit 2
}

if [ ! -x "$zibra" ]; then
    die "no executable '$zibra'"
fi
if [ ! -f "$base/matrix.tsv" ] || [ ! -f "$base/languages.tsv" ]; then
    die "missing $base/matrix.tsv or $base/languages.tsv (run from the repository root)"
fi
if ! command -v timeout >/dev/null 2>&1; then
    die "timeout(1) is required"
fi
: "${C_BASE:=reference/upstream/rules}"
export C_BASE

# A CPU limit behind the wall-clock timeout, where the shell provides one.
ulimit -t 120 2>/dev/null || true

tab=$(printf '\t')
tmp=$(mktemp -d "${TMPDIR:-/tmp}/zibra-rulesets.XXXXXX") || die "cannot create a temporary directory"
trap 'rm -rf "$tmp"' EXIT
trap 'exit 130' INT TERM

# The expected id for one (violation, language) pair, or the empty string.
expected_id () {
    awk -F"$tab" -v v="$1" -v l="$2" '
        $1 == v && $2 == l { print $3; found = 1; exit }
        END { if (!found) print "" }' "$base/matrix.tsv"
}

# One engine invocation under the timeout, with the language's token map.
run_engine () {
    if [ "$2" = "-" ]; then
        timeout -k 5 60 "$zibra" -n -f "$1" -c "ps json $3" "$4"
    else
        timeout -k 5 60 "$zibra" -n "$2" -f "$1" -c "ps json $3" "$4"
    fi
}

# The table row. $4 is every id the set reported, $5 the line, $6 the verdict.
report_row () {
    printf '%-24s %-10s %-30s %-40s %-11s %s\n' "$1" "$2" "$3" "$4" "$5" "$6"
}

rows=0
while IFS="$tab" read -r v l id; do
    case $v in ''|\#*) continue ;; esac
    rows=$((rows + 1))
    [ "$rows" -le "$max_rows" ] || die "matrix.tsv has more than $max_rows rows"
    [ -n "$l" ] && [ -n "$id" ] || die "matrix.tsv: short row for $v"
    [ -d "$base/$v" ] || die "matrix.tsv: no fixture directory $base/$v"
    grep -q "^$l$tab" "$base/languages.tsv" || die "matrix.tsv: unknown language '$l' in $v"
done < "$base/matrix.tsv"

if cut -f1,2 "$base/matrix.tsv" | grep -v -e '^#' -e '^$' | sort | uniq -d | grep -q .; then
    die "matrix.tsv repeats a (violation, language) row"
fi

languages=0
while IFS="$tab" read -r name ext set flag; do
    case $name in ''|\#*) continue ;; esac
    languages=$((languages + 1))
    [ "$languages" -le "$max_languages" ] || die "languages.tsv has more than $max_languages languages"
    [ -n "$ext" ] && [ -n "$set" ] && [ -n "$flag" ] || die "languages.tsv: short row for $name"
done < "$base/languages.tsv"

# The violations, in the order their C oracle row appears in the matrix.
awk -F"$tab" '$1 !~ /^#/ && $2 == "c" { print $1 }' "$base/matrix.tsv" > "$tmp/violations"
violations=$(grep -c . "$tmp/violations" || true)
[ "$violations" -gt 0 ] || die "matrix.tsv has no C oracle row"
[ "$violations" -le "$max_violations" ] || die "more than $max_violations violations"

agree=0
disagree=0
skipped=0
runs=0
oracle_ok=0
oracle_bad=0

printf '%-24s %-10s %-30s %-40s %-11s %s\n' \
    violation language "expected id" "found ids" "line" verdict

while IFS= read -r violation; do
    [ -n "$violation" ] || continue
    directory=$base/$violation
    oracle_fixture=$directory/c.c
    [ -f "$oracle_fixture" ] || die "$violation: no c.c"
    oracle_marker=$(grep -n "$marker" "$oracle_fixture" | head -n 1 | cut -d: -f1)
    [ -n "$oracle_marker" ] || die "$violation/c.c: no '$marker' line"

    while IFS="$tab" read -r language ext set flag; do
        case $language in ''|\#*) continue ;; esac
        expected=$(expected_id "$violation" "$language")
        if [ ! -f "$set" ]; then
            report_row "$violation" "$language" "-" "-" "-" "SKIP no rule set"
            skipped=$((skipped + 1))
            continue
        fi
        if [ -z "$expected" ]; then
            report_row "$violation" "$language" "-" "-" "-" "SKIP no equivalent rule"
            skipped=$((skipped + 1))
            continue
        fi
        fixture=$directory/$language.$ext
        [ -f "$fixture" ] || die "$violation/$language: matrix row but no $fixture"
        # An id the set does not define would make every run a silent SKIP.
        if ! grep -q -e "^pe $expected:" -e "add_pattern($expected" "$set"; then
            die "$violation/$language: '$expected' is not a rule in $set"
        fi
        cell_marker=$(grep -n "$marker" "$fixture" | head -n 1 | cut -d: -f1)
        [ -n "$cell_marker" ] || die "$violation/$language: no '$marker' line in $fixture"

        runs=$((runs + 1))
        [ "$runs" -le "$max_runs" ] || die "more than $max_runs engine runs"
        if run_engine "$set" "$flag" "$expected" "$fixture" > "$tmp/out" 2> "$tmp/err"; then
            cell_status=0
        else
            cell_status=$?
        fi

        reported=$(sed -n 's/.*"line"[[:space:]]*:[[:space:]]*\([0-9][0-9]*\).*/\1/p' "$tmp/out")
        reported_count=$(grep -c '"line"' "$tmp/out" || true)
        found=$(sed -n 's/^ *[0-9][0-9]*: \([A-Za-z_][A-Za-z0-9_]*\), \([0-9][0-9]*\) patterns.*/\1(\2)/p' \
            "$tmp/out" | paste -sd',' -)
        [ -n "$found" ] || found="-"
        # One fixture holds one violation. More than 16 matches in it is a
        # defect of the fixture or the set, not a table row to print.
        reported_list=$(printf '%s\n' "$reported" | head -n 8 | paste -sd',' -)
        [ -n "$reported_list" ] || reported_list="-"

        if [ "$cell_status" -ne 0 ]; then
            verdict="FAIL exit $cell_status"
        elif [ "$reported_count" -gt 16 ]; then
            verdict="FAIL $reported_count matches at once"
        elif [ -z "$reported" ]; then
            verdict="FAIL $expected not reported"
        else
            verdict="FAIL $expected on line $reported_list"
            for line in $reported; do
                if [ "$line" -ge $((cell_marker - 1)) ] && [ "$line" -le $((cell_marker + 1)) ]; then
                    verdict=OK
                    break
                fi
            done
        fi

        case $verdict in
            OK)
                agree=$((agree + 1))
                if [ "$language" = c ]; then oracle_ok=$((oracle_ok + 1)); fi
                ;;
            *)
                disagree=$((disagree + 1))
                if [ "$language" = c ]; then oracle_bad=$((oracle_bad + 1)); fi
                echo "rulesets: $violation/$language: $verdict (fixture $fixture)" >&2
                head -n 3 "$tmp/err" >&2 || true
                ;;
        esac
        report_row "$violation" "$language" "$expected" \
            "$found" "$cell_marker->$reported_list" "$verdict"
    done < "$base/languages.tsv"
done < "$tmp/violations"

checked=$((agree + disagree))
printf '\n'
printf 'rulesets: %d/%d agree\n' "$agree" "$checked"
printf 'rulesets: %d C oracle fixture(s), %d skipped cell(s), %d run(s)\n' \
    "$oracle_ok" "$skipped" "$runs"
if [ "$disagree" -ne 0 ]; then
    printf 'rulesets: %d disagreement(s), %d C oracle failure(s)\n' \
        "$disagree" "$oracle_bad" >&2
    exit 1
fi
exit 0
