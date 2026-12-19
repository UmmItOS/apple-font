#!/usr/bin/env bash
# Download Apple's SF Pro from Apple, check it, and install it for the current user.
set -euo pipefail

URL=https://devimages-cdn.apple.com/design/resources/download/SF-Pro.dmg
SHA256=5b916588257c288c3b3c84a913de8d5268a96e9a6a098a1f8d916042874605c6
DEST=${XDG_DATA_HOME:-$HOME/.local/share}/fonts/SF-Pro

for tool in curl 7z sha256sum fc-cache fc-match; do
	command -v "$tool" > /dev/null || { echo "missing: $tool" >&2; exit 1; }
done

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$work"

curl -fsSL --retry 2 -o SF-Pro.dmg "$URL"
echo "$SHA256  SF-Pro.dmg" | sha256sum -c --quiet - \
	|| { echo "checksum differs from the pinned SHA256: Apple changed the file. Check it, then update SHA256 here." >&2; exit 1; }

# The same unpacking the AUR package uses: a disk image holds a package, which holds a payload.
7z x -y SF-Pro.dmg > /dev/null
7z x -y SFProFonts.pkg > /dev/null
7z x -y SFProFontsPackage.pkg/Payload > /dev/null
7z x -y 'Payload~' > /dev/null

rm -rf "$DEST"
mkdir -p "$DEST"
find . -path '*/Library/Fonts/*' -type f \( -name '*.otf' -o -name '*.ttf' \) -exec cp {} "$DEST"/ \;

count=$(find "$DEST" -maxdepth 1 -type f | wc -l)
[ "$count" -gt 0 ] || { echo "no fonts found in the image" >&2; exit 1; }

fc-cache -f "$DEST"
echo "installed $count files to $DEST"
echo "fc-match \"SF Pro Text\" -> $(fc-match "SF Pro Text")"
