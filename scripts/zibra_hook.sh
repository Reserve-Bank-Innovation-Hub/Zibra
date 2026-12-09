#!/bin/sh
# SPDX-License-Identifier: Apache-2.0
#
# Runs Zibra over the files a change touches.
#
#   zibra_hook.sh --install [REPO]   install a pre-commit hook in REPO
#   zibra_hook.sh                    staged files, the pre-commit case
#   zibra_hook.sh --worktree         unstaged files and untracked files
#   zibra_hook.sh --all              every tracked file
#   zibra_hook.sh --hook-stdin       file names from a JSON hook payload
#   zibra_hook.sh --strict           block on review findings too
#   zibra_hook.sh FILE...            the named files
#
# The rule set comes from the file extension: `.c` runs the C set, `.rs` the
# Rust set, and so on. A file with no Tiger Style set is skipped.
#
# By default the hook reports findings and lets the commit go through: the
# Tiger Style rules are review candidates, not proof of a defect, and blocking
# on them forces contorted code. `--strict` makes any finding block the commit.
# The exit status is 1 when the setup is wrong, 2 when the engine fails.
#
# The engine is `$ZIBRA_ENGINE`, then `zibra` in `PATH`, then
# `./zig-out/bin/zibra`. The rule library is `$C_BASE`, then the share
# directory beside the engine, then the source tree.
set -eu

usage() {
    echo "usage: zibra_hook.sh [--install [REPO]] [--all|--worktree|--hook-stdin]" >&2
    echo "                     [--strict] [FILE...]" >&2
}

die() {
    echo "zibra_hook: $1" >&2
    exit 2
}

# The pre-commit case: copy this script into `.git/hooks` and add one marked
# block to `.git/hooks/pre-commit`. The block replaces an older one, so a
# second install is idempotent and leaves the rest of the hook intact.
install_hook() {
    repo=${1:-.}
    root=$(cd "$repo" && git rev-parse --show-toplevel) || die "not a git repository: $repo"
    hooks="$root/.git/hooks"
    [ -d "$hooks" ] || die "missing hooks directory: $hooks"
    cp "$0" "$hooks/zibra_hook.sh"
    chmod 0755 "$hooks/zibra_hook.sh"
    pre="$hooks/pre-commit"
    keep="$hooks/pre-commit.zibra"
    marker="# zibra hook (managed; run install again to update)"
    end="# end zibra hook"
    if [ -f "$pre" ]; then
        awk -v marker="$marker" -v end="$end" '
            $0 == marker { skip = 1; next }
            skip && $0 == end { skip = 0; next }
            !skip { print }
        ' "$pre" > "$keep"
    else
        : > "$keep"
    fi
    {
        cat "$keep"
        echo "$marker"
        echo '"$(dirname "$0")/zibra_hook.sh"'
        echo "$end"
    } > "$pre"
    rm -f "$keep"
    chmod 0755 "$pre"
    echo "zibra_hook: installed $pre"
}

engine=${ZIBRA_ENGINE:-}
if [ -z "$engine" ]; then
    engine=$(command -v zibra 2>/dev/null || true)
fi
if [ -z "$engine" ]; then
    engine=./zig-out/bin/zibra
fi

mode=staged
strict=0
install_with=
paths=
while [ "$#" -gt 0 ]; do
    case "$1" in
        --install) install_with=. ;;
        --all) mode=all ;;
        --worktree) mode=worktree ;;
        --hook-stdin) mode=stdin ;;
        --strict) strict=1 ;;
        --help | -h)
            usage
            exit 0
            ;;
        --)
            shift
            break
            ;;
        -*)
            usage
            exit 2
            ;;
        *) break ;;
    esac
    shift
done
if [ -n "$install_with" ]; then
    # `--install REPO` names the repository; a bare `--install` uses the
    # current directory, which is the common case from a checkout.
    if [ "$#" -gt 0 ]; then
        install_hook "$1"
    else
        install_hook "$install_with"
    fi
    exit 0
fi
if [ ! -x "$engine" ]; then
    die "cannot find the zibra binary; set ZIBRA_ENGINE or install zibra in PATH"
fi

rules=${C_BASE:-}
if [ -z "$rules" ]; then
    engine_dir=$(dirname "$engine")
    # The first candidate that carries the complete set wins, so a stale share
    # directory left by an older build cannot shadow the source tree.
    for candidate in \
        ./reference/rules \
        ./share/zibra/upstream/rules \
        "$engine_dir/../share/zibra/upstream/rules" \
        "$engine_dir/../../share/zibra/upstream/rules" \
        ./reference/upstream/rules
    do
        if [ -f "$candidate/tiger/tiger_style_go.zibra" ] &&
            [ -f "$candidate/main/tiger_zig.zibra" ]; then
            rules=$candidate
            break
        fi
    done
    if [ -z "$rules" ]; then
        for candidate in \
            ./reference/rules \
            ./share/zibra/upstream/rules \
            "$engine_dir/../share/zibra/upstream/rules" \
            "$engine_dir/../../share/zibra/upstream/rules" \
            ./reference/upstream/rules
        do
            if [ -d "$candidate/tiger" ] || [ -d "$candidate/main" ]; then
                rules=$candidate
                break
            fi
        done
    fi
fi
if [ -z "$rules" ]; then
    die "cannot find the rule library; set C_BASE to the upstream/rules directory"
fi

for path in "$@"; do
    paths="$paths$path
"
done

