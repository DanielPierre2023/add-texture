#!/usr/bin/env bash
# Stage the ADD Texture Nightly-only handoff for the Arch packager.
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
source_tree="$1"
work="$2"
destination="$3"
basename="$4"
stage="$work/$basename"

mkdir -p "$work"
cp -R "$source_tree" "$stage"
# The Nightly package is GUI-only: add-texture-cli would read and rewrite Stable's
# Documents/ADD Texture brushes, which a private profile cannot redirect.
rm -f "$stage/bin/add-texture-cli"
mkdir "$stage/bin/.add-texture-nightly"
mv "$stage/bin/add-texture" "$stage/bin/.add-texture-nightly/add-texture"
cp "$here/nightly-arch-launch.sh" "$stage/bin/add-texture"
chmod 755 "$stage/bin/add-texture"
tar -C "$work" -czf "$destination/$basename.tar.gz" "$basename"
echo "wrote $destination/$basename.tar.gz"
