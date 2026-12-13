#!/usr/bin/env bash
# Run once on your server: downloads the Stitch-hosted photos and rewrites index.html to use local copies.
set -e
cd "$(dirname "$0")"
i=0
while read -r url; do
  i=$((i+1))
  curl -fsSL "$url" -o "assets/photo-$i.jpg"
  python3 - "$url" "assets/photo-$i.jpg" <<'PY'
import sys
u,f=sys.argv[1:3]
s=open('index.html').read().replace(u,f)
open('index.html','w').write(s)
PY
  echo "saved assets/photo-$i.jpg"
done < remote_images.txt
echo "Done. index.html now uses local images."
