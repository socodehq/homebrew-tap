#!/usr/bin/env bash
# Point Casks/socode.rb at the newest SOCode release. Changes nothing when the
# cask is current. Needs gh (signed in, or GH_TOKEN) and jq.
set -euo pipefail
cd "$(dirname "$0")/.."

cask=Casks/socode.rb
release="$(gh api repos/socodehq/socode/releases/latest)"
version="$(jq -r '.tag_name | ltrimstr("v")' <<<"$release")"
if ! [[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "Unexpected release version: $version" >&2
  exit 1
fi

sha256="$(jq -r --arg name "SOCode-$version-arm64.dmg" \
  '.assets[] | select(.name == $name) | .digest // "" | ltrimstr("sha256:")' <<<"$release")"
if ! [[ "$sha256" =~ ^[0-9a-f]{64}$ ]]; then
  echo "Release $version has no SOCode-$version-arm64.dmg with a SHA-256 yet" >&2
  exit 1
fi

sed -E \
  -e "s/^  version \"[^\"]+\"$/  version \"$version\"/" \
  -e "s/^  sha256 \"[^\"]+\"$/  sha256 \"$sha256\"/" \
  "$cask" > "$cask.new"
mv "$cask.new" "$cask"
echo "$version"
