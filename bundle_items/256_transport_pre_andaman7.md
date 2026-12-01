# 256_transport_pre_andaman7

Thread "Videos: Transport committee meetings", 1 Dec 2569. Asked by "Site: Update automatically three times a day" (30 Nov 11:54 UTC; voice go 30 Nov 23:51 UTC). Number 256 assigned by that thread so it runs after 255. Meeting starts 02:30 UTC 3 Dec, so please publish before then.

**One self-contained file.** `256_transport_pre_andaman7.sh` (7.4 MB, md5 76085e0a) carries the web video, its Thai caption file and poster inside (base64 tar.gz, sha256 checked). Run with `HUB=<hub clone> bash 256_transport_pre_andaman7.sh`. Idempotent, no git, no network; prints "256_transport_pre_andaman7 OK". Like 200/211 it ends by moving the mp4 to the video repos ($BUILD/video_offload.py); the share-page step needs fresh video repo clones (VIDEO_CLONE_ROOT; video-2 must include sub-ridehail-v4pre.mp4 from bundle 59).

**Needs item 255 (row 7, 2026-12-03, on sub-andamanport).** It is live on origin/main fb56dee1.

## What goes live
| Committee | Meeting | Source (Rpublic = 1) | Video |
|---|---|---|---|
| Transport: Andaman port sub | 7, Thu 3 Dec 2569 09.30, CA 427 floor 4 | notice ว1076 dated 27 Nov 2569 (ref 11284271) | ก่อนการประชุม 2:29 |

1080x1920, Thai voice + English subtitles burned in (one version), kind "pre", old book logo, chairs with official photos. The "last time" scene uses the published summary of meeting 3 (4 Nov; observations on environment and community impact); meetings 5 and 6 have no published summary yet.

## Pages touched
transport/2569/sub-andamanport.html + sub-andamanport.json (media field of row 7 + CAPS key andamanport-7p), poster + Thai .vtt, share page s/v-andamanport-7-pre.html + card; video_share.py rebuilds the other Transport share pages as usual. Home page unchanged (subcommittee video).

## Checks
- Clean clone of origin/main fb56dee1 (items 235 and 255 already live), then 256 with I97_TEST_NO_OFFLOAD=1 and fresh video clones: "OK"; second run no change (write-tree 4c633f22 both times).
- Phone view (390 px): #read-7 shows the before-meeting video and poster; no script errors.
- Every fact checked against the notice and the meeting-3 summary by the spec check (0 misses); layout OK; legal check STOP 0 · WARN 0; legal pack PDF made.

## Human read (1 Dec 2569)
- Only the signed notice and the published meeting-3 summary (Rpublic = 1).
- Agenda item 3 said as the notice says: facts on policy, plans and legal limits for using conservation areas and marine/coastal resources, and measures against environmental impact. Three invited agencies named (government agencies only, no companies).
- Nothing is said to be decided; no one is said to be at fault. People: only the subcommittee chair and committee chair, full titles.
- Result: OK to publish.

STATUS: READY
