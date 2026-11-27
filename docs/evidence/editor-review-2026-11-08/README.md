# Editor integration validation — 2026-11-08

The original Cobra sources and translated engine were unchanged during this
editor integration work. `sha256sum -c docs/evidence/distribution-source.sha256
--quiet` passed for the pinned original distribution. Earlier Linux differential
results remain in `docs/evidence/review-2026-11-08/`; they are not new native macOS or
Windows results.

Executed with Zig `0.17.0-dev.2320+1e770dbef`, Node `v26.13.0`, and Neovim `0.12.6`:

- Distribution plus editor unit tests: **127/127 build steps; 7/7 Zig tests**.
- Live protocol and CLI: **7/7 tests**. Includes human 10 → 9 → next 10,
  agentic all findings, C/C++ engine analysis, unsaved buffers, UTF-16 positions,
  stale versions, invalid source recovery, source/finding capacities, missing
  backend errors, and filenames containing spaces, punctuation, and Unicode.
- JS framing: **2/2 tests**, including split/coalesced frames and rejected lengths.
- VS Code adapter with an in-memory host API and real server: **1/1 test** for
  diagnostics, mode changes, unsaved edits, and restart. This is not a VS Code
  extension-host/UI execution.
- Actual headless Neovim: attachment, 10/25 mode switching, and nine remaining
  diagnostics after one unsaved fix passed.
- VSIX ZIP integrity, bundled executable bytes, original logo, and license files
  verified. The archive contains Linux x86_64 binaries and is for that host only.
- `zig fmt --check`, Rust formatting, and JSON/TOML manifests checked.

No VS Code, Cursor, Zed, Helix, Emacs, or Sublime application was available for
native UI checks. `cargo check --offline --manifest-path integrations/zed/Cargo.toml`
was later re-run on 2026-11-24 with `zed_extension_api` 0.7.0 cached and passes;
the Zed adapter compiles, but host behavior remains unverified. No editor configuration
was installed into the user's profile and nothing was published externally.

The GUI launch adapter and its installed copies were removed. Original vendored
GUI sources remain unchanged as provenance. Only `assets/zibra.png` and
`assets/zibra.svg` remain: the original geometric PNG and a flat vector redraw.
Both are installed by the distribution target; alternate drafts were removed.

The review server enforces bounded input, document, finding, and scratch storage;
its limits and heuristic rules are documented in `integrations/README.md`.
This does not establish full Tiger Style conformance. The translated engine still
requires the larger rewrite identified in the original audit; linked parsing and
runtime internals, assertion coverage, and architecture require further review.
Behavioral parity beyond the executed comparisons is not claimed.

Obsolete isolated macOS/Windows compilation caches were removed, reducing the
working directory from 18.61 GB to approximately 13.0 GB after the new builds.
The active caches remain available. User limits are **15 GB for Zig caches** and
**16 GB for the entire repository**, using decimal gigabytes conservatively.
`footprint.txt` records the final measurement. Source, evidence, and release
binaries were preserved.