case "$mode" in
    staged)
        [ -n "$paths" ] || paths=$(git diff --cached --name-only --diff-filter=ACMR)
        ;;
    worktree)
        if [ -z "$paths" ]; then
            paths=$(git diff --name-only --diff-filter=ACMR)
            untracked=$(git ls-files --others --exclude-standard)
            if [ -n "$untracked" ]; then
                paths="$paths
$untracked"
            fi
        fi
        ;;
    all)
        [ -n "$paths" ] || paths=$(git ls-files)
        ;;
    stdin)
        [ -n "$paths" ] || paths=$(sed -n 's/.*"file_path"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')
        ;;
esac

# One row for each supplied Tiger Style set. The extension lists mirror
# `src/driver/rulesets.zig`; `test "the hook covers a rule for each language"`
# fails when the two drift.
rule_for() {
    case "$1" in
        *.c | *.h | *.m | *.mm)
            echo "tiger/tiger_style_c.zibra"
            ;;
        *.cpp | *.cc | *.cxx | *.hpp | *.hh | *.hxx | *.c++ | *.h++ | *.cu | *.cuh)
            echo "tiger/tiger_style_cpp.zibra"
            ;;
        *.java) echo "tiger/tiger_style_java.zibra" ;;
        *.py | *.pyi | *.pyw) echo "tiger/tiger_style_python.zibra" ;;
        *.rs) echo "tiger/tiger_style_rust.zibra" ;;
        *.go) echo "tiger/tiger_style_go.zibra" ;;
        *.kt | *.kts) echo "tiger/tiger_style_kotlin.zibra" ;;
        *.cs) echo "tiger/tiger_style_csharp.zibra" ;;
        *.hs | *.lhs) echo "tiger/tiger_style_haskell.zibra" ;;
        *.pyx | *.pxd | *.pxi) echo "tiger/tiger_style_cython.zibra" ;;
        *.swift) echo "tiger/tiger_style_swift.zibra" ;;
        *.d | *.di) echo "tiger/tiger_style_d.zibra" ;;
        *.odin) echo "tiger/tiger_style_odin.zibra" ;;
        *.js | *.mjs | *.cjs | *.jsx) echo "tiger/tiger_style_javascript.zibra" ;;
        *.ts | *.mts | *.cts | *.tsx) echo "tiger/tiger_style_typescript.zibra" ;;
        *.ada | *.ads | *.adb) echo "tiger/tiger_style_ada.zibra" ;;
        *.zig) echo "main/tiger_zig.zibra" ;;
        *) echo "" ;;
    esac
}

findings_total=0
checked=0
for rule in \
    tiger/tiger_style_c.zibra \
    tiger/tiger_style_cpp.zibra \
    tiger/tiger_style_java.zibra \
    tiger/tiger_style_python.zibra \
    tiger/tiger_style_rust.zibra \
    tiger/tiger_style_go.zibra \
    tiger/tiger_style_kotlin.zibra \
    tiger/tiger_style_csharp.zibra \
    tiger/tiger_style_haskell.zibra \
    tiger/tiger_style_cython.zibra \
    tiger/tiger_style_swift.zibra \
    tiger/tiger_style_d.zibra \
    tiger/tiger_style_odin.zibra \
    tiger/tiger_style_javascript.zibra \
    tiger/tiger_style_typescript.zibra \
    tiger/tiger_style_ada.zibra \
    main/tiger_zig.zibra
do
    selected=
    while IFS= read -r path; do
        [ -n "$path" ] || continue
        [ -f "$path" ] || continue
        case "$path" in
            *" "*) die "file names with blanks are not supported: $path" ;;
        esac
        chosen=$(rule_for "$path")
        [ "$chosen" = "$rule" ] || continue
        selected="$selected $path"
    done <<EOF
$paths
EOF
    [ -n "$selected" ] || continue
    rule_file="$rules/$rule"
    [ -f "$rule_file" ] || [ -f "$rule" ] || die "missing rule file: $rule_file"
    [ -f "$rule_file" ] || rule_file="$rule"
    checked=$((checked + 1))
    # Every engine call is bounded, and the whole process group dies on the
    # timeout: the pinned C `lf` family can spin forever on some inputs.
    set +e
    output=$(timeout 120 "$engine" -n -f "$rule_file" $selected 2>&1)
    status=$?
    set -e
    findings=$(printf '%s\n' "$output" | grep -c "patterns ::") || true
    if [ "$findings" -gt 0 ]; then
        printf '%s\n' "$output" | grep "patterns ::" |
            sed "s|^|zibra[$(basename "$rule_file" .zibra)]: |"
        findings_total=$((findings_total + findings))
    fi
    if [ "$status" -ne 0 ] && [ "$status" -ne 124 ]; then
        printf '%s\n' "$output" >&2
        die "the engine failed on $rule_file"
    fi
    if [ "$status" -eq 124 ]; then
        die "the engine did not finish within 120 s on $rule_file"
    fi
done

if [ "$checked" -eq 0 ]; then
    echo "zibra_hook: no changed files with a Tiger Style set"
    exit 0
fi
if [ "$strict" -eq 1 ] && [ "$findings_total" -gt 0 ]; then
    echo "zibra_hook: $findings_total finding(s); fix them or drop --strict" >&2
    exit 1
fi
if [ "$findings_total" -gt 0 ]; then
    echo "zibra_hook: $findings_total finding(s) reported; commits pass without --strict"
else
    echo "zibra_hook: $checked rule set(s) ran, no findings"
fi
exit 0
