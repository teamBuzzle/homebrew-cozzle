#!/bin/sh
# Point Casks/cozzle.rb at the latest teamBuzzle/cozzle release, using the release's own SHA256SUMS.txt.
set -eu
repo=teamBuzzle/cozzle
cask=Casks/cozzle.rb
tag=$(curl -fsSL -H 'Accept: application/vnd.github+json' "https://api.github.com/repos/$repo/releases/latest" \
  | grep -o '"tag_name": *"v[0-9][0-9.]*"' | grep -o 'v[0-9][0-9.]*')
version=${tag#v}
[ -n "$version" ] || { echo "no release found" >&2; exit 1; }
if grep -q "version \"$version\"" "$cask"; then echo "already $version"; exit 0; fi
sums=$(curl -fsSL "https://github.com/$repo/releases/download/$tag/SHA256SUMS.txt")
arm=$(printf '%s\n' "$sums" | awk -v f="cozzle-$tag-macos-arm64.zip" '$2 == f { print $1 }')
intel=$(printf '%s\n' "$sums" | awk -v f="cozzle-$tag-macos-x86_64.zip" '$2 == f { print $1 }')
case "$arm$intel" in *[!0-9a-f]* | "") echo "missing checksums for $tag" >&2; exit 1 ;; esac
[ ${#arm} -eq 64 ] && [ ${#intel} -eq 64 ] || { echo "bad checksums for $tag" >&2; exit 1; }
sed -i.bak -e "s/version \"[0-9.]*\"/version \"$version\"/" \
  -e "s/arm:   \"[0-9a-f]*\"/arm:   \"$arm\"/" \
  -e "s/intel: \"[0-9a-f]*\"/intel: \"$intel\"/" "$cask"
rm -f "$cask.bak"
echo "updated to $version"
