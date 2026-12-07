#!/bin/bash
# Serve share-card pictures (img/s, img/share, img/v *.jpg) and listen-button voices (audio/*.mp3) from the media repo
# video-3 (parliamentx.com/video-3/), like the videos (thread "Site: Move videos to a separate video site", 7 Dec 2569).
# The main site keeps a 0-byte placeholder at each moved path, so the build tools never redraw or re-record them.
# Needs archive/video_repos/ACTIVE and clones of every repo at /home/user/video-N. Idempotent. No git push here:
# push + merge video-3 (one PR, about 425 MB) and wait for its Pages run to go green BEFORE the hub PR.
set -e
VR=/mnt/project-files/archive/video_repos
test -f $VR/ACTIVE || { echo "video repos not active"; exit 1; }
for n in $(python3 -c "import json;print(' '.join(r['name'] for r in json.load(open('$VR/repos.json'))['repos']))"); do
  test -d /home/user/$n/.git || { echo "missing clone /home/user/$n"; exit 1; }
done
# Work on a copy of repos.json that marks video-3 as the media repo; the real file gets the flag only after the check passes,
# so a failed run leaves nothing switched on.
WD=$(mktemp -d /home/user/.media310.XXXXXX 2>/dev/null || { mkdir -p /home/user/.media310; echo /home/user/.media310; })
python3 - $VR/repos.json $WD/repos.json <<'PY'
import json, sys
d = json.load(open(sys.argv[1], encoding="utf-8"))
for r in d["repos"]:
    if r["name"] == "video-3": r["media"] = True
json.dump(d, open(sys.argv[2], "w", encoding="utf-8"), ensure_ascii=False, indent=1)
PY
VIDEO_REPOS_JSON=$WD/repos.json python3 $BUILD/media_offload.py $HUB --report $VR/OFFLOAD_310_media.md
VIDEO_REPOS_JSON=$WD/repos.json python3 /mnt/project-files/archive/check/video_host_check.py $HUB
cp $WD/repos.json $VR/repos.json.new && mv $VR/repos.json.new $VR/repos.json
rm -rf $WD
grep -q '"media": true' $VR/repos.json && echo "media repo switched on: video-3 (run_bundle.sh now offloads new cards/voices every bundle)"
