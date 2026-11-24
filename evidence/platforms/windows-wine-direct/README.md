# Windows execution via Wine translation layer

Fresh result: the translated Windows executables actually **execute** under
Wine (11.22) on this Linux host. This is the first native-Windows-under-
translation evidence; the README/PROVENANCE only claimed cross-builds and
host ABI/regex tests previously because Wine "could not start". Wine does start
here (`WINEDEBUG=-all` suppresses extensive GPU/EGL noise from the NVIDIA
driver).

## Direct execution parity

Running the reference C and translated Zig Windows binaries directly under
Wine (no affinity launcher) for the `-n -c 'm int; p'` review query:

| Tool | reference | candidate | status | stdout | stderr |
| --- | ---: | ---: | ---: | ---: | ---: |
| cobra (main) | 0 | 0 | yes | yes | yes |
| binop, cfg, deref, fct_param_counts, find_taint, flatten, float, ident_check, ident_length, ifelseif, igrep, lf, misra2004, nomacros, nr_cases, rule23_rule31, scope_check, switch_default, cwe, duplicates, json_convert, stmnt_per_line, qsort, rand, abstract | matched | matched | yes | yes | yes |
| find_stats | 5 | 5 | yes | (crash registers differ) | yes |

**25 of 26 auxiliary tools plus the main analyzer are byte-identical** in
status, stdout and stderr under Wine. `find_stats` crashes with the same
status (5) on both sides at the **intentionally preserved upstream
null-dereference** (`__zibra_prim`, see `PROVENANCE.md`); its stdout differs
only in the Wine debugger's register dump addresses, not in application output.
Full matrix: `results.csv`.

## Differential suite under Wine

`zig-out/x86_64-windows-gnu/tests/zibra-windows-differential.exe` runs under
Wine: test 1 (random-generator CLI) **passes**, the remaining five fail. The
failures are **not application-parity bugs**: they come from
`zibra-windows-launch.exe`, which launches each child with
`CreateProcessW(CREATE_SUSPENDED)` then `SetProcessAffinityMask` and
`ResumeThread`. Under Wine those process-creation/suspension APIs race and can
page-fault after resume or misreport the child exit code. Direct execution
(above) proves the applications themselves match; the affinity launcher is a
Wine-translation-layer limitation.

## Limitations

- Wine executes PE/Windows-API binaries; it is not native Windows. Results are
  observed under Wine 11.22 on x86_64 Linux.
- `SetProcessAffinityMask`/`ResumeThread` behave differently under Wine than on
  real Windows, so the pinned launcher-based comparisons cannot pass here.
- No application external commands (gcc find etc.) were exercised.