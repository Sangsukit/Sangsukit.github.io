# 239_env_videos_1129: Environment BEFORE-meeting videos for main 43 and climate 5

Thread "Videos: Environment committee meetings", 29 Nov 2569. Asked by "Site: Update automatically three times a day"
(29 Nov 20:17 UTC, item number 239). Routine content (VIDEO AUTO-APPROVAL + AUTO UPDATES). Deadline: main 43 meets
Tue 1 Dec 14.00 Bangkok (07:00 UTC).

**One self-contained file**: `239_env_videos_1129.sh` carries both videos (mp4 + Thai vtt + poster) as base64 tar.gz after
`__PAYLOAD_BELOW__`, sha256-checked before use (payload sha256 37dfb8d8f0c6b4d1c296816719320558f86fe064620c4c1a491cd074397c9b47).
Needs only `$HUB` (and `$BUILD`, default /mnt/project-files/archive/build). No git, no network.

**Apply AFTER item 237** (site thread "Site: Add more committees and subcommittees": main 43 card 43|2026-12-01 and the new
climate card 5|2026-12-03). Without both cards the script stops with "apply item 237 first". Cards are matched by n|date, so
the cancelled 26 Nov climate 5 card that 237 keeps is left untouched (no video on it).

## What it adds (1080x1920, Thai voice + English subtitles burned in, one version)
| Page | Meeting | Video | Length | Source document (Rpublic = 1) |
|---|---|---|---|---|
| environment/2569/index.html | 43 (Tue 1 Dec 2569, 14.00, CA 429) | BEFORE-meeting (kind pre) | 2:27 | notice 11274345 (ว1070, 27 Nov 2569); recap from summary 11274504 (meeting 42) |
| environment/2569/sub-climate.html | climate 5 (Thu 3 Dec 2569, 13.30, CA 330; moved from 26 Nov) | BEFORE-meeting (kind pre) | 1:54 | letter 11274014 (ว1053, 23 Nov 2569); recap from the climate 4 summary |

Surgical: only the "media" field of those two cards (page DATA + meetings.json / sub-climate.json), their CAPS caption
tracks, the share pages s/v-43-pre.html and s/v-climate-5-pre.html (video_share.py CARD_BIG=1), no_video_dl, the home
newest-4 video list (main 43 enters it) and the Environment 2569 snapshot "v". video_offload.py then moves both mp4s to a
video repo (in my test: video-2; video-1 is at 899.1 of 900 MB).

## Content and legal notes
- Chair นายชีวะภาพ ชีวะธรรม and the three subcommittee chairs named with official photos; climate 5 shows its chair นายชวภณ วัธนเวคิน.
- Main 43 item 3.2 (Prachin Buri flooding; water pollution in a case involving an industrial waste disposal plant in a
  national forest reserve) is worded neutrally: the notice says pollution "caused by" the plant, the video says "in a case
  involving" it. No company, plant name or exact location. Invited agencies named as in the notice (Land Dept, Royal
  Forest Dept, ALRO).
- Climate 5 says only that it was first set for 26 Nov and moved to 3 Dec; no reason given. COP 31 described only in the
  notice's words.
- legal_check per video: STOP 0, WARN 0. Approval packs (PDF with sources) kept with the masters on local disk.
- POST main 42 (summary 11274504) is not in this item: held for the shared voice-credit question.

## Tests (hub origin/main 8a5ec1b9 + real item 237 (md5 11a2dd30…, tree d941e8b9); video repo clones at origin/main)
- Run 1: exit 0; 5 page/json files + home changed, 2 share pages + cards added; offload PASS; video_host_check PASS.
- Run 2 (full, with offload): exit 0, tree identical to run 1 (05daf336). Re-running 237 after 239 leaves the tree unchanged.
- data_match: PASS · symbol_check: PASS · footer_only: PASS · NO_NAME: PASS · no_video_dl --check: PASS
- site_check.js on home, environment index + sub-climate, both new share pages, phone + PC: pages open, no layout problems.
  Its only "must fix" is "no Thai/English switch" on share pages s/v-*.html, the same as every live share page.
- Phone screenshot of sub-climate.html: the 3 Dec card shows the video with LINE/copy buttons; the cancelled 26 Nov card
  shows no video.
- video_share.py rewrites all Environment share pages and drops seo.py's head tags; run_bundle's "seo.py bundle" step puts
  them back (same as items 181 and 213, both live). hub_snap_sync refreshes the home cards as usual.

STATUS: READY
