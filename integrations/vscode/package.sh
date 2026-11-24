#!/bin/sh
# SPDX-License-Identifier: Apache-2.0
set -eu
integration_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
repo_dir=$(CDPATH= cd -- "$integration_dir/../.." && pwd)
output=${1:-"$repo_dir/zig-out/zibra-0.1.0.vsix"}
case "$output" in /*) ;; *) output="$PWD/$output" ;; esac
stage=$(mktemp -d "${TMPDIR:-/tmp}/zibra-vsix.XXXXXXXX")
trap 'rmdir "$stage" 2>/dev/null || true' EXIT
# The packager owns this unique temporary directory and removes it after success or failure.
cleanup() { python3 -c 'import shutil,sys; shutil.rmtree(sys.argv[1])' "$stage"; }
trap cleanup EXIT HUP INT TERM
mkdir -p "$stage/extension/bin" "$(dirname -- "$output")"
for name in zibra zibra-lsp; do
    test -x "$repo_dir/zig-out/bin/$name"
    cp "$repo_dir/zig-out/bin/$name" "$stage/extension/bin/$name"
done
for name in package.json extension.js protocol.js README.md; do
    cp "$integration_dir/$name" "$stage/extension/$name"
done
for name in LICENSE LICENSE-APACHE LICENSING.md PROVENANCE.md; do
    cp "$repo_dir/$name" "$stage/extension/$name"
done
cp -R "$repo_dir/LICENSES" "$stage/extension/LICENSES"
cp "$repo_dir/assets/zibra.png" "$stage/extension/zibra.png"
cat > "$stage/extension.vsixmanifest" <<'XML'
<?xml version="1.0" encoding="utf-8"?>
<PackageManifest Version="2.0.0" xmlns="http://schemas.microsoft.com/developer/vsx-schema/2011">
  <Metadata>
    <Identity Language="en-US" Id="zibra" Version="0.1.0" Publisher="zibra-local"/>
    <DisplayName>Zibra Code Review</DisplayName>
    <Description xml:space="preserve">Tiger Style code reviews</Description>
    <Tags>review,zig,c,c++,tigerstyle</Tags>
    <Categories>Linters</Categories>
    <Properties><Property Id="Microsoft.VisualStudio.Code.Engine" Value="^1.85.0"/></Properties>
    <License>extension/LICENSING.md</License>
    <Icon>extension/zibra.png</Icon>
  </Metadata>
  <Installation><InstallationTarget Id="Microsoft.VisualStudio.Code"/></Installation>
  <Dependencies/>
  <Assets>
    <Asset Type="Microsoft.VisualStudio.Code.Manifest" Path="extension/package.json" Addressable="true"/>
  </Assets>
</PackageManifest>
XML
cat > "$stage/[Content_Types].xml" <<'XML'
<?xml version="1.0" encoding="utf-8"?>
<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">
  <Default Extension="json" ContentType="application/json"/>
  <Default Extension="js" ContentType="application/javascript"/>
  <Default Extension="md" ContentType="text/markdown"/>
  <Default Extension="png" ContentType="image/png"/>
  <Default Extension="vsixmanifest" ContentType="text/xml"/>
  <Default Extension="" ContentType="application/octet-stream"/>
</Types>
XML
# Write a new archive so obsolete entries from earlier packages cannot survive.
(cd "$stage" && zip -q -r package.vsix extension extension.vsixmanifest '[Content_Types].xml')
mv "$stage/package.vsix" "$output"
printf 'Created %s (binaries for this build host)\n' "$output"
