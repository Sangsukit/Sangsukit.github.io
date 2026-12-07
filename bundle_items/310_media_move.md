# 310_media_move: share cards and listen voices served from video-3

Thread: "Site: Move videos to a separate video site" (coordinator ask, 7 Dec 2569: the main site is 891 MB after bundle 72,
site_check fails above 950 MB, growth about 110 MB a week). Infrastructure only, no design change (Sukit's standing PR authority).

What: every share-card picture (`<site>/<year>/img/s|share|v/*.jpg`) and listen-button voice (`<site>/<year>/audio/*.mp3`)
that a page, og tag or audio/index.json names is copied to the media repo video-3 under the same path, and the main-site
file becomes a 0-byte placeholder (so share.py / link_share.py / video_share.py / say_audio.py never redraw or re-record).
og/share image URLs point at https://parliamentx.com/video-3/<path>; audio/index.json entries get "u": "/video-3/<path>";
pages play `rec.u||rec.f`. At the end the item marks video-3 `"media": true` in archive/video_repos/repos.json, and from then on
run_bundle.sh moves new cards and voices after every bundle (same as videos).

Already changed in the shared folder (backups: archive/video_repos/*.before_media), all inactive until the flag is set:
- build/media_offload.py (new), build/video_host.py (VIDEO_REPOS_JSON override for tests), build/easy_layer.html (play line)
- check/video_host_check.py: media check; also now checks full-URL https://parliamentx.com/video-N/*.mp4 links (it missed them before)
- check/site_check.sh: links every /home/user/video-N clone into the check root (was a fixed list)
- bundle/run_bundle.sh: media step after the video step (runs only when a repo has "media": true)

PUBLISH ORDER: push + merge video-3 FIRST (one PR, about 425 MB, about 4,000 files), wait for its Pages run to go green,
then the hub PR. Before that, cards and voices would 404 for visitors.

Dry run (7 Dec, fresh copy of live main after bundle 72, hub #120, clone of video-3; 50 s):
- moved 4,033 files (425 MB) to video-3, rewrote 5,422 page/data files and 12 audio/index.json; main site 891 -> 466 MB
- video_host_check PASS (13,209 media links + 1,871 video links checked); second run changes nothing
- browser test on a local copy: share/og images load from /video-3/, listen button plays from /video-3/ (Labour 29,
  Agriculture 37), Hot Topic photos all load; seo, data_match, hub_snap_sync, footer_only, no_name, no_video_dl checks pass
- rebuild simulations: a new recording, a redrawn card and a rebuilt share page each get moved by the next run; say_audio
  treats a placeholder as present (no re-record)
- 171 old card versions that no page names (e.g. agriculture/2569/img/s/33-eaaa18fa.jpg, current is 33-4eb55a71) stay
  in the main site untouched; the storage thread may remove them later

Run alone or with others: order does not matter (run_bundle.sh's media step catches cards/voices from later items).
If the item fails, repos.json is left unchanged (the flag is set only after the check passes); reset the video-3 clone
(`git -C /home/user/video-3 reset --hard origin/main`) along with the hub.

Legal / respect: no wording, picture or voice changes; the same files are served from the same domain. Nothing new published.

STATUS: READY
