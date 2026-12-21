#!/usr/bin/env bash
set -euo pipefail
if [[ $# -ne 2 ]]; then printf 'Usage: %s BASE_THEME NEW_THEME\n' "$0" >&2; exit 2; fi
here="$(cd -- "$(dirname -- "$0")" && pwd)"
base="$(realpath "$1")"
output="$(realpath -m "$2")"
[[ -f "$base/theme.xml" && -d "$base/_inc" && -f "$base/LICENSE" ]] || { echo "A complete FCAMOD base theme is required." >&2; exit 1; }
[[ ! -e "$output" ]] || { echo "Output already exists; choose a new folder." >&2; exit 1; }
case "$output/" in "$base/"*) echo "Output must not be within the base theme." >&2; exit 1;; esac
mkdir -p -- "$(dirname -- "$output")"
stage="$(mktemp -d "$(dirname -- "$output")/.sigil-stage.XXXXXX")"
trap 'rm -rf -- "$stage"' EXIT
cp -a -- "$base/." "$stage/"
cp -a -- "$here/overlay/." "$stage/"
# Reuse the existing toolbox artwork from the user's own base theme.
for type in controller physical-media; do
  if [[ -f "$base/_inc/icons/psp-style/$type/tools.png" ]]; then
    cp -- "$base/_inc/icons/psp-style/$type/tools.png" "$stage/_inc/icons/flat-white/$type/tools.png"
  fi
done
# Populate unsupported systems from the user's original base, without overwriting original SIGIL artwork.
for variant in modern modern-mono; do
  for type in controller physical-media; do
    mkdir -p "$stage/_inc/icons/$variant/$type"
    for img in "$stage/_inc/icons/flat-white/$type/"*.png; do
      [[ -f "$img" ]] || continue
      name="$(basename "$img")"
      if [[ ! -e "$stage/_inc/icons/$variant/$type/$name" ]]; then
        cp -- "$img" "$stage/_inc/icons/$variant/$type/$name"
      fi
    done
  done
done
mv -- "$stage" "$output"
trap - EXIT
printf "SIGIL installed: %s\n" "$output"
