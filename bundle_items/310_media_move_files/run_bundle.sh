#!/bin/bash
# Bundle runner (thread "Site: Publish approved updates as one bundle"). Holder of the publish lock only.
# Usage: bash run_bundle.sh [item numbers...]   (default: every items/NN_*.sh whose .md ends with STATUS: READY)
# Applies items in NN order on the 4 clones in /home/user, one local commit per item per repo.
# A failing item is rolled back (git reset to before it + site_flags.py/en.json restored) and listed as SET ASIDE.
export HUB=/home/user/sangsukit.github.io A69=/home/user/committee-archive-2569 A67=/home/user/public-admin-2567 A68=/home/user/public-admin-2568
export BUILD=/mnt/project-files/archive/build
B=/mnt/project-files/archive/bundle; LOGF=$B/RUN_$(date -u +%Y%m%d_%H%M).log
SHARED=("$BUILD/site_flags.py" "/mnt/project-files/archive/i18n/en.json")
items=(); if [ $# -gt 0 ]; then for n in "$@"; do for s in $(ls $B/items/${n}_*.sh 2>/dev/null || ls $B/items/$(printf %02d $n)_*.sh); do tail -n 3 "${s%.sh}.md" 2>/dev/null | grep -q "STATUS: READY" && items+=("$s") || echo "skip $(basename $s): no STATUS: READY"; done; done
else for s in $(ls $B/items/[0-9][0-9]*_*.sh | sort); do tail -n 3 "${s%.sh}.md" 2>/dev/null | grep -q "STATUS: READY" && items+=("$s"); done; fi
ok=(); aside=()
for s in "${items[@]}"; do
  n=$(basename "$s" .sh); echo "=== $n $(date -u +%H:%M:%S)" | tee -a $LOGF
  declare -A head; for r in $HUB $A69 $A67 $A68; do head[$r]=$(git -C $r rev-parse HEAD); done
  bk=$(mktemp -d); for f in "${SHARED[@]}"; do [ -f "$f" ] && cp -p "$f" "$bk/$(basename $f)"; done
  if (set -e; cd /home/user; bash -e "$s") >>$LOGF 2>&1; then
    for r in $HUB $A69 $A67 $A68; do git -C $r add -A && git -C $r commit -qm "Bundle: $n" 2>/dev/null; done
    ok+=("$n"); echo "    OK" | tee -a $LOGF
  else
    for r in $HUB $A69 $A67 $A68; do git -C $r reset -q --hard ${head[$r]}; git -C $r clean -qfd; done
    for f in "${SHARED[@]}"; do [ -f "$bk/$(basename $f)" ] && cp -p "$bk/$(basename $f)" "$f"; done
    aside+=("$n"); echo "    FAILED -> set aside (see $LOGF)" | tee -a $LOGF
  fi
done
# After the items (12 Nov 2569, thread "Site: Restore committee icons and full site check"; Sukit: "Make sure this never happens
# again"): the home page follows the committee pages: each committee card keeps its own symbol (committee_symbols.py
# --refresh-hub) and the cards' latest summary / counts / videos / next meeting are re-read from the live committee pages
# (archive/hub/hub_snap_sync.py). site_check.sh fails the publish if either is out of date. Runs after the items, no network.
if [ ${#ok[@]} -gt 0 ]; then
  if python3 $BUILD/committee_symbols.py --refresh-hub $HUB/index.html >>$LOGF 2>&1 && python3 /mnt/project-files/archive/hub/hub_snap_sync.py $HUB $A69 $A68 $A67 >>$LOGF 2>&1; then
    git -C $HUB add -A && git -C $HUB commit -qm "Bundle: home page cards follow the committee pages" 2>/dev/null || true
    echo "HOME CARDS: synced" | tee -a $LOGF
  else
    echo "HOME CARDS: sync FAILED (see $LOGF); site_check.sh will refuse the publish" | tee -a $LOGF
  fi
fi
# SEARCH INDEX (thread "Site: Upgrade search into research engine", Sukit 16 Nov 2569): rebuild /search/ index + page after the
# content items so search follows new meetings. Only once /search/ exists on the hub. Unchanged content = no changed files.
if [ ${#ok[@]} -gt 0 ] && [ -d $HUB/search ]; then
  S=/mnt/project-files/archive/search
  if node $S/build_index.js --hub "$HUB" --a69 "$A69" --a68 "$A68" --a67 "$A67" --out "$HUB/search/idx" >>$LOGF 2>&1 && python3 $S/ui/make_page.py --hub "$HUB" --src "$S" >>$LOGF 2>&1; then
    git -C $HUB add -A && git -C $HUB commit -qm "Bundle: search index follows the pages" 2>/dev/null || true
    echo "SEARCH INDEX: rebuilt" | tee -a $LOGF
  else
    echo "SEARCH INDEX: FAILED (see $LOGF)" | tee -a $LOGF
  fi
fi
# SEO (thread "Site: Improve search ranking (SEO)", Sukit 13 Nov 2569): canonical links, structured data, findable video pages and
# a fresh sitemap.xml + robots.txt after every bundle, so new meetings and videos reach Google. Only when HUB_SEO is listed in
# site_flags.py (seo.py does nothing otherwise). site_check.sh runs seo.py --check.
if [ ${#ok[@]} -gt 0 ]; then
  if python3 $BUILD/seo.py bundle >>$LOGF 2>&1; then
    for r in $HUB $A69 $A67 $A68; do git -C $r add -A && git -C $r commit -qm "Bundle: search basics (seo.py)" 2>/dev/null; done
    echo "SEO: done" | tee -a $LOGF
  else
    echo "SEO: FAILED (see $LOGF); site_check.sh will refuse the publish" | tee -a $LOGF
  fi
fi
# Videos out of the main site (thread "Site: Move videos to a separate video site", 13 Nov 2569): GitHub Pages publishes at
# most 1 GB per site, so every linked .mp4 moves to the video repos (parliamentx.com/video-N/) and links are rewritten.
# Runs LAST (seo.py reads durations from the local files). Push + merge the video repos BEFORE the main site
# (archive/video_repos/README.md). site_check.sh runs check/video_host_check.py. Only once archive/video_repos/ACTIVE exists.
if [ ${#ok[@]} -gt 0 ] && [ -f /mnt/project-files/archive/video_repos/ACTIVE ]; then
  if python3 $BUILD/video_offload.py $HUB --report $B/VIDEO_OFFLOAD.md >>$LOGF 2>&1; then
    git -C $HUB add -A && git -C $HUB commit -qm "Bundle: videos served from the video repos" 2>/dev/null || true
    echo "VIDEOS: in video repos (see $B/VIDEO_OFFLOAD.md). Push + merge changed video repos FIRST" | tee -a $LOGF
  else
    echo "VIDEOS: offload FAILED (see $LOGF); site_check.sh will refuse the publish" | tee -a $LOGF
  fi
fi
# Share cards (img/s, img/share, img/v) and listen recordings (audio/*.mp3) out of the main site too (same thread, 7 Dec 2569:
# main site 891 MB after bundle 72). build/media_offload.py copies them to the repo(s) marked "media" in
# video_repos/repos.json (video-3), leaves an EMPTY placeholder of the same name (so share.py / say_audio.py never redraw or
# re-record them) and points pages + audio/index.json ("u") at /video-N/. Push + merge video-3 FIRST, like the videos.
# check/video_host_check.py checks it in site_check.sh. Only once a repo has "media": true (item 310_media_move sets it).
if [ ${#ok[@]} -gt 0 ] && [ -f /mnt/project-files/archive/video_repos/ACTIVE ] && grep -q '"media": true' /mnt/project-files/archive/video_repos/repos.json; then
  if python3 $BUILD/media_offload.py $HUB --report $B/MEDIA_OFFLOAD.md >>$LOGF 2>&1; then
    git -C $HUB add -A && git -C $HUB commit -qm "Bundle: share cards and listen audio served from the media repo" 2>/dev/null || true
    echo "MEDIA: share cards + listen audio in the media repo (see $B/MEDIA_OFFLOAD.md). Push + merge it FIRST" | tee -a $LOGF
  else
    echo "MEDIA: offload FAILED (see $LOGF and $B/MEDIA_OFFLOAD.md); site_check.sh will refuse the publish" | tee -a $LOGF
  fi
fi
echo "APPLIED: ${ok[*]}" | tee -a $LOGF; echo "SET ASIDE: ${aside[*]}" | tee -a $LOGF
