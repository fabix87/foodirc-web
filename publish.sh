#!/usr/bin/env bash
# Pubblica FoodIRC su https://fabix87.github.io/foodirc-web/ (repo pubblico fabix87/foodirc-web, GitHub Pages da main)
set -euo pipefail
cd "$(dirname "$0")"
VERSION="$(date +%Y%m%d-%H%M%S)"
sed -i.bak "s/foodirc-[0-9_A-Z-]*'/foodirc-$VERSION'/" sw.js && rm sw.js.bak
[ -d .git ] || { git init -q -b main; git remote add origin https://github.com/fabix87/foodirc-web.git; }
git add -A && git commit -q -m "FoodIRC $VERSION" && git push -q -u origin main
echo "Pubblicata: https://fabix87.github.io/foodirc-web/"
