#!/usr/bin/env bash
set -euo pipefail
[[ $# -eq 1 ]] || { echo 'Usage: generate-icons.sh THEME_DIRECTORY' >&2; exit 2; }
root="$(realpath "$1")/_inc/icons"
command -v magick >/dev/null || { echo 'ImageMagick 7 (magick) is required to generate monochrome assets.' >&2; exit 1; }
for type in controller physical-media; do
  for mode in soft-mono matte-mono; do
    mkdir -p "$root/$mode/$type"
    src="$root/flat-white/$type"
    [[ "$mode" == soft-mono ]] && src="$root/psp-style/$type"
    # Fallback sources are provided by the user's own base theme, never downloaded.
    find "$root/flat-white/$type" -maxdepth 1 -type f -iname '*.png' -print0 |
      xargs -0 -r -P 4 -n 1 bash -c '
        set -e
        src="$1"; target="$2"; mode="$3"; fallback="$4"; name="$(basename "$fallback")"
        input="$src/$name"
        [[ -f "$input" ]] || input="$fallback"
        case "$name" in tools.png|options.png|setup.png)
          cp -- "$fallback" "$target/$name"; exit 0 ;;
        esac
        if [[ "$mode" == soft-mono ]]; then
          magick "$input" -colorspace Gray -colorspace sRGB -channel RGB -level-colors "#242424","#efefef" +channel -filter Mitchell -resize 360x360 -channel A -level 10%,100%,0.95 +channel -strip "$target/$name"
        else
          magick "$fallback" -colorspace Gray -colorspace sRGB -channel RGB -level-colors "#3b3b3b","#ededed" +channel -filter Mitchell -resize 360x360 -strip "$target/$name"
        fi
      ' _ "$src" "$root/$mode/$type" "$mode"
    printf 'Generated %s / %s\n' "$mode" "$type"
  done
done
