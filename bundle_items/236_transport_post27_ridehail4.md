# 236_transport_post27_ridehail4

Thread "Videos: Transport committee meetings", 1 Dec 2569. Asked by "Site: Update automatically three times a day" (29 Nov; voice go 30 Nov 23:51 UTC). Number 236 assigned by that thread so it runs after 235.

**One self-contained file.** `236_transport_post27_ridehail4.sh` (37 MB, md5 feadc3f9) carries the web videos, Thai caption files and posters inside (base64 tar.gz, sha256 checked). Run with `HUB=<hub clone> bash 236_transport_post27_ridehail4.sh`. Idempotent, no git, no network; prints "236_transport_post27_ridehail4 OK". It ends by moving the mp4s to the video repos ($BUILD/video_offload.py). Both rows already have a live PRE video: the item replaces the media field whole, so it also carries the live PRE files (v27pre.*, sub-ridehail-v4pre.*, byte-identical to video-2 and the hub); offload re-points them to the same /video-2/ copies. The share-page step needs fresh video repo clones (VIDEO_CLONE_ROOT).

**Needs item 235 (main 27 + ride-hail 4 summaries).** It is live on origin/main fb56dee1.

## What goes live
| Committee | Meeting | Source (Rpublic = 1) | Video |
|---|---|---|---|
| Transport (main) | 27, Wed 25 Nov 2569 14.00, CB 411 | summary ref 11274952 | หลังการประชุม 3:54 |
| Transport: ride-hail sub | 4, Wed 25 Nov 2569 10.00, CA 432 | summary ref 11273895 | หลังการประชุม 4:03 |

1080x1920, Thai voice + English subtitles burned in (one version), kind "post", old book logo, chairs with official photos. On each meeting panel the PRE video stays first, POST second (VIDEO ORDER rule).

## Pages touched
transport/2569/index.html + meetings.json (row 27), sub-ridehail.html + sub-ridehail.json (row 4): media field + CAPS keys 27 / ridehail-4 (pre keys unchanged); posters + Thai .vtt; share pages s/v-27.html and s/v-ridehail-4.html + cards; home page newest-video list refreshed (index.html).

## Checks
- Clean clone of origin/main fb56dee1, then 236 with I97_TEST_NO_OFFLOAD=1 and fresh video clones: "OK"; second run no change (write-tree 1485a86d both times). Live PRE vtt/poster files unchanged.
- Phone view (390 px): #read-27 and ridehail #read-4 show the before-meeting video first and the after-meeting video below it; no script errors.
- Every fact checked against the two summaries by the spec check (bad 0); layout OK; legal check STOP 0 · WARN 0 for both; legal pack PDFs made.

## Human read (1 Dec 2569)
- Only the two published summaries (Rpublic = 1).
- No company or platform named ("ผู้แทนผู้ประกอบการแพลตฟอร์ม 3 บริษัท"; airlines not named). Agencies named only.
- Proposals said as proposals (Khlong Thai new-city idea, investment ideas, compensation); no figures for investment or revenue. Resolutions only from the มติ heading; the ride-hail "เห็นควร" is said as the subcommittee's view, not a resolution.
- Nobody is said to be at fault. People: only the chairs, full titles.
- Result: OK to publish.

STATUS: READY
