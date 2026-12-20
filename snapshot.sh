#!/bin/sh
set -eu
quiet=0
[ "${1:-}" = "-q" ] && { quiet=1; shift; }
url=${1:?usage: snapshot.sh [-q] url destination}
dest=${2:?usage: snapshot.sh [-q] url destination}
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
curl -fsSL "$url" -o "$tmp"
mkdir -p "$dest"
rsync -a "$tmp" "$dest/$(basename "${url%%\?*}")"
[ "$quiet" -eq 1 ] || printf '| source | destination |\n| --- | --- |\n| %s | %s |\n' "$url" "$dest"