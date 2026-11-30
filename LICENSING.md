# Licensing

Zibra contains original Zibra work, Cobra-derived code, and other third-party
components. Each retains the terms described below. The repository is not wholly
licensed under Apache-2.0.

## Original Zibra work: Apache-2.0

Copyright 2026 Zibra contributors.

Some material in this repository is Cobra-derived or third-party, and the
sections below identify it. All other original Zibra code, documentation, tests
and build configuration are licensed under the Apache License, Version 2.0.
You may obtain a copy in [LICENSE-APACHE](LICENSE-APACHE) or from
[the Apache Software Foundation](https://www. Apache. Org/licenses/LICENSE-2.0).
You may use this work only in compliance with that license. It is provided on an
"AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or
implied. See the license for the specific permissions and limitations.

This includes:

- The build files: `build.zig`, `build_platforms.zig`,
  `build_distribution.zig`, `main.zig` and `apps_entry.zig`.
- Original editor adapters and review server, Tiger Style review rules, and Zibra logo assets.
- Authored translation, repair, inventory, and audit tools in `tools/*.zig`.
- Authored test harnesses in `src/testing/*.zig`.
- Authored platform adapters and tests in `src/platform/*.zig` and
  `src/platform/windows/*.zig`, and compatibility headers in
  `src/platform/windows/include/`, except the copied musl `regex.h`.
- Original project documentation, configuration, and authored test fixtures.
- Original Zibra helper and repair code emitted by the translation tools, only
  to the extent of those original contributions.

Authored source files carry `SPDX-License-Identifier: Apache-2.0`. Copied source
snippets, fixtures, and outputs retain their source's license even when embedded
in an otherwise authored file. A source translation does not change the license
of the translated material.

## Cobra-derived material: existing Cobra terms

[LICENSE](LICENSE) preserves Cobra's original Caltech and Gerard Holzmann/Nimble
Research copyright notices and redistribution conditions. These continue to
apply to the Cobra material in `reference/upstream/`, its translations in `reference/generated/`,
and any Cobra-derived snippets, intermediate files, fixtures, or archived copies.
Generated parser material also retains the Bison notices and skeleton exception
described in [PROVENANCE.md](PROVENANCE.md).

The Apache-2.0 grant for original Zibra work neither replaces these conditions
nor offers Apache-2.0 as an alternative license for Cobra code.

## Other third-party material: retained component licenses

Non-Cobra third-party code retains its existing licenses. In particular:

- The bundled translator copies under `deps/packages/` retain the translate-c
  and Aro licenses. The copied `helpers.zig` and `c_builtins.zig` retain the
  translate-c MIT license, including the repository-root copies and the copies
  in generated directories.
- The Windows platform trees under `src/platform/windows/` contain
  musl/TRE-derived material and translated platform declarations. That covers
  `reference/`, `generated/`, `host-generated/` and `include/regex.h`. Their
  existing musl, TRE, translator and platform notices remain applicable.
- Imported or translated system headers, generated Bison parser skeletons, and
  linked runtime components retain their respective notices under `LICENSES/`.
- Cobra's GUI embeds BWidget code with its own notice. That notice remains in the
  unmodified GUI sources shipped in `reference/upstream/gui/` and `reference/upstream/bin_tools/`.
- Archives, evidence captures, and build outputs retain the licenses of the
  material they contain. Their location does not make them original Zibra work.

[PROVENANCE.md](PROVENANCE.md) identifies the component revisions and notices.
Existing third-party notices take precedence over the general Apache-2.0 grant
for original Zibra work.

## Redistribution

Include `LICENSE`, `LICENSE-APACHE`, `LICENSING.md`, and the applicable `LICENSES/`
notices with source and binary distributions. Preserve component attribution
and any source-level notices required by those licenses. Including the complete
`LICENSES/` directory is the simplest way to retain the bundled notices.
