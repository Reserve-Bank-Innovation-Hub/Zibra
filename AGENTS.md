# Repository rules

Read and apply [TIGER_STYLE.md](TIGER_STYLE.md) and its linked authoritative
TigerBeetle specification when changing implementation code. The translated
engine is in scope; do not mark generated code exempt from the rewrite target.

Preserve Cobra behavior and feature parity. Keep the pinned original C source
unchanged as an independent test reference. Validate semantic changes with
differential execution and explicit expected outcomes. Never claim full parity
or full Tiger Style compliance from sampled tests or formatting checks alone.

Retain Cobra and other third-party notices. Original Zibra contributions use
Apache-2.0 as described in [LICENSING.md](LICENSING.md).
