#!/bin/bash
# Builds the website into public/ with Quartz: README.md becomes the home page and each section folder gets a title.
# Extra arguments go to `quartz build` (for a local preview: site/build.sh --serve).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
QUARTZ="${QUARTZ_DIR:-$ROOT/.quartz-build}"
QUARTZ_VERSION=v4.5.2

if [ ! -d "$QUARTZ" ]; then
  git clone --quiet --depth 1 --branch "$QUARTZ_VERSION" https://github.com/jackyzha0/quartz.git "$QUARTZ"
fi
if [ ! -d "$QUARTZ/node_modules" ]; then
  (cd "$QUARTZ" && npm ci --no-audit --no-fund)
fi

CONTENT="$QUARTZ/content"
mkdir -p "$CONTENT"
rsync -a --delete --delete-excluded --exclude '.*' --exclude /public --exclude /site --exclude /CLAUDE.md --exclude /LICENSE \
  "$ROOT"/ "$CONTENT"/

while IFS='|' read -r dir title; do
  printf -- '---\ntitle: %s\n---\n' "$title" > "$CONTENT/$dir/index.md"
done <<'SECTIONS'
getting-started|Getting started
for-mod-authors|For mod authors
contract|The contract
playing|Playing
for-agents|For agents
SECTIONS

cp "$ROOT/site/quartz.config.ts" "$QUARTZ"/
cp "$ROOT/site/og-image.png" "$ROOT/site/icon.png" "$QUARTZ/quartz/static/"
cp "$ROOT/site/prepare.mjs" "$QUARTZ/prepare.mjs"

# The page list moves itself to the current page, and nothing else: a smooth scroll there would end the page's own one
# to the section a link names.
EXPLORER="$QUARTZ/quartz/components/scripts/explorer.inline.ts"
MOVE='explorerUl.scrollTop += activeElement.getBoundingClientRect().top - explorerUl.getBoundingClientRect().top'
sed -i "s/activeElement\.scrollIntoView({ behavior: \"smooth\" })/$MOVE/" "$EXPLORER"
grep -qF "$MOVE" "$EXPLORER"

cd "$QUARTZ"
node prepare.mjs content "$ROOT/site/quartz.layout.ts" quartz.layout.ts
npx quartz build --directory content --output "$ROOT/public" "$@"
