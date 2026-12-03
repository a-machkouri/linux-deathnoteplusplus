#!/bin/sh
set -eu

if ! command -v dpkg >/dev/null 2>&1 || [ "$(dpkg --print-architecture)" != arm64 ]; then
  printf '%s\n' 'This preview requires Debian ARM64.' >&2
  exit 1
fi

if ! command -v curl >/dev/null 2>&1; then
  sudo apt install curl
fi

release='https://github.com/a-machkouri/linux-deathnoteplusplus/releases/latest/download'
package='deathnote-plus-plus-linux-arm64.deb'
download_dir=$(mktemp -d)
trap 'rm -rf -- "$download_dir"' 0
trap 'exit 1' HUP INT TERM
chmod 755 "$download_dir"
cd "$download_dir"

curl -fsSL "$release/$package" -o "$package"
curl -fsSL "$release/SHA256SUMS" -o SHA256SUMS
expected_checksum=$(awk -v package="$package" '$2 == package { print $1; exit }' SHA256SUMS)
if [ -z "$expected_checksum" ]; then
  printf 'No checksum found for %s.\n' "$package" >&2
  exit 1
fi
printf '%s  %s\n' "$expected_checksum" "$package" | sha256sum --check --strict -

chmod 644 "$package"
sudo apt install "./$package"
