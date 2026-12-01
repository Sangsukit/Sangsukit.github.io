# 264_env42_post_video: Environment AFTER-meeting video for main meeting 42

Thread "Videos: Environment committee meetings", 1 Dec 2569. Asked by "Site: Update automatically three times a day"
(29 Nov 20:17 UTC; credit hold lifted 30 Nov 23:51 UTC; item number 264 given 1 Dec 00:18 UTC). Routine content
(VIDEO AUTO-APPROVAL + AUTO UPDATES).

**One self-contained file**: `264_env42_post_video.sh` carries the video (mp4 + Thai vtt + poster) as base64 tar.gz after
`__PAYLOAD_BELOW__`, sha256-checked before use (payload sha256 aef75b1afb0a80f74aa69af63dddadd73cc4bc5f9e6ac0a5fd346826d9557c8c).
Needs only `$HUB` (and `$BUILD`, default /mnt/project-files/archive/build). No git, no network.

**No other item needed first**: the meeting 42 card (42|2026-11-24, with its live pre video) is already on hub main.
The script stops if that card is missing.

## What it adds (1080x1920, Thai voice + English subtitles burned in, one version)
| Page | Meeting | Video | Length | Source document (Rpublic = 1) |
|---|---|---|---|---|
| environment/2569/index.html | 42 (Tue 24 Nov 2569, 14.00, CA 429) | AFTER-meeting (kind post) | 6:40 | summary (press release) 11274504; notice 11227765 (ว1048) |

Surgical: only the "media" field of meeting 42 (page DATA + meetings.json; the pre video stays first), its CAPS caption
track (ck "42"), the new share page s/v-42.html (video_share.py CARD_BIG=1; s/v-42-pre.html stays), no_video_dl and the
Environment 2569 snapshot "v" on the home page. video_offload.py then moves the mp4 (14 MB) to a video repo (in my test:
video-2, now about 482 of 900 MB; video-1 is full at 899.1 MB).

## Content and legal notes
- Chair นายชีวะภาพ ชีวะธรรม and the three subcommittee chairs named with official photos. The press release does not say who
  presided, so the video does not say it.
- Matter 1 (ginger encroachment complaint, Chai Prakan): only the national parks department's background on the planned Doi
  Wiang Pha National Park (areas by year, chart). No complainant, person or village named.
- Matter 2 (heavy metals in the Kok, Sai, Ruak and Mekong rivers): only what the four invited departments told the meeting
  (pollution control, health, agriculture, customs). Customs ore-import figures are shown as trade statistics only; the video
  does not link them to the contamination and names no country, company or importer. The agriculture department's sample
  results are not yet published; the video makes no forecast.
- Resolution (gather information from the agencies on both cases) and next meeting (1 Dec 14.00) as in the release.
- legal_check: STOP 0, WARN 0. Approval pack (PDF with every quote checked against the release) kept with the master on
  local disk. Voice: 9 new scenes, one take each (4,792 credits); chairs and closing scenes reuse the shared takes.

## Tests (hub origin/main fb56dee1; fresh clones of video-1/2/3 at their origin/main)
- Run 1: exit 0; environment/2569/index.html + meetings.json + home index.html changed, share page s/v-42.html added;
  offload PASS (video-2); video_host_check PASS.
- Run 2 (full, with offload): exit 0, tree identical to run 1. Meeting 42 then lists [pre v42pre 2:56, post v42 6:40].
- data_match: PASS (223 pages, 0 differences) · symbol_check: PASS · footer_only: PASS · NO_NAME: PASS · no_video_dl --check: PASS
- site_check.js on home, environment index and s/v-42.html, phone + PC: pages open, no layout problems. Its "must fix" items
  are the usual "no Thai/English switch" on share pages, and a home link to committee-archive-2569/img/poster39.jpg that is
  already on hub main (my local archive clone is older than the live one), not from this item.
- video_share.py rewrites all Environment share pages and drops seo.py's head tags; run_bundle's "seo.py bundle" step puts
  them back (same as items 181, 213 and 239, all live). hub_snap_sync refreshes the home cards as usual.

STATUS: READY
