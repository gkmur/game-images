# game-images

Game icons and pictures, sorted by game, served through jsDelivr.

## Layout

`<game>/<category>/<item>.<ext>`, all lowercase with hyphens. Example: `ball-x-pit/balls/storm.webp`

## Link

`https://cdn.jsdelivr.net/gh/gkmur/game-images@main/<game>/<category>/<item>.<ext>`

## Add one

`./add.sh <game> <category> <item> <image-url>`

Downloads the image, commits, pushes and prints its link.
