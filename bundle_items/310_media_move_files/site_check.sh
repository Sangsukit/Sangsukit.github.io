#!/bin/bash
# Pre-publish check of ALL sites as they will be published. Usage:
#   bash site_check.sh [--quick] [hub repo] [archive-2569 repo] [2567 repo] [2568 repo]
# Defaults: /home/user/sangsukit.github.io /home/user/committee-archive-2569 /home/user/public-admin-2567 /home/user/public-admin-2568
# Builds a throwaway folder laid out like https://sangsukit.github.io/ (links only, nothing copied) and runs site_check.js on it.
set -e
Q=""; if [ "$1" = "--quick" ]; then Q="--quick"; shift; fi
HUB=${1:-/home/user/sangsukit.github.io}; A=${2:-/home/user/committee-archive-2569}; Y7=${3:-/home/user/public-admin-2567}; Y8=${4:-/home/user/public-admin-2568}
W=$(mktemp -d)/root; mkdir -p "$W"
cp -as "$HUB/." "$W/" 2>/dev/null || true; rm -rf "$W/.git"
ln -sfn "$A" "$W/committee-archive-2569"; ln -sfn "$Y7" "$W/public-admin-2567"; ln -sfn "$Y8" "$W/public-admin-2568"
for d in ${VIDEO_CLONE_ROOT:-/home/user}/video-[0-9]*; do [ -d "$d/.git" ] && ln -sfn "$d" "$W/$(basename "$d")"; done   # video repos (archive/video_repos/README.md)
# All checks always run; the publish is refused (exit 1) if any fails.
# glass_check.js (Sukit 10 Nov 2569: "Make sure it's never gone again after each update"): every page keeps its
# look layers, the four-petal pattern and see-through glass boxes on phone (light/dark) and PC. Never skip it.
# RULEBOOK v2 (Sukit 11 Nov 2569): look findings are report-only (GLASS_STRICT=1 blocks again); a page that cannot open still blocks.
ST=0
node "$(dirname "$0")/site_check.js" "$W" $Q --report="${REPORT:-$(dirname "$0")/SITE_CHECK.md}" || ST=1
node "$(dirname "$0")/glass_check.js" "$W" --report="${GLASS_REPORT:-$(dirname "$0")/GLASS_CHECK.md}" || ST=1
# timeline_check.js (Sukit 11 Nov 2569 "why is the timeline feature always broken?"): opens the timeline on every page that has
# one (phone; PC on main pages), via deep link and every visible button; fails on an empty or unopenable timeline, a page
# without the tl_auto.py fix (a build or patch put the old code back), a script error or sideways scrolling. Never skip it.
node "$(dirname "$0")/timeline_check.js" "$W" --report="${TIMELINE_REPORT:-$(dirname "$0")/TIMELINE_CHECK.md}" || ST=1
# footer_only_check.py (Sukit 10 Nov 2569: "ไม่เป็นทางการ" wording only in the footer): fails if any page shows the unofficial
# wording outside its <footer> (Thai, English, link previews, alt text, page scripts) or a footer lost its badge. Never skip it.
python3 "$(dirname "$0")/footer_only_check.py" "$W" --report="${FOOTER_REPORT:-$(dirname "$0")/FOOTER_ONLY_CHECK.md}" || ST=1
# no_name.py --check (Sukit 11 Nov 2569 "not showing who"): fails if any page or i18n-en.json still names the site's maker.
python3 "$(dirname "$0")/../build/no_name.py" --check "$W" || ST=1
# ux_guard.js (Sukit 11 Nov 2569 screenshots: date column over meeting cards on Mac, empty symbol box, empty Hot Topic oval,
# empty icon + "undefined"): meeting-card overlap at phone/iPad/1280/1440, missing icons, empty buttons, visible "undefined",
# unknown agenda categories. Never skip it.
# symbol_check.js (Sukit 12 Nov 2569, Law card with an empty symbol box: "The icons are gone again. Make sure this never
# happens again"): every committee / subcommittee shows ITS OWN symbol, visibly, on every page (home cards, tiles, follow
# cards, search rows, alerts list, the line above each committee page's heading, subcommittee number badges), Thai + English,
# phone + PC. A symbol box pointing at a line icon or at nothing fails. Never skip it.
node "$(dirname "$0")/symbol_check.js" "$W" --report="${SYMBOL_REPORT:-$(dirname "$0")/SYMBOL_CHECK.md}" || ST=1
# data_match.py (12 Nov 2569, 14 wrong year numbers in 2568 summaries): every page's meetings (const DATA=) must say exactly
# what its meetings.json / sub-<key>.json says (Senate link tokens and file sizes ignored). Never skip it.
python3 "$(dirname "$0")/data_match.py" "$W" || ST=1
# hub_snap_sync.py --check (12 Nov 2569, Law card still showing meeting 25 as its latest summary): the home page committee
# cards (latest summary, counts, videos, next meeting, subcommittee boxes) must match every committee site. Fix by running
# python3 archive/hub/hub_snap_sync.py <hub> <archive-2569> <2568> <2567> (archive/bundle/run_bundle.sh does it). Never skip it.
python3 "$(dirname "$0")/../hub/hub_snap_sync.py" "$W" "$W/committee-archive-2569" "$W/public-admin-2568" "$W/public-admin-2567" --check || ST=1
node "$(dirname "$0")/ux_guard.js" "$W" --report="${UX_REPORT:-$(dirname "$0")/UX_GUARD.md}" || ST=1
# no_video_dl.py --check (Sukit 11 Nov 2569 "turn off ... download our videos"): fails if any page offers a video download
# (MP4 rows, download links, wording, a <video> without controlslist=nodownload or without the no-save script). Only while
# NO_VIDEO_DL is on in site_flags.py. Never skip it.
python3 "$(dirname "$0")/../build/no_video_dl.py" --check "$W" || ST=1
# Videos live in the video repos (thread "Site: Move videos to a separate video site", 13 Nov 2569): no .mp4 in the main site,
# every video link exists in its video repo, main site + each video repo under 950 MB. Only once video_repos/ACTIVE exists. Never skip it.
if [ -f "$(dirname "$0")/../video_repos/ACTIVE" ]; then python3 "$(dirname "$0")/video_host_check.py" "$W" --report="${VIDEO_REPORT:-$(dirname "$0")/VIDEO_HOST_CHECK.md}" || ST=1; fi
# read_check.js (Sukit 11 Nov 2569: test the #read-NN reading view everywhere): opens EVERY meeting's reading view on every
# committee/sub/year page (right meeting, no "undefined"/empty icon, video/poster/caption files exist, LINE share + prev/next
# links right) and per page a fresh link, close button, back button and Esc on phone + PC. Never skip it.
node "$(dirname "$0")/read_check.js" "$W" --report="${READ_REPORT:-$(dirname "$0")/READ_CHECK.md}" || ST=1
# seo.py --check (Sukit 13 Nov 2569 "help optimize SEO"): robots.txt + sitemap.xml present; the sitemap lists every findable
# page and NO hidden one (share cards, /alerts/, noindex pages, anything durian or /r/); canonical links; structured data is
# valid, never names a government body as publisher/author, never Event, never carries the unofficial wording (footer only).
# Blocks only while HUB_SEO is on in site_flags.py. Fix: python3 archive/build/seo.py bundle (run_bundle.sh does it). Never skip it.
python3 "$(dirname "$0")/../build/seo.py" --check "$W" || ST=1
exit $ST
