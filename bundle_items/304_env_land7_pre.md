# 304_env_land7_pre: Environment BEFORE-meeting video for land subcommittee meeting 7

Thread "Videos: Environment committee meetings", 6 Dec 2569. Asked by "Site: Update automatically three times a day"
(6 Dec 11:56 UTC, URGENT: live by about 23:00 UTC 8 Dec; item number 304 given there). Routine content
(VIDEO AUTO-APPROVAL + AUTO UPDATES).

**One self-contained file**: `304_env_land7_pre.sh` carries the video (mp4 + Thai vtt + poster) as base64 tar.gz after
`__PAYLOAD_BELOW__`, sha256-checked before use (payload sha256 3588583d68b3f0563e462854520694f5778bc0d0011975686189ba8b4b5cdf02).
Needs only `$HUB` (and `$BUILD`, default /mnt/project-files/archive/build). No git, no network.

**APPLY AFTER site item 301** (Edu/Env/Energy site thread; branch claude/project-thread-eabf5v commit 12a1748b,
301_env_cards_1209.sh md5 02d8d9aa1cd3682bd764cfecf3962ff7): it adds the land 7 card `7|2026-12-09` to
environment/2569/sub-land.html + sub-land.json. The script stops with "apply item 301 first" if that card is missing
(checked on clean hub main 711b641d: it stops, nothing changed).

## What it adds (1080x1920, Thai voice + English subtitles burned in, one version)
| Page | Meeting | Video | Length | Source document (Rpublic = 1) |
|---|---|---|---|---|
| environment/2569/sub-land.html | land 7 (Wed 9 Dec 2569, 09.30, CA 330) | BEFORE-meeting (kind pre) | 2:13 | notice 11315604 (ว1087, 3 Dec 2569); "earlier" scene: land 5 press release 11185189 |

Surgical: only the "media" field of land meeting 7 (page DATA + sub-land.json), its CAPS caption track (ck "land-7p"),
the new share page s/v-land-7-pre.html (video_share.py CARD_BIG=1), no_video_dl and the home snapshot. video_offload.py
then moves the mp4 (5.2 MB) to a video repo (in my test: video-2, about 631 of 900 MB; video-1 is full at 899.1 MB).
video_share.py rewrites the other Environment share pages without the SEO head tags; run_bundle's seo.py step puts them
back (checked: after `seo.py apply` the only difference left is the "duration" field, which seo.py reads from local files).

## Content and legal notes
- Chair นายจิระศักดิ์ ชูความดี and committee chair นายชีวะภาพ ชีวะธรรม named with official photos. The notice does not say who
  presides, so the video does not say it.
- Matter: gathering initial information on a complaint asking for a check on alleged forest encroachment in Takua Thung
  District, Phang Nga (backhoe clearing, Khuan Chang - Khao Thong Lang and Ban Bang Lam forests), told as "ตามเรื่องร้องเรียน"
  and labelled "เรื่องร้องเรียนเป็นข้อกล่าวอ้างของผู้ร้อง ยังไม่ใช่ข้อยุติ" (diagrams.py COMPLAINT wording) + a simple 3-step
  complaint diagram. No complainant, landowner, person or company named.
- The 5 invited agencies are listed exactly as in the notice (Royal Forest Department, DNP, DSI, NACC office, ONLB office).
  English uses their official names (make_srt WARN on "Anti-Corruption" = the agency's own name, accepted).
- "Earlier" scene uses land 5 (11 Nov): land 6 (25 Nov) has no published summary yet (checked 6 Dec), and the scene says so.
  "ไม้พะยูงที่ผิดกฎหมาย" is the release's own topic title (legal_check WARN GUILT_WORDS, accepted: names no one).
- legal_check: STOP 0, WARN 2 (above). Like item 301's card, the video names only the district and province (no sub-locality
  name; asked by the Edu/Env/Energy site thread 6 Dec 20:28 UTC). Approval pack (PDF, every quote checked against the notice/release) kept with the master on
  local disk. Voice: 5 new scenes, one take each (1,437 credits + 313 to re-record scene 4 without the sub-locality name); chairs and closing scenes reuse the shared takes.

## Tests (hub origin/main 711b641d + the REAL item 301 (md5 02d8d9aa…) applied first; fresh clones of video-1/2/3)
- Item 301 then 304: both exit 0. 304 changes sub-land.html + sub-land.json, adds s/v-land-7-pre.html; offload PASS (video-2);
  video_host_check PASS. Land 7 keeps 301's headline and lists [pre sub-land-v7pre 2:13]; VSHARE "7" -> s/v-land-7-pre.html.
- Run 2: exit 0, tree identical to run 1 (idempotent).
- data_match PASS (209 pages), symbol_check PASS, footer_only PASS, no_name PASS, no_video_dl PASS.
- site_check (environment index + sub-land.html + s/v-land-7-pre.html, phone + PC, video repos linked in): only the usual
  "no Thai/English switch" (and tab title without "วุฒิสภา") on the share page, same as the other subcommittee share pages.
- Clean hub main without the land 7 card: stops with "apply item 301 first", exit 1, nothing changed.

STATUS: READY
