# 258_foreign_pre_sdg32

Thread "Videos: Foreign Affairs committee meetings", 1 Dec 2569. Asked by "Site: Update automatically three times a day" (30 Nov 11:54 UTC; record go 30 Nov 23:51 UTC).

**Run after 257_sdg32_notice** (257 adds the SDG meeting 32 row; it is already on origin/main fb56dee1). This item only fills that row's video. If the row is missing, the item stops with "meeting 32|2026-12-09 not on the page" and changes nothing.

**One self-contained file.** `258_foreign_pre_sdg32.sh` (sha256 8d01a4ee2f7626ffb8fa0188718dba0a3fc6c9d92893f08c0709b88f8f63ed50, md5 6f901cfc2b65e8b0a5128037029995e6) carries the mp4, Thai .vtt and poster inside (base64 tar.gz, payload sha256 670c6971f4a2ac944e49a8f35bc29324849d4727705eaac4128acef444f22d7a, checked before use). It reads nothing from the shared media folder; it uses the usual build tools ($BUILD video_share.py, no_video_dl.py, video_offload.py) like every video item. Run with `HUB=<hub clone> bash 258_foreign_pre_sdg32.sh`. Idempotent, no git, no network.

## What goes live
| Page | Meeting | Video |
|---|---|---|
| foreign/2569/sub-sdg.html | SDG subcommittee 32, Wed 9 Dec 2569 10.00, CA 320 floor 3 | before-meeting video, 2:37, 1080x1920, Thai voice + English subtitles burned in, kind "pre" |

Share page s/v-sdg-32-pre.html + card img/v/sdg-32-pre-*.jpg (video_share.py, CARD_BIG=1), no-download layer re-applied. The mp4 goes to the video repos via video_offload.py, then video_host_check.py, as in items 101 and 166.

## Source and checks
- Notice ที่ สว (กมธ ๒) ๐๐๑๐/ว ๑๐๙๒ dated 30 Nov 2569 (ref 11284504), **Rpublic = 1** on the Senate list.
- Video content: date, time, room, subcommittee chair (นางจุฑารัตน์ นิลเปรม) and committee chair with official photos; agenda 4 items (minutes of 31/2569); the matter as worded in the notice ("พิจารณาและติดตามการดำเนินการตามเป้าหมายการพัฒนาที่ยั่งยืน"); what the SDGs are (UN, sdgs.un.org/goals); how this matter appeared in this year's notices (14, 21, 22, 28, 30, 31) without giving a total count (some notices are scanned).
- The notice names no specific goal and no invitees, so none are named. No opinion; no result is predicted; no ratification or accession status stated.
- Approval pack: 16 facts checked against source text; legal check STOP 0 / WARN 0 (video and pack).
- Narration: one take per scene, 1,777 ElevenLabs credits.
- Sandbox: fresh origin/main (fb56dee1, 257 already in) then this item twice: first run 2 page files + vtt + poster + share page/card; second run no change (same git tree 4945a9d9). video_share.py ran with placeholder clones of the live video-1/video-2 files (VIDEO_CLONE_ROOT). Its rewrite of the five existing foreign s/v-*.html share pages drops the SEO lines, which run_bundle's seo.py step puts back (same as every earlier video item).

## Afterwards
- After LIVE: the video thread pastes the sdg 32 entry into committees/foreign/committee.py SUB_VIDEOS.

STATUS: READY
