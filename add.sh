#!/bin/zsh
# Add one image: ./add.sh <game> <category> <item> <image-url>
set -euo pipefail
[[ $# -eq 4 ]] || { echo "usage: ./add.sh <game> <category> <item> <image-url>" >&2; exit 1; }
repo=${0:A:h}
game=$1 category=$2 item=$3 url=$4
ext=${${url%%\?*}:e:l}
[[ -n $ext && ${#ext} -le 4 ]] || ext=webp
rel="$game/$category/$item.$ext"
mkdir -p "$repo/$game/$category"
curl -fsSL --max-time 30 -o "$repo/$rel" "$url"
file -b --mime-type "$repo/$rel" | grep -q '^image/' || { rm -f "$repo/$rel"; echo "not an image: $url" >&2; exit 1; }
git -C "$repo" pull --rebase -q
git -C "$repo" add "$rel"
git -C "$repo" commit -q -F- <<EOF
feat: add $rel
EOF
git -C "$repo" push -q
echo "https://cdn.jsdelivr.net/gh/gkmur/game-images@main/$rel"
