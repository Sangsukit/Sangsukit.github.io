#!/bin/bash
# 990 search_pdf_refresh (owner: thread "Site: Upgrade search into research engine"). Weekly PDF text refresh for /search/
# (Sukit "Go live, refresh weekly", 22 Nov 2569). Self-contained: needs only 990_search_pdf_refresh_files/ next to this script.
# Replaces $HUB/search/idx/x/ with the newly built PDF index and records it in manifest.json (.x), then rebuilds the main
# index (without --pdf, so x/ is kept) and the page. Code is unchanged since item 118. Idempotent. Only touches $HUB/search/.
set -e
F="$(cd "$(dirname "$0")" && pwd)/990_search_pdf_refresh_files"
S="${SEARCH_SRC:-/mnt/project-files/archive/search}"
[ -f "$F/manifest_x.json" ] && [ -f "$F/x/meta.json" ] || { echo "990: payload missing in $F" >&2; exit 1; }
I="${HUB:?}/search/idx"
[ -f "$I/manifest.json" ] || { echo "990: $I/manifest.json missing" >&2; exit 1; }
rm -rf "${I:?}/x" && cp -r "$F/x" "$I/x"
node -e 'const fs=require("fs"),[m,x]=process.argv.slice(1);const o=JSON.parse(fs.readFileSync(m,"utf8"));o.x=JSON.parse(fs.readFileSync(x,"utf8"));fs.writeFileSync(m,JSON.stringify(o))' "$I/manifest.json" "$F/manifest_x.json"
node "$S/build_index.js" --hub "$HUB" --a69 "$A69" --a68 "$A68" --a67 "$A67" --out "$I"
python3 "$S/ui/make_page.py" --hub "$HUB" --src "$S"
node -e 'const m=require(process.argv[1]);if(!m.x||!m.x.N)process.exit(3);console.log("990: PDF files searchable",m.x.N)' "$I/manifest.json"
